<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Item" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Sản Phẩm - Supermarket</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url("images/bg-login.jpg") no-repeat center center/cover;
            background-attachment: fixed;
            min-height: 100vh;
            padding: 20px;
            position: relative;
        }

        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            z-index: 0;
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 20px 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: relative;
            z-index: 1;
        }

        .navbar-brand {
            font-size: 24px;
            font-weight: 700;
            color: #333;
        }

        .btn-back {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .btn-back:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .detail-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .detail-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e0e0e0;
        }

        .detail-header h1 {
            font-size: 32px;
            color: #333;
            margin-bottom: 8px;
        }

        .detail-row {
            display: flex;
            padding: 20px 0;
            border-bottom: 1px solid #e0e0e0;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            flex: 0 0 200px;
            font-weight: 600;
            color: #555;
            font-size: 16px;
        }

        .detail-value {
            flex: 1;
            color: #333;
            font-size: 16px;
        }

        .empty-message {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }

            .detail-card {
                padding: 25px 20px;
            }

            .detail-row {
                flex-direction: column;
                gap: 10px;
            }

            .detail-label {
                flex: unset;
            }
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="navbar-brand">📋 Chi Tiết Sản Phẩm</div>
        <a href="search-products" class="btn-back">← Quay Lại Tìm Kiếm</a>
    </div>

    <div class="container">
        <%
            Item item = (Item) request.getAttribute("item");
            if (item != null) {
        %>
            <div class="detail-card">
                <div class="detail-header">
                    <h1><%= item.getName() %></h1>
                </div>

                <div class="detail-row">
                    <div class="detail-label">Mã Sản Phẩm:</div>
                    <div class="detail-value"><%= item.getId() %></div>
                </div>

                <div class="detail-row">
                    <div class="detail-label">Tên Sản Phẩm:</div>
                    <div class="detail-value"><%= item.getName() %></div>
                </div>

                <div class="detail-row">
                    <div class="detail-label">Danh Mục:</div>
                    <div class="detail-value"><%= item.getCategory() %></div>
                </div>

                <div class="detail-row">
                    <div class="detail-label">Giá:</div>
                    <div class="detail-value"><%= item.getPrice() %> VNĐ</div>
                </div>

                <div class="detail-row">
                    <div class="detail-label">Số Lượng Còn Lại:</div>
                    <div class="detail-value"><%= item.getQuantityLeft() %></div>
                </div>
            </div>
        <%
            } else {
        %>
            <div class="detail-card">
                <div class="empty-message">
                    <h2>Không tìm thấy sản phẩm</h2>
                    <p>Sản phẩm bạn tìm kiếm không tồn tại hoặc đã bị xóa.</p>
                </div>
            </div>
        <%
            }
        %>
    </div>
</body>
</html>
