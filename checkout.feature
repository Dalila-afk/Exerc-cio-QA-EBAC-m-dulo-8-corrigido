 #language: pt

Funcionalidade: Tela de cadastro - Checkout

Como cliente da EBAC-SHOP
Quero fazer concluir meu cadastro   
Para finalizar minha compra
 
Contexto: Dado que o cliente validou a autenticação na tela de login e foi direcionado para o checkout

Cenário: Compra finalizada com sucesso
Quando concluido e preenchido todos os campos obrigatorios
E tentar finalizar compra
Então a compra deve ser concluida e enviada uma mensagem de sucesso "compra realizada com sucesso"

Cenário: Dados cadastrais não prenchidos
Quando não preechido todos os campos obrigatorios
E tentar finalizar compra
Então sistema deve exibir a mensagem de alerta "Preencher todos os campos marcados com marcados com um asterisco"

Cenário: email invalido durante o cadastro
Quando ele incerir um <email_invalido>
Então o sistema deve exibir a mensagem de alerta "e-mail invalido"

Exemplos:
  | email_invalido |
  | usuario@sem_dominio |
  | usuario@.com |
  | @exemplo.com |
  |usuario@@exemplo.com |