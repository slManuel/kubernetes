# Bienvenida a Kubernetes desde cero

[Ver la bienvenida en YouTube](https://youtu.be/U4cTkKxXnY8) · [Temario](TEMARIO.md) · [Comandos](COMANDOS.md) · [Abrir el módulo 1](etapas/01/README.md)

Mañana empieza la promoción de Manolito Shop. Si una máquina falla mientras Ana paga, ¿qué tendría que ocurrir para que pueda completar su compra sin recibir dos cobros?

Esa pregunta tiene dos partes. Kubernetes puede intentar reemplazar una copia perdida de la aplicación. Para comprobar qué ocurrió con la compra también necesitaremos consultar los registros de pedidos y de pagos. Vamos a aprender ambas cosas desde el principio.

## Cómo seguir el curso

| En el video | Qué hacer |
|---|---|
| 00:00 · La tienda | Escribe qué tendría que seguir funcionando si falla un servidor. |
| 00:42 · El recorrido | Ubica tu módulo en el [temario](TEMARIO.md). Cada apertura explica por qué vale la pena aprender el tema. |
| 01:31 · El primer problema | Antes de ver la solución, predice qué pasará al reiniciar las tres copias. |
| 02:12 · Guías y comandos | Abre la etapa y busca la clase por su número. Intenta la práctica y contrasta tu respuesta con la guía. |
| 02:59 · El proyecto final | Elige qué mediciones guardarías antes, durante y después de una promoción. |

Para comenzar basta con papel y lápiz. En el segundo módulo prepararemos un laboratorio con datos ficticios. Trabaja allí y guarda un punto de retorno antes de provocar fallos.

## Tu primer diagnóstico

Tres copias buscan el programa en la carpeta actual. Las tres fallan. Observa esta salida de ejemplo antes de abrir la respuesta.

```text
$ pwd
/home/ana/laboratorio
$ ls
bin    datos
$ ls bin
tienda
```

¿Falta el archivo o se está buscando en otro lugar? ¿Qué ruta probarías? ¿Qué resultado te haría cambiar de opinión?

<details>
<summary>Comparar mi explicación</summary>

El listado muestra `tienda` dentro de `bin`. Desde la carpeta actual, la ruta relativa es `./bin/tienda`. Si las copias conservan la misma configuración equivocada, reiniciarlas repetirá el fallo. En este ejemplo corregiríamos la ruta de inicio y volveríamos a probar.

Encontrar el nombre del archivo todavía no prueba que se pueda ejecutar. Si la aplicación sigue fallando, hay que leer el nuevo error y comprobar los permisos y las dependencias. Consulta la [referencia de Linux](COMANDOS.md).

</details>

## Qué guardar en cada práctica

1. **Predicción.** ¿Qué espero que pase y por qué?
2. **Observación.** ¿Qué mensaje, registro o medición obtuve?
3. **Cambio.** ¿Qué modifiqué para poner a prueba mi explicación?
4. **Comprobación.** ¿Qué pasó al repetir la prueba? ¿Qué queda por demostrar?

El proyecto final reúne esas evidencias. Tendrás que diseñar y desplegar la tienda, simular la promoción, investigar un incidente y justificar tus decisiones. Los [módulos de preparación por certificación](etapas/12/README.md) te permitirán identificar qué necesitas reforzar.

**Siguiente paso** · [Por qué empezamos con una tienda](https://youtu.be/cwItYFU7Tiw)
