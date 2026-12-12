package com.lisenhuang.bantera

import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.speech.RecognitionListener
import android.speech.RecognizerIntent
import android.speech.SpeechRecognizer
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

/** Owns a fresh microphone recognizer for each role-play turn. */
internal class RolePlaySpeechBridge(
    private val context: Context,
    messenger: BinaryMessenger,
) {
    private val channel = MethodChannel(messenger, "bantera/role_play_recognition")
    private var activeAttempt: Int? = null
    private var recognizer: SpeechRecognizer? = null

    init {
        channel.setMethodCallHandler { call, result ->
            val attempt = call.argument<Int>("attempt")
            if (attempt == null) {
                result.error("unavailable", null, null)
                return@setMethodCallHandler
            }
            when (call.method) {
                "start" -> start(attempt, call.argument<String>("locale"), result)
                "finish" -> {
                    try {
                        if (activeAttempt == attempt) recognizer?.stopListening()
                        result.success(null)
                    } catch (_: RuntimeException) {
                        result.error("unavailable", null, null)
                    }
                }
                "cancel" -> {
                    if (activeAttempt == attempt) release()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun start(attempt: Int, locale: String?, result: MethodChannel.Result) {
        release()
        if (!SpeechRecognizer.isRecognitionAvailable(context)) {
            result.error("unavailable", null, null)
            return
        }
        val languageTag = Locale.forLanguageTag(locale.orEmpty().replace('_', '-')).toLanguageTag()
        if (languageTag == "und") {
            result.error("unsupported_locale", null, null)
            return
        }

        try {
            val listener = SpeechRecognizer.createSpeechRecognizer(context)
            recognizer = listener
            activeAttempt = attempt
            listener.setRecognitionListener(object : RecognitionListener {
                override fun onPartialResults(results: Bundle?) = publish(attempt, results, false)

                override fun onResults(results: Bundle?) {
                    publish(attempt, results, true)
                    end(attempt)
                }

                override fun onError(error: Int) {
                    val code = when (error) {
                        SpeechRecognizer.ERROR_NO_MATCH, SpeechRecognizer.ERROR_SPEECH_TIMEOUT -> null
                        SpeechRecognizer.ERROR_INSUFFICIENT_PERMISSIONS -> "permission"
                        SpeechRecognizer.ERROR_LANGUAGE_UNAVAILABLE,
                        SpeechRecognizer.ERROR_LANGUAGE_NOT_SUPPORTED -> "unsupported_locale"
                        else -> "unavailable"
                    }
                    end(attempt, code)
                }

                override fun onReadyForSpeech(params: Bundle?) = capture(true)
                override fun onBeginningOfSpeech() = Unit
                override fun onRmsChanged(rmsdB: Float) = Unit
                override fun onBufferReceived(buffer: ByteArray?) = Unit
                override fun onEndOfSpeech() = capture(false)

                private fun capture(active: Boolean) {
                    if (activeAttempt == attempt) {
                        channel.invokeMethod("capture", mapOf("attempt" to attempt, "active" to active))
                    }
                }
                override fun onEvent(eventType: Int, params: Bundle?) = Unit
            })
            val intent = Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).apply {
                putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
                putExtra(RecognizerIntent.EXTRA_LANGUAGE, languageTag)
                putExtra(RecognizerIntent.EXTRA_PARTIAL_RESULTS, true)
                putExtra(RecognizerIntent.EXTRA_MAX_RESULTS, 1)
            }
            listener.startListening(intent)
            result.success(null)
        } catch (_: SecurityException) {
            release()
            result.error("permission", null, null)
        } catch (_: RuntimeException) {
            release()
            result.error("unavailable", null, null)
        }
    }

    private fun publish(attempt: Int, results: Bundle?, isFinal: Boolean) {
        if (activeAttempt != attempt) return
        val transcript = results?.getStringArrayList(SpeechRecognizer.RESULTS_RECOGNITION)
            ?.firstOrNull()?.trim().orEmpty()
        if (transcript.isNotEmpty()) {
            channel.invokeMethod("result", mapOf(
                "attempt" to attempt,
                "transcript" to transcript,
                "isFinal" to isFinal,
            ))
        }
    }

    private fun end(attempt: Int, error: String? = null) {
        if (activeAttempt != attempt) return
        release()
        channel.invokeMethod("end", mapOf("attempt" to attempt, "error" to error))
    }

    private fun release() {
        activeAttempt = null
        val previous = recognizer
        recognizer = null
        previous?.destroy()
    }

    fun dispose() {
        release()
        channel.setMethodCallHandler(null)
    }
}
