# Função que gera um histograma e salva em arquivo com nome aleatório
gerar_histograma <- function(dados = NULL, n = 100, titulo = "Histograma", 
                             prefixo = "histograma_", diretorio = ".") {
  
  # Se não forem fornecidos dados, gera dados aleatórios
  if (is.null(dados)) {
    dados <- rnorm(n)
  }
  
  # Gera um nome de arquivo aleatório
  nome_aleatorio <- paste0(prefixo, paste(sample(c(letters, LETTERS, 0:9), 8, replace = TRUE), collapse = ""), ".png")
  
  # Define o caminho completo do arquivo
  caminho_arquivo <- file.path(diretorio, nome_aleatorio)
  
  # Cria o diretório se não existir
  if (!dir.exists(diretorio)) {
    dir.create(diretorio, recursive = TRUE)
  }
  
  # Salva o histograma em arquivo PNG
  png(caminho_arquivo, width = 800, height = 600, res = 100)
  hist(dados, 
       main = titulo, 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "steelblue", 
       border = "white")
  dev.off()
  
  # Retorna o caminho do arquivo salvo
  return(caminho_arquivo)
}

# Exemplo de uso:
# caminho_salvo <- gerar_histograma()
# print(paste("Histograma salvo em:", caminho_salvo))

# Exemplo com dados personalizados:
# dados_personalizados <- c(1, 2, 2, 3, 3, 3, 4, 4, 5)
# caminho_salvo <- gerar_histograma(dados = dados_personalizados, titulo = "Meu Histograma")
