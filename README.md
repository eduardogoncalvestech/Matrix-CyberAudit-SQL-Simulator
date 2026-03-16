# 🛡️ Matrix CyberAudit SQL Simulator

> Um simulador de interface de auditoria de cibersegurança com tema Matrix/Neon, rodando inteiramente no navegador.

![SQL Badge](https://img.shields.io/badge/Language-SQL-orange)
![HTML5 Badge](https://img.shields.io/badge/Interface-HTML5%2FJS-green)

## 📋 Sobre o Projeto

Este projeto simula um terminal de banco de dados utilizado por analistas de segurança para auditar logs de sistemas. O objetivo é demonstrar como consultas SQL são utilizadas para identificar atividades suspeitas, como tentativas de **SQL Injection**, acessos não autorizados e execução remota de código.

Embora a interface (`index.html`) utilize JavaScript para processar as queries localmente (sem backend), o repositório inclui a estrutura SQL real (`database_schema.sql`) para fins educacionais e de documentação.

## 🚀 Como Usar

1. Clone o repositório ou baixe os arquivos.
2. Abra o arquivo `index.html` em qualquer navegador moderno.
3. Digite comandos SQL no terminal.

### Exemplos de Comandos Suportados

O interpretador JS suporta `SELECT` básico e cláusulas `WHERE` simples.

```sql
-- Listar todos os logs
SELECT * FROM logs

-- Filtrar por alertas críticos
SELECT * FROM logs WHERE status = 'CRITICAL'

-- Buscar atividades de um usuário específico
SELECT * FROM logs WHERE user = 'admin'
```

## 📂 Estrutura de Arquivos

* **index.html**: A interface visual e o motor de simulação (HTML/CSS/JS).
* **database_schema.sql**: O código SQL DDL/DML que representa a estrutura real do banco de dados (para referência e estudos de modelagem).