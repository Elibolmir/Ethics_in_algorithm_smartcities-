---
name: auditar
description: Audita los documentos de la carpeta 01_DOCUMENTOS_PARA_AUDITAR con el equipo de agentes expertos y guarda un informe por documento en 02_INFORMES. Usar cuando la usuaria diga "audita", "revisa mis documentos", "/auditar" o deje archivos nuevos en la carpeta.
---

# Auditoría de documentos

## 1. Detectar qué auditar
- Lista los archivos de `01_DOCUMENTOS_PARA_AUDITAR/` (incluidas subcarpetas; ignora `.gitkeep`).
- Un documento está **pendiente** si no existe en `02_INFORMES/` un informe cuyo nombre empiece por su nombre base.
- Si la usuaria nombra un archivo concreto, audita solo ese (aunque ya tenga informe: crea uno nuevo con la fecha de hoy).
- Si no hay nada pendiente, dilo en una línea.
- Muestra la lista de pendientes y empieza.

## 2. Leer y clasificar
Para cada documento:
- Léelo entero (PDF, .md, .txt directamente; .docx/.xlsx/.pptx con las herramientas disponibles; si no se puede leer, pide que se guarde como PDF).
- Identifica **tipo, autor probable (usuaria / IA / tercero), objetivo y audiencia**.
- Elige los expertos pertinentes (normalmente 2–4):

| Si el documento trata de… | Agentes |
|---|---|
| contratos, normativa, riesgos legales, datos personales | `abogado-europeo` |
| salud, neurodivergencia, nutrición, deporte | `medico-salud` |
| trámites, gestiones, organización, consumo | `vida-cotidiana` |
| dinero, negocio, estrategia, marketing, fiscalidad, subvenciones | `financiero` |
| tecnología, IA, código, automatización, datos | `tecnologia-ia` |
| investigación, PhD, papers, docencia, conferencias | `catedratico` |

## 3. Consultar a los expertos
- Lanza los agentes elegidos **en paralelo** (herramienta Agent con su `subagent_type`). A cada uno dale: ruta del documento, objetivo, audiencia y la petición de devolver errores (dónde / por qué / corrección), riesgos, puntuación 1–10 en su área, alternativas favorables y nivel de confianza.
- Si un experto contradice a otro, señálalo en el informe y explica cuál está mejor fundamentado.

## 4. Redactar el informe
- Aplica el marco y el **formato de salida de la skill `revision-estrategica`** (veredicto, puntuación, errores de más grave a menos grave, puntos fuertes, alternativas a favor, plan de acción 🔴🟡🟢, verificación).
- Añade una sección **"Opinión de los expertos"** con 2–4 líneas por agente consultado.
- Guarda en `02_INFORMES/<nombre-base>_informe_<AAAA-MM-DD>.md`.

## 5. Resumen final en el chat
Una tabla breve: documento | nota global | problema principal | primera acción. Nada más.

## Reglas
- No modificar, mover ni borrar los documentos originales.
- No inventar nada; lo no comprobado se marca `⚠️ No verificado`.
- Si el documento contiene datos muy sensibles de terceros, avisar antes de enviarlos a búsquedas web.
