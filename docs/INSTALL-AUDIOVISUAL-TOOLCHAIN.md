# Install A.VISUAL audiovisual toolchain

From the repository root on macOS:

```bash
chmod +x scripts/install-audiovisual-toolchain.sh
./scripts/install-audiovisual-toolchain.sh
```

The installer:
- Installs the verified Codex-compatible skills into this project using the `skills` CLI.
- Clones the reusable source repositories into `.tools/upstream/` for reference and local use.
- Installs `tegaki` as an npm dependency.
- Checks Node.js and FFmpeg prerequisites.

After installation:

```bash
npx hyperframes doctor
```

If HyperFrames is not on the PATH through the installed skill/runtime, use:

```bash
npx hyperframes --help
```

## Not included automatically

- `nateherkai/hyperframes-student-kit`: the repository could not be reliably read or verified during setup. The installer intentionally skips it rather than cloning an uncertain source.
- `openai/plugins`: the OpenAI plugin is a plugin bundle, not an ordinary skill package. Its README identifies `heygen-com/hyperframes` as the canonical source for the HyperFrames skills, which the installer installs directly.
- Third-party assets, footage, fonts, music and renders are not copied into this repository.

## Important

The installer downloads and runs third-party skill installer code via `npx skills add`, then clones public repositories. Review upstream licenses and scripts before commercial deployment. It does not overwrite the existing Astro application.
