// Trait Scala com métodos abstratos e concretos
trait ProcessadorDados {
  // Método abstrato - deve ser implementado pelas classes que usarem o trait
  def processar(dados: String): String
  
  // Método abstrato com parâmetro adicional
  def validar(input: String): Boolean
  
  // Método concreto - implementação padrão disponível
  def logProcessamento(mensagem: String): Unit = {
    println(s"[LOG] $mensagem")
  }
  
  // Método concreto que usa métodos abstratos
  def executarPipeline(dados: String): Option[String] = {
    if (validar(dados)) {
      val resultado = processar(dados)
      logProcessamento(s"Processamento concluído: $resultado")
      Some(resultado)
    } else {
      logProcessamento("Validação falhou")
      None
    }
  }
  
  // Método concreto com implementação padrão
  def obterMetricas(): Map[String, Int] = {
    Map("processados" -> 0, "falhas" -> 0)
  }
}
