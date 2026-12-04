// interfaz: pide datos a Prolog y muestra las respuestas

function $(id) { return document.getElementById(id); }

async function getJSON(url) {
  const r = await fetch(url);
  return r.json();
}

async function postJSON(url, datos) {
  const r = await fetch(url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(datos)
  });
  return r.json();
}

function escapar(t) {
  return String(t).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
}

function llenarSelect(sel, valores, textos) {
  sel.innerHTML = '';
  valores.forEach((v, i) => {
    const o = document.createElement('option');
    o.value = v;
    o.textContent = textos ? textos[i] : v;
    sel.appendChild(o);
  });
}

// carga inicial
async function inicio() {
  const d = await getJSON('/api/datasets');
  const ids = d.datasets.map(x => x.id);
  const nombres = d.datasets.map(x => x.titulo + ' (' + x.institucion + ', ' + x.filas + ' filas)');
  ['dataset', 'pDataset', 'cDataset'].forEach(s => llenarSelect($(s), ids, nombres));

  const t = await getJSON('/api/tipos');
  llenarSelect($('pOp'), t.operaciones);
  llenarSelect($('aTipo'), t.tipos);
  llenarSelect($('cTipo'), t.tipos);

  await cargarColumnas('pDataset', ['pColumna', 'pColumna2']);
  await cargarColumnas('cDataset', ['cColumna']);
  mostrarConocimiento();
}

async function cargarColumnas(selDataset, selects) {
  const d = await getJSON('/api/columnas?dataset=' + encodeURIComponent($(selDataset).value));
  const cols = d.columnas.map(c => c.columna);
  const textos = d.columnas.map(c => c.columna + '  (' + c.evidencia + ')');
  selects.forEach(s => llenarSelect($(s), cols, textos));
}

// 1. revisar
async function revisar() {
  const cond = $('cond').value, ds = $('dataset').value;
  const r = await getJSON('/api/revisar?cond=' + cond + '&dataset=' + encodeURIComponent(ds));
  const errores = r.alertas.filter(a => a.gravedad === 'error').length;
  const avisos = r.alertas.length - errores;
  $('resumenRevision').textContent =
    'La IA hizo ' + r.propuestas + ' propuestas. Alertas: ' + errores + ' de error y ' + avisos + ' avisos.';

  let html = '<tr><th>Propuesta de la IA</th><th>Regla</th><th>Explicación</th><th>Revisión humana</th></tr>';
  r.alertas.forEach((a, i) => {
    let botones = '';
    if (a.gravedad === 'error') {
      botones = '<button class="mini" onclick="revisarAlerta(' + i + ',\'error_real\')">Es error</button>' +
                '<button class="mini gris" onclick="revisarAlerta(' + i + ',\'falsa_alarma\')">Falsa alarma</button>';
      if (a.revisada) botones = '<b>' + a.revisada + '</b><br>' + botones;
    }
    html += '<tr class="' + a.gravedad + '"><td><code>' + escapar(a.legible) + '</code></td><td>' + a.regla +
            '</td><td>' + escapar(a.explicacion) + '</td><td>' + botones + '</td></tr>';
  });
  if (r.alertas.length === 0) html += '<tr><td colspan="4" class="ok">Sin alertas.</td></tr>';
  $('tablaAlertas').innerHTML = html;
  window.ultimasAlertas = r.alertas;
}

async function revisarAlerta(i, veredicto) {
  const a = window.ultimasAlertas[i];
  await postJSON('/api/revision', {
    cond: a.cond, dataset: a.dataset, propuesta: a.propuesta, regla: a.regla, veredicto: veredicto
  });
  await revisar();
  mostrarConocimiento();
}

// 2. probar
function cambiarClase() {
  const c = $('pClase').value;
  $('pOperacion').classList.toggle('oculto', c !== 'operacion');
  $('pMetrica').classList.toggle('oculto', c !== 'metrica');
  $('pTipo').classList.toggle('oculto', c !== 'tipo');
}

