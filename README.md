# 《バトルドッジボールII》 — SD 英雄躲避球 2 中文漢化

**Battle Dodgeball II / バトルドッジボールII**（BANPRESTO, 1993-07-23, Super Famicom / NOVA 開發）

SD 高達、咸蛋超人、幪面超人 crossover 躲避球遊戲嘅第二集（6 人制）。呢個 repo 提供
**繁體中文 / 简体中文 / 粵語（香港）** 三套中文漢化 IPS 補丁。

> ⚠️ **本 repo 不包含任何 ROM 資料。** 你需要自己擁有正版日版卡帶，
> 再用呢度嘅 IPS 補丁自己打 patch。

---

## 1. 漢化補丁（IPS）

| 語言 | 補丁檔 | 版本 | 大小 | SHA-256 |
|---|---|---|---|---|
| 繁體中文（台港） | `patches/Battle_Dodge_Ball_II_ZH-TW_v1.9.ips` | **v1.9** | 533,927 B | `b922932d57337abbb3e355054a54eb737cd9f925d2017152abfcde9dfc82dd1d` |
| 简体中文 | `patches/Battle_Dodge_Ball_II_ZH-CN_v1.1.ips` | **v1.1** | 533,926 B | `f80fcb1d77f73fa515446161bd9ed1b0ea4e61cec782dda9369227ddad76a3ce` |
| 粵語（香港） | `patches/Battle_Dodge_Ball_II_ZH-HK_v1.1.ips` | **v1.1** | 533,941 B | `7e0537b2f64a6f5b4341531a51cbcd980dd83933883bd4e92660effec4e6686e` |

三個補丁都係標準 IPS 格式（`PATCH` … `EOF`），offset 係 **絕對檔案位置**。

---

## 2. 原版 ROM 校驗（一定要對得上先打補丁）

| | |
|---|---|
| 遊戲 | バトルドッジボールII（Battle Dodgeball II） |
| 大小 | 1,572,864 bytes (1.50 MB) |
| Mapping | HiROM |
| CRC32 | `43d3f2b2` |
| MD5 | `4a25e91b235cdc02059bddd01062feba` |
| SHA-1 | `5f41251ec95d3551348598bd162fbfbea0f10012` |
| SHA-256 | `62610c8467bc3b7db87737b43b26ba8a7a6475e518525c7804906c46c14ed9df` |

---

## 3. 點打補丁（三步）

### ⚠️ 重要：原版 ROM 要先擴容

呢啲補丁會寫入原版 ROM **冇嘅 HiROM bank**（中文字型同 65c816 字型引擎），
所以唔可以直接打落 1.5 MB 原版。必須先擴容：

```
乾淨日版 ROM (1.5 MB)  ->  + 0 補到需要大小  ->  套 IPS  ->  漢化 ROM
```

`patches/ips_tool.py` 已經自動幫你做齊，唔使手動擴容。

### 用法 A：內置工具（只用 Python 3，冇其他 dependency）

```bash
python3 patches/ips_tool.py apply "原版.sfc" patches/Battle_Dodge_Ball_II_ZH-TW_v1.9.ips out_tw.sfc
python3 patches/ips_tool.py apply "原版.sfc" patches/Battle_Dodge_Ball_II_ZH-CN_v1.1.ips out_cn.sfc
python3 patches/ips_tool.py apply "原版.sfc" patches/Battle_Dodge_Ball_II_ZH-HK_v1.1.ips out_hk.sfc

# 睇補丁內容 / 核對輸出
python3 patches/ips_tool.py info  patches/Battle_Dodge_Ball_II_ZH-TW_v1.9.ips
python3 patches/ips_tool.py verify out_tw.sfc
```

Windows 用戶可以直接跑 `patches/打補丁.bat`（需要 Python 3，可以互動揀語言）。

### 用法 B：Rom Patcher JS（網頁版 —— 最簡單，唔使裝任何嘢）⭐ 推薦

