// Exemplo adicional de uso de match com enums em Rust
#[derive(Debug)]
enum Operacao {
    Soma(i32, i32),
    Subtracao(i32, i32),
    Multiplicacao(i32, i32),
    Divisao(i32, i32),
}

fn executar_operacao(op: Operacao) -> Result<i32, String> {
    match op {
        Operacao::Soma(a, b) => Ok(a + b),
        Operacao::Subtracao(a, b) => Ok(a - b),
        Operacao::Multiplicacao(a, b) => Ok(a * b),
        Operacao::Divisao(_, 0) => Err("Divisão por zero!".to_string()),
        Operacao::Divisao(a, b) => Ok(a / b),
    }
}

#[derive(Debug)]
enum Forma {
    Circulo { raio: f64 },
    Retangulo { largura: f64, altura: f64 },
    Triangulo { base: f64, altura: f64 },
}

fn calcular_area(forma: Forma) -> f64 {
    match forma {
        Forma::Circulo { raio } => 3.14159 * raio * raio,
        Forma::Retangulo { largura, altura } => largura * altura,
        Forma::Triangulo { base, altura } => (base * altura) / 2.0,
    }
}

fn main() {
    let operacao1 = Operacao::Soma(10, 5);
    let operacao2 = Operacao::Divisao(20, 4);
    let operacao3 = Operacao::Divisao(15, 0); // Isso causará um erro

    println!("Resultado das operações:");
    match executar_operacao(operacao1) {
        Ok(resultado) => println!("Soma: {}", resultado),
        Err(erro) => println!("Erro: {}", erro),
    }

    match executar_operacao(operacao2) {
        Ok(resultado) => println!("Divisão: {}", resultado),
        Err(erro) => println!("Erro: {}", erro),
    }

    match executar_operacao(operacao3) {
        Ok(resultado) => println!("Divisão: {}", resultado),
        Err(erro) => println!("Erro: {}", erro),
    }

    println!("\nCálculo de áreas:");
    let circulo = Forma::Circulo { raio: 5.0 };
    let retangulo = Forma::Retangulo { largura: 10.0, altura: 5.0 };
    let triangulo = Forma::Triangulo { base: 8.0, altura: 6.0 };

    println!("Área do círculo: {:.2}", calcular_area(circulo));
    println!("Área do retângulo: {:.2}", calcular_area(retangulo));
    println!("Área do triângulo: {:.2}", calcular_area(triangulo));
}