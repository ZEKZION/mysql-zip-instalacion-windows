# Instalación manual de MySQL 8.4.0 en Windows (ZIP)
# Resumen de comandos. La guía completa está en README.md
# Todos los comandos se ejecutan en cmd (Símbolo del sistema) como administrador

# 1. Descargar y extraer
    # descargar el ZIP de MySQL 8.4.0 desde la página oficial
    https://dev.mysql.com/downloads/mysql/

    # extraer el ZIP en una carpeta con el número de versión y sin espacios
    # para tener varias versiones, cada una va en su propia carpeta (ej. C:\MySQL-9.0.0)
    C:\MySQL-8.4.0

# 2. Configurar my.ini
    # crear el archivo C:\MySQL-8.4.0\my.ini con el siguiente contenido:
    [mysqld]
    # carpeta de instalación de MySQL
    basedir=C:/MySQL-8.4.0
    # carpeta de datos (la carpeta data se crea sola al inicializar y no debe existir antes)
    datadir=C:/MySQL-8.4.0/data
    # puerto del servidor (con varias versiones, cada una debe usar un puerto distinto)
    port=3306

# 3. Inicializar el servidor (solo la primera vez)
    # abrir cmd como administrador y ubicarse en la carpeta bin de MySQL
    cd /d C:\MySQL-8.4.0\bin

    # inicializar en modo inseguro (usuario root sin contraseña)
    mysqld --initialize-insecure

# 4. Iniciar MySQL (desde la carpeta bin)
    # existen dos formas de iniciar MySQL

    # Opción A: como servicio de Windows con el nombre de la versión
    mysqld --install MySQL84 --defaults-file="C:\MySQL-8.4.0\my.ini"
    net start MySQL84   # iniciar servicio
    net stop MySQL84    # detener servicio
    sc delete MySQL84   # eliminar servicio

    # Opción B: directamente desde la terminal (no cerrar la consola; Ctrl+C para detener)
    mysqld --console

# 5. Conectarse y establecer la contraseña de root (desde la carpeta bin)
    # con el servidor en marcha, en otra terminal:
    mysql -u root --skip-password

    # dentro de MySQL, asignar una contraseña al usuario root
    ALTER USER 'root'@'localhost' IDENTIFIED BY 'contraseña-personalizada';
    EXIT;

    # a partir de ahí, conectarse con contraseña (con otro puerto agregar -P 3307)
    mysql -u root -p

# Múltiples versiones (resumen)
    # carpeta, datadir, port y servicio propios para cada versión
    # ej. 9.0.0 -> C:\MySQL-9.0.0, port=3307, servicio MySQL90
    mysqld --install MySQL90 --defaults-file="C:\MySQL-9.0.0\my.ini"
    # no agregar bin al Path si hay varias versiones; abrir la terminal en la carpeta bin de cada una

# Opcional (solo con una versión): agregar C:\MySQL-8.4.0\bin al Path de Windows
    # permite ejecutar mysqld y mysql desde cualquier carpeta; no es necesario para esta guía
