-- Cria o banco de dados se não existir
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'ControleAluguel')
BEGIN
    CREATE DATABASE ControleAluguel;
END
GO

-- Muda o contexto para o banco de dados recém-criado
USE ControleAluguel;
GO

-- Cria a tabela Inquilino se não existir
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Inquilino' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Inquilino
    (
        Id INT IDENTITY(1,1) PRIMARY KEY, -- Chave primária e auto-incremento
        Nome VARCHAR(100) NULL,
        CPF VARCHAR(14) NULL,
        Telefone VARCHAR(20) NULL,
        Email VARCHAR(100) NULL
    );
END
GO

USE ControleAluguel;
GO


