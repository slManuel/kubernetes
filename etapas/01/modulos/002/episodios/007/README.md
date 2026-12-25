# 007 · ¿En qué máquina y en qué carpeta estoy?

[Ver video](https://youtu.be/uLgxy1Xrxqg)

[Volver al módulo](../../README.md)

Si estás en el anfitrión, entra con `./lab ssh`. Dentro de la VM comprueba dónde estás antes de crear directorios.

```bash
hostname
pwd
mkdir -p laboratorio/bin laboratorio/datos
cd laboratorio
pwd
ls
ls bin
echo $?
ls --help
cd ..
pwd
cd /home/debian/laboratorio
pwd
ls
exit
```

Primero debes ver `tienda-lab` y `/home/debian`. Después, `/home/debian/laboratorio` contiene bin y datos. La opción -p permite repetir la creación. Si bin está vacío, ls no muestra nombres. Recuerda que ls sin opciones omite los archivos ocultos. Usa `ls -a bin` para incluirlos. Consulta el resultado de cada listado **inmediatamente** con echo. Un 0 confirma que el comando tuvo éxito. Un directorio inexistente produce un mensaje y un código distinto de cero.

La ruta relativa bin depende de la carpeta actual. La ruta absoluta /home/debian/laboratorio empieza en la raíz. Si cd falla, ejecuta pwd y revisa los nombres con ls antes de crear otra carpeta. Prueba volver al mismo directorio por ambas rutas. Sal con exit para [instalar la tienda](../008/README.md).
