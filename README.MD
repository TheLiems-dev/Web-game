# 🛒 Gacha Acc Shop Platform

> Một nền tảng thương mại điện tử mini hiện đại, được thiết kế với giao diện trực quan và hệ thống quản lý tài khoản game gacha mượt mà.

---

## 📌 Giới thiệu

**Gacha Acc Shop** là một hệ thống web hỗ trợ người dùng tìm kiếm, lọc và mua các tài khoản game (Reroll, Starter, VIP) thuộc nhiều tựa game hot trên thị trường như:

- 🐎 **Uma Musume: Pretty Derby**
- 🚂 **Honkai: Star Rail**
- 🌊 **Wuthering Waves**
- 🌟 **Stella Sora**

Nền tảng tập trung vào trải nghiệm người dùng tốc độ cao (SPA-like), lọc dữ liệu realtime và dễ dàng mở rộng.

---

## 🚀 Tính năng nổi bật

### 🎨 Giao diện & Trải nghiệm

- Hiệu ứng lọc danh mục **mượt mà** không cần tải lại trang (Fetch API)
- Giao diện dạng **Dynamic Grid Card**, tự động co giãn tối ưu cho mọi màn hình (Responsive)
- Tối ưu hóa băng thông với định dạng ảnh `.webp` và `loading="lazy"`

### 🗄️ Quản lý Dữ liệu

- Phân loại tài khoản theo danh mục game chuyên biệt
- Hiển thị tổng số tài khoản hiện có và trạng thái (Còn hàng/Hết hàng)
- Tự động hiển thị "Empty State" khi danh mục trống

### ⚡ Backend & API

- Server RESTful trả về dữ liệu chuẩn JSON tốc độ cao
- Xử lý chuỗi đường dẫn tĩnh an toàn để tránh lỗi 404 (chuẩn hóa dấu cách)
- Sử dụng **SQL Database** mạnh mẽ cho lưu trữ dài hạn

---

## 🛠️ Công nghệ sử dụng

### Frontend

| Công nghệ        | Mục đích                                  |
| ---------------- | ----------------------------------------- |
| HTML5 / CSS3     | Xây dựng bộ khung UI, Grid/Flexbox Layout |
| Vanilla JS (ES6) | DOM Manipulation, xử lý sự kiện           |
| Fetch API        | Giao tiếp API bất đồng bộ                 |

### Backend

| Công nghệ          | Mục đích                                  |
| ------------------ | ----------------------------------------- |
| Node.js + Express  | RESTful API server                        |
| MySQL / PostgreSQL | Lưu trữ dữ liệu tài khoản                 |
| CORS               | Kết nối frontend-backend an toàn          |
| Nodemon            | Tự động reload server trong quá trình Dev |

---

## 📁 Cấu trúc dự án

```text
web-game/
├── front-end/
│   ├── images/
│   ├── app.js
│   ├── index.html
│   └── style.css
├── backend/
│   ├── node_modules/
│   ├── server.js
│   ├── package.json
│   └── package-lock.json
├── database/
│   └── init.sql
├── .env
├── .gitignore
└── README.md
```
