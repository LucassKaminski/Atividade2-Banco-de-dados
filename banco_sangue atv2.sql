CREATE DATABASE IF NOT EXISTS banco_sangue
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;
USE banco_sangue;

CREATE TABLE IF NOT EXISTS tipo_sanguineo (
  id TINYINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  abo ENUM('A','B','AB','O') NOT NULL,
  rh  ENUM('+','-') NOT NULL,
  UNIQUE KEY uk_tipo (abo, rh)
);

CREATE TABLE IF NOT EXISTS compatibilidade (
  id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  doador_tipo_id TINYINT UNSIGNED NOT NULL,
  receptor_tipo_id TINYINT UNSIGNED NOT NULL,
  UNIQUE KEY uk_comp (doador_tipo_id, receptor_tipo_id),
  CONSTRAINT fk_comp_doador_tipo FOREIGN KEY (doador_tipo_id) REFERENCES tipo_sanguineo(id),
  CONSTRAINT fk_comp_receptor_tipo FOREIGN KEY (receptor_tipo_id) REFERENCES tipo_sanguineo(id)
);

CREATE TABLE IF NOT EXISTS pessoa (
  id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(150) NOT NULL,
  cpf CHAR(11) UNIQUE,
  data_nascimento DATE,
  telefone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS doador (
  id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  pessoa_id INT UNSIGNED NOT NULL,
  tipo_sanguineo_id TINYINT UNSIGNED NOT NULL,
  peso_kg DECIMAL(5,2),
  UNIQUE KEY uk_doador_pessoa (pessoa_id),
  CONSTRAINT fk_doador_pessoa FOREIGN KEY (pessoa_id) REFERENCES pessoa(id),
  CONSTRAINT fk_doador_tipo FOREIGN KEY (tipo_sanguineo_id) REFERENCES tipo_sanguineo(id)
);

CREATE TABLE IF NOT EXISTS paciente (
  id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  pessoa_id INT UNSIGNED NOT NULL,
  tipo_sanguineo_id TINYINT UNSIGNED NOT NULL,
  UNIQUE KEY uk_paciente_pessoa (pessoa_id),
  CONSTRAINT fk_paciente_pessoa FOREIGN KEY (pessoa_id) REFERENCES pessoa(id),
  CONSTRAINT fk_paciente_tipo FOREIGN KEY (tipo_sanguineo_id) REFERENCES tipo_sanguineo(id)
);

CREATE TABLE IF NOT EXISTS profissional (
  id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  pessoa_id INT UNSIGNED NOT NULL,
  cargo VARCHAR(60),
  UNIQUE KEY uk_prof_pessoa (pessoa_id),
  CONSTRAINT fk_prof_pessoa FOREIGN KEY (pessoa_id) REFERENCES pessoa(id)
);

CREATE TABLE IF NOT EXISTS doacao (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  doador_id INT UNSIGNED NOT NULL,
  data_coleta DATETIME NOT NULL,
  volume_ml SMALLINT UNSIGNED NOT NULL,
  observacoes TEXT,
  CONSTRAINT fk_doacao_doador FOREIGN KEY (doador_id) REFERENCES doador(id),
  CONSTRAINT ck_vol_coletado CHECK (volume_ml BETWEEN 200 AND 650)
);

CREATE TABLE IF NOT EXISTS exame_laboratorial (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  doacao_id BIGINT UNSIGNED NOT NULL,
  resultado_final ENUM('APROVADA','REPROVADA','QUARENTENA') NOT NULL,
  observacoes TEXT,
  UNIQUE KEY uk_exame_doacao (doacao_id),
  CONSTRAINT fk_exame_doacao FOREIGN KEY (doacao_id) REFERENCES doacao(id)
);

CREATE TABLE IF NOT EXISTS componente_tipo (
  id TINYINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  nome ENUM('HEMACIAS','PLASMA','PLAQUETAS','OUTRO') NOT NULL,
  UNIQUE KEY uk_comp_tipo (nome)
);

CREATE TABLE IF NOT EXISTS bolsa_sangue (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  doacao_id BIGINT UNSIGNED NOT NULL,
  componente_tipo_id TINYINT UNSIGNED NOT NULL,
  tipo_sanguineo_id TINYINT UNSIGNED NOT NULL,
  codigo_barras VARCHAR(50) NOT NULL,
  data_processamento DATETIME NOT NULL,
  validade DATE NOT NULL,
  status ENUM('QUARENTENA','ESTOQUE','RESERVADA','UTILIZADA','DESCARTADA') NOT NULL DEFAULT 'QUARENTENA',
  UNIQUE KEY uk_bolsa_codigo (codigo_barras),
  CONSTRAINT fk_bolsa_doacao FOREIGN KEY (doacao_id) REFERENCES doacao(id),
  CONSTRAINT fk_bolsa_comp_tipo FOREIGN KEY (componente_tipo_id) REFERENCES componente_tipo(id),
  CONSTRAINT fk_bolsa_tipo FOREIGN KEY (tipo_sanguineo_id) REFERENCES tipo_sanguineo(id),
  CONSTRAINT ck_bolsa_validade CHECK (validade >= DATE(data_processamento))
);

CREATE TABLE IF NOT EXISTS transfusao (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  paciente_id INT UNSIGNED NOT NULL,
  bolsa_id BIGINT UNSIGNED NOT NULL,
  data_inicio DATETIME NOT NULL,
  profissional_id INT UNSIGNED NOT NULL,
  volume_transfundido_ml SMALLINT UNSIGNED,
  observacoes TEXT,
  UNIQUE KEY uk_transf_bolsa (bolsa_id),
  CONSTRAINT fk_transf_paciente FOREIGN KEY (paciente_id) REFERENCES paciente(id),
  CONSTRAINT fk_transf_bolsa FOREIGN KEY (bolsa_id) REFERENCES bolsa_sangue(id),
  CONSTRAINT fk_transf_prof FOREIGN KEY (profissional_id) REFERENCES profissional(id)
);

