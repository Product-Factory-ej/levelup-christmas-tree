# 레벨업 크리스마스 트리 꾸미기 — 배포 안내

링크만 있으면 누구나 로그인 없이 쪽지를 걸 수 있는 버전입니다.
쪽지는 Supabase에 저장되고, 새 쪽지는 다른 사람 화면에도 바로 나타납니다.

## 파일
- `index.html` — 트리 앱
- `config.js` — Supabase 주소와 키를 넣는 곳 (여기만 고치면 됩니다)
- `supabase-setup.sql` — Supabase에서 한 번 실행할 설정

## 1. Supabase 준비 (약 5분)
1. https://supabase.com 에서 New project를 만듭니다. Region은 `Northeast Asia (Seoul)`을 고르면 빠릅니다.
2. 왼쪽 메뉴 **SQL Editor → New query**에 `supabase-setup.sql` 내용을 전부 붙여 넣고 **Run**을 누릅니다.
3. 프로젝트 화면 위쪽 **Connect** 버튼을 누르면 `Project URL`과 공개용 키가 함께 보입니다. 둘을 복사해 `config.js`에 붙여 넣습니다.
   - 키만 따로 찾을 때: **Project Settings → API Keys**의 `Publishable key` (`sb_publishable_...`)
   - URL만 따로 찾을 때: **Integrations → Data API**의 `Project URL`
   - `Secret key`나 `service_role` 키는 절대 넣지 마세요.

## 2. Vercel 배포 (약 3분)
방법 A. Vercel CLI
```
cd 이_폴더
npx vercel --prod
```
처음이면 로그인과 프로젝트 이름을 물어봅니다. 끝나면 `https://○○.vercel.app` 링크가 나옵니다.

방법 B. GitHub
1. GitHub에 새 저장소를 만들고 이 폴더의 파일을 업로드합니다.
2. Vercel → Add New → Project → 그 저장소를 Import → Deploy. (빌드 설정은 그대로 두면 됩니다)

## 운영 팁
- 부적절한 쪽지는 Supabase **Table Editor → notes**에서 행을 지우면 바로 트리에서 사라집니다.
- 쪽지를 건 사람은 같은 브라우저에서 '떼어내기'로 자기 쪽지를 뗄 수 있습니다.
- 링크를 아는 사람은 누구나 쪽지를 걸 수 있으니, 링크는 참여자에게만 공유하세요.
