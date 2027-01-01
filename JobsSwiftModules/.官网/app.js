'use strict'

const translations = {
  "zh-Hans": {
    "window": "窗口布局",
    "files": "文件面板",
    "board": "剪贴板",
    "menu": "菜单栏",
    "windowHint": "移动或缩放当前窗口，观察它在屏幕上的位置。",
    "filesHint": "选择文件查看属性，或把下方文本另存为 UTF-8 文件。",
    "boardHint": "点击读取才访问系统剪贴板。写入会替换原内容。",
    "menuHint": "添加菜单栏图标，最小化窗口后从图标菜单唤回。",
    "clear": "清空输入",
    "copy": "复制",
    "catalog": "组件目录",
    "project": "工程首页",
    "source": "查看源码",
    "prefs": "偏好设置",
    "prefsHint": "切换主题和语言，自动保存到应用的偏好域。",
    "overview": "五个独立的原生组件。选择一个模块，查看调用示例、安装方式和单包测试命令。",
    "usage": "调用示例",
    "search": "搜索组件或接口",
    "empty": "未找到组件",
    "test": "单包测试",
    "top": "回到顶部",
    "end": "到底部",
    "local": "在 Xcode 中添加本地包",
    "install": "从工程根目录执行",
    "context": "在主线程调用。window 为当前 NSWindow，异步示例使用 async throws。",
    "theme": "主题",
    "language": "语言",
    "light": "白天",
    "dark": "黑夜",
    "system": "跟随系统"
  },
  "zh-Hant": {
    "window": "視窗佈局",
    "files": "檔案面板",
    "board": "剪貼簿",
    "menu": "選單列",
    "windowHint": "移動或縮放視窗，查看它在螢幕上的位置。",
    "filesHint": "選擇檔案檢視屬性，或將下方文字另存為 UTF-8 檔案。",
    "boardHint": "按下讀取才會存取剪貼簿。寫入會取代原內容。",
    "menuHint": "加入選單列圖示，將視窗縮到最小後再從選單叫回。",
    "clear": "清除輸入",
    "copy": "複製",
    "catalog": "元件目錄",
    "project": "專案首頁",
    "source": "查看原始碼",
    "prefs": "偏好設定",
    "prefsHint": "切換主題和語言，自動儲存至應用程式的偏好設定。",
    "overview": "五個獨立原生元件。選擇模組以查看範例、安裝方式與單一套件測試指令。",
    "usage": "呼叫範例",
    "search": "搜尋元件或介面",
    "empty": "找不到元件",
    "test": "單一套件測試",
    "top": "回到頂部",
    "end": "到底部",
    "local": "在 Xcode 加入本機套件",
    "install": "在專案根目錄執行",
    "context": "在主執行緒呼叫。window 是目前的 NSWindow，非同步範例使用 async throws。",
    "theme": "主題",
    "language": "語言",
    "light": "白天",
    "dark": "黑夜",
    "system": "跟隨系統"
  },
  "bo": {
    "window": "སྒེའུ་ཁུང་སྒྲིག་སྟངས།",
    "files": "ཡིག་ཆ།",
    "board": "འདྲ་བཤུས་པང་།",
    "menu": "དཀར་ཆག་ཕྲེང་།",
    "windowHint": "སྒེའུ་ཁུང་སྤོས་ནས་བརྙན་ཡོལ་སྟེང་གི་གནས་ས་ལ་ལྟོས།",
    "filesHint": "ཡིག་ཆ་འདེམས་པའམ་ཡི་གེ་ UTF-8 རུ་ཉར་ཚགས་བྱོས།",
    "boardHint": "ཀློག་པའི་སྐབས་ཁོ་ནར་འདྲ་བཤུས་པང་ལ་ལྟ། འབྲི་དུས་ནང་དོན་བརྗེ་བ།",
    "menuHint": "དཀར་ཆག་ལ་རྟགས་སྣོན་ཏེ་སྒེའུ་ཁུང་ཕྱིར་འདོན།",
    "clear": "ནང་འཇུག་སེལ།",
    "copy": "འདྲ་བཤུས།",
    "catalog": "ལྷུ་ལག་དཀར་ཆག",
    "project": "རྣམ་གྲངས་གཙོ་ངོས།",
    "source": "ཁུངས་ཀྱི་ཨང་རྟགས།",
    "prefs": "དགའ་ཕྱོགས་སྒྲིག་འགོད།",
    "prefsHint": "བརྗོད་གཞི་དང་སྐད་ཡིག་ཉེར་སྤྱོད་ནང་ཉར་ཚགས་བྱེད།",
    "overview": "རང་ཚུགས་ལྷུ་ལག་ལྔ། ལྷུ་ལག་གཅིག་བདམས་ནས་དཔེ་མཚོན་དང་སྒྲིག་འཇུག ཚོད་ལྟའི་བཀའ་བརྡ་ལ་གཟིགས།",
    "usage": "སྤྱོད་སྟངས་དཔེ།",
    "search": "ལྷུ་ལག་འཚོལ།",
    "empty": "ལྷུ་ལག་མ་རྙེད།",
    "test": "ལྷུ་ལག་ཚོད་ལྟ།",
    "top": "རྩེར་ལོག",
    "end": "མཐའ་ལ་འགྲོ།",
    "local": "Xcode ནང་རང་སའི་ཐུམ་བུ་སྣོན།",
    "install": "རྣམ་གྲངས་ཀྱི་རྩ་བའི་དཀར་ཆག་ནས་ལག་བསྟར་བྱོས།",
    "context": "རྒྱུན་ལམ་གཙོ་བོར་སྤྱོད། window ནི་ད་ལྟའི་ NSWindow ཡིན། དུས་མི་མཉམ་པའི་དཔེར་ async throws སྤྱོད།",
    "theme": "བརྗོད་གཞི།",
    "language": "སྐད་ཡིག",
    "light": "ཉིན་མོ།",
    "dark": "མཚན་མོ།",
    "system": "མ་ལག་ལྟར།"
  },
  "en": {
    "window": "Window layout",
    "files": "File panels",
    "board": "Clipboard",
    "menu": "Menu bar",
    "windowHint": "Move or resize this window to see its position on the screen.",
    "filesHint": "Inspect a file or save the text below as a UTF-8 file.",
    "boardHint": "Read accesses the system clipboard. Write replaces its contents.",
    "menuHint": "Add the menu bar icon, minimize the window, then bring it back from the icon’s menu.",
    "clear": "Clear input",
    "copy": "Copy",
    "catalog": "Modules",
    "project": "Project",
    "source": "Source code",
    "prefs": "Preferences",
    "prefsHint": "Switch the theme and language. Changes are saved in the app preferences.",
    "overview": "Five independent native modules. Choose one for a code sample, setup and a test command.",
    "usage": "Example",
    "search": "Search modules or APIs",
    "empty": "No matching modules",
    "test": "Test package",
    "top": "Back to top",
    "end": "Go to bottom",
    "local": "Add a local package in Xcode",
    "install": "Run from the project root",
    "context": "Call on the main thread. Pass the current NSWindow as window. Async examples use async throws.",
    "theme": "Theme",
    "language": "Language",
    "light": "Light",
    "dark": "Dark",
    "system": "System"
  },
  "ja": {
    "window": "ウィンドウ配置",
    "files": "ファイル操作",
    "board": "クリップボード",
    "menu": "メニューバー",
    "windowHint": "ウィンドウを動かして画面上の位置を確認できます。",
    "filesHint": "ファイル情報を確認するか、下のテキストを UTF-8 で保存します。",
    "boardHint": "「読込」で取得し、「書込」でクリップボードの内容を置き換えます。",
    "menuHint": "アイコンを追加し、最小化したウィンドウをメニューから戻せます。",
    "clear": "入力を消去",
    "copy": "コピー",
    "catalog": "コンポーネント",
    "project": "プロジェクト",
    "source": "ソースを見る",
    "prefs": "環境設定",
    "prefsHint": "テーマと言語を切り替えてアプリの設定に保存します。",
    "overview": "5 つの独立したネイティブモジュール。サンプル、導入方法、テストコマンドを確認できます。",
    "usage": "使用例",
    "search": "モジュールと API を検索",
    "empty": "一致する項目がありません",
    "test": "単体テスト",
    "top": "先頭へ",
    "end": "末尾へ",
    "local": "Xcode でローカルパッケージを追加",
    "install": "プロジェクトのルートで実行",
    "context": "メインスレッドで呼び出し、現在の NSWindow を window とします。非同期例は async throws を使用します。",
    "theme": "テーマ",
    "language": "言語",
    "light": "ライト",
    "dark": "ダーク",
    "system": "システムに従う"
  },
  "fr": {
    "window": "Fenêtres",
    "files": "Fichiers",
    "board": "Presse-papiers",
    "menu": "Barre des menus",
    "windowHint": "Déplacez ou redimensionnez cette fenêtre pour voir sa position à l’écran.",
    "filesHint": "Consultez un fichier ou enregistrez le texte ci-dessous en UTF-8.",
    "boardHint": "Lire accède au presse-papiers. Écrire remplace son contenu.",
    "menuHint": "Ajoutez l’icône, réduisez la fenêtre et rouvrez-la depuis le menu.",
    "clear": "Effacer le texte",
    "copy": "Copier",
    "catalog": "Composants",
    "project": "Projet",
    "source": "Code source",
    "prefs": "Préférences",
    "prefsHint": "Le thème et la langue sont enregistrés dans les préférences de l’app.",
    "overview": "Cinq modules natifs indépendants. Choisissez un module pour consulter son exemple, son installation et sa commande de test.",
    "usage": "Exemple",
    "search": "Rechercher un module ou une API",
    "empty": "Aucun résultat",
    "test": "Tester le module",
    "top": "Haut de page",
    "end": "Bas de page",
    "local": "Ajouter un paquet local dans Xcode",
    "install": "Depuis la racine du projet",
    "context": "Sur le fil principal, window désigne la NSWindow active. Les exemples asynchrones utilisent async throws.",
    "theme": "Thème",
    "language": "Langue",
    "light": "Clair",
    "dark": "Sombre",
    "system": "Système"
  },
  "es": {
    "window": "Ventanas",
    "files": "Archivos",
    "board": "Portapapeles",
    "menu": "Barra de menús",
    "windowHint": "Mueve o cambia el tamaño de la ventana para ver su posición en pantalla.",
    "filesHint": "Consulta los datos de un archivo o guarda el texto en UTF-8.",
    "boardHint": "Leer accede al portapapeles. Escribir sustituye su contenido.",
    "menuHint": "Añade el icono, minimiza la ventana y recupérala desde el menú.",
    "clear": "Borrar texto",
    "copy": "Copiar",
    "catalog": "Componentes",
    "project": "Proyecto",
    "source": "Código fuente",
    "prefs": "Preferencias",
    "prefsHint": "Guarda el tema y el idioma en las preferencias de la app.",
    "overview": "Cinco módulos nativos independientes. Selecciona uno para ver un ejemplo, su instalación y sus pruebas.",
    "usage": "Ejemplo",
    "search": "Buscar módulos o API",
    "empty": "Sin resultados",
    "test": "Probar módulo",
    "top": "Ir arriba",
    "end": "Ir abajo",
    "local": "Añadir paquete local en Xcode",
    "install": "Ejecutar desde la raíz del proyecto",
    "context": "Usa el hilo principal. window es la NSWindow actual. Los ejemplos asíncronos usan async throws.",
    "theme": "Tema",
    "language": "Idioma",
    "light": "Claro",
    "dark": "Oscuro",
    "system": "Sistema"
  },
  "de": {
    "window": "Fenster",
    "files": "Dateien",
    "board": "Zwischenablage",
    "menu": "Menüleiste",
    "windowHint": "Verschiebe das Fenster oder ändere seine Größe, um seine Position zu sehen.",
    "filesHint": "Dateiinformationen ansehen oder den Text als UTF-8 speichern.",
    "boardHint": "Lesen ruft die Zwischenablage ab. Schreiben ersetzt ihren Inhalt.",
    "menuHint": "Symbol hinzufügen, Fenster minimieren und über das Menü wieder öffnen.",
    "clear": "Text leeren",
    "copy": "Kopieren",
    "catalog": "Module",
    "project": "Projekt",
    "source": "Quellcode",
    "prefs": "Einstellungen",
    "prefsHint": "Design und Sprache in den App-Einstellungen speichern.",
    "overview": "Fünf unabhängige native Module. Ein Modul auswählen, um Beispiel, Installation und Testbefehl anzusehen.",
    "usage": "Beispiel",
    "search": "Modul oder API suchen",
    "empty": "Keine Treffer",
    "test": "Paket testen",
    "top": "Nach oben",
    "end": "Nach unten",
    "local": "Lokales Paket in Xcode hinzufügen",
    "install": "Im Projektordner ausführen",
    "context": "Im Hauptthread ausführen. window ist das aktuelle NSWindow. Asynchrone Beispiele verwenden async throws.",
    "theme": "Design",
    "language": "Sprache",
    "light": "Hell",
    "dark": "Dunkel",
    "system": "System"
  },
  "ru": {
    "window": "Окна",
    "files": "Файлы",
    "board": "Буфер обмена",
    "menu": "Строка меню",
    "windowHint": "Переместите окно или измените его размер, чтобы увидеть его положение на экране.",
    "filesHint": "Просмотрите свойства файла или сохраните текст в UTF-8.",
    "boardHint": "Чтение обращается к буферу обмена. Запись заменяет его содержимое.",
    "menuHint": "Добавьте значок, сверните окно и верните его через меню.",
    "clear": "Очистить ввод",
    "copy": "Копировать",
    "catalog": "Модули",
    "project": "Проект",
    "source": "Исходный код",
    "prefs": "Настройки",
    "prefsHint": "Тема и язык сохраняются в настройках приложения.",
    "overview": "Пять независимых нативных модулей. Выберите модуль для просмотра примера, установки и запуска тестов.",
    "usage": "Пример",
    "search": "Найти модуль или API",
    "empty": "Нет результатов",
    "test": "Проверить модуль",
    "top": "В начало",
    "end": "В конец",
    "local": "Добавить локальный пакет в Xcode",
    "install": "Из корня проекта",
    "context": "Вызывайте в главном потоке. window — текущее NSWindow. Асинхронные примеры используют async throws.",
    "theme": "Тема",
    "language": "Язык",
    "light": "Светлая",
    "dark": "Тёмная",
    "system": "Системная"
  },
  "ko": {
    "window": "윈도우 배치",
    "files": "파일 패널",
    "board": "클립보드",
    "menu": "메뉴 막대",
    "windowHint": "윈도우를 이동하거나 크기를 바꿔 화면 위의 위치를 확인하세요.",
    "filesHint": "파일 정보를 보거나 아래 텍스트를 UTF-8로 저장하세요.",
    "boardHint": "읽기를 누르면 클립보드를 읽습니다. 쓰기는 기존 내용을 교체합니다.",
    "menuHint": "메뉴 막대에 아이콘을 추가하고 윈도우를 최소화한 다음 메뉴에서 다시 여세요.",
    "clear": "입력 지우기",
    "copy": "복사",
    "catalog": "모듈",
    "project": "프로젝트",
    "source": "소스 코드",
    "prefs": "환경설정",
    "prefsHint": "테마와 언어를 앱 환경설정에 저장합니다.",
    "overview": "독립적인 네이티브 모듈 5개 중 하나를 선택해 예제, 설치 방법, 테스트 명령을 확인하세요.",
    "usage": "사용 예",
    "search": "모듈 또는 API 검색",
    "empty": "검색 결과가 없습니다",
    "test": "패키지 테스트",
    "top": "맨 위로",
    "end": "맨 아래로",
    "local": "Xcode에서 로컬 패키지 추가",
    "install": "프로젝트 루트에서 실행",
    "context": "메인 스레드에서 호출하세요. window는 현재 NSWindow이며 비동기 예제는 async throws를 사용합니다.",
    "theme": "테마",
    "language": "언어",
    "light": "라이트",
    "dark": "다크",
    "system": "시스템 설정"
  }
}

