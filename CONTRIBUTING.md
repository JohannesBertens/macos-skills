# Contributing to macos-skills

Anyone can [open an issue](https://github.com/JohannesBertens/macos-skills/issues/new) or [submit a pull request](https://github.com/JohannesBertens/macos-skills/compare). Small corrections, better prompts, accessibility feedback, theme ideas, new capabilities and reports from different Macs are welcome. You can send a PR directly. No prior issue, assignment or approval is required.

## Report a problem or suggest an idea

Describe what you asked the agent to do, what happened and what you expected. For a bug, include the macOS version, agent and relevant setup if known. A minimal example helps. For a feature, an example request in everyday language is a great start.

Public issues and PRs are visible to everyone. Remove names, home paths, network details, device identifiers, credentials and private artwork. Avoid uploading raw diagnostics, recovery files or screenshots of a personal desktop. For sensitive vulnerabilities use [private security reporting](https://github.com/JohannesBertens/macos-skills/security/advisories/new).

## Make a change

1. Edit a page on GitHub, or fork the repository, clone your fork and create a branch with `git switch -c my-change`.
2. Find the relevant [guide](skills/macos/references) or [DisplayLink package](skills/macos-displaylink). Keep each package usable on its own. If adding a capability, update the [router](skills/macos/SKILL.md) and [README](README.md).
3. Make the smallest useful change. For actions that edit a Mac, describe scope, how to verify the result and how to undo it. Prefer synthetic fixtures for tests. Use only assets you have permission to share under the [MIT license](LICENSE).
4. Run `uv run tests/check.py` from the repository root if possible. With Python 3.9+ and PyYAML installed, `python3 -B tests/check.py` also works. See [test scenarios](tests/AGENTS.md) for focused checks. You can contribute docs or a draft even without a Mac.
5. Push your branch to your fork and open a PR against `main`. Explain what changed, how you checked it and any remaining uncertainty. Drafts and requests for help are welcome.

See [AGENTS.md](AGENTS.md) for contributor guidance on privacy, testing and distribution. By contributing, you agree to share your contribution under the project's MIT license.
