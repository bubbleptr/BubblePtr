<p>
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="assets/banner.svg#still">
    <img src="assets/banner.svg" alt="Kieran Zhang — a cat watches the evening train by the sea" width="100%">
  </picture>
</p>

I’m **Kieran**, an **independent product builder**. I used to build developer tools in Big Tech. Now I design and ship open-source apps for coding agents. With [PiNomad](https://github.com/bubbleptr/pinomad), I can start a task at my desk and check on it from the train.

**Open to work** · [Email me](mailto:oldmeatovo@gmail.com) · [kieran.build](https://kieran.build) · [@ninthbit_ai](https://x.com/ninthbit_ai) · [中文](https://kieran.build/zh/)

## Recent projects

<a href="https://github.com/bubbleptr/domo"><img align="left" width="48" alt="Domo repository" src="assets/projects/domo.svg"></a> [**Domo**](https://github.com/bubbleptr/domo) [<img src="https://img.shields.io/github/stars/bubbleptr/domo?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="Domo stars" height="20" align="absmiddle">](https://github.com/bubbleptr/domo/stargazers) `Rust` `Rune` `Bun`\
On Dec 15, I [open-sourced](https://github.com/bubbleptr/domo/pull/160) my Mac app for [assigning tasks](https://github.com/bubbleptr/domo/blob/main/docs/screenshots/tasks.png) to Pi and Codex from [one chat](https://github.com/bubbleptr/domo/blob/main/docs/screenshots/chat.png).

<a href="https://github.com/bubbleptr/pinomad"><img align="left" width="48" alt="PiNomad repository" src="assets/projects/pinomad.svg"></a> [**PiNomad**](https://github.com/bubbleptr/pinomad) [<img src="https://img.shields.io/github/stars/bubbleptr/pinomad?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="PiNomad stars" height="20" align="absmiddle">](https://github.com/bubbleptr/pinomad/stargazers) `TypeScript` `Swift`\
Control [one self-hosted agent](https://pinomad.si/docs/) from [Mac, iPhone or the web](https://github.com/bubbleptr/pinomad/blob/main/docs/assets/demo.jpg). [v0.20.0 release notes](https://github.com/bubbleptr/pinomad/releases/tag/v0.20.0)

<a href="https://github.com/bubbleptr/awesome-pi"><img align="left" width="48" alt="Pi Index repository" src="assets/projects/pi-index.svg"></a> [**Pi Index**](https://github.com/bubbleptr/awesome-pi) [<img src="https://img.shields.io/github/stars/bubbleptr/awesome-pi?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="Pi Index stars" height="20" align="absmiddle">](https://github.com/bubbleptr/awesome-pi/stargazers) `Astro` `TypeScript`\
Explore [200+ Pi resources](https://piindex.dev/) and [compare extensions](https://piindex.dev/guides/) in English or [Chinese](https://piindex.dev/zh/).

<a href="https://github.com/bubbleptr/aoa"><img align="left" width="48" alt="aoa repository" src="assets/projects/aoa.svg"></a> [**aoa**](https://github.com/bubbleptr/aoa) [<img src="https://img.shields.io/github/stars/bubbleptr/aoa?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="aoa stars" height="20" align="absmiddle">](https://github.com/bubbleptr/aoa/stargazers) `Bun` `SQLite` &nbsp; [v0.3.0](https://www.npmjs.com/package/@aoa-dev/sdk/v/0.3.0)\
The SDK behind Domo lets agents pause for [MCP approvals](https://github.com/bubbleptr/aoa/pull/3) and resume after a crash.

<a href="https://github.com/bubbleptr/vpsgogo"><img align="left" width="48" alt="VPSGoGo repository" src="assets/projects/vpsgogo.svg"></a> [**VPSGoGo**](https://github.com/bubbleptr/vpsgogo) [<img src="https://img.shields.io/github/stars/bubbleptr/vpsgogo?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="VPSGoGo stars" height="20" align="absmiddle">](https://github.com/bubbleptr/vpsgogo/stargazers) `Go` `macOS`\
[Set up monitoring in bulk](https://github.com/bubbleptr/vpsgogo/pull/28) and get [renewal reminders](https://github.com/bubbleptr/vpsgogo/pull/6) for your servers.

<a href="https://github.com/bubbleptr/dureview"><img align="left" width="48" alt="dureview repository" src="assets/projects/dureview.svg"></a> [**dureview**](https://github.com/bubbleptr/dureview) [<img src="https://img.shields.io/github/stars/bubbleptr/dureview?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="dureview stars" height="20" align="absmiddle">](https://github.com/bubbleptr/dureview/stargazers) `Node` `Pi Durable`\
Type `/dureview` on a PR for a [self-hosted](https://github.com/bubbleptr/dureview#install) code review with inline findings.

## Open source contributions

I reproduced four bugs and traced each one to its cause. The maintainers merged fixes for all four.

**[Rune](https://github.com/anomalyco/rune) · macOS text input**\
Pinyin users got an ASCII comma instead of a full-width Chinese comma. I traced it to `winit` dropping punctuation outside active text composition. [Report&nbsp;#1239](https://github.com/anomalyco/rune/issues/1239) → [Fix&nbsp;#1546](https://github.com/anomalyco/rune/pull/1546)

**[Astryx](https://github.com/meta/astryx) · Meta’s design system**

- [Grouped tool calls](https://github.com/meta/astryx/issues/4830) clipped the hover highlight by 4 px per side. [Minimal repro](https://github.com/meta/astryx/issues/4830#issuecomment-5227120787) → [Fix&nbsp;#4858](https://github.com/meta/astryx/pull/4858)
- [The neutral theme](https://github.com/meta/astryx/issues/4833) rounded square corners by setting `--radius-none` to `0.25rem`. [Fix&nbsp;#4856](https://github.com/meta/astryx/pull/4856)
- [The scroll button](https://github.com/meta/astryx/issues/4834) showed its screen reader label as visible text. [Fix&nbsp;#4854](https://github.com/meta/astryx/pull/4854)

## Selected writing

- [How I configure Pi](https://kieran.build/blog/pi-agent-config-guide/) · [中文版](https://kieran.build/zh/blog/pi-agent-config-guide/)
- [Four lessons from building a Figma-to-code agent](https://kieran.build/blog/agentic-4-pitfalls/) · [中文版](https://kieran.build/zh/blog/agentic-4-pitfalls/)
- [独立开发周报 #3 · 我的多 Agent 工作流](https://kieran.build/zh/blog/indie-dev-weekly-03/)

<details>
<summary><strong>More projects</strong> · 7 tools and demos</summary>

- [**Pace**](https://github.com/bubbleptr/pace) [<img src="https://img.shields.io/github/stars/bubbleptr/pace?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="Pace stars" height="20" align="absmiddle">](https://github.com/bubbleptr/pace/stargazers) · Replay Pi sessions, inspect costs per turn and [attach annotated browser screenshots](https://github.com/bubbleptr/pace/releases/tag/v0.3.0) to prompts.
- [**Voily**](https://github.com/bubbleptr/Voily) [<img src="https://img.shields.io/github/stars/bubbleptr/Voily?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="Voily stars" height="20" align="absmiddle">](https://github.com/bubbleptr/Voily/stargazers) · Dictate on macOS with on-device speech recognition and optional Chinese-to-English translation.
- [**VibeBar**](https://github.com/bubbleptr/VibeBar) [<img src="https://img.shields.io/github/stars/bubbleptr/VibeBar?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="VibeBar stars" height="20" align="absmiddle">](https://github.com/bubbleptr/VibeBar/stargazers) · Check Codex and Kimi usage in the macOS menu bar.
- [**concerto**](https://github.com/bubbleptr/concerto) [<img src="https://img.shields.io/github/stars/bubbleptr/concerto?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="concerto stars" height="20" align="absmiddle">](https://github.com/bubbleptr/concerto/stargazers) · A Rust port of OpenAI’s Symphony.
- [**MindBack**](https://github.com/bubbleptr/MindBack) [<img src="https://img.shields.io/github/stars/bubbleptr/MindBack?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="MindBack stars" height="20" align="absmiddle">](https://github.com/bubbleptr/MindBack/stargazers) · Track attention on the desktop with Rust and Tauri.
- [**LawTriage**](https://github.com/bubbleptr/LawTriage) [<img src="https://img.shields.io/github/stars/bubbleptr/LawTriage?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="LawTriage stars" height="20" align="absmiddle">](https://github.com/bubbleptr/LawTriage/stargazers) · A voice agent demo for law firms that make intake calls.
- [**gtrboard**](https://github.com/bubbleptr/gtrboard) [<img src="https://img.shields.io/github/stars/bubbleptr/gtrboard?style=flat-square&amp;label=%E2%98%85&amp;labelColor=51417d&amp;color=ffd38a" alt="gtrboard stars" height="20" align="absmiddle">](https://github.com/bubbleptr/gtrboard/stargazers) · Turn GitHub Trending discoveries into short video ideas.

</details>

<details>
<summary><strong>Languages</strong> · GitHub Linguist</summary>

<!-- TECH_STACK_START -->
_GitHub Linguist · 14 public repositories · 2026-12-16 · languages ≥1% by bytes._

| Language | Share | Top repos |
| --- | ---: | --- |
| TypeScript | 67.4% | pinomad, pace, dureview, aoa |
| Swift | 12.8% | pinomad, Voily, VibeBar, pace |
| Rust | 11.7% | pinomad, domo, concerto, MindBack |
| Go | 2.7% | vpsgogo |
| CSS | 1.8% | pinomad, pace, awesome-pi, ZenBlog |
| MDX | 1.1% | pinomad, ZenBlog |
<!-- TECH_STACK_END -->

<sub>Calculated by [update_tech_stack.sh](scripts/update_tech_stack.sh).</sub>

</details>
