defmodule AgendaCli.Parser do

  def interpretar_flags_do_add(texto_do_comando) do
    texto_do_comando
    |> extrair_valor_da_flag("--name")
  end

  def interpretar_flags_do_edit(texto_das_flags) do
    texto_das_flags
    |> dividir_string_em_tokens()
    |> montar_mapa_de_campos_para_editar()
  end

  def interpretar_flags_do_search(texto_da_busca) do
    resultado = analisar_flag_de_busca(texto_da_busca)
    salvar_resultado_no_parse_json(resultado)
    resultado
  end

  def extrair_id_do_comando(texto_do_comando) do
    texto_do_comando
    |> String.trim()
    |> String.split(" ", parts: 2)
    |> extrair_primeiro_elemento_como_inteiro()
  end

  def extrair_id_e_flags_do_edit(texto_do_comando) do
    texto_do_comando
    |> String.trim()
    |> String.split(" ", parts: 2)
    |> separar_id_das_flags()
  end

  def extrair_flags_do_add(texto_do_comando) do
    nome    = extrair_valor_da_flag(texto_do_comando, "--name")
    empresa = extrair_valor_da_flag(texto_do_comando, "--company")
    telefone = extrair_valor_da_flag(texto_do_comando, "--phone")
    email   = extrair_valor_da_flag(texto_do_comando, "--email")
    {nome, empresa, telefone, email}
  end

  defp analisar_flag_de_busca(texto_da_busca) do
    cond do
      String.contains?(texto_da_busca, "--name")  ->
        valor = extrair_valor_da_flag(texto_da_busca, "--name")
        {:name, valor}

      String.contains?(texto_da_busca, "--phone") ->
        valor = extrair_valor_da_flag(texto_da_busca, "--phone")
        {:phone, valor}

      String.contains?(texto_da_busca, "--email") ->
        valor = extrair_valor_da_flag(texto_da_busca, "--email")
        {:email, valor}

      true ->
        {:erro, "Flag não reconhecida. Use --name, --phone ou --email"}
    end
  end

  defp extrair_valor_da_flag(texto, flag) do
    regex = ~r/#{Regex.escape(flag)}\s+"([^"]+)"|#{Regex.escape(flag)}\s+(\S+)/
    case Regex.run(regex, texto) do
      [_, valor, ""]    -> valor
      [_, "", valor]    -> valor
      [_, valor]        -> valor
      _                 -> extrair_valor_sem_aspas(texto, flag)
    end
  end

  defp extrair_valor_sem_aspas(texto, flag) do
    todas_flags = ["--name", "--company", "--phone", "--email"]
    outras_flags = Enum.reject(todas_flags, fn f -> f == flag end)

    case String.split(texto, flag) do
      [_, parte_depois] ->
        parte_depois
        |> String.trim()
        |> cortar_na_proxima_flag(outras_flags)
      _ ->
        nil
    end
  end

  defp cortar_na_proxima_flag(texto, lista_de_flags) do
    lista_de_flags
    |> Enum.reduce(texto, fn flag, acumulador ->
      acumulador
      |> String.split(flag)
      |> List.first()
      |> String.trim()
    end)
  end

  defp dividir_string_em_tokens(texto) do
    texto
    |> String.trim()
    |> String.split(~r/\s+--/, trim: true)
  end

  defp montar_mapa_de_campos_para_editar(lista_tokens) do
    lista_tokens
    |> Enum.reduce(%{}, fn token, mapa_acumulado ->
      token
      |> String.trim_leading("--")
      |> String.split(" ", parts: 2)
      |> adicionar_campo_ao_mapa(mapa_acumulado)
    end)
  end

  defp adicionar_campo_ao_mapa([chave, valor], mapa) do
    Map.put(mapa, String.to_atom(chave), String.trim(valor))
  end

  defp adicionar_campo_ao_mapa(_, mapa) do
    mapa
  end

  defp extrair_primeiro_elemento_como_inteiro([id_string | _]) do
    id_string
    |> String.trim()
    |> String.to_integer()
  end

  defp separar_id_das_flags([id_string, flags_string]) do
    id = id_string |> String.trim() |> String.to_integer()
    {id, flags_string}
  end

  defp separar_id_das_flags([id_string]) do
    id = id_string |> String.trim() |> String.to_integer()
    {id, ""}
  end

  defp salvar_resultado_no_parse_json(resultado) do
    caminho_parse_json = "lib/parse.json"
    lista_atual = carregar_lista_atual_do_parse_json(caminho_parse_json)
    resultado_como_string = "#{inspect(resultado)}"
    lista_atualizada = lista_atual ++ [resultado_como_string]
    File.write!(caminho_parse_json, Jason.encode!(lista_atualizada, pretty: true))
  end

  defp carregar_lista_atual_do_parse_json(caminho) do
    case File.exists?(caminho) do
      true  -> caminho |> File.read!() |> Jason.decode!()
      false -> []
    end
  end

end
