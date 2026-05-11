# Função para gerar histograma e salvar em arquivo com nome aleatório

gerar_histograma <- function(dados = NULL, n = 100, titulo = "Histograma", 
                              prefixo = "histograma_", diretorio = ".", 
                              formato = "png", largura = 800, altura = 600) {
  # Se nenhum dado for fornecido, gera dados aleatórios (distribuição normal)
  if (is.null(dados)) {
    dados <- rnorm(n)
  }
  
  # Gera um nome de arquivo aleatório
  chars <- c(letters, LETTERS, 0:9)
  nome_aleatorio <- paste(sample(chars, 8), collapse = "")
  nome_arquivo <- paste0(prefixo, nome_aleatorio, ".", formato)
  caminho_completo <- file.path(diretorio, nome_arquivo)
  
  # Cria o diretório se não existir
  if (!dir.exists(diretorio)) {
    dir.create(diretorio, recursive = TRUE, showWarnings = FALSE)
  }
  
  # Define a função de salvamento baseada no formato
  if (formato == "png") {
    png(caminho_completo, width = largura, height = altura)
  } else if (formato == "jpg" || formato == "jpeg") {
    jpeg(caminho_completo, width = largura, height = altura)
  } else if (formato == "pdf") {
    pdf(caminho_completo, width = largura/72, height = altura/72)
  } else if (formato == "svg") {
    svg(caminho_completo, width = largura/72, height = altura/72)
  } else {
    stop("Formato não suportado. Use 'png', 'jpg', 'pdf' ou 'svg'.")
  }
  
  # Cria o histograma
  hist(dados, 
       main = titulo, 
       xlab = "Valores", 
       ylab = "Frequência",
       col = "lightblue", 
       border = "white")
  
  # Fecha o dispositivo gráfico
  dev.off()
  
  # Retorna o caminho do arquivo salvo
  return(caminho_completo)
}

# Exemplo de uso:
# caminho_salvo <- gerar_histograma()
# print(paste("Histograma salvo em:", caminho_salvo))
# 
# # Com dados personalizados
# dados_exemplo <- rnorm(500, mean = 50, sd = 10)
# caminho_salvo <- gerar_histograma(dados = dados_exemplo, 
#                                   titulo = "Distribuição Normal",
#                                   prefixo = "meu_hist_")
# print(paste("Histograma salvo em:", caminho_salvo))
