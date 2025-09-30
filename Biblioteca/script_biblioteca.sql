 CREATE DATABASE biblioteca;
USE biblioteca;

-- Tabela Autor
CREATE TABLE autor (
    idAutor INT AUTO_INCREMENT PRIMARY KEY,
    nome_autor VARCHAR(45)
);

-- Tabela Editora
CREATE TABLE editora (
    idEditora INT AUTO_INCREMENT PRIMARY KEY,
    nome_editora VARCHAR(45),
    endereco_idEndereco INT
);

-- Tabela Endereco
CREATE TABLE endereco (
    idEndereco INT AUTO_INCREMENT PRIMARY KEY,
    cep VARCHAR(10),
    rua VARCHAR(50),
    cidade VARCHAR(50),
    estado VARCHAR(50),
    pais VARCHAR(50),
    bairro VARCHAR(50),
    numero_rua INT
);

-- Tabela Funcionario
CREATE TABLE funcionario (
    idFuncionario INT AUTO_INCREMENT PRIMARY KEY,
    nome_funcionario VARCHAR(45),
    cargo VARCHAR(45),
    email VARCHAR(50),
    telefone VARCHAR(45),
    endereco_idEndereco INT,
    reserva_idReserva INT,
    FOREIGN KEY (endereco_idEndereco) REFERENCES endereco(idEndereco),
    FOREIGN KEY (reserva_idReserva) REFERENCES reserva(idReserva)
);

-- Tabela Livro
CREATE TABLE livro (
    idLivro INT AUTO_INCREMENT PRIMARY KEY,
    nome_livro VARCHAR(45),
    data_lancamento DATE,
    genero VARCHAR(45),
    autor_idAutor INT,
    funcionario_idFuncionario INT,
    editora_idEditora INT,
    FOREIGN KEY (autor_idAutor) REFERENCES autor(idAutor),
    FOREIGN KEY (funcionario_idFuncionario) REFERENCES funcionario(idFuncionario),
    FOREIGN KEY (editora_idEditora) REFERENCES editora(idEditora)
);

-- Tabela Usuario
CREATE TABLE usuario (
    idUsuario INT AUTO_INCREMENT PRIMARY KEY,
    nome_usuario VARCHAR(45),
    telefone VARCHAR(45),
    email VARCHAR(50),
    cpf VARCHAR(45),
    endereco_idEndereco INT,
    tipo_usuario ENUM('aluno','professor','outro'),
    reserva_idReserva INT,
    FOREIGN KEY (endereco_idEndereco) REFERENCES endereco(idEndereco),
    FOREIGN KEY (reserva_idReserva) REFERENCES reserva(idReserva)
);

-- Tabela Reserva
CREATE TABLE reserva (
    idReserva INT AUTO_INCREMENT PRIMARY KEY,
    data_reserva DATE,
    status VARCHAR(45)
);

-- Tabela Emprestimo
CREATE TABLE emprestimo (
    idEmprestimo INT AUTO_INCREMENT PRIMARY KEY,
    data_emprestimo DATE,
    data_devolucao DATE,
    status VARCHAR(45),
    usuario_idUsuario INT,
    livro_idLivro INT,
    livro_autor_idAutor INT,
    livro_funcionario_idFuncionario INT,
    livro_editora_idEditora INT,
    FOREIGN KEY (usuario_idUsuario) REFERENCES usuario(idUsuario),
    FOREIGN KEY (livro_idLivro) REFERENCES livro(idLivro),
    FOREIGN KEY (livro_autor_idAutor) REFERENCES autor(idAutor),
    FOREIGN KEY (livro_funcionario_idFuncionario) REFERENCES funcionario(idFuncionario),
    FOREIGN KEY (livro_editora_idEditora) REFERENCES editora(idEditora)
);

-- Tabela Multa
CREATE TABLE multa (
    idMulta INT AUTO_INCREMENT PRIMARY KEY,
    valor INT,
    data_multa DATE,
    status VARCHAR(45),
    data_pagamento DATE,
    emprestimo_idEmprestimo INT,
    emprestimo_livro_idLivro INT,
    emprestimo_livro_autor_idAutor INT,
    emprestimo_livro_funcionario_idFuncionario INT,
    emprestimo_livro_editora_idEditora INT,
    FOREIGN KEY (emprestimo_idEmprestimo) REFERENCES emprestimo(idEmprestimo),
    FOREIGN KEY (emprestimo_livro_idLivro) REFERENCES livro(idLivro),
    FOREIGN KEY (emprestimo_livro_autor_idAutor) REFERENCES autor(idAutor),
    FOREIGN KEY (emprestimo_livro_funcionario_idFuncionario) REFERENCES funcionario(idFuncionario),
    FOREIGN KEY (emprestimo_livro_editora_idEditora) REFERENCES editora(idEditora)
);

