#language: pt

Funcionalidade: configuração do produto

Como cliente da EBAC-SHOP
Quero Configurar meu produto de acordo com meu tamanho e gosto
e escolher a quantidade 
Para depois inserir no carrinho

Contexto: Dado que o cliente esteja na página do produto

Cenário: Adiçãso de produto ao carrinho
Quando selecionar <cor> , <tamanho> e <quantidade>
E clicar em comprar 
Então o sistema deve exibir a mensagem <mensagem>
    Exemplos:
     |     cor         |     tamanho     | quantidade |             mensagem          |
     | não selecionada | não selecionado |     1      |     selecionar cor e tamanho  | 
     |   selecionada   | não selecionado |     1      |       selecionar tamanho      |
     | não selecionada |    selecionado  |     1      |        selecionar cor         |
     |   selecionado   |   selecionado   |     0      |      quantidade inválida      |
     |   selecionada   |   selecionado   |     1      | Produto adcionado ao carrinho |
     |   selecionada   |   selecionado   |     9      | Produto adcionado ao carrinho |
     |   selecionada   |   selecionado   |     10     | Produto adcionado ao carrinho |
     |   selecionada   |   selecionado   |     11     | quantidade ultrapassa limite  |
       


Cenário: Quantidade padrão ao adicionar produto ao carrinho 
Quando selecionar cor e tamanho
E tentar adcionar o produto ao carrinho
Então o sistema deve adiconar 1 unidade da cor e tamanho selecionados ao carrinho
 
Cenário: Limpeza dos atributos selecionados
Quando clicar no botão "Limpar"
Então a cor e o tamanho deve voltar ao estado original
E a quantidade deve voltar para 1
