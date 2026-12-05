
CREATE DOMAIN celular_co AS VARCHAR(10);
CREATE DOMAIN correo AS VARCHAR(100);

CREATE TYPE nivel_programa AS ENUM ('técnico', 'tecnólogo', 'especialización');
CREATE TYPE jornada_ficha AS ENUM ('mañana', 'tarde', 'noche', 'mixta');

CREATE TABLE public.programa (
    codigo_programa INTEGER PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nivel nivel_programa NOT NULL,
    duracion_meses INTEGER NOT NULL
);

CREATE TABLE public.ficha (
    numero_ficha INTEGER PRIMARY KEY,
    jornada jornada_ficha NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    codigo_programa INTEGER NOT NULL,
    FOREIGN KEY (codigo_programa) REFERENCES public.programa(codigo_programa)
);

CREATE TABLE public.aprendiz (
    documento VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo correo NOT NULL,
    celular celular_co NOT NULL,
    numero_ficha INTEGER NOT NULL,
    FOREIGN KEY (numero_ficha) REFERENCES public.ficha(numero_ficha)
);

CREATE TABLE public.instructor (
    documento VARCHAR(15) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo correo NOT NULL,
    celular celular_co NOT NULL
);

CREATE TABLE public.asignacion (
    id_asignacion INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    competencia VARCHAR(100) NOT NULL,
    horas_asignadas INTEGER NOT NULL,
    documento_instructor VARCHAR(15) NOT NULL,
    numero_ficha INTEGER NOT NULL,
    FOREIGN KEY (documento_instructor) REFERENCES public.instructor(documento),
    FOREIGN KEY (numero_ficha) REFERENCES public.ficha(numero_ficha),
    UNIQUE (documento_instructor, numero_ficha, competencia)
);
