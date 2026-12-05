

CREATE DOMAIN documento_co AS VARCHAR(10);
CREATE DOMAIN celular_co AS VARCHAR(10);
CREATE DOMAIN correo AS VARCHAR(100);

CREATE TYPE estado_cita AS ENUM ('programada', 'atendida', 'cancelada', 'no asistió');
CREATE TYPE especie_mascota AS ENUM ('perro', 'gato', 'ave', 'roedor', 'otro');

CREATE TABLE public.propietario (
    documento documento_co PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    celular celular_co NOT NULL,
    correo correo NOT NULL
);

CREATE TABLE public.mascota (
    id_mascota INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    especie especie_mascota NOT NULL,
    raza VARCHAR(50),
    fecha_nacimiento DATE,
    peso NUMERIC(6,2),
    documento_propietario documento_co NOT NULL,
    FOREIGN KEY (documento_propietario) REFERENCES public.propietario(documento)
);

CREATE TABLE public.veterinario (
    documento documento_co PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tarjeta_profesional VARCHAR(30) NOT NULL UNIQUE,
    celular celular_co NOT NULL,
    correo correo NOT NULL
);

CREATE TABLE public.especialidad (
    id_especialidad INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL
);

CREATE TABLE public.veterinario_especialidad (
    documento_veterinario documento_co NOT NULL,
    id_especialidad INTEGER NOT NULL,
    PRIMARY KEY (documento_veterinario, id_especialidad),
    FOREIGN KEY (documento_veterinario) REFERENCES public.veterinario(documento),
    FOREIGN KEY (id_especialidad) REFERENCES public.especialidad(id_especialidad)
);

CREATE TABLE public.cita (
    id_cita INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    motivo VARCHAR(200) NOT NULL,
    costo NUMERIC(10,2) NOT NULL,
    estado estado_cita NOT NULL,
    id_mascota INTEGER NOT NULL,
    documento_veterinario documento_co NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES public.mascota(id_mascota),
    FOREIGN KEY (documento_veterinario) REFERENCES public.veterinario(documento),
    UNIQUE (documento_veterinario, fecha, hora)
);

CREATE TABLE public.medicamento (
    id_medicamento INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE public.formula (
    id_formula INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dosis VARCHAR(100) NOT NULL,
    dias_tratamiento INTEGER NOT NULL,
    id_cita INTEGER NOT NULL,
    id_medicamento INTEGER NOT NULL,
    FOREIGN KEY (id_cita) REFERENCES public.cita(id_cita),
    FOREIGN KEY (id_medicamento) REFERENCES public.medicamento(id_medicamento)
);