const examples = [
  [
    "Swift",
    "import JobsMacWindow\n\nlet layout = JobsMacWindow()\nlayout.apply(.left,\n             to: window)\nlayout.apply(.restore,\n             to: window)"
  ],
  [
    "Swift",
    "import JobsMacFiles\n\nif let file = try await JobsMacFiles.chooseFile(in: window) {\n    try JobsMacFiles.reveal(file.url)\n}"
  ],
  [
    "Swift",
    "import JobsMacPasteboard\n\nlet clipboard = JobsMacPasteboard()\nlet text = clipboard.readText()"
  ],
  [
    "Swift",
    "import JobsMacStatusItem\n\nlet item = JobsMacStatusItem()\nlet show = JobsMacCommand(\"Show window\") { [weak window] in\n    window?.makeKeyAndOrderFront(nil)\n}\nitem.show(symbol: \"macwindow\",\n          label: \"Jobs\",\n          commands: [show])"
  ],
  [
    "Swift",
    "import JobsMacPreferences\n\nlet preferences = JobsMacPreferences()\nlet bar = JobsMacPreferenceBar(preferences: preferences)\npreferences.apply(to: window)"
  ]
]

const $ = selector => document.querySelector(selector)
const all = selector => [...document.querySelectorAll(selector)]
const root = document.documentElement
const theme = $('#theme')
const language = $('#language')
const media = matchMedia('(prefers-color-scheme: dark)')
const choices = all('.pick')
const modules = ['JobsMacWindow', 'JobsMacFiles', 'JobsMacPasteboard', 'JobsMacStatusItem', 'JobsMacPreferences']
const routes = ['window', 'files', 'board', 'menu', 'prefs']
const preference = key => 'JobsMacOSSwiftBaseConfigDemo.' + key
let text
let selected = 0

