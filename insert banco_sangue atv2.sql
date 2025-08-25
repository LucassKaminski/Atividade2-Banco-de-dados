USE banco_sangue;

INSERT INTO tipo_sanguineo (abo, rh) VALUES
('A','+'), ('A','-'),
('B','+'), ('B','-'),
('AB','+'), ('AB','-'),
('O','+'), ('O','-');

INSERT INTO compatibilidade (doador_tipo_id, receptor_tipo_id) VALUES
(1,1),(1,5),(1,7),
(2,2),(2,6),(2,8),
(7,7),(7,5),(7,1);

INSERT INTO pessoa (nome, cpf, data_nascimento, telefone) VALUES
('João Silva','11111111111','1990-05-10','11999990001'),
('Maria Souza','22222222222','1985-07-21','11999990002'),
('Pedro Oliveira','33333333333','1992-11-15','11999990003'),
('Ana Santos','44444444444','1998-02-03','11999990004'),
('Lucas Pereira','55555555555','1980-06-19','11999990005'),
('Juliana Costa','66666666666','1995-09-25','11999990006'),
('Carlos Almeida','77777777777','1978-01-12','11999990007'),
('Fernanda Rocha','88888888888','1999-12-30','11999990008'),
('Rafael Martins','99999999999','2000-03-17','11999990009'),
('Paula Mendes','10101010101','1987-08-08','11999990010'),
('Tiago Ramos','12121212121','1993-04-14','11999990011'),
('Camila Lopes','13131313131','1991-05-05','11999990012'),
('Marcos Silva','14141414141','1982-06-22','11999990013'),
('Aline Ferreira','15151515151','1997-09-09','11999990014'),
('Roberto Lima','16161616161','1975-10-18','11999990015'),
('Carolina Duarte','17171717171','2001-11-11','11999990016'),
('Ricardo Barbosa','18181818181','1988-12-01','11999990017'),
('Priscila Nunes','19191919191','1994-07-27','11999990018'),
('Eduardo Gomes','20202020202','1986-03-13','11999990019'),
('Tatiane Araujo','21212121212','1999-09-23','11999990020');

INSERT INTO doador (pessoa_id, tipo_sanguineo_id, peso_kg) VALUES
(1,1,72.5),
(2,2,60.0),
(3,7,80.0),
(4,5,55.5),
(5,3,90.2),
(6,8,62.0),
(7,1,70.0),
(8,4,68.3);

INSERT INTO paciente (pessoa_id, tipo_sanguineo_id) VALUES
(9,1),
(10,2),
(11,7),
(12,5),
(13,3),
(14,8);

INSERT INTO profissional (pessoa_id, cargo) VALUES
(15,'Médico'),
(16,'Enfermeira'),
(17,'Técnico de Enfermagem'),
(18,'Recepcionista'),
(19,'Médico'),
(20,'Biomédica');

INSERT INTO doacao (doador_id, data_coleta, volume_ml, observacoes) VALUES
(1,'2025-01-10 09:00:00',450,'Primeira doação'),
(2,'2025-01-12 10:30:00',500,''),
(3,'2025-01-15 08:45:00',480,'Doador saudável'),
(4,'2025-01-20 14:10:00',460,''),
(5,'2025-01-25 09:50:00',500,'Boa coleta'),
(6,'2025-02-01 11:00:00',470,''),
(7,'2025-02-05 15:20:00',490,'Sem intercorrências'),
(8,'2025-02-08 13:40:00',450,'');

INSERT INTO exame_laboratorial (doacao_id, resultado_final, observacoes) VALUES
(1,'APROVADA',''),
(2,'APROVADA',''),
(3,'REPROVADA','Hemoglobina baixa'),
(4,'APROVADA',''),
(5,'APROVADA',''),
(6,'QUARENTENA','Resultado pendente'),
(7,'APROVADA',''),
(8,'APROVADA','');

INSERT INTO componente_tipo (nome) VALUES
('HEMACIAS'),
('PLASMA'),
('PLAQUETAS'),
('OUTRO');

INSERT INTO bolsa_sangue (doacao_id, componente_tipo_id, tipo_sanguineo_id, codigo_barras, data_processamento, validade, status) VALUES
(1,1,1,'BOLSA001','2025-01-10 12:00:00','2025-04-10','ESTOQUE'),
(2,2,2,'BOLSA002','2025-01-12 13:00:00','2025-04-12','ESTOQUE'),
(3,3,7,'BOLSA003','2025-01-15 12:30:00','2025-04-15','DESCARTADA'),
(4,1,5,'BOLSA004','2025-01-20 16:00:00','2025-04-20','RESERVADA'),
(5,2,3,'BOLSA005','2025-01-25 12:00:00','2025-04-25','ESTOQUE'),
(6,1,8,'BOLSA006','2025-02-01 14:00:00','2025-05-01','QUARENTENA'),
(7,2,1,'BOLSA007','2025-02-05 18:00:00','2025-05-05','ESTOQUE'),
(8,3,4,'BOLSA008','2025-02-08 16:30:00','2025-05-08','UTILIZADA');

INSERT INTO transfusao (paciente_id, bolsa_id, data_inicio, profissional_id, volume_transfundido_ml, observacoes) VALUES
(1,8,'2025-02-10 09:00:00',1,400,'Paciente respondeu bem'),
(2,4,'2025-02-12 10:00:00',2,450,''),
(3,2,'2025-02-15 11:30:00',3,300,'Pequena reação'),
(4,1,'2025-02-20 14:15:00',5,420,'Tudo certo');

