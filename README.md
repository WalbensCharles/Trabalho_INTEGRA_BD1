# TrabalhoINTEGRA_BD1  
Sistema de Gestão de Despesas e Compras em Viagens

Este projeto foi desenvolvido para fins acadêmicos, com o objetivo de aplicar conceitos essenciais de **Modelagem de Banco de Dados**, **criação de tabelas em SQL**, **normalização**, **relacionamentos**, **integridade referencial** e **consultas SQL avançadas** (JOIN, GROUP BY, HAVING, subconsultas, DML, etc.).

---

## 📦 Estrutura do Banco de Dados

O banco **despesa_viagem** foi organizado em tabelas que representam:

- Funcionários  
- Viagens  
- Despesas de viagens  
- Compras realizadas durante as viagens  
- Produtos adquiridos  
- Tipos de produtos  

O foco é permitir um gerenciamento claro de:

- Quem viajou  
- Para onde viajou  
- Quanto gastou  
- O que comprou  
- Quanto custou  
- Que tipo de produto foi comprado  

---

## 🗂️ Modelo Relacional (Resumo)

- **funcionarios** (1) ───► (N) **viagens**
- **viagens** (1) ───► (N) **despesas**
- **viagens** (1) ───► (N) **compras**
- **produtos** (1) ───► (N) **compras**
- **tipos_produtos** (1) ───► (N) **produtos**

As FKs garantem integridade referencial e proteção contra exclusão indevida.

---

## 🛠️ Criação das Tabelas (DDL)

As tabelas incluem:

- **PKs** (chaves primárias)  
- **FKs com RESTRICT e CASCADE** (aplicados conforme regras de negócio)  
- **UNIQUE constraints**  
- Tipos de dados organizados para uso real  

---
