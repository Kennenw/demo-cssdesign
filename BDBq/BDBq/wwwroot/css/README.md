# CSS — token chung + file theo component

## Quy ước

- **Một file token duy nhất:** `tokens/app.tokens.css` — toàn bộ biến `:root` (spacing, màu, typo, progress, badge, notification, layout shell, …).
- **Rule theo component:** `components/<tên>.css` — **chỉ** dùng `var(--*)`, không ghi trực tiếp màu/kích thước cố định (trừ khi đã có token tương ứng).
- **Global tối thiểu:** `global/app-base.css` — `html/body`, focus, validation, Blazor template.
- **Ví dụ:** `components/dx-tooltip.css` — map Bootstrap `.tooltip` với `--tooltip-*` trong `app.tokens.css`.

## Entry

`wwwroot/app.css` chỉ `@import` theo thứ tự: **token → global → từng component** (xem nội dung file).

Trong `App.razor` chỉ cần: `<link rel="stylesheet" href="app.css" />` (trước `AbbdA.styles.css`).

## Thêm component mới

1. Thêm biến cần thiết vào `tokens/app.tokens.css`.
2. Tạo `components/<tên>.css` với rule selector; mọi giá trị trỏ `var(--...)`.
3. Thêm `@import url('css/components/<tên>.css');` vào `app.css`.
