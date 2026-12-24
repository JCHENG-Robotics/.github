# Organization profile assets

> Updated 2026-12-24. The current PyRUA videos are documented in §3.2.
> The earlier PiPER X footage remains in §3.1. The earlier diagrams reflect the 2026-12-16 snapshot. The roadmap
> records the offline RGB-D replay and the continuing OCM C5 block.
> The learning diagram includes
> optional dataset quality review before an approved LeRobot export, with the
> capture core in mock scope and the read-only Studio LAN status and review
> checks.
> These assets support [`../README.md`](../README.md) and
> [`../README.zh-CN.md`](../README.zh-CN.md). The SVGs are self-contained: no
> scripts, no external fonts and no third-party service. Photographs are either
> committed with provenance or linked from an owner repository (see §3.1).

The December 16 replay note in the motion and roadmap figures comes from [Studio #81](https://github.com/JCHENG-Robotics/jcheng-studio/pull/81). The learning workflow distinguishes the existing dataset evidence from the later offline reimport in [Learning #78](https://github.com/JCHENG-Robotics/jcheng-learning/pull/78). Historical evidence figures retain their original scope.

## 1. File map

| File | Size | Purpose |
|---|---|---|
| `banner-en-light.svg` / `banner-en-dark.svg` | 1600×460 | English hero |
| `banner-zh-light.svg` / `banner-zh-dark.svg` | 1600×460 | Chinese hero |
| `architecture-light.svg` / `architecture-dark.svg` | 1600×1020 | Five layers, side planes and hardware plane |
| `dependencies-light.svg` / `dependencies-dark.svg` | 1600×900 | Responsibility clusters, allowed and forbidden edges |
| `motion-path-light.svg` / `motion-path-dark.svg` | 1600×780 | Approved motion path and scoped replay evidence |
| `evidence-light.svg` / `evidence-dark.svg` | 1080×840 | Frozen-baseline evidence |
| `learning-workflow-light.svg` / `learning-workflow-dark.svg` | 1600×760 | Data collection and robot learning |
| `roadmap-light.svg` / `roadmap-dark.svg` | 1600×900 | P0–P7 platform and S0–S8 ore-sorting stages |
| `photos/armpi-first-grasp.jpg` | 900×1200 | Real ArmPi Ultra, first grasp |
| `photos/jcheng-studio-data-review.webp` | 1440×960 | JCHENG Studio review workbench with synthetic sample data |
| `photos/armpi-debug-studio.jpg` | 1100×825 | Frozen baseline operator console |
| `photos/ore-s1-public-overlay.jpg` | 1100×825 | Offline ore S1 overlay on public data |
| [PyRUA-PiPER-X](video/pyrua-piper-x.mp4) · [Preview](video/pyrua-piper-x.webp) | 588×392 · 420×280 | Green-on-red stacking, real time and 2× excerpt |
| [PyRUA-LabTray](video/pyrua-labtray.mp4) · [Preview](video/pyrua-labtray.webp) | 420×336 · 420×280 | B2 tray placement, real time and 2× excerpt |
| [Full PiPER X hardware video](video/piper-x-tray-hardware.mp4) | 720×1280 | 34 s, original speed, silent H.264 |
| [Tray sequence](video/piper-x-tray-stages.webp) | 1672×632 | Grip, transfer and withdrawal |
| [Motion preview](video/piper-x-tray-preview.webp) | 462×484 | Cropped excerpt at twice the recorded speed |

## 2. Light / dark convention

Every diagram has a light and a dark variant with the same layout and text. The
organization profile uses **absolute raw URLs**, because relative paths are
resolved inconsistently on organization profile pages (web vs mobile):

```html
<img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/banner-en-light.svg#gh-light-mode-only" alt="..." width="100%">
<img src="https://raw.githubusercontent.com/JCHENG-Robotics/.github/main/profile/assets/banner-en-dark.svg#gh-dark-mode-only" alt="..." width="100%">
```

Use both tags together; do not reference only one variant. The two files must be
edited together so text and geometry stay in sync. Document links use absolute
`https://github.com/JCHENG-Robotics/.github/blob/main/...` URLs for the same
reason.

## 3. Photo provenance and licenses

| File | Source | License | Processing |
|---|---|---|---|
| `photos/armpi-first-grasp.jpg` | `jcheng-manipulation/evidence/phase2/onsite_20261118/first_grasp/operator_grasp_20261118.jpg` | Baseline MIT (own photograph) | EXIF orientation applied; resized to 900×1200 |
| `photos/armpi-debug-studio.jpg` | `jcheng-manipulation/evidence/studio_g5/20261118/hardware_dashboard.png` | Baseline MIT (own screenshot) | Cropped to the top 4:3 dashboard; resized to 1100×825 |
| `photos/jcheng-studio-data-review.webp` | [Studio workbench source](https://github.com/JCHENG-Robotics/jcheng-studio/tree/5e87868a0e6a82667b761d13bf855cdd8e1e9eaf), Chromium mock run on 2026-12-11 | Owner-authorized screenshot | Full viewport, WebP encoding |
| `photos/ore-s1-public-overlay.jpg` | `jcheng-perception/evidence/ore_scene_s1_20261126/overlays/public_40_1.jpg` | **CC BY 4.0**, Mendeley Data “benchmark for rock blasting”, `40_70mm` subset | Cropped to 4:3; resized to 1100×825 |

The ore overlay is a **qualitative** overlay generated offline by
`jcheng-perception` on a public dataset. It is not a metric input and must not be
presented as real-ore accuracy. Keep the CC BY 4.0 attribution in both READMEs.

The legacy 8-week Panda simulation (`jcheng-manipulation/docs/demo.gif`) is
**not** stored here. It is linked from the Hardware section as archived work and
is explicitly **not** ArmPi hardware.

### 3.1 PiPER X hardware footage

The owner supplied the side-view recording and authorized public display of
the silent video and previews on 2026-12-21. That date refers to publication
approval. The recording date and session ID are unknown.

The MP4 retains all 1,021 frames, their presentation timestamps and the full
camera view. The export removes the audio track and source metadata. The
three-panel image uses crops at approximately 13.8, 18.0 and 30.8 seconds.
The animated WebP shows 10.5–31.5 seconds at 2× speed.

The side view shows the gripper lifting the tray, moving it over the black
fixture and releasing it. The contact between the tray and fixture is obscured.
The [initial trial](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_pick_place)
and [later retry](https://github.com/JCHENG-Robotics/jcheng-system/tree/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_tray_retry_pick_place)
are separate records from 2026-12-01. Neither has been matched to this clip.

The older [retry photograph](https://github.com/JCHENG-Robotics/jcheng-system/blob/e5f1fffa5aa7fb85465fc0aadd177f9744ccded5/deploy/piper-cell/evidence/20261201_tray_retry_pick_place/tray_after_place1_crop_1201.png)
remains in `jcheng-system`. It shows the unsuccessful retry. Keep platform
and trial labels with each image. No AR5 photograph is available here.

### 3.2 PyRUA physical demonstrations

The two owner-provided recordings were prepared for the profile on 2026-12-24.
Each MP4 retains the original sequence and frame timestamps. The exports
crop to the workbench to exclude bystanders’ faces, remove the audio and
source metadata, and use H.264. Each looping WebP is a 2× excerpt at 15 fps.

- **PyRUA-PiPER-X** · The 752-frame clip (25.05 s) matches the
  [archived green-on-red source](https://github.com/JCHENG-Robotics/jcheng-research/blob/7fd82e3bd0530f3a9f8ad6961765956079302060/experiments/20261222-pyrua-piper-x/logs/video.sha256)
  before processing. The preview covers 3.5–23.5 s. The clip shows one stack.
  [Six saved verifier outputs](https://github.com/JCHENG-Robotics/jcheng-research/blob/7fd82e3bd0530f3a9f8ad6961765956079302060/experiments/20261222-pyrua-piper-x/result.md)
  have no shared trial identifier with this video.
- **PyRUA-LabTray** · The 891-frame clip (29.70 s) comes from the frozen
  2026-12-23 B2 hardware report. The preview covers 5.7–29.7 s. The
  [38-record review](https://github.com/JCHENG-Robotics/jcheng-research/blob/7fd82e3bd0530f3a9f8ad6961765956079302060/experiments/20261224-pyrua-labtray/result.md)
  separates 35 full runs from three continuations. The B2 window was selected
  and the A2 runs span revisions. The video does not add another trial.

## 4. SVG construction

- Plain SVG primitives only: `<rect>`, `<line>`, `<path>`, `<circle>`, `<text>`.
- No `<script>`, `<foreignObject>`, external `<image>`, remote `@import` or web
  font. The only `http://` string is the required SVG namespace.
- Each file has `<title>` and `<desc>`; the README supplies an `alt` attribute.
- Status is encoded with a text label and a shape/dot, not colour alone.
- The generator is intentionally **not** committed: the organization Python
  policy only permits `scripts/check_boundaries.py` and
  `scripts/test_check_boundaries.py`. Edit the SVGs directly, or regenerate
  out-of-tree and copy the files.

## 5. Palette

| Token | Light | Dark |
|---|---|---|
| Background | `#FFFFFF` | `#0B0F14` |
| Panel | `#F6F8FA` | `#111820` |
| Border | `#D5DDE6` | `#263341` |
| Text | `#0F1720` | `#F2F5F8` |
| Muted | `#5A6675` | `#9AA8B6` |
| Industrial blue | `#1F5FE0` | `#5B9BFF` |
| Verified green | `#1A7F37` | `#3FB950` |
| Partial amber | `#8A5A00` | `#D29922` |
| Failed / blocked red | `#B42318` | `#F85149` |
| Frozen blue | `#0B6BCB` | `#58A6FF` |

## 6. Maintenance

1. Change the light and dark variants together.
2. Keep viewBox dimensions unchanged; the README assumes the aspect ratio.
3. Do not add new claims to a diagram unless the same claim is in the README and
   traceable to a repository record.
4. If an asset is replaced, update the provenance table and the README caption.
5. Keep file names stable; external links may point at the full-size SVG.

## 7. Evidence links

- Baseline evidence: `jcheng-manipulation/evidence/`.
- Baseline 1: [`../../docs/baseline1/`](../../docs/baseline1/README.md).
- Platform transition: [`../../docs/platform-transition.md`](../../docs/platform-transition.md).
- Safety and limitations: [`../../docs/safety-and-limitations.md`](../../docs/safety-and-limitations.md).
