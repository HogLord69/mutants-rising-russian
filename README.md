# Mutants Rising 1.0.1: русский перевод / Russian translation

Около 98 000 реплик, меню, предметы, задания, субтитры, титры и надписи на панелях.
Unofficial, free and non-commercial. No program files are included.

Нужна установленная игра Mutants Rising 1.0.1. / Requires Mutants Rising 1.0.1, which is not included.

## Установка / Install

1. Закройте игру. / Close the game.
2. Скопируйте содержимое `release` (или архива) в папку игры, рядом с `fallout2-ce.exe`, с заменой файлов. /
   Copy the contents of `release` (or of the zip) into the game folder, next to `fallout2-ce.exe`, replacing files.
3. Откройте `fallout2.cfg` в Блокноте и замените `language=english` на `language=russian`. /
   Open `fallout2.cfg` in Notepad and change `language=english` to `language=russian`.
4. Запускайте `fallout2-ce.exe`. / Start `fallout2-ce.exe`.

Если вы добавляли другие моды, не заменяйте `mods/mods_order.txt`, а допишите в конец строку `mr_russian`. /
If you use other mods, do not replace `mods/mods_order.txt`; add the line `mr_russian` at its end instead.

Удаление: удалите папку `mods/mr_russian`, уберите строку `mr_russian` из `mods/mods_order.txt` и верните `language=english`. /
To remove: delete `mods/mr_russian`, take the `mr_russian` line out of `mods/mods_order.txt` and set `language=english` again.

## Что нужно знать / Good to know

- Озвучка и надписи внутри рисунков остались английскими. / Voices and lettering inside pictures are still English.
- 272 реплики сексуального содержания с участием несовершеннолетних, персонажей неясного возраста или с принуждением не переведены: вместо них нейтральный текст. /
  272 sexual lines involving minors, characters of unclear age or coercion were not translated; neutral text replaces them.
- Некоторые реплики героини стоят в мужском роде. / Some of a female character's lines use masculine forms.
- В игре проверено только начало и только с `fallout2-ce.exe`, остальное проверено автоматически. /
  Only the beginning was tested in the game, and only with `fallout2-ce.exe`; the rest was checked automatically.

## Состав / Contents

| Folder or file | What it is |
|---|---|
| `release/` | ready-to-play files |
| `work/out/` | the translated text, 151 parts |
| `overrides.json`, `edits.json`, `neutral.json`, `scripts_ru.json` | short labels, corrections, neutral lines, script text |
| `extras/`, `files/` | credits, quotes, biographies, subtitles, fonts, panels |
| `core_glossary.txt`, `STYLE.md` | names and style rules |
| `tools/` | Python scripts |

The mod's English text is not included, so `tools/build.py` does not run from this repository alone.

## Права / Rights

Mutants Rising belongs to its authors (Nuclear Winter Studios). Fallout and Fallout 2 belong to Bethesda Softworks LLC.
The Russian panels and button pictures are based on Fallout Sonora, Fallout Resurrection (Russian edition) and Olympus 2207; they belong to their authors.
