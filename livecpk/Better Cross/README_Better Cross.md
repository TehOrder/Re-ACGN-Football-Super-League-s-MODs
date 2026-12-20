# Better Cross

提取自当前 `Gameplay_Fusion` 的传中相关字段，做成独立的 livecpk 包。

## 包内容

```text
Better Cross\
└─ common\
   └─ match\
      └─ constant\
         └─ constant_player.bin
```

- 基础：PES 2021 默认/原版 `constant_player.bin`
- 只修改了 `block.o` 和 `centering.o` 中与传中相关的 14 个字段
- 其他所有字段保持默认
- 没有包含 `Gameplay_Fusion` 的射门、门将、球队站位等其他改动
- 没有包含 `constant_match.bin`、`constant_team.bin`

## 修改字段

### `constant_player.bin / centering.o`

| 字段 | 默认 | Better Cross |
|---|---:|---:|
| `Adjust Angle High` | 0 | 2 |
| `Adjust Gauge Far Z` | 0 | 2 |
| `Adjust Speed Grounder` | -5 | 10 |
| `Adjust Speed High` | 0 | 10 |
| `Centering Curved Adjust Max` | 4.5 | 7 |
| `Centering Curve Base` | 4 | 999 |
| `Centering Max Speed High` | 93 | 100 |
| `Centering Max Speed Low` | 89 | 93 |
| `Limit Back X` | 2 | 13 |
| `Curve 1` | 0 | 360 |
| `Curve 2` | 0 | 360 |
| `Curve 3` | 35 | 360 |
| `Curve 4` | 180 | 360 |

### `constant_player.bin / block.o`

| 字段 | 默认 | Better Cross |
|---|---:|---:|
| `Centering` | False | True |

## 没有包含的跨传中字段

`Gameplay_Fusion` 中还存在以下和“传中/Cross”有关的差异，但它们不是直接的传中出球机制，所以未放入这个版本：

- `constant_player.bin / defenceMark.o` 的 5 项防传中参数
- `constant_match.bin / pes15Test.o / Cross`
- `constant_match.bin / userPlayTendencyTest.o / Cross`、`Early Cross`

如果需要“进攻传中 + 防传中 + 倾向权重”的完整版本，应另外生成。

## 安装

把 `Better Cross` 文件夹复制到：

```text
Sider 文件夹\livecpk\Better Cross
```

打开 `sider.ini`，加入：

```ini
cpk.root = ".\livecpk\Better Cross"
```

### 重要

`livecpk` 是按整个 `.bin` 文件覆盖，不是只覆盖字段。  
`Better Cross` 的 `constant_player.bin` 是基于默认文件制作的，因此：

- 如果把它放在 `Gameplay_Fusion` 之上，它会覆盖 `Gameplay_Fusion` 的整个 `constant_player.bin`
- `Gameplay_Fusion` 原有的射门、门将、球队等 player 参数将不会保留，只会保留 Better Cross 的默认 + 传中字段
- 如果目标是“在保留 Gameplay_Fusion 其他改动的同时只改变传中”，需要把 Better Cross 的传中字段合并进你的 `Gameplay_Fusion\constant_player.bin`，不要直接把两个完整文件夹叠加

建议使用前备份：

- `sider.ini`
- `livecpk\Gameplay_Fusion\common\match\constant\constant_player.bin`
- `livecpk\Better Cross`

## 验证

启动 Sider 后，在 `sider.log` 中确认读取了：

```text
livecpk\Better Cross\common\match\constant\constant_player.bin
```

并确认没有出现 `Better Cross` 加载失败或路径不存在的错误。
