# Projeto 04 – Robot Framework (Login SauceDemo)

Este projeto automatiza o fluxo de login do site SauceDemo usando Robot Framework.

A ideia aqui é mostrar como um QA pode escrever cenários de teste em formato mais próximo de linguagem natural, usando palavras-chave (keywords), e ainda gerar relatório automático em HTML depois da execução.

## O que o teste faz

1. Abre o navegador (Chromium, via Playwright).
2. Acessa `https://www.saucedemo.com/`.
3. Preenche usuário e senha válidos:
   - username: `standard_user`
   - password: `secret_sauce`
4. Clica em "Login".
5. Aguarda o redirecionamento para a página de inventário.
6. Valida duas coisas críticas:
   - A URL contém `inventory.html` (login realmente funcionou).
   - O título da página é `Products`.

Se essas validações estão corretas, significa que o login do e-commerce está permitindo acesso com credenciais válidas.

## Por que esse teste é importante

Login é a porta de entrada do sistema. Se o login quebra, o usuário não consegue ver produto nem comprar. Esse teste garante que:

- o usuário válido consegue entrar,
- o sistema manda para a tela certa,
- e a aplicação está carregando o conteúdo esperado pós-login.

Isso protege o fluxo de compra.

## Tecnologias usadas

- **Robot Framework** – executor de testes, gera `log.html` e `report.html`.
- **Browser library** (baseada em Playwright) – controla o navegador sem precisar configurar driver manual.
- Linguagem de teste em formato de keyword, exemplo:
  - `Fill Text`
  - `Click`
  - `Should Contain`
  - `Wait Until Keyword Succeeds`

Também foi criada uma keyword própria para esperar a navegação depois do login:

```robot
URL Deve Conter Inventory
    ${url_atual}=    Get Url
    Should Contain    ${url_atual}    inventory.html
```