1. 開 <https://www.romhacking.net/patch/>
2. 撳上方 **「Apply Patch / 執行補丁」** 分頁
3. **ROM 欄**揀你嘅乾淨日版 `.sfc`（1,572,864 bytes，CRC32 `43d3f2b2`）
4. **Patch 欄**揀下載咗嘅 `.ips`
5. 撳 **「Apply patch / 執行補丁」**，再撳輸出連結下載
6. 完！

> 網頁版 Rom Patcher.js 會自動擴容（輸出 ROM 比原版大係正常嘅）。
> 如果你用緊舊版 Rom Patcher JS 唔識擴容，輸出會被切走字型區 → 改用 `ips_tool.py` 或 Flips。

### 用法 C：Flips / Lunar IPS / 其他工具

一樣得，但**記得先擴容**再套補丁。詳見 `patches/IPS格式說明.txt`。

---

## 4. 打完成之後嘅 ROM 校驗

| 語言 | 大小 | CRC32 | SHA-256 |
|---|---|---|---|
| 繁體中文 ZH-TW v1.9 | 2,097,152 | `d947af9d` | `fe00fa54595b4fb11d301106b2b8c364e2f96c0c6b787c05fa479b96111e235b` |
| 简体中文 ZH-CN v1.1 | 2,097,152 | `545f3c41` | `ff45d95de906168ad3de194b1bf0fc918b82207f05ee2350518b61188702bd61` |
| 粵語香港 ZH-HK v1.1 | 2,097,152 | `eee6f93c` | `267535e8ec0836d3a99781c7ca6260f8b75cb5356ce071f35903ed45aeee008b` |

用 `python3 patches/ips_tool.py verify <rom.sfc>` 核對。

> 補丁會把 1.5 MB 原版擴容成 2 MB（新增 bank 放中文字型同 65c816 字型引擎），
> 所以漢化 ROM 大過原版係正常嘅。

---

## 5. 內容

```
patches/
  Battle_Dodge_Ball_II_ZH-TW_v1.9.ips   繁體中文補丁
  Battle_Dodge_Ball_II_ZH-CN_v1.1.ips   简体中文補丁
  Battle_Dodge_Ball_II_ZH-HK_v1.1.ips   粵語（香港）補丁
  ips_tool.py                           打補丁工具（python3，零 dependency）
  打補丁.bat                             Windows 一鍵打補丁
  IPS格式說明.txt                         IPS 格式 + 擴容說明
tools/ips_tool.py                       同上（tools/ 副本）
translation/CREDIT.txt                  翻譯署名 + 授權
LICENSE                                 本 repo 授權
```

---

## 6. 授權 / License

- **翻譯文字、中文字型（glyph）、65c816 動態字型引擎、IPS 補丁及工具**：
  作者 **Ashley Yan**，授權 **CC BY-NC-SA 4.0**
  （<https://creativecommons.org/licenses/by-nc-sa/4.0/>）
  - CC = Creative Commons 授權；BY = 需要署名；NC = 不可商用；SA = 相同方式共享
- **本 repo 內其他檔案**：PolyForm Noncommercial License 1.0.0（見 `LICENSE`）

遊戲本體《バトルドッジボールII》版權屬原版權方（BANPRESTO / Bandai），
本翻譯與其無任何關聯，亦無任何官方認可。

## 7. Credits

- 原作：BANPRESTO / Bandai — *バトルドッジボールII*(1993, Super Famicom, 開發 NOVA)
- 中文翻譯 / 字型 / 補丁：**Ashley Yan**
- 技術：標準 IPS 補丁格式 + 65c816 動態中文字型引擎（HiROM 擴容 bank）

## 8. 相關連結

- 同系列漢化：[Motteke Oh! Dorobou](https://github.com/PSPNDSGBASP/motteke-oh-dorobou-zh)、
  [Kingyo Chuuihou](https://github.com/PSPNDSGBASP/kingyo-chuihou-zh)、
  [Ranma 1/2](https://github.com/PSPNDSGBASP/ranma-1-2-chukodan-zh)、
  [Hameln no Violin](https://github.com/PSPNDSGBASP/hameln-no-violin-zh)、
  [Battle Dodgeball 1](https://github.com/PSPNDSGBASP/battle-dodgeball-zh)
