package com.example.toastapp

import android.app.Activity
import android.os.Bundle
import android.widget.Toast

class ToastDisplayActivity_67890 : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message
        Toast.makeText(this, "This is a toast message from the app!", Toast.LENGTH_SHORT).show()
        
        // Finish the activity since we're just showing a toast
        finish()
    }
}