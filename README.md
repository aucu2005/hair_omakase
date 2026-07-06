# 헤어 오마카세 (hair_omakase) — AI 헤어 컨설팅 솔루션

> 실패 없는 헤어 스타일 변신을 위한 AI 퍼스널 컨설턴트

AI 비전 기술로 얼굴형을 분석하고, 가상 피팅으로 시술 전 헤어 스타일을 미리 확인할 수 있는 AI 헤어 컨설팅 서비스입니다. "이 머리가 나한테 어울릴까?"라는 불안을 데이터 기반의 객관적 분석과 시각적 미리보기로 해소합니다.

- **기간** : 2025.12.29 ~ 2026.01.06
- **팀** : 6명
- **담당** : Backend / AI · 품질 검증

---

## 📌 배경 & 문제 정의

- "이 머리가 나한테 어울릴까?"라는 불안감 지속
- 연예인 사진 기반 상담의 현실적 한계
- 객관적 분석과 시술 전 미리보기 부재
- 시술 실패로 인한 시간·비용 낭비

데이터 기반의 객관적 분석을 선호하는 **20·30대**를 타겟으로, 시술 전 스타일을 미리 확인할 수 있는 **"AI 데이터 기반 사전 검증형 헤어컨설팅 서비스"**를 포지셔닝했습니다.

---

## ✨ 주요 기능

- **AI 얼굴형 분석** : Gemini 기반 얼굴형·이목구비 비율 정밀 분석 (JSON 구조화 출력)
- **스타일 추천** : 50개 스타일 DB에서 최적 3개 선별 추천
- **가상 피팅** : 멀티모달 이미지 생성으로 내 얼굴에 직접 입혀보는 미리보기
- **시간 변화 시뮬레이션** : 1개월/3개월/1년 후 헤어 변화 예측
- **4방향 앵글 뷰** : 다양한 각도에서 헤어스타일 확인
- **포토부스** : 3장 이미지 합성 포토스트립 생성
- **UX** : Comparison Slider, My Style 보관함, 성별 필터

---

## 🏗️ 시스템 아키텍처

```
┌── CLIENT ──┐         ┌── BACKEND ──┐          ┌──────── AI (google-genai) ────────┐
│ React 18   │  HTTP   │ FastAPI     │          │  gemini-3-flash-preview           │
│ SPA        │────────▶│ REST 서버   │─────────▶│  얼굴 분석(JSON) · 스타일 추천     │
│ TS 5·Vite7 │         │ 이미지 합성 │          │                                   │
└────────────┘         └─────────────┘          │  gemini-2.5-flash-image           │
                              │                  │  가상 피팅 · 시간변화 · 4방향     │
                              ▼                  └───────────────────────────────────┘
                     생성 결과를 파일로 저장 후 URL 반환 (AI 이미지 파이프라인 중심 구조)
```

---

## 🛠️ 기술 스택

| 구분 | 기술 |
|------|------|
| **Backend** | Python 3.12, FastAPI, Uvicorn, Pydantic |
| **AI / LLM** | Google Gemini API — `gemini-3-flash-preview`(얼굴 분석·추천), `gemini-2.5-flash-image`(이미지 생성) |
| **Frontend** | React 18, TypeScript, Vite, TailwindCSS, Framer Motion |

---

## 🔧 Troubleshooting — 자연스러운 가상 피팅을 향한 기술 여정

| 단계 | 시도 | 결과 |
|------|------|------|
| **Phase 0** | OpenCV 얼굴 합성 (원본 얼굴을 생성 이미지 위에 덮어씌우기) | 피부톤 불일치·윤곽 왜곡으로 실패 |
| **Phase 1** | 오픈소스 모델 (Segment → Masking → Inpainting) | 부분 개선에 그침 |
| **Phase 2** | MediaPipe Face Mesh (468개 랜드마크 정밀 윤곽 추출) | 윤곽 개선, 그러나 질감·조명 불일치 잔존 → SOTA API 선회 |
| **Phase 3** | **Gemini 2.5 Flash Image (Nano Banana)** | ✅ 최종 해결 |

### 최종 해결 — 핵심 파라미터
- **Zero-Temperature** : AI 창의성을 0으로 억제하여 원본 얼굴 보존력 극대화
- **Strict Prompting** : 부정적 제약(Negative Constraints)을 강력히 주입해 얼굴·의상·배경 변경 방지
- **Cultural Localization** : 한국적 뉘앙스(Natural, Soft)를 프롬프트에 상세 기술하여 자연스러운 결과 도출

