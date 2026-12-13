package com.keynova.keyboard

import android.inputmethodservice.InputMethodService
import android.view.View
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputConnection
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import android.graphics.Color
import android.graphics.Typeface
import android.view.Gravity
import android.view.ViewGroup
import android.widget.Toast

class KeyNovaInputMethodService : InputMethodService() {
    private var banglaMode = true
    private var keyboardRoot: LinearLayout? = null

    private val banglaRows = listOf(
        listOf("ক","খ","গ","ঘ","ঙ","চ","ছ","জ","ঝ","ঞ"),
        listOf("ট","ঠ","ড","ঢ","ণ","ত","থ","দ","ধ","ন"),
        listOf("প","ফ","ব","ভ","ম","য","র","ল","শ","ষ"),
        listOf("স","হ","ড়","ঢ়","য়","ং","ঃ","ঁ","ি","া")
    )
    private val englishRows = listOf(
        listOf("q","w","e","r","t","y","u","i","o","p"),
        listOf("a","s","d","f","g","h","j","k","l"),
        listOf("z","x","c","v","b","n","m")
    )

    override fun onCreateInputView(): View {
        return buildKeyboard()
    }

    override fun onStartInputView(info: EditorInfo?, restarting: Boolean) {
        super.onStartInputView(info, restarting)
        refreshKeyboard()
    }

    private fun buildKeyboard(): View {
        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(5), dp(8), dp(5), dp(8))
            setBackgroundColor(Color.rgb(24, 27, 39))
        }
        keyboardRoot = root
        refreshKeyboard()
        return root
    }

    private fun refreshKeyboard() {
        val root = keyboardRoot ?: return
        root.removeAllViews()

        val header = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        val brand = TextView(this).apply {
            text = "KEYNOVA"
            textSize = 15f
            setTextColor(Color.WHITE)
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
        }
        header.addView(brand, LinearLayout.LayoutParams(0, dp(42), 1f))
        header.addView(actionButton(if (banglaMode) "বাংলা" else "English") {
            banglaMode = !banglaMode
            refreshKeyboard()
        }, LinearLayout.LayoutParams(0, dp(42), 1f))
        header.addView(actionButton("⌫") { currentInputConnection?.deleteSurroundingText(1, 0) },
            LinearLayout.LayoutParams(0, dp(42), 0.7f))
        root.addView(header)

        val rows = if (banglaMode) banglaRows else englishRows
        rows.forEach { row ->
            val line = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER
            }
            row.forEach { key ->
                val button = keyButton(key) { commit(key) }
                line.addView(button, LinearLayout.LayoutParams(0, dp(48), 1f).apply {
                    setMargins(dp(2), dp(3), dp(2), dp(3))
                })
            }
            root.addView(line, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(54)))
        }

        val controls = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
        }
        controls.addView(actionButton("?123") { Toast.makeText(this@KeyNovaInputMethodService, "Symbols layout coming next", Toast.LENGTH_SHORT).show() },
            LinearLayout.LayoutParams(0, dp(48), 1f).apply { setMargins(dp(2), 0, dp(2), 0) })
        controls.addView(actionButton("🌐") { banglaMode = !banglaMode; refreshKeyboard() },
            LinearLayout.LayoutParams(0, dp(48), 0.8f).apply { setMargins(dp(2), 0, dp(2), 0) })
        controls.addView(actionButton("English / বাংলা") { banglaMode = !banglaMode; refreshKeyboard() },
            LinearLayout.LayoutParams(0, dp(48), 1.6f).apply { setMargins(dp(2), 0, dp(2), 0) })
        controls.addView(actionButton("স্পেস") { currentInputConnection?.commitText(" ", 1) },
            LinearLayout.LayoutParams(0, dp(48), 1.2f).apply { setMargins(dp(2), 0, dp(2), 0) })
        controls.addView(actionButton("↵") { sendEnter() },
            LinearLayout.LayoutParams(0, dp(48), 0.8f).apply { setMargins(dp(2), 0, dp(2), 0) })
        root.addView(controls)
    }

    private fun keyButton(label: String, action: () -> Unit) = actionButton(label, action).apply {
        textSize = if (label.length > 1) 15f else 20f
    }

    private fun actionButton(label: String, action: () -> Unit): Button {
        return Button(this).apply {
            text = label
            isAllCaps = false
            textSize = 14f
            setTextColor(Color.WHITE)
            setBackgroundColor(Color.rgb(54, 59, 79))
            setOnClickListener { action() }
            minWidth = 0
            minimumWidth = 0
            minHeight = 0
            minimumHeight = 0
            setPadding(dp(1), 0, dp(1), 0)
        }
    }

    private fun commit(value: String) {
        currentInputConnection?.commitText(value, 1)
    }

    private fun sendEnter() {
        val connection: InputConnection = currentInputConnection ?: return
        val action = currentInputEditorInfo?.imeOptions?.and(EditorInfo.IME_MASK_ACTION)
        if (action != null && action != EditorInfo.IME_ACTION_NONE && action != EditorInfo.IME_ACTION_UNSPECIFIED) {
            connection.performEditorAction(action)
        } else {
            connection.commitText("\n", 1)
        }
    }

    private fun dp(value: Int): Int = (value * resources.displayMetrics.density).toInt()
}
