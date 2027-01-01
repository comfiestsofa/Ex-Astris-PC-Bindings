# 엑스 아스트리스 PC 키 설정
[[English](README.md)] [[日本語](README-日本語.md)] [[**한국어**](README-한국어.md)] [[繁體中文](README-繁體中文.md)] [[简体中文](README-简体中文.md)]

Hypergryph·Gryphline의 3D RPG 게임 [엑스 아스트리스를](https://exa.gryphline.com/ko-kr) 위한 완전 번역된 PC 키 설정입니다.

PlayStation 컨트롤러, XInput 컨트롤러 (DS4Windows 등 포함), 마우스와 키보드에 대응합니다.

Hypergryph·Gryphline이 공식적으로 공개한 간체 중국어 MuMuPlayer 키 설정을 기반으로 제작되었습니다.

(⚠ 해외에서 태어나 한국어가 모국어 수준은 아닙니다. 어색한 표현이 있을 수 있으니 양해 부탁드립니다.)

# 스크린샷
[스크린샷은 여기에서 확인할 수 있습니다.](https://drive.google.com/drive/folders/1k7yrsdX55T33MfIIMfmdA6cJZatq4f_s)

# 설치 방법
* 게임을 최소 한 번 실행해 주세요.
* "Code" -> "Download ZIP"을 클릭하여 이 저장소를 다운로드하거나, Git 저장소를 clone 하세요.
* `install.bat` 또는 `install.sh`를 실행합니다. (⚠ 주의: 기존의 사용자 지정 키 설정은 덮어써집니다)
* 또는 각 키 설정 JSON 파일을 MuMuPlayer에 수동으로 가져올 수도 있습니다.

# 지원 상황
[**Google 스프레드시트에서 보기**](https://docs.google.com/spreadsheets/d/1sZdIXy9ipPFspfZHkCX18rkhKeY1HSOZZj1IFY6_UoY/edit?gid=581174830#gid=581174830)

| 에뮬레이터 | 버전 | Android 버전 | 지원 상황 | 본 프로젝트 지원 |
|---|---|---|---|---|
| MuMuPlayer | 5.14.3 | 12 | **Hypergryph·Gryphline의 공식 지원.**<br><br>Google Play에서 앱을 다운로드할 수 없는 경우, [F-Droid의 Aurora Store](https://f-droid.org/ko/packages/com.aurora.store/)를 사용하여 에뮬레이터 장치를 속여주세요(개인적으로는 "Sony Xperia 5 Dual"에서 동작 확인). | 지원 완료 |
| Bluestacks<br><br>MSI App Player | 5.22.160.1025 | 13 | libmsaoaidsec.so 오류로 인해 크래시 발생. 컬러 계조가 튀는 문제 있음. | 아직 미지원 |
| Bluestacks<br><br>MSI App Player | 5.22.160.1025 | 11 | 게임은 실행되지만 MuMuPlayer와 비교하면 성능이 눈에 띄게 저하됩니다. 컬러 계조가 튀는 문제 있음. | 아직 미지원 |
| PlayCover |  |  | 아직 시도하지 않았습니다. | 아직 미지원 |

# 개선 사항
* 한국어로 완전 번역 (영어, 일본어, 번체 중국어, 간체 중국어 포함)
* DS4Windows를 사용해 XInput 컨트롤러를 에뮬레이트할 필요 없이, PlayStation 컨트롤러 네이티브 지원 추가
* 마우스와 키보드 레이아웃을 기반으로 한 통합 컨트롤러 설정 추가. 파티 인원 수에 따라 전환할 필요가 없습니다
* 아날로그 이동 감도 수정
* 2인용 컨트롤러 설정에서 오른쪽 스틱 카메라 조작이 누락되던 문제 수정
* 전투 시 적 타겟 선택용 버튼 추가
* 버튼 라벨 개선
* 모든 버튼 위치 통일
* 이전에 마우스와 키보드 전용이었던 기능을 컨트롤러 설정에 모두 추가
	* 돌아가기/임무
	* 전투 정보
	* 메뉴
	* 엔트로피스 1
	* 엔트로피스 2
	* 엔트로피스 3
	* 상호작용 2
	* 추가 공격
* 컨트롤러·마우스와 키보드 설정 모두에 추가 기능 구현
	* 아이템 창 ("NOUS WAVE" 버튼)
	* 정보 1 (설정 자료 팝업)
	* 정보 2 (적 정보 팝업)
	* 적 1
	* 적 2
	* 적 3
* 마우스·키보드에서는 추가 공격가 모든 캐릭터 슬롯에서 사용 가능하며, 3번째 캐릭터에만 제한되지 않습니다. 옌을 어디에나 배치할 수 있습니다
* 특정 키보드 버튼 (특히 돌아가기/임무, 상호작용 1, 상호작용 2) 을 눌러도 마우스가 자동으로 잠기지 않습니다

# 조작 방법
[**Google 스프레드시트에서 보기**](https://docs.google.com/spreadsheets/d/1sZdIXy9ipPFspfZHkCX18rkhKeY1HSOZZj1IFY6_UoY/edit?gid=625594552#gid=625594552)

[스크린샷은 여기에서 확인할 수 있습니다.](https://drive.google.com/drive/folders/1k7yrsdX55T33MfIIMfmdA6cJZatq4f_s)

| PlayStation | XInput (DS4Windows) | 마우스와 키보드 | 행동 (탐험) | 행동 (전투) | 메모 |
|---|---|---|---|---|---|
| 왼쪽 스틱 | 왼쪽 스틱 | WASD | 이동 |  |  |
| 오른쪽 스틱 | 오른쪽 스틱 | 마우스 이동 | 시점 이동 |  |  |
|  |  | 오른쪽 클릭 (MOUSE2) 또는 Ctrl | 마우스 표시/숨기기 |  |  |
| R3 | RA | F | 상호작용 1 |  |  |
| R2+R3 | RT+RA | G | 상호작용 2 |  |  |
| OPTIONS | Start | V | 캐릭터 화면 | 턴 넘기기 |  |
| 터치패드 | Back | ` | 돌아가기/임무 | 메뉴 |  |
| R2+OPTIONS | R2+Start | T | 메뉴 |  |  |
| R2+→ | RT+→ | B | 아이템 창 |  | "NOUS WAVE" 버튼 |
| R2+↑ | RT+↑ | I | 정보 1 |  | 설정 자료 팝업 |
| R2+↓ | RT+↓ | O | 정보 2 |  | 적 정보 팝업 |
| L1 | LB | Space |  | 옵스큐란 매뉴버 | "통합" 또는 마우스와 키보드 사용 시, 이 버튼을 길게 누르면 연타됩니다. |
| R2 | RT | Shift | 아이템 정보 | 웨이브/파티클 교체 | 아이템 팝업 |
| ✕ | A | 왼쪽 클릭 (MOUSE1) | 선제공격 |  |  |
| L3 | LA | Tab |  | 아이템 창 |  |
| R1+↓ | RB+↓ | C |  | 전투 정보 |  |
| ロ | X | 1 |  | 스킬 1 | "통합" 또는 마우스와 키보드 사용 시, 이 버튼을 길게 누르면 연타됩니다. |
| △ | Y | 2 |  | 스킬 2 | "통합" 또는 마우스와 키보드 사용 시, 이 버튼을 길게 누르면 연타됩니다. |
| 〇 | B | 3 |  | 스킬 3 | "통합" 또는 마우스와 키보드 사용 시, 이 버튼을 길게 누르면 연타됩니다. |
| ← | ← |  |  | 연타 1 | 이 버튼을 길게 누르면 연타됩니다. "통합"이나 마우스와 키보드에서는 사용할 수 없습니다. |
| ↑ | ↑ |  |  | 연타 2 | 이 버튼을 길게 누르면 연타됩니다. "통합"이나 마우스와 키보드에서는 사용할 수 없습니다. |
| → | → |  |  | 연타 3 | 이 버튼을 길게 누르면 연타됩니다. "통합"이나 마우스와 키보드에서는 사용할 수 없습니다. |
| L2+ロ | LT+X | Alt+1 |  | 궁극기 1 |  |
| L2+△ | LT+Y | Alt+2 |  | 궁극기 2 |  |
| L2+〇 | LT+B | Alt+3 |  | 궁극기 3 |  |
| L1+ロ | LB+X | F1 |  | 추가 공격 1 | "통합" 또는 마우스와 키보드 사용 시, 이 버튼을 길게 누르면 연타됩니다. |
| L1+△ | LB+Y | F2 |  | 추가 공격 2 | "통합" 또는 마우스와 키보드 사용 시, 이 버튼을 길게 누르면 연타됩니다. |
| L1+〇 | LB+B | F3 또는 4 |  | 추가 공격 3 | "4" 키는 공식 키 설정에 익숙한 사용자를 위해 남겨두었습니다.<br><br>"통합" 또는 마우스와 키보드 사용 시, 이 버튼을 길게 누르면 연타됩니다. |
| R1+← | RB+← | Q |  | 엔트로피스 1 |  |
| R1+↑ | RB+↑ | E |  | 엔트로피스 2 |  |
| R1+→ | RB+→ | R |  | 엔트로피스 3 |  |
| L2+← | LT+← | Alt+F1 |  | 적 1 |  |
| L2+↑ | LT+↑ | Alt+F2 |  | 적 2 |  |
| L2+→ | LT+→ | Alt+F3 | 제올라이트에서 내리기 | 적 3 |  |

# 번역 목록
[**Google 스프레드시트에서 보기**](https://docs.google.com/spreadsheets/d/1sZdIXy9ipPFspfZHkCX18rkhKeY1HSOZZj1IFY6_UoY/edit?gid=0#gid=0)

[data/translations.tsv](data/translations.tsv)에 있는 TSV 파일은 이 Google 스프레드시트에서 생성됩니다.
