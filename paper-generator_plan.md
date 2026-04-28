# paper-generator 계획서

---

> 목적: claude의 command, agent 기능을 활용해 논문 생성기 구현
> github 클론 후 /paper-generator 작동 시 전역에 commands와 agents 등이 설치되어 실행되도록 구성
> 모든 과정은 사용자의 주도하에 상호 피드백 과정을 통해 생성됨 (AI 주도 자동 생성 방지)

## 전체 Hierarchy
- commands/
    - ~/.claude/commands/에 들어갈 md 정리
    - brainstorm.md
    - search_background.md
    - methodology.md
    - result.md
    - references.md
    - 이 후 discussion이나 conclusion은 추후에 확장 예정 (brainstorm에서 hierarchy는 설계할 것)

- agents/
    - ~/.claude/agents/에 들어갈 md 정리
    - paper_generator_figure_agent.md
        - 어떤 commands 과정이던 자유롭게 활용
        - 실제 그림의 경우: 사용자에게 생성을 추천 (건물 그림 넣는 것 추천 등)
        - 그래프: 그래프 생성을 위한 코드 생성 (직접 실행 x - token 및 디자인 이슈)
    - paper_generator_table_agent.md
        - 어떤 commands 과정이던 자유롭게 활용
        - 직접 생성해서 추가 가능

## 데모용 파일 구조

> 현재는 데모 단계이므로, 전체 자동화보다 각 단계 산출물이 명확히 분리되도록 파일 구조를 우선 정리

- commands/
    - 각 작성 단계 command md 보관
- agents/
    - 보조 agent md 보관
- materials/
    - 연구 관련 원자료 보관
    - 코드, 실험 결과, 보고서, 메모 등
- plans/
    - 논문 전체 설계 문서 보관
    - `paper_draft.md` 등 초기 구조 문서
- background/
    - 선행연구 조사 결과 보관
    - `background.md` 등
- drafts/
    - methodology, result 등 섹션별 초안 보관
- refs/
    - 참고문헌 정리 파일 보관
- figures/
    - 그림 관련 산출물 보관
    - figure 초안, 그래프 코드, 설명문 등
- tables/
    - 표 관련 산출물 보관

## 전체 구성
> 작동 순으로 나열

### 1. brainstorm.md

> paper의 목표 설정 및 논문 hierarchy 구성

- 사용자와 대화를 주도하면서 계층 구조 설계
- 최종 계층 구조를 확정할 때까지 끊임없는 명령, 피드백 (claude의 주도권을 조절)
- 내용 채우지 않고 오로지 논문 계층 구조만 설계

- Input: `materials/` 폴더 속 관련 코드, 보고서 등 자료. 이를 중심으로 설계
- Output: plans/paper_draft.md 형태로 저장

- 논문의 기본 계층 구조
    
    > Abstract, Keywords, discussion, conclusion, reference 처럼 계층 구조가 필요없는 부분은 그냥 아래 정도로만 계층 구조를 나눔

    1. Introduction
        1) Problem Statement
        2) 현재 도메인 내 trend, limitation (간단히, literature review 챕터에서 자세히 다룸)
        3) Research Gap
        4) Research Question
        5) Contribution
    2. Literature Review
    3. Methodology
        1) Framework
    4. Result
    5. Discussion
    6. Conclusion
    7. Reference


- paper_draft 구성
    - 논문의 목표, 목표 학술지, 기존 contribution 및 방향성 등
    ---
    - 논문의 계층 구조 정리

### 2. search_background.md

> 목적: 연구와 관련된 선행 연구 찾기

- 조건: 실제 있는 논문 / 2020년 이후 (최대한) / sci(e) 급 이상 (최대한) / mdpi, kci 등 최대한 지양 / 
- Introduction / Literature Review 파트에 들어갈 것
- Input: `plans/paper_draft.md`를 보고 각 계층 구조에 맞게 선행 연구 찾기
    - materials/ 속 raw 자료 추가 시 너무 token 소모 클 것으로 예상돼 우선 생략
- Output: `background/background.md`
    - 형식: 각 논문들을 정리한 하나의 md 파일
    - 각 논문별 형식
        - 저자 (학술지, 년도)
            - 제목
            - 학술지
            - 년도
        - 요약
        - 선행 논문 근거 (현 연구와 어떻게 연결되는지)
        - 링크

### 3. methodology.md

> 목적: 연구의 방법론 정리 

- 먼저 연구의 기본인 framework 구성
- paper_draft.md의 hierarchy에 따라 각 계층별 작성
- 해당 계층 종료 후 다음 계층으로 넘어감
- Output: `drafts/methodology.md`

### 4. result.md

> 목적: 연구 결과 정리

- materials/ 속 결과 정리, 보고서 활용해 결과 정리 
- 결과 도출을 위한 새로운 code, 결과물 (평가 지표, 비교군 등) 제안 가능
- paper_draft.md의 hierarchy에 따라 각 계층별 작성
- 해당 계층 종료 후 다음 계층으로 넘어감
- Output: `drafts/result.md`

### 5. reference.md
- 목적: 참고문헌 목록 정리
- Output: `refs/references.md`

### 추후 과정
    - abstract, keywords, discussion, conclusion 과정은 추후 추가 예정 (우선 생략 - 작동 test를 위해)

    - brainstorm.md
    - search_background.md
    - methodology.md
    - result.md
    - references.md

---

## 추천 사항

> 데모 단계에서는 바로 포함하지 않지만, 추후 확장 시 우선 검토할 보조 agent

- `paper_generator_citation_agent.md`
    - 본문 인용과 참고문헌 목록의 일치 여부 점검
    - 저자, 연도, 링크, 인용 형식 검토
- `paper_generator_consistency_agent.md`
    - 용어 일관성, contribution-result 연결, 섹션 간 논리 충돌 점검
- `paper_generator_outline_guard_agent.md`
    - 초반에 확정한 `paper_draft.md` 구조가 후반 작성 단계에서 무너지지 않도록 점검
- `paper_generator_journal_fit_agent.md`
    - 목표 학술지 스타일, 길이, 구성 적합성 검토
