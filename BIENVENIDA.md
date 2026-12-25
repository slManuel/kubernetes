# Bienvenida a Kubernetes desde cero

[Ver la bienvenida en YouTube](https://youtu.be/JfPad434ddw) · [Temario](TEMARIO.md) · [Comandos](COMANDOS.md) · [Abrir el módulo 1](etapas/01/README.md)

Hola, soy Manolito Aprende. Te doy la bienvenida a Kubernetes desde cero. Si una aplicación deja de responder porque se apagó su servidor, ¿quién se da cuenta y quién intenta recuperarla?

Kubernetes organiza aplicaciones en contenedores. Imagina que le pides mantener tres copias disponibles. Si una desaparece, el sistema detecta la diferencia e intenta reemplazarla. ¿Y si a todas les falta el mismo archivo de inicio? Repetir el intento deja pendiente la causa del fallo. En este curso vas a aprender a distinguir esos casos.

Para practicar, seguiremos la evolución de Manolito Shop. Empezaremos con una tienda en un solo servidor y sin Kubernetes. En el proyecto final tendrás que desplegarla en un clúster, responder a un incidente y demostrar que cada compra produjo un único cobro.

## Cómo seguir el curso

| En el video | Qué hacer |
|---|---|
| 00:00 · Bienvenida | Piensa en una aplicación que te haya dejado esperando. ¿Qué pudo fallar? |
| 00:48 · Kubernetes | Compara cuántas copias se piden y cuántas hay disponibles al desaparecer la del centro. |
| 01:37 · Un fallo compartido | Explica por qué crear otra copia podría repetir el mismo fallo. |
| 01:54 · Manolito Shop | Dibuja el recorrido de un pedido desde el navegador hasta el registro del pago. |
| 02:28 · La tienda evoluciona | Identifica qué decisión obliga a pasar de una máquina a varias. |
| 03:22 · Guías y comandos | Abre el [temario](TEMARIO.md) y localiza la primera guía. |
| 03:58 · Proyecto final | Elige qué mediciones guardarías antes, durante y después de una promoción. |

Para comenzar basta con papel y lápiz. En el segundo módulo prepararemos un laboratorio con datos ficticios. Trabaja allí y guarda un punto de retorno antes de provocar fallos.

## Práctica opcional para preparar el módulo 2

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
