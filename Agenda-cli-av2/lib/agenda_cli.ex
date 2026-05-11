defmodule AgendaCli do

  alias AgendaCli.Contacts
  alias AgendaCli.Store
  alias AgendaCli.Printer
  alias AgendaCli.Parser

  def main(_args) do
    Store.carregar_contatos()
    |> iniciar_loop_interativo()
  end

  defp iniciar_loop_interativo(lista_contatos) do
    IO.write("agenda> ")
    IO.gets("")
    |> String.trim()
    |> processar_comando_digitado(lista_contatos)
  end

  defp processar_comando_digitado("exit", _lista_contatos) do
    IO.puts("Encerrando a agenda. Até logo!")
  end

  defp processar_comando_digitado("help", lista_contatos) do
    Printer.imprimir_ajuda()
    iniciar_loop_interativo(lista_contatos)
  end

  defp processar_comando_digitado("list", lista_contatos) do
    Printer.imprimir_lista_de_contatos(lista_contatos)
    iniciar_loop_interativo(lista_contatos)
  end



  defp processar_comando_digitado("add" <> resto_do_comando, lista_contatos) do
    executar_comando_add(resto_do_comando, lista_contatos)
  end

  defp processar_comando_digitado("del" <> resto_do_comando, lista_contatos) do
    executar_comando_del(resto_do_comando, lista_contatos)
  end

  defp processar_comando_digitado("show" <> resto_do_comando, lista_contatos) do
    executar_comando_show(resto_do_comando, lista_contatos)
  end

  defp processar_comando_digitado("edit" <> resto_do_comando, lista_contatos) do
    executar_comando_edit(resto_do_comando, lista_contatos)
  end

  defp processar_comando_digitado("search" <> resto_do_comando, lista_contatos) do
    executar_comando_search(resto_do_comando, lista_contatos)
  end

  defp processar_comando_digitado(comando_desconhecido, lista_contatos) do
    Printer.imprimir_comando_invalido(comando_desconhecido)
    iniciar_loop_interativo(lista_contatos)
  end

  defp executar_comando_add(resto_do_comando, lista_contatos) do
    {nome, empresa, telefone, email} = Parser.extrair_flags_do_add(resto_do_comando)
    lista_atualizada = Contacts.adicionar_contato(lista_contatos, nome, empresa, telefone, email)
    Store.salvar_contatos(lista_atualizada)
    Printer.imprimir_mensagem_contato_adicionado(nome)
    iniciar_loop_interativo(lista_atualizada)
  end

  defp executar_comando_del(resto_do_comando, lista_contatos) do
    id = Parser.extrair_id_do_comando(resto_do_comando)
    lista_atualizada = Contacts.remover_contato(lista_contatos, id)
    Store.salvar_contatos(lista_atualizada)
    Printer.imprimir_mensagem_contato_removido(id)
    iniciar_loop_interativo(lista_atualizada)
  end

  defp executar_comando_show(resto_do_comando, lista_contatos) do
    id = Parser.extrair_id_do_comando(resto_do_comando)
    contato = Contacts.buscar_contato_por_id(lista_contatos, id)
    Printer.imprimir_contato_completo(contato)
    iniciar_loop_interativo(lista_contatos)
  end

  defp executar_comando_edit(resto_do_comando, lista_contatos) do
    {id, texto_das_flags} = Parser.extrair_id_e_flags_do_edit(resto_do_comando)
    campos_para_atualizar = Parser.interpretar_flags_do_edit(texto_das_flags)
    lista_atualizada = Contacts.editar_contato(lista_contatos, id, campos_para_atualizar)
    Store.salvar_contatos(lista_atualizada)
    Printer.imprimir_mensagem_contato_editado(id)
    iniciar_loop_interativo(lista_atualizada)
  end

  defp executar_comando_search(resto_do_comando, lista_contatos) do
    resultado_do_parse = Parser.interpretar_flags_do_search(resto_do_comando)
    realizar_busca_pelo_tipo(resultado_do_parse, lista_contatos)
    iniciar_loop_interativo(lista_contatos)
  end

  defp realizar_busca_pelo_tipo({:name, valor_buscado}, lista_contatos) do
    lista_contatos
    |> Contacts.buscar_contatos_por_nome(valor_buscado)
    |> Printer.imprimir_resultado_busca()
  end

  defp realizar_busca_pelo_tipo({:phone, valor_buscado}, lista_contatos) do
    lista_contatos
    |> Contacts.buscar_contatos_por_telefone(valor_buscado)
    |> Printer.imprimir_resultado_busca()
  end

  defp realizar_busca_pelo_tipo({:email, valor_buscado}, lista_contatos) do
    lista_contatos
    |> Contacts.buscar_contatos_por_email(valor_buscado)
    |> Printer.imprimir_resultado_busca()
  end

  defp realizar_busca_pelo_tipo({:erro, mensagem}, _lista_contatos) do
    IO.puts(mensagem)
  end



end
