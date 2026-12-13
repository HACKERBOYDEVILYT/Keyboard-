package com.keynova.keyboard

import android.content.Intent
import android.os.Bundle
import android.provider.Settings
import android.view.inputmethod.InputMethodManager
import android.content.Context
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

private val Ink = Color(0xFF10131C)
private val Accent = Color(0xFF7C5CFF)

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            MaterialTheme(
                colorScheme = darkColorScheme(
                    primary = Accent,
                    background = Ink,
                    surface = Color(0xFF1B2030)
                )
            ) {
                var enabled by remember { mutableStateOf(isKeyboardEnabled()) }
                Surface(modifier = Modifier.fillMaxSize(), color = Ink) {
                    Column(
                        modifier = Modifier.fillMaxSize().padding(24.dp),
                        verticalArrangement = Arrangement.spacedBy(18.dp),
                        horizontalAlignment = Alignment.Start
                    ) {
                        Spacer(Modifier.height(24.dp))
                        Text("KEYNOVA", fontSize = 32.sp, color = Color.White)
                        Text("বাংলা টাইপিং, নতুন অভিজ্ঞতা।", color = Color(0xFFB9B5CA), fontSize = 17.sp)
                        Card(shape = RoundedCornerShape(22.dp), colors = CardDefaults.cardColors(containerColor = Color(0xFF1B2030))) {
                            Column(Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                                Text("কীবোর্ড সেটআপ", color = Color.White, fontSize = 20.sp)
                                Text(if (enabled) "KEYNOVA ইনপুট পদ্ধতি চালু আছে।" else "প্রথমে Android Settings থেকে KEYNOVA চালু করুন।", color = Color(0xFFB9B5CA))
                                Button(onClick = {
                                    startActivity(Intent(Settings.ACTION_INPUT_METHOD_SETTINGS))
                                }, modifier = Modifier.fillMaxWidth()) {
                                    Text("Enable keyboard")
                                }
                                OutlinedButton(onClick = {
                                    val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
                                    imm.showInputMethodPicker()
                                }, modifier = Modifier.fillMaxWidth()) {
                                    Text("Choose KEYNOVA")
                                }
                            }
                        }
                        Text("প্রাইভেসি", color = Color.White, fontSize = 18.sp)
                        Text("এই প্রাথমিক সংস্করণে টাইপ করা লেখা কোথাও পাঠানো হয় না। কোনো keystroke সংগ্রহ করা হয় না।", color = Color(0xFFB9B5CA))
                        Text("Version 0.1.0 • Android foundation", color = Color(0xFF777D91), fontSize = 12.sp)
                    }
                }
            }
        }
    }

    override fun onResume() {
        super.onResume()
        // The screen refreshes naturally when reopened after Android Settings.
    }

    private fun isKeyboardEnabled(): Boolean {
        val enabled = Settings.Secure.getString(contentResolver, Settings.Secure.ENABLED_INPUT_METHODS) ?: return false
        return enabled.contains(packageName)
    }
}
