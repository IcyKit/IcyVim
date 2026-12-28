<p align="center">
  <img src="assets/icyvim.svg" alt="IcyVim" width="640">
</p>

<p align="center">
  <strong>Мой конфиг NeoVim для разработки</strong><br>
</p>

<p align="center">
  <a href="#install">Установка</a> &nbsp; / &nbsp;
  <a href="#keys">Клавиши</a> &nbsp; / &nbsp;
</p>

<a id="install"></a>
## Установка на macOS

Понадобятся Homebrew и терминал со шрифтом [Nerd Font](https://www.nerdfonts.com/). Если в `~/.config/nvim` уже есть конфиг, сначала сохрани его в другом месте.

```sh
brew install neovim git go ripgrep fd tree-sitter-cli
git clone https://github.com/IcyKit/IcyVim.git ~/.config/nvim
nvim
```

Дождись установки плагинов, выполни `:Lazy restore` и перезапусти Neovim. Открой Go-файл и проверь в `:Mason`, что установлены необходимые тебе LSP инструменты. Первый отвечает за навигацию и диагностику, остальные приводят в порядок импорты и форматирование при сохранении.

<a id="keys"></a>
## Клавиши на каждый день

Комбинации вводятся последовательно в обычном режиме. Если забыл продолжение, нажми `Space` и подожди подсказку. Поиск по названиям команд открывается через `Space s k`.

| Задача | Клавиши |
| --- | --- |
| Открыть дерево проекта | `Space e` |
| Найти файл или текст в проекте | `Space Space` · `Space s g` |
| Найти функцию или структуру в файле | `Space s s` |
| Перейти к определению и вернуться | `gd` → `Ctrl o` |
| Найти использования или реализации интерфейса | `gr` · `gI` |
| Посмотреть тип или документацию | `K` |
| Переименовать символ во всём проекте | `Space c r` |
| Посмотреть доступные исправления | `Space c a` |
| Перейти к предыдущей или следующей диагностике | `[d` · `]d` |

### Три терминала

У каждого окна своя сессия. Можно оставить сервер работать снизу, отправлять запросы справа и открывать временное окно поверх кода.

| Окно | Клавиши | Пример |
| --- | --- | --- |
| Снизу | `Space t h` | `go run .` |
| Справа | `Space t v` | `curl localhost:8080/health` |
| Поверх кода | `Space t f` | `go env GOMOD` |

`Ctrl /` скрывает активный терминал. Повтори комбинацию нужного окна, чтобы вернуться к процессу.

## AI

[Sidekick](https://github.com/folke/sidekick.nvim) открывает Codex CLI справа, я не добавлял поддержку других агентов, потому что использую только Codex. Если используешь агента, установи его отдельно и войди в аккаунт.

```sh
brew install --cask codex
codex login
```

- `Space a c` — открыть Codex или вернуться к диалогу.
- `Space a f` — вставить в черновик путь к текущему файлу.
- `V` → выделить строки → `Space a v` — вставить сам код.

Можно выделить обработчик, добавить вопрос «Что произойдёт, если клиент разорвёт соединение?» и отправить через `Enter`. Чтобы скрыть панель и продолжить редактирование, нажми `Ctrl /`.

<details>
<summary><strong>Где что менять</strong></summary>

| Настройка | Файл |
| --- | --- |
| Палитра Base16 и строка состояния | [colorscheme.lua](lua/plugins/colorscheme.lua) |
| Надпись на стартовом экране | [dashboard.lua](lua/plugins/dashboard.lua) |
| Ширина Explorer, сейчас 32 колонки | [explorer.lua](lua/plugins/explorer.lua) |
| Подсказки и диагностика Go | [lsp.lua](lua/plugins/lsp.lua) |
| Раскладка терминалов | [terminal.lua](lua/plugins/terminal.lua) |
| Панель Codex и передача кода | [codex.lua](lua/plugins/codex.lua) |
| Отключённые плагины | [disabled.lua](lua/plugins/disabled.lua) |
| Правила для новых изменений | [AGENTS.md](AGENTS.md) |

Для предпросмотра тем нажми `Space u C`. Чтобы сохранить выбор, поменяй `theme` в `colorscheme.lua`.

</details>
