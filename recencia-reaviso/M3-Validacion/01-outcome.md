---
concepto: outcome
modulo: M3
estado: borrador
resumen: "Principal (negocio, provisorio): vuelven los clientes ya avisados que siguen sin volver · al lado: Dani entiende y controla a quién se le vuelve a escribir"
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

**Pedido vs. outcome.** «Que vuelvan a ser elegibles» es una **solución** (output): se cumple el día del deploy, aunque no vuelva nadie. Para llegar al outcome, la pregunta es **para qué** lo quiere Dani. Hay dos lecturas, y las dos valen:

1. **Para que la campaña haga lo que él configuró.** Dani cargó un «tiempo mínimo desde el último aviso» y siente que el sistema no lo respeta. El usuario es **él**, y el problema es de control y confianza en la herramienta. (Lo mismo pasó en la lista vieja: el usuario terminó siendo el dueño que arma sus campañas.)
2. **Para que vuelvan esos clientes.** Es el resultado de negocio: el cliente inactivo que no respondió al primer aviso hoy queda perdido para la campaña hasta que vuelva solo.

**Los dos niveles:**

| Nivel | Outcome | Cómo se mide |
|---|---|---|
| **Negocio (principal, provisorio)** | **Vuelven los clientes que no respondieron al primer aviso y siguen sin volver** | % de clientes ya avisados una vez, sin volver, que reservan dentro de la ventana de atribución después de un nuevo contacto (reaviso de recencia o win-back) · turnos recuperados por mes |
| **Producto (al lado)** | **Dani entiende y controla a quién se le vuelve a escribir, y la campaña hace lo que él configuró** | Dani predice bien quién sale y quién no (lo que espera coincide con lo que ve en la vista previa) · deja de reportar «gente trabada» · ajusta él mismo el reaviso, sin pedirnos cambios |

**Por qué el de negocio es el principal** (18 dic, provisorio): la hipótesis de Juan (ver Preguntas abiertas) es que el problema de fondo son clientes perdidos que ninguna campaña toca, no una pantalla confusa. Lo confirma Dani.

**Por qué separarlos.**
- El problema de Dani puede resolverse en buena parte con una pantalla que explique bien la regla y un control claro del tipo «volver a avisar a los X días, máximo N veces».
- Pero si los datos muestran que el segundo aviso casi no trae a nadie, el nivel de negocio dice que **no conviene prenderlo para todos**, aunque la opción exista. En ese caso Dani igual gana: entiende por qué y decide con números.

**El número del nivel de negocio.** Todavía no se fija. Sale de la **línea de base del primer aviso**: qué % de los avisados reservó en la ventana. La vara se fija antes de mirar los datos (línea en la arena):
- el segundo aviso vale la pena si convierte **al menos la mitad** de lo que convierte el primero;
- y no rompe ninguna guardia.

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

**18 dic 2026, Juan:** dos niveles. Primero quedó como principal el de producto (Dani entiende y controla el reaviso). Ese mismo día, con la hipótesis del hueco del win-back, Juan pasa a principal el de **negocio** (vuelven los ya avisados que siguen sin volver) y deja el de control al lado, con las guardias. Es **provisorio** hasta que Dani responda el «para qué». El outcome mide la vuelta, no el canal: sirve para comparar el reaviso de recencia con el win-back.

## Evidencia

- Código: un aviso por visita, `ya_avisado` por turno de origen (verificado el 18 dic 2026).
- Spec de campañas, §2.3: «ya_avisado» con el texto que ve Dani; riesgo de calidad del número en Meta.
- El pedido de Dani dice «cuando cumplan las condiciones **configuradas**»: apoya la lectura de control.
- Unos 300 clientes con ese motivo: lo dice Dani, que lo vio en la pantalla. **No está verificado con datos todavía.**

## Preguntas abiertas

- **Para Dani: «¿Para qué querés que vuelvan a entrar?»** ¿Le molesta que la campaña no respete lo que configuró, o le preocupa perder a esos clientes? La responde Dani (la lleva Juan). No bloquea seguir, pero puede cambiar cuál nivel es el principal.
  - **Hipótesis de Juan (18 dic 2026, no es respuesta de Dani):** lo pide porque el freno «un solo aviso por visita» deja afuera a potenciales clientes que hace meses no vuelven. A esa gente la tendría que tocar el **win-back** (cliente perdido), que nunca se desarrolló: está en el roadmap de campañas (diseño §3.2, textos `winback_regreso` / `winback_simple`), postergado el 10 oct «para cuando se trabaje la base vieja», con la nota «definir cómo convive con recencia (mismo eje, excluyentes)».
  - **Si se confirma:** pesa más el nivel de **negocio** (recuperar clientes perdidos) que el de control. Y Dani estaría usando recencia para tapar el hueco del win-back: un «ya te toca volver» a alguien que se fue hace meses puede rendir menos que un mensaje de regreso con beneficio (los beneficios ya existen desde C3). La solución pasa a tener **dos candidatas** que se comparan en Alternativas y Estrategia: reaviso de recencia con tope, o win-back sobre los ya avisados que no volvieron.
- **Línea de base del primer aviso:** conversión en la ventana y tasa de BAJA. Sale de una consulta de solo lectura en prod que corre Juan. Bloquea fijar el número del nivel de negocio.
- **Los ~300:** cuántos son de verdad, y hace cuánto se les avisó. Misma consulta.
- **Texto de la pantalla:** que «Días mínimos entre dos avisos» diga lo que hace. Se puede arreglar aparte del segundo aviso. ¿Ahora o queda como pendiente?
- **¿El segundo aviso es la misma plantilla** o necesita otra (otro tono, un beneficio)? Lo decide Dani; puede requerir aprobación de Meta.
