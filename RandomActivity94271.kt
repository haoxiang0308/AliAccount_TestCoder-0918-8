package com.example.toastapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(android.R.layout.simple_list_item_1) // Using a simple layout
        
        // Display a toast message when the activity is created
        Toast.makeText(this, "Hello from Toast Activity!", Toast.LENGTH_LONG).show()
    }
}