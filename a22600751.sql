CREATE SCHEMA a22600751;
GO
--Neste código, estamos criando um esquema chamado "a22600751" no banco de dados. Um esquema é uma forma de organizar e agrupar objetos de banco de dados, como tabelas, dentro de um namespace específico. Isso ajuda a evitar conflitos de nomes e facilita a gestão dos objetos relacionados a um determinado contexto ou usuário.
CREATE TABLE a22600751.aluno 
(
  identificação_do_aluno_ INT NOT NULL,
  Nome_ VARCHAR(100) NOT NULL,
  curso_ VARCHAR(100) NOT NULL,
  data_nascimento DATE,
  email            VARCHAR(150),
  nif INT  NOT NULL,
  morada VARCHAR (250),
  telefone INT NULL,
  PRIMARY KEY (identificação_do_aluno_)
);
-- Na tabela aluno, a coluna curso_ é uma chave estrangeira que referencia a coluna identificação_do_curso da tabela curso. Isso significa que cada aluno deve estar associado a um curso existente na tabela curso.
CREATE TABLE a22600751.curso 
(
  identificação_do_curso VARCHAR(100) NOT NULL,
  ano_do_curso INT NOT NULL,
  nome_curso VARCHAR(100) NOT NULL,
  grau_curso INT NOT NULL,
  duracao_anos_ INT NOT NULL,
  numero_de_disciplinas_ INT NOT NULL,
  PRIMARY KEY (identificação_do_curso)
);
ALTER TABLE a22600751.aluno ADD
    CONSTRAINT FK_aluno_curso FOREIGN KEY (curso_) REFERENCES a22600751.curso(identificação_do_curso);
-- Na tabela aluno, a coluna curso_ é uma chave estrangeira que referencia a coluna identificação_do_curso da tabela curso. Isso significa que cada aluno deve estar associado a um curso existente na tabela curso.

CREATE TABLE a22600751.area 
(
  id_area_ INT NOT NULL,
  nome_area VARCHAR(100) NOT NULL,
  PRIMARY KEY (id_area_)
);

CREATE TABLE a22600751.disciplina 
(
  id_disciplina_ INT NOT NULL,
  nome_disciplina VARCHAR(100) NOT NULL,
  area_disciplina INT NOT NULL,
  PRIMARY KEY (id_disciplina_)
);
ALTER TABLE a22600751.disciplina ADD
    CONSTRAINT FK_disciplina_area FOREIGN KEY (area_disciplina) REFERENCES a22600751.area(id_area_);
-- Na tabela disciplina, a coluna area_disciplina é uma chave estrangeira que referencia a coluna id_area_ da tabela area. Isso significa que cada disciplina deve estar associada a uma área existente na tabela area.

CREATE TABLE a22600751.curriculum 
(
  ano_curricular_ INT NOT NULL,
  numero_de_disciplinas_ INT NOT NULL,
  identificação_do_curso VARCHAR(100) NOT NULL
);
ALTER TABLE a22600751.curriculum ADD
    CONSTRAINT FK_curriculum_curso FOREIGN KEY (identificação_do_curso) REFERENCES a22600751.curso(identificação_do_curso);
-- Na tabela curriculum, a coluna identificação_do_curso é uma chave estrangeira que referencia a coluna identificação_do_curso da tabela curso. Isso significa que cada currículo deve estar associado a um curso existente na tabela curso.
CREATE TABLE a22600751.precedencia
(
  id_disciplina_ INT NOT NULL,
  id_disciplina_prec_ INT NOT NULL,
  PRIMARY KEY (id_disciplina_, id_disciplina_prec_),
);
ALTER TABLE a22600751.precedencia ADD
    CONSTRAINT FK_precedencia_disciplina FOREIGN KEY (id_disciplina_) REFERENCES a22600751.disciplina(id_disciplina_),
    CONSTRAINT FK_precedencia_disciplina_prec FOREIGN KEY (id_disciplina_prec_) REFERENCES a22600751.disciplina(id_disciplina_);
--NA tabela precedencia, as colunas id_disciplina_ e id_disciplina_prec_ são chaves estrangeiras que referenciam a coluna id_disciplina_ da tabela disciplina. Isso significa que cada disciplina pode ter uma ou mais disciplinas predecessoras, estabelecendo uma relação de precedência entre elas.
CREATE TABLE a22600751.avaliação
(
    id_avaliação_ INT NOT NULL,
    id_momento_ INT NOT NULL,
    id_disciplina_ INT NOT NULL,
    data_avaliação DATE NOT NULL,
    hora_avaliação TIME NOT NULL,
    sala_avaliação VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_avaliação_, id_disciplina_)
);

CREATE TABLE a22600751.momento
(
  id_momento_ INT NOT NULL,
  designacao_ VARCHAR(100) NOT NULL,
  data_ DATE NOT NULL,
  numero_de_disciplinas_ INT NOT NULL,
    PRIMARY KEY (id_momento_)
);

ALTER TABLE a22600751.avaliação ADD
    CONSTRAINT FK_avaliação_disciplina FOREIGN KEY (id_disciplina_) REFERENCES a22600751.disciplina(id_disciplina_),
    CONSTRAINT FK_avaliação_momento FOREIGN KEY (id_momento_) REFERENCES a22600751.momento(id_momento_);

--NA tabela avaliação, as colunas id_disciplina_ e id_momento_ são chaves estrangeiras que referenciam as colunas correspondentes nas tabelas disciplina e momento, respectivamente. Isso significa que cada avaliação está associada a uma disciplina específica e ocorre em um momento específico.

--NA tabela momento, a coluna id_momento_ é uma chave estrangeira que referencia a coluna id_momento_ da tabela avaliação. Isso significa que cada momento está associado a uma avaliação específica.
--Os comandos abaixo são utilizados para verificar a existência do esquema, tabelas e constraints no banco de dados. Eles consultam as views do INFORMATION_SCHEMA para obter informações sobre os objetos criados no esquema a22600751.
SELECT * FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME = 'a22600751';
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'a22600751';
SELECT * FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'a22600751';
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE CONSTRAINT_SCHEMA = 'a22600751';

--Os comandos abaixo são utilizados para remover as tabelas criadas no esquema a22600751, caso seja necessário limpar o banco de dados ou desfazer as alterações feitas. Eles garantem que todas as dependências entre as tabelas sejam respeitadas ao realizar a exclusão.
DROP TABLE a22600751.avaliação;
DROP TABLE a22600751.aluno;
DROP TABLE a22600751.curso;
DROP TABLE a22600751.disciplina;
DROP TABLE a22600751.curriculum;
DROP TABLE a22600751.precedencia;
DROP TABLE a22600751.area;
DROP TABLE a22600751.momento;