import http from 'k6/http';
import {check} from 'k6';
import exec from 'k6/execution';
const copias = Number(__ENV.COPIAS);
if (![3, 4].includes(copias)) throw new Error('Se necesitan 3 o 4 copias de ensayo');
export const options = {
  scenarios: {promocion: {executor:'constant-arrival-rate',rate:36,timeUnit:'1s',duration:'20s',preAllocatedVUs:20,maxVUs:40}},
  thresholds:{checks:['rate==1'],http_req_failed:['rate==0'],http_req_duration:['p(95)<500'],dropped_iterations:['count==0']}
};
export default function () {
  const puerto = 18101 + exec.scenario.iterationInTest % copias;
  const respuesta = http.get('http://127.0.0.1:'+puerto+'/catalogo',{timeout:'5s',redirects:0});
  check(respuesta,{'catálogo correcto': r=>r.status===200 && r.body.includes('AUD-01')});
}
