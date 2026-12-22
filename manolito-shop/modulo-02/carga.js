import http from 'k6/http';
import {check, sleep} from 'k6';
const promocion = __ENV.CASO === 'promocion';
export const options = {
  scenarios: { catalogo: { executor:'shared-iterations', vus:promocion?20:1, iterations:50, maxDuration:'75s' } },
  thresholds: { http_req_duration:['p(95)<500'], checks:['rate==1'], http_req_failed:['rate==0'] }
};
export default function () {
  const r = http.get('http://127.0.0.1:8000/catalogo', {redirects:0,timeout:'5s'});
  check(r, {'HTTP 200 y AUD-01': x=>x.status===200 && x.body.includes('AUD-01')});
  if (!promocion) sleep(1);
}
