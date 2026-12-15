# edge

Nginx reverse proxy dùng chung cho mọi site (Docker).

## Cấu trúc
- `nginx/`      cấu hình nginx (mount nguyên thư mục vào /etc/nginx)
- `scripts/`    bootstrap.sh, reload.sh
- `../sites/`   mỗi site một repo, vhost nằm ở `<slug>/deploy/nginx.conf`

## Dựng mới
    git clone <repo> edge && cd edge
    ./scripts/bootstrap.sh

## Quy chuẩn site
- Thư mục/slug: domain đổi `.` thành `-` (blog.example.com → blog-example-com)
- Container: `<slug>-<role>` (vd blog-example-com-app)
- App join network `edge` (external), DB chỉ ở network `internal`
- Không dùng `ports:`, chỉ `expose:`
- Vhost trong repo site: `deploy/nginx.conf`