function applyTheme() {
  root.toggleAttribute('data-dark', theme.value === 'dark' || (theme.value === 'system' && media.matches))
}

function locale() {
  if (language.value !== 'system') return language.value
  for (const tag of [...navigator.languages, navigator.language]) {
    const key = tag.toLowerCase().split('-')[0]
    if (key === 'zh') return /^zh-(hant|hk|mo|tw)/i.test(tag) ? 'zh-Hant' : 'zh-Hans'
    if (Object.hasOwn(translations, key)) return key
  }
  return 'en'
}

function translate() {
  root.lang = locale()
  text = translations[root.lang]
  for (const el of all('[data-word]')) el.textContent = text[el.dataset.word]
  for (const el of all('[data-label]')) {
    el.title = text[el.dataset.label]
    el.setAttribute('aria-label', el.title)
  }
  language.options[0].textContent = '🌐 ' + text.system
  theme.parentElement.title = text.theme + ' · ' + text[theme.value]
  language.parentElement.title = text.language + ' · ' + language.selectedOptions[0].textContent
  render()
}

function restore(select) {
  try {
    const saved = localStorage.getItem(preference(select.id))
    select.value = Array.from(select.options).some(opt => opt.value === saved) ? saved : 'system'
  } catch {
    select.value = 'system'
  }
}

