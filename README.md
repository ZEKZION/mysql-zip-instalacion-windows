# Instalación manual de MySQL 8.4.0 en Windows (ZIP)

Guía para instalar MySQL 8.4.0 en Windows a partir del archivo ZIP, sin instalador. Requiere una cuenta con permisos de administrador.

La carpeta de instalación y el servicio incluyen el número de versión (`C:\MySQL-8.4.0` y `MySQL84`) para poder tener varias versiones del servidor en el mismo equipo.

## 1. Descargar y extraer

1. Descarga el ZIP de MySQL 8.4.0 para Windows desde https://dev.mysql.com/downloads/mysql/
2. Extrae el contenido en `C:\MySQL-8.4.0`, de modo que exista `C:\MySQL-8.4.0\bin`.

> Usa el número de versión en el nombre de la carpeta y evita espacios (`MySQL-8.4.0` y no `MySQL 8.4.0`). Para otra versión, por ejemplo 9.0.0, usa `C:\MySQL-9.0.0`.

## 2. Configurar `my.ini`

Crea el archivo `C:\MySQL-8.4.0\my.ini` con este contenido:

```ini
[mysqld]
basedir=C:/MySQL-8.4.0
datadir=C:/MySQL-8.4.0/data
port=3306
```

> Usa `/` o `\\` en las rutas del `my.ini`. La carpeta `data` la crea MySQL al inicializar y no debe existir antes.

## 3. Inicializar el servidor (solo la primera vez)

El comando de inicialización debe ejecutarse con la terminal abierta **en la carpeta `bin`** de MySQL (`C:\MySQL-8.4.0\bin`), porque es ahí donde está el programa `mysqld.exe`.

1. Abre el menú Inicio y escribe `cmd`.
2. Haz clic derecho en **Símbolo del sistema** y elige **Ejecutar como administrador**.
3. Ve a la carpeta `bin`:

   ```cmd
   cd /d C:\MySQL-8.4.0\bin
   ```

4. Comprueba que el prompt muestre la ruta de la carpeta `bin`:

   ```cmd
   C:\MySQL-8.4.0\bin>
   ```

5. Ejecuta el comando:

   ```cmd
   mysqld --initialize-insecure
   ```

Esto crea la carpeta `data` y deja al usuario `root` **sin contraseña**.

> Alternativa para abrir la terminal en esa carpeta: en el Explorador de archivos entra a `C:\MySQL-8.4.0\bin`, haz clic en la barra de direcciones, escribe `cmd` y presiona `Enter`.
>
> No necesitas agregar `bin` a las variables de entorno (`Path`). Esa configuración es opcional y se explica al final.

## 4. Iniciar MySQL

Elige una de las dos opciones. Usa la misma terminal de administrador, ubicada en la carpeta `bin`.

**Opción A: como servicio de Windows (nombre `MySQL84`)**

```cmd
mysqld --install MySQL84 --defaults-file="C:\MySQL-8.4.0\my.ini"
net start MySQL84
```

Para detenerlo:

```cmd
net stop MySQL84
```

Para eliminar el servicio:

```cmd
sc delete MySQL84
```

> El nombre del servicio se indica justo después de `--install`. Si no se indica, se usa `MySQL`. Evita espacios en el nombre.
>
> El servicio guarda la ruta completa de `mysqld.exe`, así que no depende del `Path`.

**Opción B: desde la terminal**

```cmd
mysqld --console
```

Mantén la consola abierta mientras trabajas. Para detenerlo, presiona `Ctrl+C`.

## 5. Conectarse y establecer la contraseña de `root`

Con el servidor en marcha, abre otra terminal en la carpeta `bin` (`C:\MySQL-8.4.0\bin`):

```cmd
mysql -u root --skip-password
```

Dentro de MySQL, define la contraseña:

```sql
ALTER USER 'root'@'localhost' IDENTIFIED BY 'tu-contraseña-segura';
EXIT;
```

A partir de ahí, conéctate con:

```cmd
mysql -u root -p
```

## Múltiples versiones de MySQL

