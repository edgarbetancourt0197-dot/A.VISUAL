---
name: avisual-video-production
description: Plan, direct, build, validate, and deliver audiovisual videos for A.VISUAL using HyperFrames, GSAP, reusable motion references, and a production QC workflow. Use when creating brand videos, product launches, explainers, social videos, animated diagrams, titles, overlays, or motion-graphics projects.
---

# A.VISUAL Video Production

Use the production toolchain documented in `docs/AUDIOVISUAL-TOOLCHAIN.md`.

## Required sequence

1. Clarify or extract the brief: objective, audience, platform, duration, aspect ratio, language, deliverables, brand assets, and factual claims.
2. Create or update `BRIEF.md`, `DESIGN.md`, and `STORYBOARD.md` in a dedicated `video-projects/<slug>/` folder.
3. Define the visual identity before authoring compositions. Read the project's `DESIGN.md`; do not invent generic brand colors or fonts.
4. Plan each scene by purpose, duration, visual event, on-screen copy, assets, and transition.
5. Build the end-state layout before adding animation. Prefer responsive scene containers and avoid absolute positioning for main content containers.
6. Use HyperFrames for HTML/CSS/GSAP compositions and its CLI for scaffold, lint, inspect, preview, and render.
7. Run lint and visual inspection before final rendering. Review the actual rendered video, not just source HTML.
8. Deliver the requested aspect ratio(s), frame rate, codec, and audio mix. Include a QC checklist and note any unresolved limitation.

## Creative direction

- Prefer a clear visual idea and a cinematic sequence over default slide/card layouts.
- Use a distinct motion vocabulary that supports the message; vary entrances, transitions, camera movement, pacing, and scene scale intentionally.
- Keep typography readable on the target device and respect platform safe areas.
- Do not add facts, numbers, product features, testimonials, customers, or claims not supported by the brief or source material.
- Credit reference work when borrowing a specific visual idea. Do not copy a complete design or template without checking its license.

## HyperFrames commands

Check the environment first:

```bash
node --version
ffmpeg -version
npx hyperframes doctor
```

Typical project loop:

```bash
npx hyperframes init <project-name>
npx hyperframes lint
npx hyperframes inspect
npx hyperframes preview
npx hyperframes render --quality standard
```

Use `--quality draft` for iteration and `--quality high` for final delivery when appropriate. Confirm actual CLI output and supported options before relying on a flag.

## Specialized references

- ReelForge: direction gates, choreography gallery, scene-level QC.
- HyperFrames motion library: reusable parameterized templates, including landscape and portrait variants.
- SaaS Motion Kit: storyboard variety, creative direction and transition ideas.
- Tegaki: handwriting animation.
- Animated Diagrams Skill: technical diagrams and narrated explainers.
- Huashu Design: visual direction and design critique.
- Product Launch Motion v2: an alternative HTML/Playwright/FFmpeg pipeline, not the primary HyperFrames renderer.

Do not install or copy pending/unverified repositories. Check each upstream license, dependencies, provenance and file-level requirements before adoption.
