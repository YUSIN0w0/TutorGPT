---
name: public-geometry-figures
description: Make lecture-note geometry figures with a GeoGebra-first workflow and use AI for bounded cleanup rather than blind TikZ invention.
---

# Public Geometry Figure Skill

## Preferred workflow

1. The teacher constructs the figure in GeoGebra.
2. The teacher verifies every defining incidence, perpendicularity, parallelism, tangency, and point order.
3. The teacher exports `.tex` or `.asy` with a trusted GeoGebra plugin, and may also provide the `.ggb` file and a preview PDF/SVG.
4. Give the exported asset to the AI agent for integration into the lecture source.
5. Compile with XeLaTeX and inspect the figure at normal page size.
6. Use the AI assistant only for bounded tasks such as label placement, naming cleanup, integration, or explaining a compile error. The AI must not reconstruct the geometry.

## Do not trust visual plausibility

A diagram that looks right may encode a false special case. Recheck:

- points that are supposed to be intersections;
- lines that are supposed to be tangent or perpendicular;
- cyclic order and inside / outside placement;
- dashed versus solid witness lines;
- label collisions and unreadable small marks.

If the figure is complex, leave a clear TODO and list the required objects for the teacher to construct rather than asking an AI model to hallucinate a polished TikZ diagram.

## Minimal AI request

```text
Do not reconstruct or redraw the geometry. The teacher's GeoGebra export is authoritative.
Only integrate the supplied export, improve LaTeX label placement, and preserve all coordinates and defining objects.
Return a minimal patch and list any labels that still need human inspection.
```
