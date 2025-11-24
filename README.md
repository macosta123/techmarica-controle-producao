Sistema de Controle de Produção - TechMaricá Indústria Eletrônica S.A.

Descrição: Breve resumo do objetivo do projeto (o objetivo do trabalho).

    Ex: "Este projeto implementa um banco de dados relacional para gerenciar as operações de produção da TechMaricá, focando no controle de Produtos, Funcionários, Máquinas e Ordens de Produção."

Objetivo do Trabalho / Requisitos Cumpridos

Esta seção é crucial, pois mostra ao avaliador que todos os requisitos da ementa foram atendidos. Liste os tópicos obrigatórios e onde encontrá-los.

Requisito,Status,Local no Código SQL
"DDL (CREATE TABLE, PK/FK, DEFAULT)",✅ Concluído,Início do script (ETAPA 1)
"DML (INSERT, UPDATE)",✅ Concluído,ETAPA 2 e Teste do Trigger
SELECT completo,✅ Concluído,ETAPA 3
JOINS (INNER JOIN),✅ Concluído,SELECT 1 e VIEW
"Funções (Data, Agregação, Texto)",✅ Concluído,"SELECT 3, 4, 5"
VIEW,✅ Concluído,ETAPA 4 (VW_RESUMO_PRODUCAO)
Stored Procedure,✅ Concluído,ETAPA 5 (SP_NovaOrdemProducao)
Trigger,✅ Concluído,ETAPA 6 (TR_AtualizaStatusConclusao)

Modelo de Dados (Esquema do Banco)

Explique a estrutura central do seu banco, destacando as relações (chaves estrangeiras). Você pode descrever as tabelas ou, idealmente, adicionar uma visualização simples.

    Tabelas Principais: Liste as tabelas e suas chaves primárias/estrangeiras.

        PRODUTOS (PK: produto_id)

        FUNCIONARIOS (PK: funcionario_id)

        MAQUINAS (PK: maquina_id)

        ORDENS_PRODUCAO (PK: ordem_id, FK: produto_id, maquina_id, funcionario_autorizacao_id)


Como Utilizar / Instalação

Instruções para que outra pessoa (ou o avaliador) possa rodar o seu código.

    Pré-requisitos:

        MySQL Server (ou outro SGBD compatível).

        MySQL Workbench ou Cliente SQL (DBeaver, HeidiSQL, etc.).

    Instruções de Execução:

        Crie um novo esquema/banco de dados (ex: TechMarica_DB).

        Execute o arquivo techmarica.sql (ou o nome do seu arquivo) no seu cliente SQL. O script está dividido em etapas (DDL, DML, etc.) e deve ser executado na íntegra.


Destaques de Funcionalidade


    Automação de ID: Explique como a SP_NovaOrdemProducao calcula o próximo ID (já que IDENTITY/AUTO_INCREMENT não foi usado).

    Registro de Tempo: O uso de DATETIME/NOW() para registrar o início da produção no momento exato da autorização.

    Autonomia do Status: Explique que o TRIGGER atualiza o status_ordem para "FINALIZADA" automaticamente, sem a necessidade de um UPDATE manual no status, apenas preenchendo a data de conclusão.


Autor

Victor Costa 
Matricula: 202413867






