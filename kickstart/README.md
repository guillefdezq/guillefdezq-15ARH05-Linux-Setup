# Kickstart de Fedora Workstation

La plantilla [`fedora-workstation.ks`](fedora-workstation.ks) instala Fedora Workstation con particionado Btrfs, zona horaria de Madrid y teclado español.
La cuenta `root` queda bloqueada y se crea un usuario con permisos `wheel`.

## Antes de usarla

1. Sustituye `REPLACE_USERNAME` por el nombre de usuario que quieras crear.
2. Genera un hash de contraseña SHA-512 y sustituye `REPLACE_SHA512_PASSWORD_HASH`:

   ```bash
   openssl passwd -6
   ```

3. Sustituye `REPLACE_DISK` por el disco de destino, por ejemplo `vda` en una máquina virtual o `nvme0n1` en un equipo físico.
   Si el nombre incluye `/dev/`, puedes usar también `/dev/nvme0n1`.

4. Para Fedora 45, cambia `/releases/44/` por `/releases/45/` en la dirección `url`.

> **Aviso:** `clearpart --all --initlabel` borra todas las particiones del disco seleccionado.
> Desconecta o elimina cualquier disco que no quieras modificar y comprueba el nombre antes de iniciar la instalación.

## Uso

Publica el archivo en una URL accesible desde el instalador o inclúyelo en un medio de instalación.
Después, arranca con una opción de kernel como:

```text
inst.ks=https://example.com/fedora-workstation.ks
```

También puedes editar las opciones de arranque de la ISO de Fedora y añadir la ruta a tu archivo Kickstart.

## NVIDIA y LaTeX

Los paquetes de NVIDIA y LaTeX están comentados en la sección `%post` porque dependen del hardware y suponen una descarga grande.
Los comandos opcionales siguen la configuración documentada en el issue #1: activar RPM Fusion, instalar el controlador y comprobar el resultado después de reiniciar.

## Verificación realizada

La plantilla se revisó estáticamente y se comprobaron sus placeholders, bloques `%packages`/`%post` y sintaxis general.
No se ejecutó una instalación completa de Fedora 44/45 en una máquina virtual ni en hardware físico.
