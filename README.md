# Mukli Alfajores — proposta de site e loja online

Proposta montada a partir do site atual ([mukli.com.br/site](https://mukli.com.br/site/)), do Instagram [@muklioficial](https://www.instagram.com/muklioficial/) e do Linktree (dez/2026).

- **`index.html`** — apresentação para o cliente: diagnóstico, oportunidade, as 3 telas em prévia navegável, antes/depois das fotos, plano em 3 fases e o que falta da Mukli.
- **`layouts/home.html`** — nova home com loja online. Responsiva: abaixo de 760 px vira a versão celular (menu em gaveta, categorias deslizando, 2 colunas, barra fixa com WhatsApp e carrinho).
- **`layouts/checkout.html`** — carrinho e checkout em 4 etapas (carrinho, entrega, pagamento, confirmação).
- **`dados.js`** — produtos, preços, frete, cupom, lojas e contatos. Editar aqui muda a home e o checkout. O carrinho passa da home para o checkout pelo `localStorage`.

Ver localmente: `node servidor.js` → http://localhost:5183

> Preços, fretes, frete grátis a partir de R$ 199, cupom PRIMEIRACOMPRA (10%), PIX 5% e kits são **ilustrativos**. O QR code do PIX não é real e os campos de cartão não enviam nada.

## Fotos

`originais/` guarda as fotos baixadas do site atual (fica fora do Git). As tratadas estão em `img/`:

- produtos padronizados em 4:5 (720 px), com o produto centralizado;
- fotos das lojas (vieram do WhatsApp) recortadas em 4:3, com contraste e cor corrigidos; `img/antes/` tem o mesmo recorte sem tratamento, para o comparativo;
- abertura (`hero.jpg`) recortada sem o texto que vinha gravado na imagem original.

Para tratar de novo (PowerShell, sem dependências):

```powershell
.\ferramentas\tratar-fotos.ps1 -src originais -dst img
.\ferramentas\fotos-antes.ps1 -src originais -dst img\antes
```

`img/hoje-*.jpg` são capturas do site atual, usadas na seção "Como está hoje".

> Páginas com `noindex` e `robots.txt` bloqueando buscadores: são de demonstração.

## Publicar no GitHub Pages

Repositório **público** → **Settings → Pages** → *Deploy from a branch* → **main** / **(root)** → **Save**.
Em 1–2 minutos o site fica em `https://SEU-USUARIO.github.io/mukli-propostas/`. `originais/` e o `.docx` do diagnóstico ficam fora do Git (`.gitignore`).

## Pendências com o cliente

- Lista de produtos com preço de varejo, peso e foto; kits e caixas que querem vender.
- Valor mínimo para frete grátis e quem separa e despacha os pedidos.
- CNPJ (rodapé e loja) e contas para receber PIX e cartão.
- Logo em vetor (hoje é o PNG de 209 px do site atual).
- Escolha da plataforma: WooCommerce no WordPress atual ou Nuvemshop.
