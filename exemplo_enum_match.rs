// Exemplo de uso de enum e match em Rust
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Definindo uma enumeração
#[derive(Debug)]
enum Status {
    Ativo,
    Inativo,
    Pendente,
    Bloqueado,
}

// Função que usa match para lidar com diferentes valores da enum
fn descrever_status(status: Status) -> String {
    match status {
        Status::Ativo => "O usuário está ativo e pode acessar o sistema.".to_string(),
        Status::Inativo => "O usuário está inativo e precisa reativar sua conta.".to_string(),
        Status::Pendente => "O usuário está pendente e aguarda aprovação.".to_string(),
        Status::Bloqueado => "O usuário está bloqueado e não pode acessar o sistema.".to_string(),
    }
}

fn main() {
    // Criando instâncias da enum
    let status1 = Status::Ativo;
    let status2 = Status::Bloqueado;
    let status3 = Status::Pendente;
    let status4 = Status::Inativo;

    // Usando match para obter descrições
    let descricao1 = descrever_status(status1);
    let descricao2 = descrever_status(status2);
    let descricao3 = descrever_status(status3);
    let descricao4 = descrever_status(status4);

    // Concatenando todas as descrições
    let conteudo = format!(
        "Exemplo de uso de enum e match em Rust:\n\n\
         Status 1: {}\n\
         Status 2: {}\n\
         Status 3: {}\n\
         Status 4: {}\n",
        descricao1, descricao2, descricao3, descricao4
    );

    // Gerando um nome de arquivo aleatório usando o timestamp
    let tempo_atual = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Falha ao obter tempo")
        .as_secs();
    let nome_arquivo = format!("status_output_{}.txt", tempo_atual);
    
    let mut arquivo = File::create(&nome_arquivo).expect("Falha ao criar arquivo");
    arquivo.write_all(conteudo.as_bytes()).expect("Falha ao escrever no arquivo");
    
    println!("Conteúdo salvo no arquivo: {}", nome_arquivo);
    println!("{}", conteudo);
}