-- Tabela Exemplares
CREATE TABLE exemplares (
    idExemplares INT AUTO_INCREMENT PRIMARY KEY,
    status VARCHAR(45),
    quantidade INT,
    emprestimo_idEmprestimo INT,
    emprestimo_livro_idLivro INT,
    emprestimo_livro_autor_idAutor INT,
    emprestimo_livro_funcionario_idFuncionario INT,
    emprestimo_livro_editora_idEditora INT,
    FOREIGN KEY (emprestimo_idEmprestimo) REFERENCES emprestimo(idEmprestimo),
    FOREIGN KEY (emprestimo_livro_idLivro) REFERENCES livro(idLivro),
    FOREIGN KEY (emprestimo_livro_autor_idAutor) REFERENCES autor(idAutor),
    FOREIGN KEY (emprestimo_livro_funcionario_idFuncionario) REFERENCES funcionario(idFuncionario),
    FOREIGN KEY (emprestimo_livro_editora_idEditora) REFERENCES editora(idEditora)
);

-- Tabela Status Livro
CREATE TABLE status_livro (
    idStatus_livro INT AUTO_INCREMENT PRIMARY KEY,
    status ENUM('disponível','emprestado','reservado','danificado'),
    livro_idLivro INT,
    livro_autor_idAutor INT,
    livro_funcionario_idFuncionario INT,
    livro_editora_idEditora INT,
    emprestimo_idEmprestimo INT,
    emprestimo_livro_idLivro INT,
    emprestimo_livro_autor_idAutor INT,
    emprestimo_livro_funcionario_idFuncionario INT,
    emprestimo_livro_editora_idEditora INT,
    reserva_idReserva INT,
    FOREIGN KEY (livro_idLivro) REFERENCES livro(idLivro),
    FOREIGN KEY (livro_autor_idAutor) REFERENCES autor(idAutor),
    FOREIGN KEY (livro_funcionario_idFuncionario) REFERENCES funcionario(idFuncionario),
    FOREIGN KEY (livro_editora_idEditora) REFERENCES editora(idEditora),
    FOREIGN KEY (emprestimo_idEmprestimo) REFERENCES emprestimo(idEmprestimo),
    FOREIGN KEY (emprestimo_livro_idLivro) REFERENCES livro(idLivro),
    FOREIGN KEY (emprestimo_livro_autor_idAutor) REFERENCES autor(idAutor),
    FOREIGN KEY (emprestimo_livro_funcionario_idFuncionario) REFERENCES funcionario(idFuncionario),
    FOREIGN KEY (emprestimo_livro_editora_idEditora) REFERENCES editora(idEditora),
    FOREIGN KEY (reserva_idReserva) REFERENCES reserva(idReserva)
);
-- ENDERECO
INSERT INTO endereco (cep, rua, cidade, estado, pais, bairro, numero_rua) VALUES
('12345-001','Rua A','CidadeX','SP','Brasil','Bairro1',100),
('12345-002','Rua B','CidadeY','RJ','Brasil','Bairro2',200),
('12345-003','Rua C','CidadeZ','MG','Brasil','Bairro3',300),
('12345-004','Rua D','CidadeW','BA','Brasil','Bairro4',400),
('12345-005','Rua E','CidadeV','RS','Brasil','Bairro5',500),
('12345-006','Rua F','CidadeU','PR','Brasil','Bairro6',600),
('12345-007','Rua G','CidadeT','SC','Brasil','Bairro7',700),
('12345-008','Rua H','CidadeS','PE','Brasil','Bairro8',800),
('12345-009','Rua I','CidadeR','CE','Brasil','Bairro9',900),
('12345-010','Rua J','CidadeQ','AM','Brasil','Bairro10',1000);

-- AUTORES
INSERT INTO autor (nome_autor) VALUES
('Machado de Assis'),('Clarice Lispector'),('José de Alencar'),('Jorge Amado'),
('Paulo Coelho'),('Graciliano Ramos'),('Carlos Drummond de Andrade'),('Manoel de Barros'),
('Érico Veríssimo'),('Cecília Meireles');

