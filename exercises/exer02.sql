CREATE SCHEMA Aviacao
GO

IF OBJECT_ID('Aviacao.Voo', 'U') IS NULL
BEGIN
    CREATE TABLE Aviacao.Voo(
        codigo Varchar(10) NOT NULL,
        companhia Varchar(5) NOT NULL,
        parrtidahora TIME NOT NULL,
        partidadata DATE NOT NULL,
        chegadahora TIME NOT NULL,
        chegadadata DATE NOT NULL,
        fusohorario NUMERIC(2) NOT NULL DEFAULT 0,
        lugarTuristica NUMERIC(3) NULL,
        lugaresExecutiva NUMERIC(3) NULL,
        origem Varchar(3) NOT NULL,
        destino VARCHAR(5) NOT NULL,
        CONSTRAINT PK_Voo PRIMARY KEY (codigo, companhia)
    );
END;

--Aa conntraints tambem podem colocadas separadamente, utilizamos ALTER
ALTER TABLE Aviacao.Voo ADD
    CONSTRAINT ch_partida_chegada CHECK (chegadaData > partidaData),
    CONSTRAINT ch_origem_destino CHECK (origem <> destino),
    CONSTRAINT ch_fuso CHECK (fusohorario BETWEEN -11 AND 12)

CREATE TABLE Aviacao.Aeroporto(
    codigo VARCHAR(5) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    pais VARCHAR(50) NOT NULL,
);

ALTER TABLE Aviacao.Voo ADD
    CONSTRAINT FK_Voo_Aeroporto_Origem FOREIGN KEY (origem) REFERENCES Aviacao.Aeoroporto(codigo),
    CONSTRAINT FK_Voo_Aeroporto_Destino FOREIGN KEY (destino) REFERENCES Aviacao.Aeoroporto(codigo)
;

--VERIFICAR SE OBJENTOS JA EXISTEM ANTES DE CRIAR, PARA EVITAR ERROS
--SCHEMA Aviacao
SELECT * FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME = 'Aviacao';
--TABELA VOO
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'Aviacao'
--foreing key
SELECT * FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'Aviacao'
--check constraint
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'Aviacao';
--PRIMARY KEY
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'Aviaao' AND CONSTRAINT_TYPE = 'PRIMARY KEY'


ALTER TABLE Aviacao.Voo DROP CONSTRAINT FK_origem_voo;
ALTER TABLE Aviacao.Voo DROP CONSTRAINT FK_destino_voo;
DROP TABLE Aviacao.Aeroporto;

INSERT INTO Aviacao.Voo
    VALUES ('TP211','TAP','08:00','2023-10-01','12:00','2023-10-01',0,10,5,'LIS','LHR')
;
-- Inserção falha por violação da regra data de chegada > data de partida
-- Para corrigir, temos que apagas a CONSTRAINT existente e adicionar outra que permita igualdade
ALTER TABLE Aviacao.Voo DROP CONSTRAINT ch_partida_chegada;
ALTER TABLE Aviacao.Voo ADD
    CONSTRAINT ch_partida_chegada CHECK (chegadaData >= partidaData)
;
INSERT INTO Aviacao.Voo
    VALUES ('TP211','TAP','08:00','2023-10-01','12:00','2023-10-01',0,10,5,'LIS','LHR')
;
-- Novamente erro, agora porque os Aeroportos não existem
INSERT INTO Aviacao.Aeroporto
    VALUES ('LIS','Aeroporto de Lisboa','Lisboa','PT'),
           ('LHR','Aeroporto de Londres Heathrow','Londres','UK')
;
-- Verificar inserção de aeroportos
SELECT * FROM Aviacao.Aeroporto;


INSERT INTO Aviacao.Voo
    VALUES ('TP211','TAP','08:00','2023-10-01','12:00','2023-10-01',0,10,5,'LIS','LHR')
;
SELECT * FROM Aviacao.Voo;

INSERT INTO Aviacao.Voo
    VALUES ('TP200','TAP','08:00','2023-10-01','12:00','2023-10-01',0,10,5,'LIS','LIS')
;
-- INSERT falaha por violação da regra de origem e destino diferentes
-- SQL permite desabilitar CONSTRAINTS temporariamente:
ALTER TABLE Aviacao.Voo NOCHECK CONSTRAINT ch_origem_destino;

-- E voltar a activa-las posteriormente:
-- com verificação de qualidade dos dados existentes:
ALTER TABLE Aviacao.Voo WITH CHECK CHECK CONSTRAINT ch_origem_destino;
-- sem verificação de qualidade dos dados existentes:
ALTER TABLE Aviacao.Voo CHECK CONSTRAINT ch_origem_destino;

CREATE TABLE COMPANHIA
(
  codigo INT NOT NULL,
  nome VARCHAR(20) NOT NULL,
  provinencia VARCHAR(3) NOT NULL,
);
