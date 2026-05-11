defmodule AgendaCli.Store do

  @caminho_arquivo "contacts.json"

  def carregar_contatos() do
    verificar_se_arquivo_existe()
    |> ler_arquivo_ou_retornar_vazio()
    |> decodificar_json()
  end

  def salvar_contatos(lista_contatos) do
    lista_contatos
    |> codificar_para_json()
    |> escrever_no_arquivo()
  end

  defp verificar_se_arquivo_existe() do
    File.exists?(@caminho_arquivo)
  end

  defp ler_arquivo_ou_retornar_vazio(true) do
    File.read!(@caminho_arquivo)
  end

  defp ler_arquivo_ou_retornar_vazio(false) do
    "[]"
  end

  defp decodificar_json(conteudo_string) do
    conteudo_string
    |> Jason.decode!()
    |> converter_chaves_para_atomos()
  end

  defp converter_chaves_para_atomos(lista_mapas) do
    lista_mapas
    |> Enum.map(fn mapa ->
      mapa
      |> Enum.map(fn {chave, valor} -> {String.to_atom(chave), valor} end)
      |> Map.new()
    end)
  end

  defp codificar_para_json(lista_contatos) do
    Jason.encode!(lista_contatos, pretty: true)
  end

  defp escrever_no_arquivo(conteudo_json) do
    File.write!(@caminho_arquivo, conteudo_json)
  end

end
