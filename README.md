# Murilinho para Homebrew

Distribuição para macOS em Macs com Apple Silicon. A fórmula atual disponibiliza a prévia **v1.0.0-rc.2**. Consulte as [notas do release](https://github.com/omurilo/murilinho/releases/tag/v1.0.0-rc.2) antes de usar.

## Instalação

Instale e autentique o Codex CLI ou o Claude Code. Crie um app do Slack seguindo o [guia do Murilinho](https://github.com/omurilo/murilinho/blob/main/SLACK.md). Para um perfil novo, execute no Terminal:

```sh
brew install omurilo/tap/murilinho
mkdir -p "$HOME/Library/Application Support/Murilinho"
cd "$HOME/Library/Application Support/Murilinho"
chmod 700 .
murilinho setup
```

Edite `PERSONA.md` e use `murilinho start` na mesma pasta. Se usar Claude, selecione `murilinho motor claude` antes de iniciar. Preserve o perfil privado e nunca compartilhe suas credenciais.

## Atualização

Na pasta do perfil, execute `murilinho drain` e aguarde `murilinho status` informar que o controlador está inativo. Atualize com `brew upgrade omurilo/tap/murilinho`, depois rode `murilinho start`. O Homebrew gerencia o executável. Nunca mantenha dois controladores no mesmo perfil.

O [código-fonte](https://github.com/omurilo/murilinho) é distribuído sob MPL-2.0. A fórmula usa o binário oficial e verifica seu checksum.

## Prévia histórica RC.1

Para testar especificamente a [v1.0.0-rc.1](https://github.com/omurilo/murilinho/releases/tag/v1.0.0-rc.1), use a fórmula separada para macOS com Apple Silicon.

```sh
brew install omurilo/tap/murilinho-rc1
"$(brew --prefix omurilo/tap/murilinho-rc1)/bin/murilinho" --help
```

Essa prévia fica isolada (`keg-only`) e não substitui o comando padrão. Use um perfil novo para testes. Evite abrir um banco de versões posteriores com a RC.1.
