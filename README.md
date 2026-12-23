# Kubernetes desde cero con Manolito Shop

Estos son los materiales de la edición actual. La numeración de los episodios sigue las clases del temario. La presentación, las aperturas y los cierres se cuentan aparte en la lista de reproducción.

## Módulo 2 · Manolito Shop · De la promoción al primer clúster

Abre la [guía de instalación](manolito-shop/modulo-02/README.md). Trabaja en una copia local con datos ficticios. Los enlaces indican qué archivos consultar para cada clase. Si tu video enlaza una revisión concreta, usa esa revisión para reproducir el ejemplo.

### Episodio 7 · ¿Cuántos clientes puede atender Manolito Shop?

[README.md](manolito-shop/modulo-02/README.md) · [mediciones.md](manolito-shop/modulo-02/mediciones.md)

### Episodio 8 · Una copia de la tienda para experimentar sin tocar las ventas

[README.md](manolito-shop/modulo-02/README.md) · [tienda.py](manolito-shop/modulo-02/tienda.py)

### Episodio 9 · Nuestra primera prueba de carga con k6

[README.md](manolito-shop/modulo-02/README.md) · [carga.js](manolito-shop/modulo-02/carga.js) · [tienda.py](manolito-shop/modulo-02/tienda.py) · [grafica.py](manolito-shop/modulo-02/grafica.py) · [medicion-base.md](manolito-shop/modulo-02/medicion-base.md)

### Episodio 10 · El día de la promoción, la tienda sigue abierta pero tarda

[comprobar-la-promocion.md](manolito-shop/modulo-02/comprobar-la-promocion.md) · [grafica.py](manolito-shop/modulo-02/grafica.py) · [promocion-catalogo.md](manolito-shop/modulo-02/promocion-catalogo.md) · [carga.js](manolito-shop/modulo-02/carga.js) · [tienda.py](manolito-shop/modulo-02/tienda.py) · [promocion.py](manolito-shop/modulo-02/promocion.py) · [medicion-base.md](manolito-shop/modulo-02/medicion-base.md)

### Episodio 11 · ¿Dónde se atasca la petición?

[comparar-plazas.md](manolito-shop/modulo-02/comparar-plazas.md) · [comparar-plazas.py](manolito-shop/modulo-02/comparar-plazas.py) · [README.md](manolito-shop/modulo-02/README.md) · [tienda.py](manolito-shop/modulo-02/tienda.py) · [carga.js](manolito-shop/modulo-02/carga.js)

### Episodio 12 · ¿Por qué se despliega toda la tienda al cambiar el catálogo?

[README.md](manolito-shop/modulo-02/README.md) · [tienda.py](manolito-shop/modulo-02/tienda.py)

### Episodio 13 · Escalar hacia arriba, ¿basta una máquina mayor?

[esperas-con-dos-plazas.md](manolito-shop/modulo-02/esperas-con-dos-plazas.md) · [README.md](manolito-shop/modulo-02/README.md) · [mediciones.md](manolito-shop/modulo-02/mediciones.md)

### Episodio 14 · Dos copias del monolito sin crear microservicios

[README.md](manolito-shop/modulo-02/README.md) · [tienda.py](manolito-shop/modulo-02/tienda.py)

### Episodio 15 · ¿Cuántas réplicas necesita la promoción?

[capacidad-del-catalogo.md](manolito-shop/modulo-02/capacidad-del-catalogo.md) · [validar-capacidad.py](manolito-shop/modulo-02/validar-capacidad.py) · [demanda-constante.js](manolito-shop/modulo-02/demanda-constante.js) · [README.md](manolito-shop/modulo-02/README.md) · [mediciones.md](manolito-shop/modulo-02/mediciones.md) · [promocion.py](manolito-shop/modulo-02/promocion.py)

### Episodio 16 · Una sola dirección para varias copias

[README.md](manolito-shop/modulo-02/README.md) · [mediciones.md](manolito-shop/modulo-02/mediciones.md)

### Episodio 17 · El carrito desaparece al cambiar de servidor

[README.md](manolito-shop/modulo-02/README.md) · [tienda.py](manolito-shop/modulo-02/tienda.py)

### Episodio 18 · Dos servidores, dos instalaciones distintas

[README.md](manolito-shop/modulo-02/README.md) · [tienda.py](manolito-shop/modulo-02/tienda.py)

### Episodio 19 · Docker desde cero · Qué resuelve y cómo migraremos la tienda

[README.md](manolito-shop/modulo-02/README.md) · [Dockerfile](manolito-shop/modulo-02/Dockerfile)

### Episodio 20 · Instalar Docker y comprobar que el motor responde

[README.md](manolito-shop/modulo-02/README.md)

### Episodio 21 · Construye la imagen del catálogo

[README.md](manolito-shop/modulo-02/README.md) · [Dockerfile](manolito-shop/modulo-02/Dockerfile)

### Episodio 22 · La imagen existe, ¿ya está atendiendo clientes?

[README.md](manolito-shop/modulo-02/README.md)

### Episodio 23 · ¿Por qué no responde desde el navegador?

[README.md](manolito-shop/modulo-02/README.md)

### Episodio 24 · ¿Sobrevive un pedido al reemplazo del contenedor?

[README.md](manolito-shop/modulo-02/README.md) · [Dockerfile](manolito-shop/modulo-02/Dockerfile) · [dos-copias.yaml](manolito-shop/modulo-02/dos-copias.yaml)

### Episodio 25 · Docker Compose · Del plan al despliegue repetible

[README.md](manolito-shop/modulo-02/README.md) · [compose.yaml](manolito-shop/modulo-02/compose.yaml) · [proxy.cfg](manolito-shop/modulo-02/proxy.cfg)

### Episodio 26 · La misma versión en dos servidores

[README.md](manolito-shop/modulo-02/README.md) · [proxy.cfg](manolito-shop/modulo-02/proxy.cfg) · [promocion.py](manolito-shop/modulo-02/promocion.py)

### Episodio 27 · Una actualización se queda a medias

[README.md](manolito-shop/modulo-02/README.md) · [proxy.cfg](manolito-shop/modulo-02/proxy.cfg) · [promocion.py](manolito-shop/modulo-02/promocion.py)

### Episodio 28 · Cuando Compose ya no basta

[README.md](manolito-shop/modulo-02/README.md) · [compose.yaml](manolito-shop/modulo-02/compose.yaml) · [promocion.py](manolito-shop/modulo-02/promocion.py)

### Episodio 29 · Kubernetes desde cero · Por qué surgió y cuándo conviene

[README.md](manolito-shop/modulo-02/README.md) · [mediciones.md](manolito-shop/modulo-02/mediciones.md) · [promocion.py](manolito-shop/modulo-02/promocion.py)

### Episodio 30 · Plan de migración · De Compose al primer clúster

[README.md](manolito-shop/modulo-02/README.md) · [Dockerfile](manolito-shop/modulo-02/Dockerfile) · [promocion.py](manolito-shop/modulo-02/promocion.py)

## Edición anterior

Si sigues las clases anteriores de Kubernetes, consulta el [índice de la edición anterior](edicion-anterior.md). El [episodio 7 de esa edición](./episodios/07-verificar-el-laboratorio-de-kubernetes) enseña a comprobar el laboratorio.
