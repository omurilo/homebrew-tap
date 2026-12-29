# Murilinho para Homebrew

Distribuição para macOS em Macs com Apple Silicon. A fórmula acompanha as [versões estáveis](https://github.com/omurilo/murilinho/releases/latest) do Murilinho.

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

## Sincronização do tap

O workflow **Atualizar versão estável** consulta o último release estável a cada 30 minutos. Também pode ser iniciado manualmente em Actions na branch principal. O GitHub pode atrasar execuções agendadas.

O script aceita tags no formato `vX.Y.Z`, bloqueia downgrades e verifica o ZIP, o SHA-256 e a assinatura Ed25519 vinculada à tag e ao nome do pacote. A chave pública em `release-public.pem` fica fixada no tap. Uma rotação exige revisão manual. A automação altera só a fórmula e não executa o binário baixado.

O workflow usa o token temporário do GitHub Actions e requer permissão do repositório para criar PRs. O merge automático só ocorre se a variável de Actions `TAP_AUTO_MERGE` estiver em `true`. Sem ela, a PR aguarda merge manual. Nenhum dos modos aprova reviews ou ignora proteções da branch.

Para conferir em um clone limpo, rode `./scripts/test.sh` e depois `./scripts/update.sh` com Bash, Ruby, GitHub CLI autenticado, OpenSSL 3, sha256sum, zip e unzip disponíveis. A atualização do tap não reinicia instalações locais.