-- EDITORAS 
INSERT INTO editora (nome_editora, endereco_idEndereco) VALUES
('Editora Alpha',1),('Editora Beta',2),('Editora Gamma',3),('Editora Delta',4),
('Editora Epsilon',5),('Editora Zeta',6),('Editora Eta',7),('Editora Theta',8),
('Editora Iota',9),('Editora Kappa',10);

-- FUNCIONÁRIOS 
INSERT INTO funcionario (nome_funcionario, cargo, email, telefone, endereco_idEndereco, reserva_idReserva) VALUES
('João Silva','Bibliotecário','joao1@biblioteca.com','1111-0001',1,NULL),
('Maria Souza','Auxiliar','maria1@biblioteca.com','1111-0002',2,NULL),
('Carlos Lima','Bibliotecário','carlos1@biblioteca.com','1111-0003',3,NULL),
('Ana Paula','Auxiliar','ana1@biblioteca.com','1111-0004',4,NULL),
('Pedro Santos','Bibliotecário','pedro1@biblioteca.com','1111-0005',5,NULL),
('Mariana Rocha','Auxiliar','mariana1@biblioteca.com','1111-0006',6,NULL),
('Lucas Pinto','Bibliotecário','lucas1@biblioteca.com','1111-0007',7,NULL),
('Fernanda Costa','Auxiliar','fernanda1@biblioteca.com','1111-0008',8,NULL),
('Rafael Alves','Bibliotecário','rafael1@biblioteca.com','1111-0009',9,NULL),
('Juliana Dias','Auxiliar','juliana1@biblioteca.com','1111-0010',10,NULL);

--  USUÁRIOS 
INSERT INTO usuario (nome_usuario, telefone, email, cpf, endereco_idEndereco, tipo_usuario, reserva_idReserva) VALUES
('Aluno1','3333-0001','aluno1@email.com','111.111.111-01',1,'aluno',NULL),
('Aluno2','3333-0002','aluno2@email.com','111.111.111-02',2,'aluno',NULL),
('Aluno3','3333-0003','aluno3@email.com','111.111.111-03',3,'aluno',NULL),
('Aluno4','3333-0004','aluno4@email.com','111.111.111-04',4,'aluno',NULL),
('Professor1','3333-0005','prof1@email.com','111.111.111-05',5,'professor',NULL),
('Professor2','3333-0006','prof2@email.com','111.111.111-06',6,'professor',NULL),
('Outro1','3333-0007','outro1@email.com','111.111.111-07',7,'outro',NULL),
('Outro2','3333-0008','outro2@email.com','111.111.111-08',8,'outro',NULL),
('Aluno5','3333-0009','aluno5@email.com','111.111.111-09',9,'aluno',NULL),
('Professor3','3333-0010','prof3@email.com','111.111.111-10',10,'professor',NULL);

-- RESERVAS 
INSERT INTO reserva (data_reserva, status) VALUES
('2025-10-01','ativa'),('2025-10-02','ativa'),('2025-10-03','ativa'),('2025-10-04','cancelada'),
('2025-10-05','ativa'),('2025-10-06','cancelada'),('2025-10-07','ativa'),('2025-10-08','cancelada'),
('2025-10-09','ativa'),('2025-10-10','ativa');

-- LIVROS 
INSERT INTO livro (nome_livro, data_lancamento, genero, autor_idAutor, funcionario_idFuncionario, editora_idEditora) VALUES
('Dom Casmurro','1899-01-01','Romance',1,1,1),
('A Hora da Estrela','1977-01-01','Romance',2,2,2),
('O Guarani','1857-01-01','Romance',3,3,3),
('Gabriela, Cravo e Canela','1958-01-01','Romance',4,4,4),
('O Alquimista','1988-01-01','Ficção',5,5,5),
('Vidas Secas','1938-01-01','Romance',6,6,6),
('Alguma Poesia','1930-01-01','Poesia',7,7,7),
('Livro de Bordo','1990-01-01','Poesia',8,8,8),
('O Tempo e o Vento','1949-01-01','Romance',9,9,9),
('Ou Isto ou Aquilo','1964-01-01','Poesia',10,10,10);