---

## 👤 담당 역할 및 개발 내용

### REST API 서버 구축
- FastAPI 기반 REST API 서버 — 얼굴 분석·스타일 추천·이미지 생성 등 8개 이상 엔드포인트
- 이미지 리사이징, 포토부스 스트립 합성(3장 결합), multipart/form-data 업로드 처리

### AI/LLM 통합
- google-genai SDK를 활용한 Gemini API 호출 구현
- `gemini-3-flash-preview` : 얼굴 분석(JSON 구조화), 스타일 추천
- `gemini-2.5-flash-image` : 가상 피팅·시간 변화·4방향 앵글 이미지 생성

### 품질 검증 및 테스트
- 분석·추천·피팅 결과 품질 검증 전담 — 조명·각도·화질 등 다양한 입력 케이스 테스트
- 검증 결과 기반 프롬프트 파라미터(Zero-Temperature, Strict Prompting) 개선 기여

### 프론트엔드 개발
- React 18 + TypeScript 5 SPA — 8개 페이지·8개 재사용 컴포넌트
- Vite 7 빌드 + react-router-dom 라우팅 (location.state로 페이지 간 데이터 전달)

---

## 🚀 실행 방법

### 요구 사항
- Python 3.12, Node.js 18+
- Google Gemini API 키 ([Google AI Studio](https://aistudio.google.com/app/apikey)에서 발급)

### 1. 백엔드 (FastAPI)
```bash
git clone https://github.com/aucu2005/hair_omakase.git
cd hair_omakase

# Conda 가상환경 생성 (Python 3.12)
conda create -n mini-hair python=3.12 -y
conda activate mini-hair

# 백엔드 설치
cd backend
pip install -r requirements.txt

# 환경변수 설정 (backend/.env)
echo GOOGLE_API_KEY=your_gemini_api_key_here > .env

# 서버 실행 (로컬 네트워크 접근 허용)
uvicorn app.main:app --reload --host 0.0.0.0
```
- API 서버 : `http://localhost:8000`
- Swagger 문서 : `http://localhost:8000/docs`

### 2. 프론트엔드 (React + Vite)
```bash
cd frontend
npm install
npm run dev
```
- 프론트엔드 : `http://localhost:5173`

---

## 📁 폴더 구조

```
hair_omakase/
├── backend/                       # FastAPI 백엔드 서버
│   ├── app/
│   │   ├── api/endpoints/         # API 라우터
│   │   ├── data/                  # 스타일 데이터 (styles.json)
│   │   ├── services/              # Gemini 클라이언트
│   │   └── main.py
│   ├── uploads/                   # 업로드된 이미지 (gitignore)
│   ├── results/                   # 생성된 피팅 이미지 (gitignore)
│   └── requirements.txt
├── frontend/                      # React 프론트엔드
│   ├── src/
│   │   ├── components/            # 재사용 컴포넌트 (ComparisonSlider 등)
│   │   ├── pages/                 # 페이지 컴포넌트
│   │   └── services/              # API 클라이언트
│   ├── public/                    # 정적 파일 (스타일 썸네일)
│   └── package.json
├── Jhun-idea-extension/           # MCP 서버 (Kakao PlayMCP 연동)
├── test-data/                     # 테스트 데이터
├── CHANGELOG.md
├── WALKTHROUGH.md
└── README.md
```

---

## 💡 사용자 가치 & 비즈니스 모델

**사용자 가치** : Discovery(인생 머리 발견) · Visual Proof(미용사에게 보여줄 정확한 시각 자료) · Efficiency(시술 실패 확률 감소)

**비즈니스 모델**
- **B2C Freemium** : 무료 얼굴 분석 + 프리미엄(고화질 렌더링·다양한 각도)
- **B2B 헤어샵 제휴** : 스마트 미러 솔루션, O2O 예약 중개, CRM 스타일 히스토리

---

## 🗺️ 로드맵

- 2D를 넘어 3D 헤어 모델링 도입
- On-device AI 경량화 모델 검토, 실시간 렌더링
- 커뮤니티(투표·자랑) 기능, 메이크업 컨설팅 확장, AI 스타일리스트 챗봇
