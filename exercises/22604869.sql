CREATE SCHEMA Discog;
GO

CREATE TABLE Discog.Aluno (
    NumeroAluno INT PRIMARY KEY,
    Nome VARCHAR(100),
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Discog.Curso (
    CodigoCurso INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL
);

CREATE TABLE Discog.Inscricao (
    NumeroAluno INT,
    CodigoCurso INT,
    DataInscricao DATE NOT NULL,

    PRIMARY KEY (NumeroAluno, CodigoCurso),

    FOREIGN KEY (NumeroAluno)
        REFERENCES Discog.Aluno(NumeroAluno)
);

CREATE TABLE Discog.Disciplina (
    CodigoDisciplina VARCHAR(10) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    AreaCientifica VARCHAR(100) NOT NULL
);

CREATE TABLE Discog.Curriculum_Disciplina (
    CodigoCurso INT,
    CodigoDisciplina VARCHAR(10),
    AnoCurricular INT NOT NULL,
    Semestre INT NOT NULL,

    PRIMARY KEY (CodigoCurso, CodigoDisciplina),

    FOREIGN KEY (CodigoCurso)
        REFERENCES Discog.Curso(CodigoCurso),

    FOREIGN KEY (CodigoDisciplina)
        REFERENCES Discog.Disciplina(CodigoDisciplina),

    CHECK (AnoCurricular > 0)
);

CREATE TABLE Discog.Precedencia (
    CodigoDisciplina VARCHAR(10),
    CodigoDisciplinaPrecedente VARCHAR(10),

    PRIMARY KEY (CodigoDisciplina, CodigoDisciplinaPrecedente),

    FOREIGN KEY (CodigoDisciplina)
        REFERENCES Discog.Disciplina(CodigoDisciplina),

    FOREIGN KEY (CodigoDisciplinaPrecedente)
        REFERENCES Discog.Disciplina(CodigoDisciplina)
);

CREATE TABLE Discog.Momento (
    DataMomento DATE,
    Designacao VARCHAR(100),

    PRIMARY KEY (DataMomento, Designacao)
);

CREATE TABLE Discog.Disciplina_Momento (
    CodigoDisciplina VARCHAR(10),
    DataMomento DATE,
    Designacao VARCHAR(100),

    PRIMARY KEY (CodigoDisciplina, DataMomento, Designacao),

    FOREIGN KEY (CodigoDisciplina)
        REFERENCES Discog.Disciplina(CodigoDisciplina),

    FOREIGN KEY (DataMomento, Designacao)
        REFERENCES Discog.Momento(DataMomento, Designacao)
);

CREATE TABLE Discog.Avaliacao (
    CodigoAvaliacao INT IDENTITY(1,1) PRIMARY KEY,
    NumeroAluno INT NOT NULL,
    CodigoCurso INT NOT NULL,
    CodigoDisciplina VARCHAR(10) NOT NULL,
    DataMomento DATE NOT NULL,
    Designacao VARCHAR(100) NOT NULL,
    Peso DECIMAL(5,2) NOT NULL,
    Resultado DECIMAL(4,2) NOT NULL,
    Obrigatoria BIT NOT NULL DEFAULT 1,

    FOREIGN KEY (NumeroAluno, CodigoCurso)
        REFERENCES Discog.Inscricao(NumeroAluno, CodigoCurso),

    FOREIGN KEY (CodigoCurso, CodigoDisciplina)
        REFERENCES Discog.Curriculum_Disciplina
        (CodigoCurso, CodigoDisciplina),

    FOREIGN KEY (CodigoDisciplina, DataMomento, Designacao)
        REFERENCES Discog.Disciplina_Momento
        (CodigoDisciplina, DataMomento, Designacao),

    CHECK (Peso > 0 AND Peso <= 100)
);

CREATE TABLE Discog.Regra_Calculo (
    CodigoCurso INT,
    CodigoDisciplina VARCHAR(10),
    DescricaoRegra VARCHAR(500) NOT NULL,

    PRIMARY KEY (CodigoCurso, CodigoDisciplina),

    FOREIGN KEY (CodigoCurso, CodigoDisciplina)
        REFERENCES Discog.Curriculum_Disciplina
        (CodigoCurso, CodigoDisciplina)
);

CREATE TABLE Discog.Resultado_Final (
    NumeroAluno INT,
    CodigoCurso INT,
    CodigoDisciplina VARCHAR(10),
    ResultadoFinal DECIMAL(4,2) NOT NULL,

    PRIMARY KEY (NumeroAluno, CodigoCurso, CodigoDisciplina),

    FOREIGN KEY (NumeroAluno, CodigoCurso)
        REFERENCES Discog.Inscricao(NumeroAluno, CodigoCurso),

    FOREIGN KEY (CodigoCurso, CodigoDisciplina)
        REFERENCES Discog.Curriculum_Disciplina
        (CodigoCurso, CodigoDisciplina),

    CHECK (ResultadoFinal >= 0 AND ResultadoFinal <= 20)
);

