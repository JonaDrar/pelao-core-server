# server-pelao 🎮

Servidor de **GTA V Roleplay** moderno sobre **FiveM + Qbox** (framework basado en `ox_lib` / `ox_inventory` / `oxmysql`).

Este repositorio es **ligero**: contiene solo el código de tu servidor (configs, recursos propios, infraestructura).
Todo lo pesado (el artefacto de FiveM ~varios GB, MySQL, y los recursos de Qbox) se descarga **en el PC donde vas a ejecutar**, no aquí.

> Pensado para: desarrollar en una máquina (incluso con poco disco) y ejecutar en otro PC / VPS con Docker.

---

## 📦 Stack

| Componente   | Qué es                                                              |
|--------------|--------------------------------------------------------------------|
| **FiveM**    | Plataforma de multijugador para GTA V (servidor + cliente)         |
| **Qbox**     | Framework de roleplay moderno (sucesor de QBCore, base `ox_*`)     |
| **MySQL 8**  | Base de datos (vía `oxmysql`)                                       |
| **txAdmin**  | Panel web de administración (incluido en el artefacto de FiveM)    |
| **Docker**   | Empaqueta y ejecuta todo de forma reproducible                     |

---

## 🚀 Puesta en marcha (en el PC que EJECUTA el servidor)

Requisitos en ese PC: **Docker + Docker Compose** y **~10 GB libres**.

```bash
# 1. Clona o copia este repo
git clone <tu-repo> server-pelao && cd server-pelao

# 2. Configura tus variables
cp .env.example .env
# edita .env: pon una contraseña de DB, tu licenseKey de Cfx, etc.

# 3. Levanta todo (descarga el artefacto de FiveM la primera vez)
docker compose up -d

# 4. Abre txAdmin para terminar la instalación de Qbox
#    http://localhost:40120  (te dará un PIN en los logs la primera vez)
docker compose logs -f fivem
```

En txAdmin, al crear el servidor elige **"Remote recipe"** y pega el recipe de Qbox
(ver `docs/DEPLOY.md`). Eso instala automáticamente Qbox y sus dependencias en `server-data/resources/`.

---

## 🔑 Antes que nada: licencia de Cfx (gratis)

Aún no tienes key. Sácala así:

1. Entra a <https://portal.cfx.re/> e inicia sesión (o crea cuenta).
2. Ve a **Server Keys** → **+ New** → tipo de IP **Dynamic** (para casa) y crea la key.
3. Copia la key (`cfxk_...`) y pégala en tu archivo `.env` como `LICENSE_KEY=`.

⚠️ **Nunca** subas la key al repo. Va solo en `.env` (ignorado por git).

---

## 🗂️ Estructura

```
server-pelao/
├── docker-compose.yml        # MySQL + servidor FiveM
├── Dockerfile                # imagen del servidor (descarga el artefacto)
├── .env.example              # plantilla de variables (copiar a .env)
├── scripts/
│   └── setup.sh              # bootstrap alternativo sin txAdmin
├── server-data/
│   ├── server.cfg            # configuración del servidor
│   ├── cache/                # (ignorado) cache en runtime
│   └── resources/
│       ├── [qbox]/           # (ignorado) framework, se instala en destino
│       └── [local]/
│           └── pelao_core/   # 👈 TU recurso de ejemplo (sí versionado)
└── docs/
    └── DEPLOY.md             # guía de despliegue (Docker / VPS / AWS)
```

Tu código propio vive en `server-data/resources/[local]/`. El framework Qbox va en
`[qbox]/` y **no se versiona** (se reinstala en cada máquina).

---

## 💻 Desarrollo en este Mac (M1) con poco disco

No hace falta ejecutar el servidor aquí. Edita los recursos en `[local]/`, prueba la
sintaxis y sube los cambios. El servidor real corre en el otro PC.

Para probar de verdad necesitas el cliente de FiveM (solo Windows) conectándose al
servidor del otro PC.

---

## 🌍 ¿Dónde hostear en producción?

Ver `docs/DEPLOY.md`. Resumen: para FiveM importa el **rendimiento single-core (GHz)**,
así que un **VPS de juegos** (Hetzner, OVH Game) suele rendir mejor por el precio que AWS.
AWS (EC2 `c7g`/`c6i`) es válido si ya manejas ese ecosistema.
