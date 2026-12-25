"""Solo para una VM desechable restaurada en el punto lista. Consume el stock ficticio."""
import json, urllib.request as http, urllib.error, concurrent.futures as workers
base='http://127.0.0.1:8086/api/'
def leer():
    with http.urlopen(base+'estado',timeout=8) as r:return json.load(r)
def comprar(clave):
    req=http.Request(base+'pedidos',method='POST',headers={'Idempotency-Key':clave})
    try:
        with http.urlopen(req,timeout=12) as r:return r.status,json.load(r)
    except urllib.error.HTTPError as e:return e.code,json.load(e)
if __name__=='__main__':
    assert leer()['pares']==3,'Restaura primero el punto lista'
    assert comprar('')[0]==400
    with workers.ThreadPoolExecutor(5) as pool:
        pagos=list(pool.map(comprar,['ana-01']*10))
        assert all(c==200 and d['pedido']==1048 and d['movimiento']=='MOV-731' for c,d in pagos)
        print('Diez intentos con la misma clave',leer())
        assert leer()['cobros']==1
        otros=list(pool.map(comprar,['cliente-'+str(i) for i in range(5)]))
        assert sorted(c for c,d in otros)==[200,200,409,409,409]
    assert comprar('ana-01')[0]==200
    d=leer()
    assert (d['pares'],d['pedidos'],d['cobros'],d['total'])==(0,3,3,135)
    print('Últimos dos pares y cinco clientes',d)
