# AgendaCli — Agenda de Contatos Pessoais

Aplicação de linha de comando (CLI) para gerenciamento de contatos, desenvolvida em Elixir com paradigma funcional.

## Requisitos

- Elixir >= 1.14
- Mix (incluso com Elixir)

## Instalação

```bash
git clone <url-do-repositorio>
cd agenda_cli
mix deps.get
```

## Executando

```bash
mix run -e "AgendaCli.main([])"
```

## Comandos disponíveis

| Comando | Exemplo | Descrição |
|--------|---------|-----------|
| `add` | `add --name Ana Lima --company Acme --phone 85912345678 --email ana@acme.com` | Adiciona contato |
| `edit <id>` | `edit 123 --phone 85999999999` | Edita campo(s) de um contato |
| `del <id>` | `del 123` | Remove um contato |
| `show <id>` | `show 123` | Exibe detalhes de um contato |
| `list` | `list` | Lista todos os contatos |
| `search` | `search --name Ana` | Busca por nome, telefone ou email |
| `help` | `help` | Exibe ajuda |
| `exit` | `exit` | Encerra a aplicação |

## Busca parcial 

```
agenda> search --name ana
agenda> search --phone 85
agenda> search --email gmail
```

## Estrutura do projeto

```
lib/
  agenda_cli.ex   # Ponto de entrada, loop interativo e parse de comandos
  contacts.ex     # Funções puras de manipulação da lista de contatos
  store.ex        # Leitura e escrita do arquivo contacts.json
  parser.ex       # Parse de flags dos comandos
  printer.ex      # Impressão formatada no console
mix.exs
README.md
```

## Persistência

Os contatos são salvos automaticamente em `contacts.json` no diretório de execução.
