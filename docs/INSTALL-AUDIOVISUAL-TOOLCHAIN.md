# Install A.VISUAL audiovisual toolchain

From the repository root on macOS:

```bash
chmod +x scripts/install-audiovisual-toolchain.sh
./scripts/install-audiovisual-toolchain.sh
```

The installer:
- Installs Codex-compatible skills for ReelForge, Animated Diagrams, Design Engineering, Huashu Design, the HyperFrames Motion Library, SaaS Motion Kit, Product Launch Motion, and HyperFrames.
- Clones the upstream source repositories into `.tools/upstream/`.
- Installs the HyperFrames Student Kit with its documented `npm ci`, `npm run setup`, and `npm test` steps.
- Installs `tegaki` as an npm dependency.
- Checks Node.js, FFmpeg and ffprobe prerequisites.

After installation:

```bash
npx hyperframes doctor
```

## OpenAI HyperFrames plugin

The OpenAI Plugins repository describes the HyperFrames plugin and lists five skills: HyperFrames authoring, CLI, registry, GSAP, and website-to-HyperFrames. Its README says the canonical source for those skills is `heygen-com/hyperframes`; the installer installs that canonical skill source rather than copying the whole OpenAI Plugins monorepo into this project.

## Important

The installer downloads and runs third-party skill installer code via `npx skills add`, clones public repositories, and runs the Student Kit's documented setup and tests. Review upstream licenses and scripts before commercial deployment. It does not overwrite the existing Astro application. It does not install API keys or upload footage.
