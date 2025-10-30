use std::fs::File;
use std::io::Write;
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

fn main() {
    // Crear un vector y añadir elementos
    let mut vec = Vec::new();
    vec.push("Hola");
    vec.push("Mundo");
    vec.push("Rust");
    vec.push("Vector");

    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (i, elemento) in vec.iter().enumerate() {
        println!("{}: {}", i, elemento);
    }

    // Generar un nombre de archivo aleatorio
    let random_filename: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    let full_filename = format!("{}.txt", random_filename);

    // Guardar los elementos del vector en el archivo
    let mut file = File::create(&full_filename).expect("No se pudo crear el archivo");
    for elemento in &vec {
        writeln!(file, "{}", elemento).expect("No se pudo escribir en el archivo");
    }

    println!("Vector guardado en el archivo: {}", full_filename);
}