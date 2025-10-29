package com.example.toastapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class RandomToastActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main) // You can create a simple layout or just use a blank one
        
        // Display a toast message
        Toast.makeText(this, "Hello from Random Toast Activity!", Toast.LENGTH_SHORT).show()
    }
}