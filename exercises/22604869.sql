CREATE SCHEMA Discog;
GO

/* 1. ALUNO - Guarda os dados dos alunos */


CREATE TABLE Discog.Aluno (
    NumeroAluno INT PRIMARY KEY,
    Nome VARCHAR(100),
    Email VARCHAR(100) UNIQUE
);

/* 2. CURSO - Guarda os cursos existentes */

CREATE TABLE Discog.Curso (
    CodigoCurso INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL
);

/* 3. INSCRICAO - Regista os alunos inscritos nos cursos */


CREATE TABLE Discog.Inscricao (
    NumeroAluno INT,
    CodigoCurso INT,
    DataInscricao DATE NOT NULL,

    PRIMARY KEY (NumeroAluno, CodigoCurso),

    FOREIGN KEY (NumeroAluno)
        REFERENCES Discog.Aluno(NumeroAluno)
);

/*4. DISCIPLINA -  Guarda as disciplinas e as suas areas cientificas */

CREATE TABLE Discog.Disciplina (
    CodigoDisciplina VARCHAR(10) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    AreaCientifica VARCHAR(100) NOT NULL
);

/* 5. CURRICULUM_DISCIPLINA - Relaciona os cursos com as disciplinas,
   indicando o ano e o semestre de cada uma */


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

/* 6. PRECEDENCIA - Regista as precedencias entre disciplinas */

CREATE TABLE Discog.Precedencia (
    CodigoDisciplina VARCHAR(10),
    CodigoDisciplinaPrecedente VARCHAR(10),

    PRIMARY KEY (CodigoDisciplina, CodigoDisciplinaPrecedente),

    FOREIGN KEY (CodigoDisciplina)
        REFERENCES Discog.Disciplina(CodigoDisciplina),

    FOREIGN KEY (CodigoDisciplinaPrecedente)
        REFERENCES Discog.Disciplina(CodigoDisciplina)
);

/* 7. MOMENTO - Guarda os momentos de avaliacao */

CREATE TABLE Discog.Momento (
    DataMomento DATE,
    Designacao VARCHAR(100),

    PRIMARY KEY (DataMomento, Designacao)
);

/* 8. DISCIPLINA_MOMENTO - Relaciona as disciplinas com os momentos
   em que sao realizadas as avaliacoes */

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

/* 9. AVALIACAO - Regista as avaliacoes dos alunos e os resultados obtidos */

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

/* 10. REGRA_CALCULO - Guarda as regras de calculo das notas finais */

CREATE TABLE Discog.Regra_Calculo (
    CodigoCurso INT,
    CodigoDisciplina VARCHAR(10),
    DescricaoRegra VARCHAR(500) NOT NULL,

    PRIMARY KEY (CodigoCurso, CodigoDisciplina),

    FOREIGN KEY (CodigoCurso, CodigoDisciplina)
        REFERENCES Discog.Curriculum_Disciplina
        (CodigoCurso, CodigoDisciplina)
);

/* 11. RESULTADO_FINAL - Guarda as notas finais dos alunos
   em cada disciplina */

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

