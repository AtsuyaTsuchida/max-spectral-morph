# Spectral Morph (Max/MSP)

[English](#english) | [日本語](#日本語)

---

## English

**Spectral morphing** where timbre A continuously transforms into B (a `pfft~` phase-vocoder-style cross-synthesis).

### Files
- `spectral_morph.maxpat` … the main patch (open this one).
- `morph~.maxpat` … the `pfft~` spectral-processing subpatch (must be in the same folder).

> Keep both files in the same folder — Max looks for `morph~` in the main patch's folder.

### Usage
1. Open `spectral_morph.maxpat` in Max 8/9.
2. Click **read** (top-left, source A) → choose audio A. The right **read** → audio B.
3. Turn on the **audio on** toggle (bottom-right) to start DSP.
4. Move the **MORPH slider**: `0 = fully A`, `1 = fully B`, continuous morph in between.
   - Loop playback auto-starts via loadbang (`loop 1` + position 0).

### How it works
`fftin~` FFTs both sounds → `cartopol~` splits into magnitude/phase → interpolate by the morph value: `mag = magA + (magB-magA)*morph`, `phase = phA + (phB-phA)*morph` → `poltocar~` → `fftout~` inverse-FFT resynthesis. FFT 2048 / overlap 4.

### Tuning
- Higher quality: `pfft~ morph~ 4096 4` (more resolution) / set overlap to 8.
- Logarithmic (geometric) magnitude interpolation sounds more natural in the middle: replace `-~ → *~ → +~` with a `pow~`-based `magA^(1-m) * magB^m`.
- Phase is linearly interpolated, so the midpoint smears a little. For a cleaner result, fix phase to one side (cross-synthesis) or add phase-unwrapping.

### Input material
Load two WAVs exported from SOUND SHREDDER (`~/dev/sound-shredder`), or two classified slices, into A/B to morph between beat materials.

---

## 日本語

音色Aが連続的にBへ変形する **スペクトル・モーフィング**（pfft~ 位相ボコーダ型クロスシンセシス）。

## 構成
- `spectral_morph.maxpat` … メインパッチ（開くのはこちら）
- `morph~.maxpat` … pfft~ のスペクトル処理サブパッチ（同フォルダに必須）

> 2ファイルは必ず同じフォルダに置くこと。Max はメインパッチのフォルダから `morph~` を探します。

## 使い方
1. `spectral_morph.maxpat` を Max 8/9 で開く
2. 左上の **read**（source A）をクリック → 音源Aを選択。右の **read**（source B）→ 音源B
3. 右下の **audio on** トグルをオン（DSP開始）
4. **MORPH スライダー** を動かす：`0 = 完全にA`、`1 = 完全にB`、その間が連続モーフ
   - ループ再生は loadbang で自動開始（`loop 1` + 位置0）

## 仕組み
`fftin~` で2音をFFT → `cartopol~` で振幅/位相に分離 → morph値で
`mag = magA + (magB-magA)*morph`、`phase = phA + (phB-phA)*morph` と補間 →
`poltocar~` → `fftout~` で逆FFT再合成。FFT 2048 / overlap 4。

## 調整ポイント
- 音質を上げる: `pfft~ morph~ 4096 4`（解像度↑）/ overlap を 8 に
- 振幅補間を対数（幾何）にすると中間がより自然: `-~ → *~ → +~` を
  `pow~` ベースの `magA^(1-m) * magB^m` に置換
- 位相は線形補間のため中間でやや滲む。完全にしたい場合は位相を片側固定の
  クロスシンセシスにするか、位相アンラップ処理を追加

## 入力素材
SOUND SHREDDER（`~/dev/sound-shredder`）で書き出した WAV や、分類した
スライス2つを A/B に読み込めば、ビート素材間のモーフが作れます。
