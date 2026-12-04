# A.VISUAL — Audiovisual toolchain integration

Status: initial integration plan, 2026-12-03  
Target branch: `integration/audiovisual-toolchain`

## Goal

Turn A.VISUAL into the control center for repeatable audiovisual production without replacing its existing Astro site or importing third-party source code wholesale.

## Architecture

- Keep the existing Astro application at the repository root.
- Keep each finished video as an independent project under `video-projects/<project-slug>/`.
- Use HyperFrames as the primary HTML/CSS/GSAP composition and rendering workflow.
- Store reusable, project-owned assets and templates under `motion-library/` only after their license and provenance have been checked.
- Keep production briefs, storyboards, shot lists, design rules, and QC reports with each video project.

## Upstream projects reviewed

| Repository | Intended role | Integration decision |
|---|---|---|
| `openai/plugins/plugins/hyperframes` | Codex skills for HyperFrames authoring, CLI, registry, GSAP, and website-to-video | Primary workflow reference. Install the plugin/skills in the Codex environment; do not vendor the entire plugin into the Astro app. |
| `gongnyang/reelforge` | Direction-first motion-graphics pipeline, verified choreography gallery, lint gates and render QC | Reference for creative direction, scene contracts and QC. Evaluate its CLI/runtime separately before adopting code. README states Apache-2.0 for code; verify assets and media separately. |
| `nutllwhy/hyperframes-motion-library` | Parameterized motion templates, 16:9 and 9:16 variants, reusable styles | Candidate template source. Review individual files and license before copying or adapting. |
| `tugrawork-creator/saas-motion-kit` | Motion themes, transitions, storyboard playbook, variety audit and delivery tools | Creative reference and optional workflow tools. Check repository license and dependencies before reuse. |
| `gkurt/tegaki` | Handwriting animation from fonts; SVG output and framework renderers | Optional effect for handwritten titles, annotations and signatures. README states MIT. |
| `omkamal/animated-diagrams-skill` | Animated SVG/GSAP diagrams with MP4/GIF/SVG/HTML outputs | Specialized explainer/diagram workflow; README states Apache-2.0. Check Node 22+ and HyperFrames/FFmpeg requirements. |
| `alchaincyf/huashu-design` | Agent-agnostic design skill and visual direction process | Use as a design ideation/reference skill, not as the rendering engine. README states MIT. |
| `AgentsORG/design-engineering` | Design engineering review and implementation guidance | Pending verification: README and exact skill entrypoint still need to be inspected. |
| `nateherkai/hyperframes-student-kit` | Possible HyperFrames learning/examples kit | Pending verification: README could not be fetched reliably; do not install until repository contents are confirmed. |
| `AbubakrChan/product-launch-motion` | Product launch film workflow | v2 uses plain HTML, closed-form springs, Playwright and FFmpeg rather than HyperFrames; v1 legacy uses HyperFrames. Treat as an alternative pipeline, not a HyperFrames dependency. README states MIT for skill/references; sample films are excluded. |

## Runtime requirements

The HyperFrames plugin README specifies Node.js 22+ and FFmpeg. The current Astro app declares Node >=22.12.0, so its Node engine requirement is compatible. FFmpeg, Chrome/Playwright, and the HyperFrames CLI still need to be checked on the actual production machine.

Do not add all upstream packages to the Astro app's dependencies. Video tooling should remain isolated from the website build unless a concrete shared dependency is proven necessary.

## Standard project layout

```text
video-projects/
  <project-slug>/
    BRIEF.md
    DESIGN.md
    STORYBOARD.md
    assets/
    compositions/
    renders/          # generated output; normally gitignored
    qc/
motion-library/
  README.md           # curated, license-checked, project-owned templates only
```

## Standard production gates

1. Brief: audience, message, platform, duration, aspect ratio and deliverables.
2. Direction: narrative arc, visual metaphor, scene beats and reference provenance.
3. Design lock: palette, type, safe areas, motion language and explicit anti-patterns.
4. Storyboard: one row per scene with timing, purpose, copy, visual event and asset needs.
5. Build: author HTML/CSS/GSAP compositions in HyperFrames.
6. Validate: HyperFrames lint, visual inspect, preview and render.
7. QC: inspect representative frames and full playback; verify spelling, brand assets, audio, framing, duration and export settings.
8. Delivery: final exports, project source, asset/license notes and QC report.

## Important constraints

- Do not commit client footage, licensed stock, music, fonts, credentials, API keys, or large renders unless explicitly intended and rights are clear.
- Keep original upstream credits and license notices when adapting any code or assets.
- Do not represent generated or illustrative UI, metrics, people, testimonials, or customer claims as real.
- Do not change the existing Astro app's identity or dependencies as part of the initial video-toolchain setup.
- Keep the work on this integration branch until reviewed and merged.