function align() {
  root.style.setProperty('--head', $('header').offsetHeight + 'px')
  const limit = root.scrollHeight - root.clientHeight
  $('.jump').hidden = limit < 2
  $('.jump button:first-child').disabled = scrollY <= 1
  $('.jump button:last-child').disabled = scrollY >= limit - 1
}

function start() {
  for (const select of [theme, language]) {
    restore(select)
    select.onchange = () => {
      try { localStorage.setItem(preference(select.id), select.value) } catch {}
      applyTheme()
      translate()
    }
  }
  media.addEventListener('change', applyTheme)
  window.addEventListener('languagechange', () => {
    if (language.value === 'system') translate()
  })
  window.addEventListener('storage', event => {
    if (![preference('theme'), preference('language')].includes(event.key)) return
    restore(theme)
    restore(language)
    applyTheme()
    translate()
  })
  applyTheme()
  translate()
  const size = new ResizeObserver(align)
  size.observe(document.body)
  size.observe($('header'))
  window.addEventListener('scroll', align, {passive: true})
  window.addEventListener('resize', align)
  $('.jump button:first-child').onclick = () => window.scrollTo(0, 0)
  $('.jump button:last-child').onclick = () => window.scrollTo(0, root.scrollHeight)
  align()
}

const search = $('input[type=search]')
const article = $('article')
const copy = $('.snippet button')
let copied

