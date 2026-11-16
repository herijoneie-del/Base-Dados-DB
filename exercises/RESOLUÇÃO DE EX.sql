CREATE TABLE .livro(
ISBN                VARCHAR(13)          NOT NULL,
titulo              VARCHAR(5)           NOT NULL,
idioma              VARCHAR(5)           NULL, 
tipo                VARCHAR(13)          NOT NULL,
tema                VARCHAR(10)          NOT NULL,
editor              VARCHAR(13)          NOT NULL,
data                DATE                 NULL,
ISBN_original       VARCHAR(15)          NULL,
);