CREATE DATABASE SistemaBibliotecaDB;


USE SistemaBibliotecaDB;



CREATE TABLE aluno (
    matricula INT PRIMARY KEY IDENTITY (1,1),
    nome VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE, 
    curso VARCHAR(20) NOT NULL,
    telefone VARCHAR(20)
);


CREATE TABLE AUTOR (
    codigo_autor INT PRIMARY KEY IDENTITY (1,1),
    nome VARCHAR(20) NOT NULL,
    nacionalidade VARCHAR(50)
);


CREATE TABLE livro (
    ISBN INT PRIMARY KEY, 
    titulo VARCHAR(30) NOT NULL,
    ano_publicacao DATE, 
    editora VARCHAR(50)
);


CREATE TABLE LIVRO_AUTOR (
    ISBN_livro INT NOT NULL,
    codigo_autor INT NOT NULL,
    PRIMARY KEY (ISBN_livro, codigo_autor),
    FOREIGN KEY (ISBN_livro) REFERENCES livro(ISBN),
    FOREIGN KEY (codigo_autor) REFERENCES AUTOR(codigo_autor)
);


CREATE TABLE EMPRESTIMO (
    id_emprestimo INT PRIMARY KEY IDENTITY (1,1),
    data_emprestimo DATE NOT NULL, 
    data_previstadevolucao DATE NOT NULL,
    data_realdevolucao DATE,
    
    
    matricula INT NOT NULL,
    ISBN INT NOT NULL,
    
    FOREIGN KEY (matricula) REFERENCES aluno(matricula),
    FOREIGN KEY (ISBN) REFERENCES livro(ISBN)
);




INSERT INTO aluno (nome, email, curso, telefone) 
VALUES ('thalisson', 'thalisson@email.com', 'senai-fullstack', '(11) 99999-2222');

INSERT INTO livro (ISBN, titulo, ano_publicacao, editora) 
VALUES (9788576, 'Banco de Dados', '2020-01-01', 'Editora Campus');

INSERT INTO AUTOR (nome, nacionalidade) 
VALUES ('Ronaldinho Gaucho', 'maestro');

INSERT INTO LIVRO_AUTOR (ISBN_livro, codigo_autor) 
VALUES (9788576, 1);


INSERT INTO EMPRESTIMO (data_previstadevolucao, data_realdevolucao, matricula, ISBN) 
VALUES ('2026-07-05', NULL, 1, 9788576);


SELECT 
    aluno.nome AS 'Nome do Aluno', 
    aluno.email AS 'E-mail', 
    aluno.curso AS 'Curso' 
FROM aluno;

SELECT 
    livro.titulo AS 'Título do Livro', 
    livro.ISBN AS 'ISBN', 
    livro.editora AS 'Editora' 
FROM livro;

SELECT 
    AUTOR.nome AS 'Autor', 
    AUTOR.nacionalidade AS 'Nacionalidade' 
FROM AUTOR;


SELECT 
    EMPRESTIMO.id_emprestimo AS 'Nº Empréstimo',
    aluno.nome AS 'Aluno',
    livro.titulo AS 'Livro',
    EMPRESTIMO.data_emprestimo AS 'Data do Empréstimo',
    EMPRESTIMO.data_previstadevolucao AS 'Devolução Prevista'
FROM EMPRESTIMO
INNER JOIN aluno ON EMPRESTIMO.matricula = aluno.matricula
INNER JOIN livro ON EMPRESTIMO.ISBN = livro.ISBN;