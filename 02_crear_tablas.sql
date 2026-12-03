-- CREATE DATABASE IF NOT EXISTS Universidad_Normalizada;
USE Universidad_Normalizada;

-- Tabla de departamentos
CREATE TABLE Departamento (
    DepartamentoID INT AUTO_INCREMENT PRIMARY KEY,
    NombreDepartamento VARCHAR(100) NOT NULL UNIQUE
);

-- Tabla de profesores
CREATE TABLE Profesor (
    ProfesorID INT PRIMARY KEY,
    NombreProfesor VARCHAR(100) NOT NULL,
    DepartamentoID INT NOT NULL,
    CONSTRAINT fk_profesor_departamento
        FOREIGN KEY (DepartamentoID)
        REFERENCES Departamento(DepartamentoID)
);

-- Tabla de estudiantes
CREATE TABLE Estudiante (
    EstudianteID INT PRIMARY KEY,
    NombreEstudiante VARCHAR(100) NOT NULL
);

-- Tabla de cursos
CREATE TABLE Curso (
    CursoID INT PRIMARY KEY,
    NombreCurso VARCHAR(100) NOT NULL,
    ProfesorID INT NOT NULL,
    CONSTRAINT fk_curso_profesor
        FOREIGN KEY (ProfesorID)
        REFERENCES Profesor(ProfesorID)
);

-- Tabla intermedia para la relación muchos a muchos
-- entre estudiantes y cursos
CREATE TABLE Matricula (
    EstudianteID INT NOT NULL,
    CursoID INT NOT NULL,
    PRIMARY KEY (EstudianteID, CursoID),
    CONSTRAINT fk_matricula_estudiante
        FOREIGN KEY (EstudianteID)
        REFERENCES Estudiante(EstudianteID),
    CONSTRAINT fk_matricula_curso
        FOREIGN KEY (CursoID)
        REFERENCES Curso(CursoID)
);
