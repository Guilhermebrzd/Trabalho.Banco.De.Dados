CREATE DATABASE trabalho_transito;


CREATE TABLE Proprietario (
    cpf VARCHAR(11) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);


CREATE TABLE Veiculo (
    placa VARCHAR(7) PRIMARY KEY,
    modelo VARCHAR(50) NOT NULL,
    cor VARCHAR(30) NOT NULL,
    cpf_proprietario VARCHAR(11) NOT NULL,
    CONSTRAINT fk_veiculo_proprietario FOREIGN KEY (cpf_proprietario) 
        REFERENCES Proprietario(cpf) ON DELETE CASCADE
);


CREATE TABLE Agente (
    matricula INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);


CREATE TABLE Infracao (
    codigo INT PRIMARY KEY,
    valor NUMERIC(10, 2) NOT NULL CHECK (valor >= 0)
);


CREATE TABLE Multa (
    id_multa SERIAL PRIMARY KEY,
    data_multa TIMESTAMP NOT NULL,
    local_multa VARCHAR(150) NOT NULL,
    placa_veiculo VARCHAR(7) NOT NULL,
    matricula_agente INT NOT NULL,
    CONSTRAINT fk_multa_veiculo FOREIGN KEY (placa_veiculo) 
        REFERENCES Veiculo(placa),
    CONSTRAINT fk_multa_agente FOREIGN KEY (matricula_agente) 
        REFERENCES Agente(matricula)
);


CREATE TABLE Multa_Infracao (
    id_multa INT,
    codigo_infracao INT,
    PRIMARY KEY (id_multa, codigo_infracao),
    CONSTRAINT fk_item_multa FOREIGN KEY (id_multa) 
        REFERENCES Multa(id_multa) ON DELETE CASCADE,
    CONSTRAINT fk_item_infracao FOREIGN KEY (codigo_infracao) 
        REFERENCES Infracao(codigo)
);







INSERT INTO Proprietario (cpf, nome) VALUES ('12321242398', 'Bárbara Albuquerque');
INSERT INTO Veiculo (placa, modelo, cor, cpf_proprietario) VALUES ('ABC2D23', 'Fiat Uno', 'Rosa', '12321242398');


INSERT INTO Agente (matricula, nome) VALUES (9970, 'Guarda Luis Guilherme');
INSERT INTO Infracao (codigo, valor) VALUES (5011, 293.47); 


INSERT INTO Multa (data_multa, local_multa, placa_veiculo, matricula_agente) 
VALUES (NOW(), 'BR- 230, 1000', 'ABC2D23', 9970);


INSERT INTO Multa_Infracao (id_multa, codigo_infracao) VALUES (2, 5011);










INSERT INTO Proprietario (cpf, nome) VALUES ('12321242398', 'Bárbara Albuquerque');
INSERT INTO Veiculo (placa, modelo, cor, cpf_proprietario) VALUES ('ABC2D23', 'Fiat Uno', 'Rosa', '12321242398');


INSERT INTO Agente (matricula, nome) VALUES (9970, 'Guarda Luis Guilherme');
INSERT INTO Infracao (codigo, valor) VALUES (5011, 293.47); 


INSERT INTO Multa (data_multa, local_multa, placa_veiculo, matricula_agente) 
VALUES (NOW(), 'BR-230, 1000', 'ABC2D23', 9970);


INSERT INTO Multa_Infracao (id_multa, codigo_infracao) 
VALUES (lastval(), 5011);






SELECT 
    m.id_multa AS "Nº Multa",
    m.data_multa AS "Data/Hora",
    p.nome AS "Proprietário",
    v.placa AS "Placa",
    v.modelo AS "Carro",
    i.valor AS "Valor R$",
    a.nome AS "Agente que Aplicou"
FROM Multa m
JOIN Veiculo v ON m.placa_veiculo = v.placa
JOIN Proprietario p ON v.cpf_proprietario = p.cpf
JOIN Agente a ON m.matricula_agente = a.matricula
JOIN Multa_Infracao mi ON m.id_multa = mi.id_multa
JOIN Infracao i ON mi.codigo_infracao = i.codigo;




