package com.example.webview_app

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.webkit.ValueCallback
import android.webkit.WebChromeClient
import android.webkit.WebView
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.ArrayList

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.webview_app/file_picker"
    private val REQUEST_CODE_FILE_PICKER = 1001
    private var pendingFilePickerResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "pickFiles" -> {
                    val acceptTypes = call.argument<List<String>>("acceptTypes") ?: emptyList()
                    val allowMultiple = call.argument<Boolean>("allowMultiple") ?: false
                    
                    pendingFilePickerResult = result
                    openFilePicker(acceptTypes, allowMultiple)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        
        if (requestCode == REQUEST_CODE_FILE_PICKER) {
            val result = pendingFilePickerResult
            pendingFilePickerResult = null
            
            if (result == null) return
            
            val filePaths = when {
                resultCode != Activity.RESULT_OK -> emptyList<String>()
                data == null -> emptyList<String>()
                data.data != null -> {
                    listOf(data.data!!.toString())
                }
                data.clipData != null -> {
                    val paths = mutableListOf<String>()
                    for (i in 0 until data.clipData!!.itemCount) {
                        paths.add(data.clipData!!.getItemAt(i).uri.toString())
                    }
                    paths
                }
                else -> emptyList<String>()
            }
            
            result.success(filePaths)
        }
    }

    private fun openFilePicker(acceptTypes: List<String>, allowMultiple: Boolean) {
        val intent = Intent(Intent.ACTION_GET_CONTENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
            
            // MIME type'ları ayarla
            if (acceptTypes.isNotEmpty()) {
                val mimeTypes = acceptTypes.map { type ->
                    when {
                        type.contains("pdf") -> "application/pdf"
                        type.contains("doc") -> "application/msword"
                        type.contains("docx") -> "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
                        type.contains("xls") -> "application/vnd.ms-excel"
                        type.contains("xlsx") -> "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
                        type.contains("png") -> "image/png"
                        type.contains("jpg") || type.contains("jpeg") -> "image/jpeg"
                        else -> "*/*"
                    }
                }.distinct()
                
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
                    putExtra(Intent.EXTRA_MIME_TYPES, mimeTypes.toTypedArray())
                }
            }
            
            if (allowMultiple && Build.VERSION.SDK_INT >= Build.VERSION_CODES.JELLY_BEAN_MR2) {
                putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
            }
        }
        
        try {
            startActivityForResult(
                Intent.createChooser(intent, "Dosya Seç"),
                REQUEST_CODE_FILE_PICKER
            )
        } catch (e: Exception) {
            pendingFilePickerResult?.error("FILE_PICKER_ERROR", "Dosya seçici açılamadı: ${e.message}", null)
            pendingFilePickerResult = null
        }
    }
}
