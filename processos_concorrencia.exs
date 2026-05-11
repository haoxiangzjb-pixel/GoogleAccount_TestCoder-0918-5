# Modulo para demonstrar concorrencia com processos em Elixir
defmodule ConcurrencyDemo do
  @doc """
  Cria multiplos processos que executam tarefas concorrentemente
  e salva os resultados em um arquivo com nome aleatorio.
  """
  def run do
    # Obtem o PID do processo principal (pai)
    pai_pid = self()
    
    # Cria uma lista de tarefas para processar
    tarefas = Enum.to_list(1..10)
    
    # Cria processos concorrentes para cada tarefa, passando o PID do pai
    pids = for numero <- tarefas do
      spawn(fn -> processar_tarefa(numero, pai_pid) end)
    end
    
    # Aguarda todos os processos terminarem
    resultados = for pid <- pids do
      receive do
        {:resultado, ^pid, dado} -> dado
      after
        5000 -> :timeout
      end
    end
    
    # Filtra resultados validos
    resultados_validos = Enum.filter(resultados, fn r -> r != :timeout end)
    
    # Gera nome aleatorio para o arquivo
    nome_aleatorio = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    nome_arquivo = "resultado_" <> nome_aleatorio <> ".txt"
    
    # Prepara conteudo para salvar
    data_atual = DateTime.utc_now() |> DateTime.to_string()
    detalhes = Enum.map_join(resultados_validos, "\n", fn r -> "  - " <> r end)
    
    conteudo = "# Resultados da Concorrencia em Elixir\n" <>
               "Data: " <> data_atual <> "\n\n" <>
               "Processos criados: " <> Integer.to_string(length(pids)) <> "\n" <>
               "Resultados obtidos: " <> Integer.to_string(length(resultados_validos)) <> "\n\n" <>
               "Detalhes dos resultados:\n" <>
               detalhes <> "\n\n" <>
               "Processamento concluido com sucesso!\n"
    
    # Salva em arquivo
    File.write!(nome_arquivo, conteudo)
    
    IO.puts("✓ " <> Integer.to_string(length(pids)) <> " processos foram criados e executados concorrentemente")
    IO.puts("✓ Resultados salvos no arquivo: " <> nome_arquivo)
    
    nome_arquivo
  end
  
  defp processar_tarefa(numero, pai_pid) do
    pid_filho = self()
    
    # Simula algum trabalho assincrono
    tempo_processamento = :rand.uniform(100)
    Process.sleep(tempo_processamento)
    
    resultado = "Tarefa " <> Integer.to_string(numero) <> " processada em " <> Integer.to_string(tempo_processamento) <> "ms (PID filho: " <> inspect(pid_filho) <> ")"
    
    # Envia resultado de volta para o processo PAI
    send(pai_pid, {:resultado, pid_filho, resultado})
  end
end

# Executa a demonstracao
ConcurrencyDemo.run()
