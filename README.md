# Spectral Morph (Max/MSP)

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
