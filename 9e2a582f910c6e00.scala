trait ProcessadorDados {
  // Métodos abstratos (devem ser implementados pelas classes que usarem o trait)
  def processar(dados: List[Int]): List[Int]
  def validar(dados: List[Int]): Boolean

  // Métodos concretos (já possuem implementação)
  def logProcessamento(mensagem: String): Unit = {
    println(s"[LOG] $mensagem")
  }

  def executarPipeline(dados: List[Int]): List[Int] = {
    if (validar(dados)) {
      logProcessamento("Dados válidos. Iniciando processamento...")
      processar(dados)
    } else {
      logProcessamento("Dados inválidos. Processamento cancelado.")
      Nil
    }
  }

  def obterMetricas(dados: List[Int]): Map[String, Double] = {
    Map(
      "total" -> dados.size.toDouble,
      "soma" -> dados.sum.toDouble,
      "media" -> (if (dados.nonEmpty) dados.sum.toDouble / dados.size else 0.0)
    )
  }
}
