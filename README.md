# Refinando um Projeto Conceitual de Banco de Dados – E-COMMERCE 🛒📊

Este repositório contém o modelo conceitual e o script DDL de banco de dados para o cenário de um E-commerce, refinado como parte do desafio de projeto da trilha de banco de dados da **Digital Innovation One (DIO)**.

## 🎯 Objetivo do Desafio

O desafio consiste em refinar o modelo de E-commerce inicial proposto no curso, adicionando as seguintes regras de negócio essenciais:

1. **Cliente PJ e PF:** Uma conta deve obrigatoriamente ser Pessoa Física (PF) ou Pessoa Jurídica (PJ), sendo essas classificações mutuamente exclusivas (Herança/Especialização).
2. **Pagamentos:** Um cliente pode cadastrar e ter múltiplas formas de pagamento associadas à sua conta.
3. **Entrega:** Cada pedido possui detalhes de entrega, com acompanhamento de `status` e `código de rastreio`.

## 🛠️ Solução Aplicada

Para resolver o problema com modelagem arquitetural avançada:
* Foi implementada a **Especialização** da entidade `CLIENTE` em `PESSOA_FISICA` e `PESSOA_JURIDICA`. A exclusividade é garantida logicamente.
* A entidade `PAGAMENTO` foi extraída em uma tabela separada com relação `1:N` (1 cliente pode ter N métodos de pagamento).
* A entidade `ENTREGA` foi acoplada ao `PEDIDO` com relação `1:1`, contendo status dinâmico e rastreamento de logística.

## 📐 Diagrama Entidade-Relacionamento (ER)

Abaixo apresentamos o modelo conceitual desenvolvido com a sintaxe `Mermaid` (renderizado nativamente pelo GitHub):

```mermaid
erDiagram
    CLIENTE ||--o| PESSOA_FISICA : "é um (exclusivo)"
    CLIENTE ||--o| PESSOA_JURIDICA : "é um (exclusivo)"
    CLIENTE ||--o{ PAGAMENTO : "cadastra"
    CLIENTE ||--o{ PEDIDO : "realiza"
    
    PEDIDO ||--o| ENTREGA : "possui"
    PEDIDO ||--|{ ITEM_PEDIDO : "contém"
    PRODUTO ||--o{ ITEM_PEDIDO : "faz parte de"
    
    FORNECEDOR ||--o{ PRODUTO_FORNECEDOR : "fornece"
    PRODUTO ||--o{ PRODUTO_FORNECEDOR : "é fornecido por"
    
    ESTOQUE ||--o{ PRODUTO_ESTOQUE : "armazena"
    PRODUTO ||--o{ PRODUTO_ESTOQUE : "está armazenado"

    CLIENTE {
        int idCliente PK
        string Nome
        string Endereco
        string TipoConta "Enum: PF, PJ"
    }
    PESSOA_FISICA {
        int idPF PK
        int idCliente FK
        string CPF UK
        string RG
    }
    PESSOA_JURIDICA {
        int idPJ PK
        int idCliente FK
        string CNPJ UK
        string RazaoSocial
    }
    PAGAMENTO {
        int idPagamento PK
        int idCliente FK
        string TipoPagamento "Ex: Cartão, Pix, Boleto"
        string Detalhes "Ex: Final do cartão"
    }
    PEDIDO {
        int idPedido PK
        int idCliente FK
        date DataPedido
        string Status
        float Frete
    }
    ENTREGA {
        int idEntrega PK
        int idPedido FK
        string Status "Ex: Em trânsito, Entregue"
        string CodigoRastreio
        date DataPrevista
    }
    PRODUTO {
        int idProduto PK
        string Categoria
        string Descricao
        float Valor
    }
    ITEM_PEDIDO {
        int idPedido PK, FK
        int idProduto PK, FK
        int Quantidade
    }
    FORNECEDOR {
        int idFornecedor PK
        string CNPJ UK
        string RazaoSocial
    }
    ESTOQUE {
        int idEstoque PK
        string Local
    }
    PRODUTO_FORNECEDOR {
        int idFornecedor PK, FK
        int idProduto PK, FK
    }
    PRODUTO_ESTOQUE {
        int idProduto PK, FK
        int idEstoque PK, FK
        int Quantidade
    }
```

## 💻 Arquivo DDL Adicional
Além do esquema conceitual, foi incluído o arquivo `schema.sql` neste repositório. Ele contém as instruções lógicas exatas (DDL - Data Definition Language) para a criação das tabelas em um banco de dados relacional MySQL, comprovando que o diagrama conceitual acima é viável e perfeitamente aplicável.

---
*Projeto desenvolvido por Bruno Moura Mathias como critério de avaliação da DIO.*