Puedes tener varias versiones instaladas en el mismo equipo si cada una está aislada de las demás:

| Elemento | MySQL 8.4.0 | MySQL 9.0.0 (ejemplo) |
|---|---|---|
| Carpeta | `C:\MySQL-8.4.0` | `C:\MySQL-9.0.0` |
| `datadir` | `C:/MySQL-8.4.0/data` | `C:/MySQL-9.0.0/data` |
| Puerto (`port`) | `3306` | `3307` |
| Puerto X (`mysqlx_port`) | `33060` | `33070` |
| Servicio de Windows | `MySQL84` | `MySQL90` |

Reglas a seguir:

- **Carpeta propia por versión.** Extrae cada ZIP en su carpeta con el número de versión. No mezcles archivos de versiones distintas.
- **`datadir` propio.** Nunca compartas el directorio de datos entre versiones. Cada una debe inicializarse por separado (paso 3), desde la carpeta `bin` de esa versión.
- **Puertos distintos.** Dos servidores no pueden escuchar en el mismo puerto al mismo tiempo. Define `port` y, si usas el protocolo X, `mysqlx_port` distintos en el `my.ini` de cada versión.
- **Un servicio por versión.** Instala cada servicio con su nombre y su propio `--defaults-file`, por ejemplo: `mysqld --install MySQL90 --defaults-file="C:\MySQL-9.0.0\my.ini"`.
- **No uses el `Path` con varias versiones.** Si varias carpetas `bin` están en el `Path`, Windows ejecuta el primer `mysqld` o `mysql` que encuentre y podrías usar la versión equivocada. Abre la terminal en la carpeta `bin` de la versión que quieres usar o escribe la ruta completa, por ejemplo `C:\MySQL-9.0.0\bin\mysqld`.
- **Conectarse a cada servidor.** Indica el puerto: `mysql -u root -p -P 3307` (en `localhost` también puede ser necesario añadir `--protocol=TCP`).
- **Ver los servicios instalados.** Ejecuta `sc query state= all` o abre `services.msc` y busca los nombres `MySQL84`, `MySQL90`, etc.

## Opcional: agregar `bin` al `Path` (solo con una versión)

Este paso no es necesario para seguir la guía. Sirve únicamente para ejecutar `mysqld` y `mysql` desde cualquier carpeta cuando solo tienes **una** versión instalada. No lo uses si vas a tener varias versiones.

1. Presiona `Windows + R`, escribe `sysdm.cpl` y pulsa `Enter`.
2. Ve a **Opciones avanzadas** > **Variables de entorno...**
3. En **Variables del sistema**, selecciona `Path` > **Editar...** > **Nuevo**.
4. Agrega `C:\MySQL-8.4.0\bin` y acepta todas las ventanas.
5. Abre una terminal nueva para que el cambio surta efecto.

## Solución de problemas

**`ERROR 1045 (28000): Access denied for user 'root'@'localhost' (using password: NO)`**
`root` ya tiene contraseña, o el servidor se inicializó de otra forma. Si es una instalación nueva sin datos importantes, borra la carpeta `data`, repite el paso 3 y sigue desde el paso 5.

**`mysqld` o `mysql` no se reconocen**
La terminal no está en la carpeta `bin`. Ábrela en `C:\MySQL-8.4.0\bin` (paso 3) o, si solo usas una versión, configura el `Path` como se explica en el apartado opcional.

**`A Windows service with the name MySQL84 already exists`**
Ya hay un servicio con ese nombre. Elimínalo con `sc delete MySQL84` (terminal como administrador) o elige otro nombre.

**El servicio no inicia con varias versiones**
Revisa que el puerto (`port`) y el `datadir` no se repitan en otra versión y que el servicio apunte a su `my.ini` correcto.

## Notas

- La ruta de instalación puede variar. Si la cambias, actualiza `my.ini` y el parámetro `--defaults-file` (y el `Path`, si lo configuraste).
- Si hay errores, consulta la [documentación oficial de MySQL](https://dev.mysql.com/doc/).
