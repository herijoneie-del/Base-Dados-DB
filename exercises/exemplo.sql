CREATE TABLE PAIS
(
  codigo INT NOT NULL,
  designacao INT NOT NULL,
  PRIMARY KEY (codigo)
);

CREATE TABLE AEROPORTO
(
  codigo INT NOT NULL,
  Cidade INT NOT NULL,
  pais_ INT NOT NULL,
  PRIMARY KEY (codigo),
  FOREIGN KEY (pais_) REFERENCES PAIS(codigo)
);

CREATE TABLE COMPANHIA
(
  codigo INT NOT NULL,
  Attribute INT NOT NULL,
  nome VARCHAR(20) NOT NULL,
  pais INT NOT NULL,
  PRIMARY KEY (codigo),
  FOREIGN KEY (pais) REFERENCES PAIS(codigo),
  UNIQUE (nome)
);

CREATE TABLE VOO
(
  codigo INT NOT NULL,
  turistica INT NOT NULL,
  executivo (4) INT NOT NULL,
  hora_partida_ DATE NOT NULL,
  data_partida_ DATE NOT NULL,
  hora_chegada_ DATE NOT NULL,
  data_chegada_ DATE NOT NULL,
  companhia_ INT NOT NULL,
  origem_ INT NOT NULL,
  destino_ INT NOT NULL,
  PRIMARY KEY (codigo, companhia_),
  FOREIGN KEY (companhia_) REFERENCES COMPANHIA(codigo),
  FOREIGN KEY (origem_) REFERENCES AEROPORTO(codigo),
  FOREIGN KEY (destino_) REFERENCES AEROPORTO(codigo)
);

CREATE TABLE ESCALA
(
  duracao DATE NOT NULL,
  horario DATE NOT NULL,
  hora DATE NOT NULL,
  data DATE NOT NULL,
  ordem INT NOT NULL,
  codigo INT NOT NULL,
  companhia_ INT NOT NULL,
  aeraporto_ INT NOT NULL,
  PRIMARY KEY (ordem, codigo, companhia_),
  FOREIGN KEY (codigo, companhia_) REFERENCES VOO(codigo, ),
  FOREIGN KEY (aeraporto_) REFERENCES AEROPORTO(codigo)
);

CREATE TABLE PASSAGEIRO
(
  idCivil INT NOT NULL,
  nome VARCHAR(25) NOT NULL,
  nif INT NOT NULL,
  PRIMARY KEY (idCivil)
);

CREATE TABLE RESERVA
(
  lugar INT NOT NULL,
  classe INT NOT NULL,
  codigo INT NOT NULL,
  companhia_ INT NOT NULL,
  idCivil INT NOT NULL,
  PRIMARY KEY (lugar, codigo, companhia_),
  FOREIGN KEY (codigo, companhia_) REFERENCES VOO(codigo, ),
  FOREIGN KEY (idCivil) REFERENCES PASSAGEIRO(idCivil)
);

CREATE TABLE USER
(
  id INT NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE ASSOCIADO
(
  idCivil INT NOT NULL,
  id INT NOT NULL,
  PRIMARY KEY (idCivil, id),
  FOREIGN KEY (idCivil) REFERENCES PASSAGEIRO(idCivil),
  FOREIGN KEY (id) REFERENCES USER(id)
);

CREATE TABLE PASSAGEIRO_CONTACTO
(
  contacto INT NOT NULL,
  idCivil INT NOT NULL,
  PRIMARY KEY (contacto, idCivil),
  FOREIGN KEY (idCivil) REFERENCES PASSAGEIRO(idCivil)
);

CREATE TABLE USER_CONTACTO
(
  contacto INT NOT NULL,
  validadeconta INT NOT NULL,
  id INT NOT NULL,
  PRIMARY KEY (contacto, id),
  FOREIGN KEY (id) REFERENCES USER(id)
);

CREATE TABLE USER_CCREDITO
(
  CCredito INT NOT NULL,
  validadecredi INT NOT NULL,
  id INT NOT NULL,
  PRIMARY KEY (CCredito, id),
  FOREIGN KEY (id) REFERENCES USER(id)
);