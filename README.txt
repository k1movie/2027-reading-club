2027년 필사적으로 - 독서모임 사이트

[폴더 구성]
index.html          사이트 본체 (Supabase 주소와 Publishable Key가 들어 있음)
covers/             책 표지 이미지 (b01.png ~ b20.png)
fonts/              G마켓 산스 글꼴
supabase-setup.sql  Supabase에서 한 번만 실행하는 설정(SQL)

[올리는 방법 - Netlify Drop 기준]
1. Supabase > SQL Editor에서 supabase-setup.sql 전체를 실행
2. 이 폴더(압축을 푼 pilsa-site)를 https://app.netlify.com/drop 에 끌어다 놓기
3. 만들어진 주소를 멤버들에게 공유 (원하면 Netlify에서 내 도메인 연결)

[책 정보 수정]
index.html 안의 BOOKS 목록에서 제목, 저자, 분야, 모임 날짜(YYYY-MM-DD)를 고친 뒤 다시 올리면 됩니다.
책 제목을 바꾸면 이전 제목으로 저장된 감상평은 새 제목에서 보이지 않으니 주의하세요.