async function probar() {
  const clase = $('pClase').value;
  const datos = { dataset: $('pDataset').value, clase: clase };
  if (clase === 'operacion') { datos.columna = $('pColumna').value; datos.operacion = $('pOp').value; }
  if (clase === 'metrica') { datos.texto = $('pTexto').value; }
  if (clase === 'tipo') { datos.columna = $('pColumna2').value; datos.tipo = $('pTipoTexto').value; }
  const r = await postJSON('/api/probar', datos);
  $('leida').innerHTML = r.leida ? 'Prolog la leyó como: <code>' + escapar(r.leida) + '</code>' : '';
  if (r.alertas.length === 0) {
    $('resultadoProbar').innerHTML = '<p class="ok">Sin problemas: la propuesta tiene sentido.</p>';
  } else {
    $('resultadoProbar').innerHTML = r.alertas.map(a =>
      '<p class="' + (a.gravedad === 'error' ? 'mal' : '') + '">' + a.regla + ': ' + escapar(a.explicacion) + '</p>').join('');
  }
}

// 3. ensenar
async function guardarPalabra() {
  const r = await postJSON('/api/palabra', { palabra: $('aPalabra').value, tipo: $('aTipo').value });
  $('msgAprender').textContent = r.ok ? 'Palabra guardada.' : 'No se pudo guardar: ' + r.error;
  mostrarConocimiento();
}

async function confirmarTipo() {
  const r = await postJSON('/api/confirmar', {
    dataset: $('cDataset').value, columna: $('cColumna').value, tipo: $('cTipo').value
  });
  $('msgAprender').textContent = r.ok ? 'Tipo confirmado y guardado.' : 'No se pudo guardar: ' + r.error;
  mostrarConocimiento();
}

// 4. conocimiento
async function mostrarConocimiento() {
  const k = await getJSON('/api/conocimiento');
  let html = '<p><b>Palabras aprendidas:</b> ' +
    (k.palabras.map(p => p.palabra + ' &rarr; ' + p.tipo).join(', ') || 'ninguna') + '</p>';
  html += '<p><b>Tipos confirmados:</b> ' +
    (k.tipos.map(t => t.dataset + ' / ' + escapar(t.columna) + ' &rarr; ' + t.tipo).join(', ') || 'ninguno') + '</p>';
  html += '<p><b>Excepciones (falsas alarmas):</b> ' +
    (k.excepciones.map(e => e.dataset + ' / ' + escapar(e.objeto) + ' / ' + e.regla).join(', ') || 'ninguna') + '</p>';
  html += '<p><b>Revisiones guardadas:</b> ' + k.revisiones.length + '</p>';
  $('conocimiento').innerHTML = html;
}

async function olvidar() {
  if (!confirm('¿Borrar todo lo aprendido?')) return;
  await postJSON('/api/olvidar', {});
  mostrarConocimiento();
}

// 5. resultados
async function resultados() {
  const r = await getJSON('/api/resultados');
  let html = '<tr><th>Condición</th><th>Método</th><th>TP</th><th>FP</th><th>FN</th><th>TN</th>' +
             '<th>Precisión</th><th>Recall</th><th>F1</th></tr>';
  r.filas.forEach(f => {
    html += '<tr><td>' + f.condicion + '</td><td>' + f.metodo + '</td><td>' + f.tp + '</td><td>' + f.fp +
            '</td><td>' + f.fn + '</td><td>' + f.tn + '</td><td>' + f.precision + '</td><td>' + f.recall +
            '</td><td>' + f.f1 + '</td></tr>';
  });
  $('tablaResultados').innerHTML = html;
}

// eventos
$('btnRevisar').onclick = revisar;
$('btnProbar').onclick = probar;
$('pClase').onchange = cambiarClase;
$('pDataset').onchange = () => cargarColumnas('pDataset', ['pColumna', 'pColumna2']);
$('cDataset').onchange = () => cargarColumnas('cDataset', ['cColumna']);
$('btnPalabra').onclick = guardarPalabra;
$('btnConfirmar').onclick = confirmarTipo;
$('btnConocimiento').onclick = mostrarConocimiento;
$('btnOlvidar').onclick = olvidar;
$('btnResultados').onclick = resultados;
inicio();
