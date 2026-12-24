# 이데아 온라인 모드팩 (packwiz)

Minecraft 1.20.1 · Forge 47.4.0

## 친구용: 처음 한 번 설정 (Prism Launcher)

1. Prism에서 **새 인스턴스**를 만들어요: Minecraft 1.20.1, Forge 47.4.0. (이미 쓰던 인스턴스라면 mods 폴더를 비워 주세요. 옛날 jar가 남아 있으면 같은 모드가 두 번 들어가 오류가 나요.)
2. [packwiz-installer-bootstrap.jar](https://github.com/packwiz/packwiz-installer-bootstrap/releases)를 받아서, 인스턴스 폴더 안 `minecraft` 폴더에 넣어요. (인스턴스 우클릭 → 폴더 열기)
3. 인스턴스 편집 → 설정 → 사용자 지정 명령 → **실행 전 명령**에 아래 한 줄을 넣어요:

```
"$INST_JAVA" -jar "$INST_MC_DIR/packwiz-installer-bootstrap.jar" https://raw.githubusercontent.com/bymadeinfade/idea-online-pack/main/pack.toml
```

4. 실행하면 모드를 알아서 받고 게임이 켜져요. 다음부터는 그냥 실행만 하면 최신으로 맞춰져요.

## 서버용

서버 폴더에 `packwiz-installer-bootstrap.jar`를 두고, 서버를 켜는 줄 **앞에**:

```
java -jar packwiz-installer-bootstrap.jar -g -s server https://raw.githubusercontent.com/bymadeinfade/idea-online-pack/main/pack.toml
```

`-s server`라서 클라이언트 전용 모드(Embeddium, Oculus, 지도 등)는 서버에 안 받아요.

## 관리자용: 이데아 업데이트하는 법

1. 새로 빌드한 jar를 `mods/idea-economy.jar`로 **이름 그대로** 덮어써요.
2. `refresh.ps1`을 우클릭 → "PowerShell에서 실행" (해시를 다시 계산해요).
3. 바뀐 파일(`mods/idea-economy.jar`, `index.toml`, `pack.toml`)을 GitHub에 올려요.
4. 서버를 껐다 켜고, 친구들은 게임을 다시 켜면 끝.
