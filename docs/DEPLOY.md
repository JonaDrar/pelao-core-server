# Despliegue

## 1. Flujo recomendado (txAdmin + recipe de Qbox)

Es la forma moderna y la que menos pasos manuales tiene.

1. En el PC destino: `cp .env.example .env` y rellena los valores
   (sobre todo `LICENSE_KEY` y `FX_ARTIFACT_URL`).
2. `docker compose up -d --build`
3. Mira el PIN de txAdmin: `docker compose logs -f fivem`
4. Abre `http://localhost:40120`, introduce el PIN y crea tu cuenta de admin.
5. Al crear el servidor, elige **"Remote recipe URL"** y pega:
   ```
   https://raw.githubusercontent.com/Qbox-project/txAdminRecipe/main/recipe.yaml
   ```
   txAdmin descargará Qbox, `ox_lib`, `ox_inventory`, `oxmysql`, etc. dentro de
   `server-data/resources/` e importará el SQL en la base de datos.
6. Edita `server-data/server.cfg`: descomenta las líneas `ensure` del framework.
7. Reinicia desde txAdmin. Conéctate con el cliente de FiveM a `IP:30120`.

> El recipe oficial puede cambiar de URL/rama. Verifica en
> <https://github.com/Qbox-project/txAdminRecipe> antes de usarlo.

---

## 2. Conseguir el artefacto de FiveM

`FX_ARTIFACT_URL` debe apuntar al `.tar.xz` de la build de **Linux**:

1. Abre <https://runtime.fivem.net/artifacts/fivem/build_proot_linux/master/>
2. Copia el enlace de la build marcada como **Recommended** (botón derecho → copiar enlace).
   Termina en `.../fx.tar.xz`.
3. Pégalo en `.env`.

---

## 3. Hosting en producción

FiveM va casi todo en **un solo hilo** del game loop, así que prioriza
**frecuencia de CPU (GHz)** sobre número de núcleos.

| Opción | Cuándo elegirla |
|--------|-----------------|
| **VPS de juegos** (Hetzner AX, OVH Game) | Mejor precio/rendimiento para FiveM. Recomendado para empezar. |
| **AWS EC2** (`c7g.large`, `c6i.large`) | Si ya usas AWS o quieres autoescalar varios servicios. Más caro por GHz. |
| **PC propio + túnel** | Solo para pruebas con amigos (abre/redirige el puerto 30120 TCP+UDP). |

### Pasos en un VPS Ubuntu
```bash
# Instalar Docker
curl -fsSL https://get.docker.com | sh
# Clonar el repo, configurar .env y arrancar
git clone <tu-repo> server-pelao && cd server-pelao
cp .env.example .env && nano .env
docker compose up -d --build
```
Abre en el firewall: **30120/tcp**, **30120/udp** y (solo para ti) **40120/tcp**.

### AWS — notas rápidas
- Security Group: inbound 30120 TCP+UDP desde `0.0.0.0/0`; 40120 TCP solo desde tu IP.
- Usa un volumen EBS aparte para `mysql-data` y haz snapshots.
- Vigila el **egress** (tráfico de salida se factura).
