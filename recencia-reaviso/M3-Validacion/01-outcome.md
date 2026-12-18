---
concepto: outcome
modulo: M3
estado: borrador
resumen: "Que vuelvan los inactivos que ya recibieron un aviso y no reservaron (número a fijar con la línea de base del primer aviso)"
actualizado: 2026-12-18
---

# Outcome

> **Qué es:** El cambio de comportamiento que buscamos, con un número. No es lo que construimos (output).
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Alternativas](../M2-Problema/06-alternativas.md) · [Propuesta de valor](../M2-Problema/07-propuesta-valor.md)
> **Alimenta:** [Hipótesis de valor](02-hipotesis.md) · [Supuesto más riesgoso](03-supuesto-riesgoso.md)

## Desarrollo

**El pedido (18 dic 2026).** Dani mandó un texto armado con ChatGPT a partir de la pantalla de Campañas: unos 300 clientes no reciben «Ya te toca volver» con el motivo «Ya se le avisó después de su última visita», aunque llevan meses sin volver. Pide que vuelvan a entrar cuando se cumplan la inactividad y el tiempo mínimo desde el último aviso, sin tocar las otras exclusiones (consentimiento, bajas, fallos de envío, turno reservado), y evaluar un máximo de recordatorios por período.

**Lo que hace hoy el sistema** (verificado en el código, `develop`):
- La regla es **un aviso por visita**. El par cliente + turno de origen queda `ya_avisado` para siempre, y hasta una visita nueva ese cliente no vuelve a recibir (`ElegibilidadRecenciaService.ts` L258 y la consulta de `PostgresCampaniaRepository.ts`).
- El parámetro «Días mínimos entre dos avisos a la misma persona» (`cooldown_dias`, hoy 30) solo separa avisos de visitas o servicios distintos. Dani lo lee como «a los 30 días le llega otro», y eso no pasa: **la pantalla promete algo que la regla no hace.**
- Las exclusiones que Dani quiere mantener ya andan por separado y no dependen de `ya_avisado`.

**Pedido vs. problema.** «Que vuelvan a ser elegibles» es una **solución**. El problema que hay detrás: un cliente que no respondió al primer aviso hoy queda **perdido para la campaña** hasta que vuelva solo.

**Quién es el usuario.** Hay dos niveles:
- de la herramienta, **Dani**, que arma y mira la campaña;
- del resultado, **el cliente inactivo**, que vuelve o no vuelve.

El outcome se mide sobre lo segundo. Lo primero (que Dani entienda qué pasa) es un problema aparte, de pantalla: ver Preguntas abiertas.

**Candidatos:**

| | Outcome | Qué premia | Problema |
|---|---|---|---|
| A | **% de clientes ya avisados una vez, sin volver, que reservan dentro de la ventana de atribución después del segundo aviso** | Recuperar justo a los que hoy quedan trabados | Si se mira solo, empuja a insistir más: necesita guardias fuertes |
| B | % de clientes vencidos (avisados o no) que vuelven en el trimestre | La salud general de la recencia | Mezcla el efecto del primer aviso: no deja ver si el segundo suma |
| C | Que baje la cantidad de clientes con el motivo «ya avisado» | Nada útil | Es un output disfrazado: se cumple mandando más, vuelva o no la gente |

**Recomendado: A** (producto), con este resultado de negocio mirado al lado: **turnos recuperados por mes** con el segundo aviso.

**El número.** Todavía no se fija. Sale de la **línea de base del primer aviso**: qué % de los avisados reservó en la ventana. Antes de mirar esos datos (línea en la arena) se propone esta regla:
- el segundo aviso vale la pena si convierte **al menos la mitad** de lo que convierte el primero;
- y no rompe ninguna guardia.

**Guardias** (lo que no se rompe mientras se mueve el outcome):
1. **Bajas:** la tasa de BAJA por aviso del segundo aviso no supera el doble de la del primero.
2. **Salud del número:** la calidad del número en Meta sigue en verde. Es el mismo número que manda las confirmaciones y los recordatorios de turno.
3. **Costo:** el gasto en Meta se mantiene en el régimen actual (USD 30–45 por mes) o se justifica con los turnos recuperados.
4. **Tope por persona:** hay un máximo de avisos por período de inactividad (es el pedido de Dani; el número se decide en Priorización o en el PRD).
5. **Exclusiones intactas:** consentimiento, baja, fallos repetidos, turno reservado, vino hace poco y silencio después de un turno cancelado.

## Decisión

Pendiente de Juan: elegir A, B o C (o ajustar uno).

## Evidencia

- Código: un aviso por visita, `ya_avisado` por turno de origen (verificado el 18 dic 2026).
- Spec de campañas, §2.3: «ya_avisado» con el texto que ve Dani; riesgo de calidad del número en Meta.
- Unos 300 clientes con ese motivo: lo dice Dani, que lo vio en la pantalla. **No está verificado con datos todavía.**

## Preguntas abiertas

- **Línea de base del primer aviso:** conversión en la ventana y tasa de BAJA. Sale de una consulta de solo lectura en prod que corre Juan. Bloquea fijar el número.
- **Los ~300:** cuántos son de verdad, y hace cuánto se les avisó. Misma consulta.
- **Texto de la pantalla:** que «Días mínimos entre dos avisos» diga lo que hace. Se puede arreglar aparte del segundo aviso. ¿Ahora o queda como pendiente?
- **¿El segundo aviso es la misma plantilla** o necesita otra (otro tono, un beneficio)? Lo decide Dani; puede requerir aprobación de Meta.