function render() {
  search.placeholder = text.search
  const term = search.value.toLowerCase().trim()
  const visible = []
  for (const [i, link] of choices.entries()) {
    const labels = Object.values(translations).map(words => words[routes[i]])
    link.hidden = ![modules[i], ...labels, ...examples[i]].join(' ').toLowerCase().includes(term)
    if (!link.hidden) visible.push(i)
  }
  $('#count').textContent = visible.length + ' / ' + choices.length
  article.hidden = !visible.length
  $('#empty').hidden = visible.length > 0
  if (!visible.length) return
  if (!visible.includes(selected)) selected = visible[0]
  const name = modules[selected]
  choices.forEach((link, i) => {
    if (i === selected) link.setAttribute('aria-current', 'true')
    else link.removeAttribute('aria-current')
  })
  $('#title').textContent = name
  $('#tech').textContent = examples[selected][0]
  $('#sample').textContent = examples[selected][1]
  $('#source').href = 'https://github.com/JobsKits/JobsMacOSSwiftBaseConfigDemo/tree/main/JobsSwiftModules/' + name
  $('#note').textContent = text[routes[selected] + 'Hint']
  $('#spm').textContent = 'JobsSwiftModules/' + name
  $('#pod').textContent = "pod '" + name + "', :path => 'JobsSwiftModules/" + name + "'"
  $('#bazel').textContent = './bazelw build //JobsSwiftModules:' + name
  $('#test').textContent = 'swift test --package-path JobsSwiftModules/' + name
  copy.textContent = text.copy
  document.title = name + ' · JobsSwiftModules · JobsMacOSSwiftBaseConfigDemo'
}

