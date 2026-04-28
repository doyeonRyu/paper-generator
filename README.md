# paper-generator

Claude용 논문 생성기 데모 템플릿이다. 설치 후 `/paper-generator`로 현재 작업 디렉터리에 기본 구조를 생성하고, `/paper-generator/*` 하위 명령으로 단계별 초안을 진행할 수 있다.

## 설치

```bash
bash scripts/install.sh
```

작업 폴더 구조까지 바로 만들려면 대상 경로를 함께 넘긴다.

```bash
bash scripts/install.sh /path/to/your-paper-project
```

기본 설치 위치:

- Commands: `~/.claude/commands/`
- Agents: `~/.claude/agents/`
- Runtime files: `~/.claude/paper-generator/`

대상 경로를 넘기면 아래 구조도 함께 생성된다.

- `commands/`
- `agents/`
- `materials/`
- `plans/`
- `background/`
- `drafts/`
- `refs/`
- `figures/`
- `tables/`

## 사용

Claude에서 아래처럼 사용한다.

```text
/paper-generator
```

특정 경로에 생성하려면:

```text
/paper-generator my-paper-project
```

설치 후 사용할 수 있는 하위 명령:

- `/paper-generator/brainstorm`
- `/paper-generator/search_background`
- `/paper-generator/methodology`
- `/paper-generator/result`
- `/paper-generator/references`

## 저장소 구성

- `commands/`: 단계별 command 원본
- `agents/`: 보조 agent 원본
- `scripts/`: 설치 및 scaffold 스크립트

`/paper-generator`용 전역 command 파일은 저장소에 두지 않고 `scripts/install.sh`가 설치 시 `~/.claude/commands/paper-generator.md`를 직접 생성한다.
프로젝트 scaffold 원본은 별도 `template/` 폴더를 두지 않고, 설치 시 현재 저장소의 데모 구조를 `~/.claude/paper-generator/project/`로 복사해 사용한다.
