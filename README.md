# Hammerspoon 설정

macOS에서 Safari 사전·웹 검색을 단축키로 실행하고, Karabiner-Elements의 Hyper 레이어를 화면에 표시하는 개인 설정입니다.

## 설치

1. Hammerspoon을 설치하고 macOS의 **시스템 설정 → 개인정보 보호 및 보안 → 손쉬운 사용**에서 Hammerspoon을 허용합니다. [Hammerspoon 시작 가이드](https://www.hammerspoon.org/go/)
2. `init.lua`, `hyperAlert.lua`, `macroFunctions.lua`, `workMacro.lua`를 `~/.hammerspoon/`에 둡니다. 기존 설정이 있으면 먼저 백업합니다.
3. Hammerspoon 메뉴에서 **Reload Config**를 선택합니다.

## 작업 매크로

메뉴바의 `W`를 클릭하거나 `F13`을 눌러 작업 매크로를 켜고 끕니다. Hammerspoon 시작 및 설정 리로드 직후에는 꺼져 있습니다. 메뉴바의 🟢W는 켜짐, ⚫️W는 꺼짐을 표시합니다.

QMK 매크로패드에서 토글하려면 원하는 버튼에 `KC_F13`을 할당합니다. Hammerspoon의 F13 바인딩은 전역으로 동작합니다. [QMK 기본 키코드](https://docs.qmk.fm/keycodes_basic#f-keys)

작업 매크로를 켜기 전에 Safari의 **두 번째 탭**에 네이버 사전을 열어 두고, 웹 검색에 사용할 **세 번째 탭**을 준비합니다.

| 단축키 | 동작 |
| --- | --- |
| 백틱 | Safari의 두 번째 탭으로 이동합니다. Safari가 이미 앞에 있으면 직전 앱으로 돌아갑니다. |
| Shift + 백틱 | 선택한 텍스트를 복사해 Safari의 두 번째 탭에서 사전 검색을 실행합니다. |
| ⌘ + ; | 선택한 텍스트를 복사해 Safari의 세 번째 탭 주소창에서 검색합니다. 검색 엔진은 Safari 설정을 따릅니다. |

검색은 복사 후 클립보드에 텍스트가 확인된 경우에 진행됩니다. 실행 중 클립보드가 바뀌거나, 입력 단계에서 Safari가 앞에 있지 않으면 남은 검색 단계를 중단합니다.

## Karabiner-Elements 연동

Hyper 키 규칙은 `~/.config/karabiner/karabiner.json`에서 별도로 관리합니다. 현재 키맵은 Tab을 누른 채 W를 누르면 작업 매크로를 토글합니다. Karabiner 규칙의 `shell_command`에서 같은 토글을 호출할 수 있습니다.

```sh
open -g hammerspoon://toggleworkmacros
```

| URL 이벤트 | 동작 |
| --- | --- |
| `showhyperalert` | 기본 Hyper 알림을 표시합니다. |
| `showhyperqalert` | Q 레이어 알림을 표시합니다. |
| `closehyperalert` | 기본 Hyper 및 Q 레이어 알림을 닫습니다. |
| `showhypertalert` | 현재 Karabiner 키맵의 J 편집 레이어 알림을 표시합니다. |
| `closehypertalert` | J 편집 레이어 알림을 닫습니다. |
| `toggleworkmacros` | 작업 매크로를 켜거나 끕니다. |

## 파일 구성

| 파일 | 역할 |
| --- | --- |
| [init.lua](init.lua) | 공통 알림 스타일을 설정하고 단축키, 메뉴바 클릭, URL 이벤트를 연결합니다. |
| [workMacro.lua](workMacro.lua) | 작업 매크로의 활성 상태와 메뉴바 표시를 관리합니다. |
| [macroFunctions.lua](macroFunctions.lua) | Safari 탭 이동, 사전 검색, 웹 검색을 실행합니다. |
| [hyperAlert.lua](hyperAlert.lua) | Hyper 레이어 알림을 주 화면에 표시하고 닫습니다. |
