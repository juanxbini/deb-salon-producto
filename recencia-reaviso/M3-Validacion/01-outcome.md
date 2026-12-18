---
concepto: outcome
modulo: M3
estado: ok
resumen: "Vuelven los ya avisados que siguen sin volver: ≥ 10 % de reservas a 14 días del nuevo contacto, con ≤ 4,2 % de bajas · al lado, el control de Dani"
actualizado: 2026-12-18
---

# Outcome

> **Qué es:** El cambio de comportamiento que buscamos, con un número. No es lo que construimos (output).
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Alternativas](../M2-Problema/06-alternativas.md) · [Propuesta de valor](../M2-Problema/07-propuesta-valor.md)
> **Alimenta:** [Hipótesis de valor](02-hipotesis.md) · [Supuesto más riesgoso](03-supuesto-riesgoso.md)

## Desarrollo

**El pedido (18 dic 2026).** Dani mandó un texto armado con ChatGPT a partir de la pantalla de Campañas: unos 300 clientes no reciben «Ya te toca volver» con el motivo «Ya se le avisó después de su última visita», aunque llevan meses sin volver. Pide: «que esos clientes puedan volver a ser elegibles cuando cumplan las condiciones configuradas de inactividad y tiempo mínimo desde el último aviso», sin tocar las otras exclusiones (consentimiento, bajas, fallos de envío, turno reservado), y evaluar un máximo de recordatorios por período.

**Lo que hace hoy el sistema** (verificado en el código, `develop`):
- La regla es **un aviso por visita**. El par cliente + turno de origen queda `ya_avisado` para siempre, y hasta una visita nueva ese cliente no vuelve a recibir (`ElegibilidadRecenciaService.ts` L258 y la consulta de `PostgresCampaniaRepository.ts`).
- El parámetro «Días mínimos entre dos avisos a la misma persona» (`cooldown_dias`, hoy 30) solo separa avisos de visitas o servicios distintos. Dani lo lee como «a los 30 días le llega otro», y eso no pasa: **la pantalla promete algo que la regla no hace.**
- Las exclusiones que Dani quiere mantener ya andan por separado y no dependen de `ya_avisado`.

**Pedido vs. outcome.** «Que vuelvan a ser elegibles» es una **solución** (output): se cumple el día del deploy, aunque no vuelva nadie. El **para qué** es que vuelvan clientes (Juan, 18 dic: no hace falta preguntárselo a Dani). El freno «un solo aviso por visita» deja afuera a clientes que hace meses no vuelven: hoy quedan perdidos para la campaña hasta que vuelvan solos.

**El hueco del win-back.** A esa gente la tendría que tocar el **win-back** (cliente perdido), que nunca se desarrolló: está en el roadmap de campañas (diseño §3.2, textos `winback_regreso` / `winback_simple`), postergado el 10 oct «para cuando se trabaje la base vieja», con la nota «definir cómo convive con recencia (mismo eje, excluyentes)». Dani está usando recencia para tapar ese hueco. Un «ya te toca volver» a alguien que se fue hace meses puede rendir menos que un mensaje de regreso con beneficio (los beneficios ya existen desde C3). Por eso la solución tiene **dos candidatas**, que se comparan en Alternativas y Estrategia: reaviso de recencia con tope, o win-back sobre los ya avisados que no volvieron.

**El lado de Dani.** También hay un problema de control: Dani cargó un «tiempo mínimo desde el último aviso» y siente que el sistema no lo respeta. No es el outcome, pero se mira al lado.

**Los dos niveles:**

| Nivel | Outcome | Cómo se mide |
|---|---|---|
| **Negocio (principal)** | **Vuelven los clientes que no respondieron al primer aviso y siguen sin volver** | % de clientes ya avisados una vez, sin volver, que reservan dentro de la ventana de atribución después de un nuevo contacto (reaviso de recencia o win-back) · turnos recuperados por mes |
| **Producto (al lado)** | **Dani entiende y controla a quién se le vuelve a escribir, y la campaña hace lo que él configuró** | Dani predice bien quién sale y quién no (lo que espera coincide con lo que ve en la vista previa) · deja de reportar «gente trabada» · ajusta él mismo el reaviso, sin pedirnos cambios |

**Por qué separarlos.**
- El problema de Dani puede resolverse en buena parte con una pantalla que explique bien la regla y un control claro del tipo «volver a avisar a los X días, máximo N veces».
- Pero si los datos muestran que el segundo aviso casi no trae a nadie, el nivel de negocio dice que **no conviene prenderlo para todos**, aunque la opción exista. En ese caso Dani igual gana: entiende por qué y decide con números.

**El número del nivel de negocio.** La vara se fijó antes de mirar los datos (línea en la arena): el nuevo contacto vale la pena si convierte **al menos la mitad** que el primer aviso y no rompe ninguna guardia. Con la línea de base (18 dic, ver Evidencia), queda **aprobado por Juan**:
- **Outcome:** el nuevo contacto a clientes ya avisados que siguen sin volver logra **≥ 10 % de reservas a 14 días** (la mitad de 19,3 %).
- **Guardia de bajas:** **≤ 4,2 % de BAJA a 14 días** (el doble de 2,1 %).
- **En turnos:** es un flujo, no una tanda. Sobre los 319 trabados de hoy (la primera camada), 10 % son unos **30 turnos recuperados**; después, con los ~50–65 que quedan trabados por mes, unos **5 o 6 turnos por mes**. El pozo crece cada mes con los que no responden al primer aviso (en dos meses y medio se juntaron 319).

