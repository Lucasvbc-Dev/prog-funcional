defmodule AgendaCli.Printer do

  def imprimir_contato_completo(nil) do
    IO.puts("Contato não encontrado.")
  end

  def imprimir_contato_completo(contato) do
    IO.puts("---------------------------")
    IO.puts("ID:      #{contato.id}")
    IO.puts("Nome:    #{contato.name}")
    IO.puts("Empresa: #{contato.company}")
    IO.puts("Telefone:#{contato.phone}")
    IO.puts("Email:   #{contato.email}")
    IO.puts("---------------------------")
  end

  def imprimir_lista_de_contatos([]) do
    IO.puts("Nenhum contato cadastrado.")
  end

  def imprimir_lista_de_contatos(lista_contatos) do
    IO.puts("\n=== LISTA DE CONTATOS ===")
    lista_contatos
    |> Enum.each(fn contato -> imprimir_linha_resumida(contato) end)
    IO.puts("=========================\n")
  end

  def imprimir_mensagem_contato_adicionado(nome) do
    IO.puts("Contato '#{nome}' adicionado com sucesso!")
  end

  def imprimir_mensagem_contato_removido(id) do
    IO.puts("Contato com ID #{id} removido com sucesso!")
  end

  def imprimir_mensagem_contato_editado(id) do
    IO.puts("Contato com ID #{id} atualizado com sucesso!")
  end

  def imprimir_mensagem_contato_nao_encontrado(id) do
    IO.puts("Nenhum contato encontrado com ID #{id}.")
  end

  def imprimir_resultado_busca([]) do
    IO.puts("Nenhum contato encontrado para essa busca.")
  end

  def imprimir_resultado_busca(lista_encontrados) do
    IO.puts("\n=== RESULTADOS DA BUSCA ===")
    lista_encontrados
    |> Enum.each(fn contato -> imprimir_linha_resumida(contato) end)
    IO.puts("===========================\n")
  end

  def imprimir_comando_invalido(comando) do
    IO.puts("Comando '#{comando}' não reconhecido. Digite 'help' para ver os comandos.")
  end



  defp imprimir_linha_resumida(contato) do
    IO.puts("  [#{contato.id}] #{contato.name} | #{contato.company} | #{contato.phone} | #{contato.email}")
  end

end
