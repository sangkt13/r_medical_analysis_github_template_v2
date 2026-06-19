# Cách đưa template lên GitHub

## Cách 1: Upload bằng trình duyệt

1. Vào GitHub.
2. Chọn New repository.
3. Đặt tên repo, ví dụ `r-medical-analysis-template`.
4. Chọn Private nếu có dữ liệu thật.
5. Upload toàn bộ file/thư mục trong template này.

## Cách 2: Dùng Git

```bash
git init
git add .
git commit -m "Initial R medical analysis template"
git branch -M main
git remote add origin https://github.com/YOUR_NAME/r-medical-analysis-template.git
git push -u origin main
```

## Mở bằng Antigravity IDE

1. Clone repo về máy.
2. Mở thư mục repo bằng Antigravity IDE.
3. Dùng prompt trong `prompts/antigravity_analysis_prompt.md`.
4. Luôn yêu cầu AI hỏi trước khi chạy terminal.
