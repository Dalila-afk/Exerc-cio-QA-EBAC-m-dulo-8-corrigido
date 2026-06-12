#language: pt

Funcionalidade: Login na Plataforma

Como cliente da EBAC-SHOP
Quero fazer o login, autenticação, na plataforma  
Para visualizar meus pedidos

Contexto: dado que o cliente esteja na pagina de autenticação da EBAC-SHOP

Cenário: efetuar login com sucesso
Quando inserir username válido 
E inserir password válido
Então deve ser direcionado para tela de checkout

Cenário: Login não realizado
Quando inserir <username> inválido
E ou <password> inválido
Então deve ser exibido a mensagem <mensagem>
  Exemplos:
   | username | password | mensagem |
   | válido   | inválido | Usuário ou senha inválidos |
   | inválido | válido   | Usuário ou senha inválidos |
   | inválido | inválido | Usuário ou senha inválidos |
