# Minha estante — site próprio

Este é o seu site da estante, fora do Claude. Ele usa dois serviços gratuitos:

- **GitHub Pages**: hospeda o site (o endereço vai ser algo como `https://seuusuario.github.io/estante/`).
- **Supabase**: guarda os seus dados e as fotos de capa, com login. Assim o celular e o computador mostram a mesma estante.

Leva uns 20 minutos, uma vez só. Os nomes dos menus do GitHub e do Supabase às vezes mudam um pouco; se algum não estiver igual, procure o mais parecido.

---

## O que tem nesta pasta

| Arquivo | Para que serve |
|---|---|
| `index.html` | O site inteiro (visual e funcionamento) |
| `config.js` | Onde você cola os dois códigos do Supabase |
| `supabase.sql` | Cria a tabela e as regras de segurança no Supabase |
| `capas/` | As 94 capas que já conferimos |
| `icones/`, `manifest.webmanifest`, `sw.js` | Deixam o site instalável no celular, como um app |

---

## Passo 0 — Guarde o backup dos seus dados

1. Abra o site atual (no Claude) e role até o fim da página.
2. Clique em **Copiar backup**. Se aparecer uma caixa de texto em vez disso, selecione tudo e copie.
3. Cole num arquivo de texto (por exemplo, `backup.txt`) e salve.

É esse texto que leva os seus livros, leituras, resenhas, metas e desejos para o site novo.

## Passo 1 (opcional) — Veja funcionando no computador

Dê dois cliques em `index.html`. O site abre em **modo local**, que salva só naquele navegador. Serve para conferir antes de publicar.

## Passo 2 — Crie o banco no Supabase

1. Entre em [supabase.com](https://supabase.com) e crie uma conta (dá para entrar com o GitHub).
2. Clique em **New project**. Nome: `estante`. Crie uma senha do banco (guarde-a). Região: **South America (São Paulo)**.
3. Quando o projeto terminar de criar, abra **SQL Editor** → **New query**, cole todo o conteúdo de `supabase.sql` e clique em **Run**. Deve aparecer "Success".
4. Abra **Project Settings** → **API** (ou **Data API** / **API Keys**) e copie:
   - **Project URL**
   - **anon public key**
5. Abra `config.js` num editor de texto (Bloco de Notas serve) e cole os dois valores entre as aspas. Salve.

> A "anon key" pode ficar visível no site, é feita para isso. Quem protege os seus dados são as regras que o `supabase.sql` criou: só a sua conta lê e altera a sua estante.

## Passo 3 — Publique no GitHub Pages

1. Entre em [github.com](https://github.com) e crie uma conta, se ainda não tiver.
2. Clique em **New repository**. Nome: `estante`. Deixe **Public** (o Pages gratuito exige). Clique em **Create repository**.
3. Na página do repositório, clique em **uploading an existing file** (ou **Add file** → **Upload files**).
4. Arraste **todo o conteúdo desta pasta** (os arquivos e as pastas `capas` e `icones`, não a pasta de fora). Clique em **Commit changes**.
5. Vá em **Settings** → **Pages**. Em *Source*, escolha **Deploy from a branch**, branch **main**, pasta **/ (root)**. Clique em **Save**.
6. Espere 1 ou 2 minutos e recarregue. O endereço do site aparece no topo dessa página.

## Passo 4 — Avise o Supabase do endereço do site

No Supabase: **Authentication** → **URL Configuration** → em **Site URL**, cole o endereço do seu site (`https://seuusuario.github.io/estante/`). Salve.

Isso faz o link de confirmação de e-mail abrir no seu site.

## Passo 5 — Crie sua conta e traga os dados

1. Abra o seu site. Vai aparecer a tela de login.
2. Digite e-mail e senha e clique em **Criar conta**.
3. Abra o e-mail de confirmação do Supabase e clique no link. Volte ao site e clique em **Entrar**.
4. Role até o fim da página → **Restaurar backup** → cole o texto do Passo 0 → **Restaurar**.

Pronto: seus livros estão no site novo.

## Passo 6 — Feche o cadastro

Para ninguém mais criar conta no seu site: no Supabase, **Authentication** → **Sign In / Providers** (ou **Settings**) → desligue **Allow new users to sign up**. Salve.

## Passo 7 — Instale no celular

Abra o endereço do site no celular e entre com a mesma conta.

- **Android (Chrome):** menu ⋮ → **Instalar app** (ou **Adicionar à tela inicial**).
- **iPhone (Safari):** botão Compartilhar → **Adicionar à Tela de Início**.

O ícone vermelho da estante aparece na tela e o site abre em tela cheia.

---

## Como fazer alterações depois

1. Me peça a mudança (ou use o Claude Code nesta pasta).
2. No GitHub, abra o repositório → **Add file** → **Upload files** → arraste o arquivo alterado (geralmente só `index.html`) → **Commit changes**.
3. Em cerca de 1 minuto o site atualiza. No celular, feche e abra o app de novo.

Os seus dados não mudam quando você troca o código: eles ficam no Supabase.

## Bom saber

- **Custo:** os dois serviços são gratuitos nesse uso. Projetos gratuitos do Supabase podem ser pausados depois de um tempo sem uso; se acontecer, é só reativar no painel.
- **Backup:** de vez em quando, use **Copiar backup** e guarde o texto. Leva 5 segundos.
- **Fotos de capa:** as que você enviar pelo site vão para o Supabase e ficam acessíveis por link (como fotos de um site público). As 94 da pasta `capas/` ficam no próprio GitHub.
- **Sem internet:** o app abre com a última versão guardada no aparelho, mas só salva mudanças quando voltar a conexão.
