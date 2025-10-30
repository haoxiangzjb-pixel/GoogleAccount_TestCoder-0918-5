// Definindo um enum para demonstrar o uso de match
#[derive(Debug)]
enum Status {
    Pendente,
    Processando,
    Concluido,
    Erro(String),
}

// Função que demonstra o uso de match com diferentes valores do enum
fn tratar_status(status: Status) -> String {
    match status {
        Status::Pendente => "O item está pendente.".to_string(),
        Status::Processando => "O item está sendo processado.".to_string(),
        Status::Concluido => "O item foi concluído com sucesso.".to_string(),
        Status::Erro(mensagem) => format!("Ocorreu um erro: {}", mensagem),
    }
}

// Função que retorna uma descrição mais detalhada do status
fn descricao_detalhada(status: &Status) -> String {
    match status {
        Status::Pendente => {
            println!("Aguardando início do processamento...");
            "Status pendente - aguardando processamento".to_string()
        },
        Status::Processando => {
            println!("Em andamento, por favor aguarde...");
            "Status em andamento".to_string()
        },
        Status::Concluido => {
            println!("Processamento finalizado com sucesso!");
            "Status concluído".to_string()
        },
        Status::Erro(mensagem) => {
            eprintln!("Erro detectado: {}", mensagem);
            format!("Status de erro: {}", mensagem)
        },
    }
}

fn main() {
    // Exemplos de uso do enum e do match
    let status1 = Status::Pendente;
    let status2 = Status::Processando;
    let status3 = Status::Concluido;
    let status4 = Status::Erro("Conexão com banco de dados falhou".to_string());

    println!("Tratamento básico:");
    println!("{}", tratar_status(status1));
    println!("{}", tratar_status(status2));
    println!("{}", tratar_status(status3));
    println!("{}", tratar_status(status4));

    println!("\nDescrição detalhada:");
    let status5 = Status::Pendente;
    println!("{}", descricao_detalhada(&status5));

    let status6 = Status::Erro("Permissão negada".to_string());
    println!("{}", descricao_detalhada(&status6));
}