--  EMPRÉSTIMOS 
INSERT INTO emprestimo (data_emprestimo, data_devolucao, status, usuario_idUsuario, livro_idLivro, livro_autor_idAutor, livro_funcionario_idFuncionario, livro_editora_idEditora) VALUES
('2025-09-25','2025-10-02','ativo',1,1,1,1,1),
('2025-09-26','2025-10-03','ativo',2,2,2,2,2),
('2025-09-27','2025-10-04','ativo',3,3,3,3,3),
('2025-09-28','2025-10-05','ativo',4,4,4,4,4),
('2025-09-29','2025-10-06','ativo',5,5,5,5,5),
('2025-09-30','2025-10-07','ativo',6,6,6,6,6),
('2025-10-01','2025-10-08','ativo',7,7,7,7,7),
('2025-10-02','2025-10-09','ativo',8,8,8,8,8),
('2025-10-03','2025-10-10','ativo',9,9,9,9,9),
('2025-10-04','2025-10-11','ativo',10,10,10,10,10);

-- MULTAS
INSERT INTO multa (valor, data_multa, status, data_pagamento, emprestimo_idEmprestimo, emprestimo_livro_idLivro, emprestimo_livro_autor_idAutor, emprestimo_livro_funcionario_idFuncionario, emprestimo_livro_editora_idEditora) VALUES
(50,'2025-10-03','pendente',NULL,1,1,1,1,1),
(30,'2025-10-04','paga','2025-10-05',2,2,2,2,2),
(20,'2025-10-05','pendente',NULL,3,3,3,3,3),
(40,'2025-10-06','paga','2025-10-07',4,4,4,4,4),
(35,'2025-10-07','pendente',NULL,5,5,5,5,5),
(45,'2025-10-08','paga','2025-10-09',6,6,6,6,6),
(25,'2025-10-09','pendente',NULL,7,7,7,7,7),
(60,'2025-10-10','paga','2025-10-11',8,8,8,8,8),
(55,'2025-10-11','pendente',NULL,9,9,9,9,9),
(65,'2025-10-12','paga','2025-10-13',10,10,10,10,10);

--  EXEMPLARES 
INSERT INTO exemplares (status, quantidade, emprestimo_idEmprestimo, emprestimo_livro_idLivro, emprestimo_livro_autor_idAutor, emprestimo_livro_funcionario_idFuncionario, emprestimo_livro_editora_idEditora) VALUES
('disponível',3,1,1,1,1,1),
('emprestado',2,2,2,2,2,2),
('disponível',4,3,3,3,3,3),
('emprestado',1,4,4,4,4,4),
('disponível',5,5,5,5,5,5),
('emprestado',2,6,6,6,6,6),
('disponível',3,7,7,7,7,7),
('emprestado',1,8,8,8,8,8),
('disponível',2,9,9,9,9,9),
('emprestado',4,10,10,10,10,10);

-- STATUS LIVROS 
INSERT INTO status_livro (status, livro_idLivro, livro_autor_idAutor, livro_funcionario_idFuncionario, livro_editora_idEditora, emprestimo_idEmprestimo, emprestimo_livro_idLivro, emprestimo_livro_autor_idAutor, emprestimo_livro_funcionario_idFuncionario, emprestimo_livro_editora_idEditora, reserva_idReserva) VALUES
('disponível',1,1,1,1,NULL,NULL,NULL,NULL,NULL,1),
('emprestado',2,2,2,2,2,2,2,2,2,2),
('disponível',3,3,3,3,NULL,NULL,NULL,NULL,NULL,3),
('emprestado',4,4,4,4,4,4,4,4,4,4),
('disponível',5,5,5,5,NULL,NULL,NULL,NULL,NULL,5),
('emprestado',6,6,6,6,6,6,6,6,6,6),
('disponível',7,7,7,7,NULL,NULL,NULL,NULL,NULL,7),
('emprestado',8,8,8,8,8,8,8,8,8,8),
('disponível',9,9,9,9,NULL,NULL,NULL,NULL,NULL,9),
('emprestado',10,10,10,10,10,10,10,10,10,10);

UPDATE livro SET nome_livro = 'Dom Casmurro - Edição Especial' WHERE idLivro = 1;
UPDATE usuario SET tipo_usuario = 'professor' WHERE idUsuario = 1;

DELETE FROM multa WHERE idMulta = 1;
DELETE FROM emprestimo WHERE idEmprestimo = 10;

SELECT * FROM livro;
