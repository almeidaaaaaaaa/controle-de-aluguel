IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = 'ControleAluguel')
BEGIN
    CREATE DATABASE ControleAluguel;
END
GO

USE ControleAluguel;
GO

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'inquilino')
BEGIN
    CREATE TABLE dbo.inquilino (
        id INT IDENTITY(1,1) PRIMARY KEY,
        nome VARCHAR(100) NOT NULL,
        cpf VARCHAR(14) NOT NULL,
        tel VARCHAR(45) NOT NULL,
        email VARCHAR(100) NOT NULL,
        created_at DATETIME2 NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME2 NOT NULL DEFAULT GETDATE()
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'contrato')
BEGIN
    CREATE TABLE dbo.contrato (
        id INT IDENTITY(1,1) PRIMARY KEY,
        inquilino_id INT NOT NULL,
        data_inicio DATE NOT NULL,
        data_termino DATE NOT NULL,
        data_reajuste DATE NOT NULL,
        valor_inicial DECIMAL(10,2) NOT NULL,
        valor_atual DECIMAL(10,2) NOT NULL,
        ativo BIT NOT NULL,
        created_at DATETIME2 NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME2 NOT NULL DEFAULT GETDATE(),

        CONSTRAINT fk_contrato_inquilino
            FOREIGN KEY (inquilino_id)
            REFERENCES dbo.inquilino(id)
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'pagamento_aluguel')
BEGIN
    CREATE TABLE dbo.pagamento_aluguel (
        id INT IDENTITY(1,1) PRIMARY KEY,
        contrato_id INT NOT NULL,
        mes_referencia DATE NOT NULL,
        valor DECIMAL(10,2) NOT NULL,
        data_vencimento DATE NOT NULL,
        data_pagamento DATE NULL,
        pago BIT NULL,
        created_at DATETIME2 NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME2 NOT NULL DEFAULT GETDATE(),

        CONSTRAINT fk_pagamento_contrato
            FOREIGN KEY (contrato_id)
            REFERENCES dbo.contrato(id),

        CONSTRAINT uq_pagamento_contrato_mes
            UNIQUE (contrato_id, mes_referencia)
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'tipo_conta')
BEGIN
    CREATE TABLE dbo.tipo_conta (
        id INT IDENTITY(1,1) PRIMARY KEY,
        nome VARCHAR(45) NOT NULL,
        created_at DATETIME2 NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME2 NOT NULL DEFAULT GETDATE()
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'conta')
BEGIN
    CREATE TABLE dbo.conta (
        id INT IDENTITY(1,1) PRIMARY KEY,
        contrato_id INT NOT NULL,
        tipo_conta_id INT NOT NULL,
        mes_referencia DATE NOT NULL,
        pago BIT NULL,
        created_at DATETIME2 NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME2 NOT NULL DEFAULT GETDATE(),

        CONSTRAINT fk_conta_contrato
            FOREIGN KEY (contrato_id)
            REFERENCES dbo.contrato(id),

        CONSTRAINT fk_conta_tipo
            FOREIGN KEY (tipo_conta_id)
            REFERENCES dbo.tipo_conta(id)
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'indice_igpm')
BEGIN
    CREATE TABLE dbo.indice_igpm (
        id INT IDENTITY(1,1) PRIMARY KEY,
        mes_referencia DATE NOT NULL UNIQUE,
        percentual DECIMAL(10,2) NOT NULL,
        created_at DATETIME2 NOT NULL DEFAULT GETDATE(),
        updated_at DATETIME2 NOT NULL DEFAULT GETDATE()
    );
END
GO

CREATE OR ALTER TRIGGER trg_inquilino_updated_at
ON dbo.inquilino
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE i SET updated_at = GETDATE()
    FROM dbo.inquilino i
    INNER JOIN inserted ins ON i.id = ins.id;
END
GO

CREATE OR ALTER TRIGGER trg_contrato_updated_at
ON dbo.contrato
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE c SET updated_at = GETDATE()
    FROM dbo.contrato c
    INNER JOIN inserted ins ON c.id = ins.id;
END
GO

CREATE OR ALTER TRIGGER trg_pagamento_aluguel_updated_at
ON dbo.pagamento_aluguel
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE p SET updated_at = GETDATE()
    FROM dbo.pagamento_aluguel p
    INNER JOIN inserted ins ON p.id = ins.id;
END
GO

CREATE OR ALTER TRIGGER trg_tipo_conta_updated_at
ON dbo.tipo_conta
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE t SET updated_at = GETDATE()
    FROM dbo.tipo_conta t
    INNER JOIN inserted ins ON t.id = ins.id;
END
GO

CREATE OR ALTER TRIGGER trg_conta_updated_at
ON dbo.conta
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE c SET updated_at = GETDATE()
    FROM dbo.conta c
    INNER JOIN inserted ins ON c.id = ins.id;
END
GO

CREATE OR ALTER TRIGGER trg_indice_igpm_updated_at
ON dbo.indice_igpm
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE i SET updated_at = GETDATE()
    FROM dbo.indice_igpm i
    INNER JOIN inserted ins ON i.id = ins.id;
END
GO