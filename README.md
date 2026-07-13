# GymExpert – Sistema Experto Multilenguaje de Entrenamiento y Nutrición

![React](https://img.shields.io/badge/react-%2320232a.svg?style=for-the-badge&logo=react&logoColor=%2361DAFB)
![Python](https://img.shields.io/badge/python-3670A0?style=for-the-badge&logo=python&logoColor=ffdd54)
![FastAPI](https://img.shields.io/badge/FastAPI-005571?style=for-the-badge&logo=fastapi)
![Scala](https://img.shields.io/badge/scala-%23DC322F.svg?style=for-the-badge&logo=scala&logoColor=white)
![Prolog](https://img.shields.io/badge/Prolog-000000?style=for-the-badge&logo=prolog&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/postgresql-4169e1?style=for-the-badge&logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/docker-%230db7ed.svg?style=for-the-badge&logo=docker&logoColor=white)

## Descripción

**GymExpert** es un sistema web avanzado que utiliza un motor de inferencia e Inteligencia Artificial para generar rutinas de entrenamiento y planes nutricionales totalmente personalizados. Su principal innovación radica en su arquitectura **multilenguaje**, combinando la velocidad de React en el frontend con un backend potente que integra reglas lógicas en Prolog, procesamiento en Scala y una API robusta en Python.

## Tecnologías Utilizadas

### Frontend
- **Librería**: React 18 + Vite
- **Estilos**: Vanilla CSS moderno / Tailwind CSS (Dark Mode, UI Premium)
- **Cliente HTTP**: Axios

### Backend (Arquitectura Multilenguaje)
- **API Principal**: Python 3.11 (FastAPI)
- **Motor de Inferencia**: SWI-Prolog (Base de conocimiento y reglas deductivas)
- **Generación Algorítmica**: Scala 2.13 (Procesamiento de datos)
- **Base de Datos**: PostgreSQL (vía Supabase)
- **Despliegue**: Docker (Contenedor unificado para Python, Java/Scala y Prolog)

### Características Técnicas
- Interacción asíncrona entre micro-módulos (Python invoca binarios de Scala y scripts de Prolog).
- Motor deductivo en Prolog basado en variables reales (IMC, somatotipo, nivel, edad).
- Fallbacks dinámicos en Python por si el motor lógico principal falla.
- Seguridad con JWT para sesiones y encriptación de contraseñas (BCrypt).

## Características Principales

- **Motor Inteligente**: Analiza más de 25 combinaciones físicas para determinar la rutina perfecta.
- **Rutinas Dinámicas**: Generación de 5 tipos diferentes de rutinas (Fullbody, PPL, Torso/Pierna, Upper/Lower, Especializada) según la disponibilidad del usuario.
- **Seguimiento y Perfil**: Dashboard personal con almacenamiento de historial y gráficos de progreso.
- **Seguridad y Privacidad**: Autenticación segura y perfiles protegidos.
- **Interfaz Premium**: Diseño responsivo y oscuro, centrado en la experiencia de usuario (UX).

## Estructura de la Base de Datos (PostgreSQL)

La base de datos incluye las siguientes tablas principales:
- **usuarios**: Gestión de acceso, emails y contraseñas.
- **perfiles**: Información biométrica del usuario (peso, altura, nivel, objetivo).
- **rutinas**: Catálogo y registro de rutinas generadas por la IA.
- **historial**: Evolución de métricas y entrenamientos a lo largo del tiempo.

## Instalación y Despliegue Local

### Requisitos Previos
- Docker
- Node.js 18+ (para el frontend)

### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/javichorbb/gym-ai-system.git
   cd gym-ai-system
   ```

2. **Configurar el Frontend**
   ```bash
   cd frontend
   npm install
   npm run dev
   ```

3. **Configurar el Backend con Docker**
   Para levantar el backend con todas sus dependencias (Java, SWI-Prolog y Python):
   ```bash
   docker build -t gym-ai-backend .
   docker run -p 8080:8080 gym-ai-backend
   ```
   *(Nota: Se requieren configurar las variables de entorno de BD en el servidor para conectar a PostgreSQL).*

## Estructura del Proyecto

```
gym-ai-system/
├── frontend/                 # Aplicación React + Vite
│   ├── src/
│   │   ├── components/       # Componentes visuales
│   │   ├── pages/            # Vistas principales (Login, Dashboard)
│   │   ├── services/         # Integración con API (Axios)
│   └── vite.config.js
├── backend/
│   ├── python/               # API FastAPI principal
│   │   ├── main.py           # Entrypoint
│   │   ├── integracion_prolog.py # Puente Python -> Prolog
│   │   └── integracion_scala.py  # Puente Python -> Scala
│   ├── prolog/               # Motor Lógico y Reglas
│   │   ├── hechos.pl         # Base de conocimientos
│   │   └── reglas.pl         # Reglas deductivas
│   └── scala/                # Generador Algorítmico
│       ├── RutinaGenerator.scala
│       └── target/           # Archivos compilados (.jar)
├── database/                 # Scripts SQL iniciales
├── Dockerfile                # Configuración de despliegue unificado
└── README.md
```

## Próximas Mejoras
- [ ] Integración de módulo específico de nutrición con cálculo de macros.
- [ ] Soporte de notificaciones push para recordatorios de entrenamiento.
- [ ] Exportación de rutinas generadas a formato PDF.
