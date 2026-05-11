defmodule AgendaCli.Contacts do

  def adicionar_contato(lista_contatos, nome, empresa, telefone, email) do
    novo_contato = montar_novo_contato(nome, empresa, telefone, email)
    lista_contatos ++ [novo_contato]
  end

  def remover_contato(lista_contatos, id) do
    lista_contatos
    |> Enum.reject(fn contato -> contato.id == id end)
  end

  def editar_contato(lista_contatos, id, campos_para_atualizar) do
    lista_contatos
    |> Enum.map(fn contato ->
      atualizar_se_id_corresponde(contato, id, campos_para_atualizar)
    end)
  end

  def buscar_contato_por_id(lista_contatos, id) do
    lista_contatos
    |> Enum.find(fn contato -> contato.id == id end)
  end

  def buscar_contatos_por_nome(lista_contatos, nome_buscado) do
    lista_contatos
    |> Enum.filter(fn contato ->
      verificar_substring_case_insensitive(contato.name, nome_buscado)
    end)
  end

  def buscar_contatos_por_telefone(lista_contatos, telefone_buscado) do
    lista_contatos
    |> Enum.filter(fn contato ->
      verificar_substring_case_insensitive(contato.phone, telefone_buscado)
    end)
  end

  def buscar_contatos_por_email(lista_contatos, email_buscado) do
    lista_contatos
    |> Enum.filter(fn contato ->
      verificar_substring_case_insensitive(contato.email, email_buscado)
    end)
  end

  defp montar_novo_contato(nome, empresa, telefone, email) do
    %{
      id: gerar_id_por_timestamp(),
      name: nome,
      company: empresa,
      phone: telefone,
      email: email,
    }
  end

  defp gerar_id_por_timestamp() do
    DateTime.utc_now()
    |> DateTime.to_unix(:millisecond)
  end

  defp atualizar_se_id_corresponde(contato, id, campos_para_atualizar) do
    case contato.id == id do
      true  -> Map.merge(contato, campos_para_atualizar)
      false -> contato
    end
  end

  defp verificar_substring_case_insensitive(valor_do_contato, valor_buscado) do
    valor_do_contato
    |> String.downcase()
    |> String.contains?(String.downcase(valor_buscado))
  end

end