function openModule(scroll) {
  const index = modules.indexOf(location.hash.slice(1))
  if (index < 0) return
  selected = index
  if (choices[selected].hidden) search.value = ''
  render()
  if (scroll) {
    const target = matchMedia('(max-width:800px)').matches ? article : $('#directory')
    target.scrollIntoView()
    if (target === article) $('#title').focus({preventScroll: true})
  }
}

for (const link of choices) {
  link.onclick = event => {
    if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return
    event.preventDefault()
    if (location.hash !== link.hash) history.pushState(null, '', link.hash)
    openModule(true)
  }
}
window.addEventListener('hashchange', () => {
  if (!location.hash) {
    selected = 0
    search.value = ''
    render()
  } else openModule(true)
})
search.oninput = render
$('#empty button').onclick = () => {
  search.value = ''
  render()
  search.focus()
}
copy.onclick = async () => {
  const sample = $('#sample')
  const code = sample.textContent
  let done = false
  try {
    await navigator.clipboard.writeText(code)
    done = true
  } catch {
    const selection = window.getSelection()
    selection.selectAllChildren(sample)
    try { done = document.execCommand('copy') } catch {}
    if (done) selection.removeAllRanges()
  }
  if (sample.textContent !== code) return
  copy.textContent = done ? '✓ ' + text.copy : '⌘C / Ctrl+C'
  clearTimeout(copied)
  copied = setTimeout(() => { copy.textContent = text.copy }, 2300)
}
start()
openModule(true)
