

CREATE DOMAIN celular_co AS VARCHAR(10);

CREATE TYPE estado_afiliado AS ENUM ('activo', 'suspendido', 'retirado');

CREATE TABLE public.plan (
    id_plan INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    precio_mensual NUMERIC(10,2) NOT NULL,
    duracion_meses INTEGER NOT NULL
);

CREATE TABLE public.afiliado (
    Documento VARCHAR(15) PRIMARY KEY,
    Nombre_completo VARCHAR(100) NOT NULL,
    Celular celular_co NOT NULL,
    Fecha_inscripcion DATE DEFAULT CURRENT_DATE,
    Estado estado_afiliado DEFAULT 'activo',
    id_plan INTEGER NOT NULL,
    FOREIGN KEY (id_plan) REFERENCES public.plan(id_plan)
);
