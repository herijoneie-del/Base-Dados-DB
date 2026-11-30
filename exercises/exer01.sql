 CREATE SCHEMA discog;
GO

SELECT * FROM INFORMATION_SCHEMA.SCHEMATA;
/*
 * INFORMATION_SCHEMA é um objecto de sistema que contém os objectos principais do schema
 */

-- Exemplo de criação de uma tabela
-- comando CREATE
-- As tabelas são sempre criadas num SCHEMA, default 'DBO' se omitido no CREATE
CREATE TABLE discog.musica(
    id          INT             NOT NULL,           --> NOT NULL significa preenchimento obrigatório 
    nome        NVARCHAR(255)   NOT NULL,
    duracao     NUMERIC(4)      NULL DEFAULT 0,     --> DEFAULT define um valor de preenchimento qd não for indicado um explicitamente
    original    INT             NULL                --> a ultima linha não tem ,
);

SELECT * FROM INFORMATION_SCHEMA.TABLES t WHERE t.TABLE_SCHEMA = 'discog'; --verifica as tabelas existentes no SCHEMA 'discog'
SELECT * FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'musica';

IF OBJECT_ID('discog.artista', 'U') IS NULL
    CREATE TABLE discog.artista(
        id       INT          NOT NULL,
        origem   VARCHAR(3)   NULL
    )
ELSE
    PRINT 'Já existe';

-- Se a tabela estiver errado, pode apagar-se com DROP 
IF OBJECT_ID('discog.artista', 'U') IS NOT NULL
    DROP TABLE discog.artista;
ELSE
    PRINT 'não existe';

SELECT * FROM discog.artista;

ALTER TABLE discog.artista ADD 
    estilo VARCHAR(25) NULL;

SELECT * FROM INFORMATION_SCHEMA.COLUMNS c WHERE c.TABLE_NAME = 'artista';

INSERT INTO discog.artista
    VALUES (1,'PT','BLUES');

SELECT * FROM   discog.artista;

DELETE FROM discog.artista --> apaga todas as linhas da tabela 
/*
*NOTAV IMPORTANTE:
* TAL COMO ACONTECE NO DROP, O DELETE É IRREVERSIVEL
*ou seja, as linhas apagadas só podem ser recuperadas com INSERT 
/*


/*
*MUITO IMPORTANTE:
* as intrções em SQLO SÃO IRREVERSSIVEIS 
*ou seja, uma vez executada não podem ser invertidas sem o comando contrário 
* ex.
*DROP a uma 