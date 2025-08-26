# 🛠️ Projeto Banco de Dados - Oficina Mecânica 

## 📖 Descrição

Este projeto implementa um **sistema de gerenciamento de oficina mecânica** utilizando **MySQL**.  
O banco de dados foi modelado para gerenciar clientes, automóveis, ordens de serviço, serviços, peças, mecânicos, equipes, pagamentos e relatórios de faturamento.  

## 📌 Objetivo
Criar um banco de dados relacional para registrar e acompanhar:
- Cadastro de clientes e seus automóveis
- Serviços e peças utilizados nas Ordens de Serviço (OS)
- Pagamentos e faturamento da oficina
- Controle de mecânicos e equipes responsáveis
- Relatórios de consertos, revisões e estatísticas

---

## 📊 Modelo Entidade-Relacionamento (MER)

Abaixo está o diagrama EER (Entidade-Relacionamento Estendido) do projeto: 

<img src="./oficina_mecanica.diagrama.png">

---

## 🛠️ Tecnologias Utilizadas
- **MySQL** (modelagem e implementação)  
- **Workbench** (diagramação)  
- **GitHub** (versionamento)  

---

## 🗄️ Estrutura do Banco de Dados

### Principais Tabelas
- **Cliente** → Cadastro de clientes (nome, CPF, endereço, telefone, email).
- **Automóvel** → Informações dos veículos (placa, modelo, ano, cor).
- **Serviço** → Serviços prestados pela oficina (código, descrição, valor mão de obra).
- **Peça** → Peças utilizadas nos reparos (código, descrição, valor unitário).
- **Pagamento** → Tipos de pagamento aceitos (Dinheiro, Cartão, Pix, etc).
- **Ordem de Serviço (OS)** → Registro completo de serviços prestados, cliente, veículo e valores.
- **Item_Serviço** → Serviços associados a uma OS.
- **Item_Peça** → Peças utilizadas em uma OS.
- **Equipe de Mecânicos** → Equipes responsáveis pelas OS.
- **Mecânico** → Cadastro de mecânicos (nome, especialidade, equipe).
- **Conserto** → Associa mecânicos/equipes a consertos realizados.
- **Revisão Periódica** → Associa mecânicos/equipes a revisões periódicas.

---

## 📜 Script SQL
O script completo de criação das tabelas, inserção de dados e queries criadas encontra-se no arquivo: 

[oficina_mecanica.sql](./oficina_mecanica.sql)


---

## 📈 Consultas Implementadas

1. Valor total de consertos e revisões feitas em Agosto/2025.  
2. Quantidade de revisões e valor total.  
3. Quantidade de consertos e valor total.  
4. Serviço mais realizado na oficina.  
5. Cliente que mais gastou na oficina.  
6. Mecânico associado ao maior número de Ordens de Serviço.  
7. Faturamento total por tipo de pagamento.  
8. Listagem de Ordens de Serviço detalhadas de um cliente específico.  
9. Peças vendidas, quantidades e faturamento por peça.  

---
## 🧔‍♀️ Autor

Projeto desenvolvido por Denise Rodrigues, com foco em modelagem de banco de dados e consultas SQL para gestão de uma oficina mecânica.

---