El nivel de producto no tiene un número de conversión. Se valida con Dani: que mire la vista previa y diga quién espera que salga, y que coincida.

**Guardias** (lo que no se rompe mientras se mueve el outcome):
1. **Bajas:** la tasa de BAJA por aviso del segundo aviso no supera el doble de la del primero.
2. **Salud del número:** la calidad del número en Meta sigue en verde. Es el mismo número que manda las confirmaciones y los recordatorios de turno.
3. **Costo:** el gasto en Meta se mantiene en el régimen actual (USD 30–45 por mes) o se justifica con los turnos recuperados.
4. **Tope por persona:** hay un máximo de avisos por período de inactividad (es el pedido de Dani; el número se decide en Priorización o en el PRD).
5. **Exclusiones intactas:** consentimiento, baja, fallos repetidos, turno reservado, vino hace poco y silencio después de un turno cancelado.

**Candidatos descartados** (primer borrador):
- «Que baje la cantidad de clientes con el motivo "ya avisado"»: es un output, se cumple mandando más.
- «% de clientes vencidos (avisados o no) que vuelven en el trimestre»: mezcla el efecto del primer aviso y no deja ver si el segundo suma.

## Decisión

**18 dic 2026, Juan:** el outcome es que **vuelvan clientes**: los ya avisados que siguen sin volver. El control de Dani se mira al lado, con las guardias. No se le pregunta a Dani el «para qué». El outcome mide la vuelta, no el canal: sirve para comparar el reaviso de recencia con el win-back. **Número aprobado por Juan (18 dic):** ≥ 10 % de reservas a 14 días del nuevo contacto, con ≤ 4,2 % de bajas. Gate del outcome cerrado.

## Evidencia

- Código: un aviso por visita, `ya_avisado` por turno de origen (verificado el 18 dic 2026).
- Spec de campañas, §2.3: «ya_avisado» con el texto que ve Dani; riesgo de calidad del número en Meta.
- Unos 300 clientes con ese motivo: lo dijo Dani. **Verificado: 319** (parte C de la consulta).
- **Línea de base del primer aviso** ([consulta](consultas/linea-base-primer-aviso.sql), corrida por Juan en prod el 18 dic 2026; avisos del 1 oct al 17 dic):

| Indicador | Valor |
|---|---|
| Avisos enviados / clientes distintos | 636 / 542 |
| Avisos con la ventana de 14 días cerrada | 621 |
| Reservaron dentro de los 14 días | 120 (**19,3 %**) |
| Mediana de días hasta reservar | 5,2 |
| Bajas por WhatsApp dentro de los 14 días | 13 (**2,1 %**) |
| No reservaron en 14 días | 501 |
| … volvieron entre 15 y 30 días | 78 |
| … volvieron entre 31 y 60 días | 66 |
| … volvieron entre 61 y 90 días | 10 |
| … todavía no volvieron | 347 |
| **Trabados** (avisados, sin volver, sin baja) | **319**: 49 avisados hace 0–30 días · 64 hace 31–60 · 206 hace 61–90 |

- **Flujo mensual estimado:** los 206 de 61–90 días son la tanda de la apertura (5 oct, se vació la base acumulada). En régimen entran **~50–65 trabados nuevos por mes** (64 en el mes 31–60 y 49 en el último, que todavía pueden volver). Es una estimación con dos meses de datos.

- **Lectura:**
  - El primer aviso funciona: 1 de cada 5 reserva, casi todos en la primera semana, con pocas bajas.
  - **Mucha gente vuelve tarde y sola:** 154 de los 501 (31 %) volvieron entre los 15 y los 90 días. A los 60 días del aviso ya había vuelto el 42 % (264 de 621). Un segundo contacto a los 30 días se llevaría el crédito de turnos que igual iban a llegar.
  - **Después de los 60 días la vuelta parece frenarse, pero todavía no se puede afirmar** (corregido el 18 dic: antes decía «casi se corta»). Volvieron 10 de los 216 que llegaron al día 60, cerca del 5 %, pero la apertura fue el 5 oct: se los pudo mirar solo unos 14 días más. En el tramo 31–60 volvieron 66. Llevado al mismo plazo, el ritmo sería más o menos la mitad, no cero.
  - **Lo que sí se sostiene:** a los 30 días es temprano. De los 423 que no habían vuelto al mes, al menos 76 (18 %) volvieron después sin otro mensaje.
  - **Los 206 avisados hace 61–90 días** son el núcleo del pedido de Dani: la tanda grande de la apertura (5 oct).
  - No hay grupo de control: no se sabe cuántos de los 120 hubieran vuelto igual sin aviso.
- **Riesgo a validar** (va al Supuesto más riesgoso): los trabados ya ignoraron un aviso, así que es probable que conviertan bastante menos que el 19,3 %. Que lleguen al 10 % no está asegurado.
- Las cifras son aproximadas: van por ficha y no por teléfono, y C no aplica todas las reglas de la campaña.

## Preguntas abiertas

- **Cuándo escribir de nuevo:** propuesta de 60 días desde el primer aviso. Es un criterio razonable, no un número que salga exacto de los datos. **El plazo lo elige Dani** y queda ajustable en la pantalla.
- **Texto de la pantalla:** que «Días mínimos entre dos avisos» diga lo que hace. Se puede arreglar aparte del segundo aviso. ¿Ahora o queda como pendiente?
- **¿El segundo aviso es la misma plantilla** o necesita otra (otro tono, un beneficio)? Lo decide Dani; puede requerir aprobación de Meta.
