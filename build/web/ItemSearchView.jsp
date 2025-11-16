<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Item" %>
<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tìm Kiếm Sản Phẩm - Supermarket</title>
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
            max-width: 1000px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .search-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .search-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .search-header h1 {
            font-size: 32px;
            color: #333;
            margin-bottom: 8px;
        }

        .search-header p {
            color: #666;
            font-size: 15px;
        }

        .search-form {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
        }

        .search-input {
            flex: 1;
            padding: 14px 20px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
            background: #f8f9fa;
        }

        .search-input:focus {
            outline: none;
            border-color: #667eea;
            background: #fff;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .btn-search {
            padding: 14px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-search:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }

        .results-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .results-header {
            font-size: 20px;
            color: #333;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .product-table {
            width: 100%;
            border-collapse: collapse;
        }

        .product-table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .product-table th {
            padding: 15px;
            text-align: left;
            color: white;
            font-weight: 600;
            font-size: 14px;
        }

        .product-table th:first-child {
            border-top-left-radius: 10px;
        }

        .product-table th:last-child {
            border-top-right-radius: 10px;
        }

        .product-table td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
            color: #555;
            font-size: 14px;
        }

        .product-table tbody tr:hover {
            background-color: #f8f9fa;
        }

        .product-table tbody tr:last-child td {
            border-bottom: none;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-state-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }

        .empty-state-title {
            font-size: 22px;
            color: #333;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .empty-state-message {
            color: #666;
            font-size: 15px;
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }

            .search-form {
                flex-direction: column;
            }

            .search-section {
                padding: 25px 20px;
            }

            .results-section {
                padding: 20px 15px;
                overflow-x: auto;
            }

            .product-table {
                min-width: 600px;
            }
        }
    </style>
</head>
<body>
    <%
        String msg = (String) session.getAttribute("message");
        if (msg != null) {
    %>
        <script>alert("<%= msg %>");</script>
    <%
            session.removeAttribute("message");
        }
    %>

    <div class="navbar">
        <div class="navbar-brand">🔍 Tìm Kiếm Sản Phẩm</div>
        <a href="home" class="btn-back">← Quay Lại Trang Chủ</a>
    </div>

    <div class="container">
        <div class="search-section">
            <div class="search-header">
                <h1>Tìm Kiếm Sản Phẩm</h1>
                <p>Nhập tên sản phẩm bạn muốn tìm kiếm</p>
            </div>

            <form action="search-products" method="get" class="search-form">
                <input type="text" name="keyword" class="search-input"
                       placeholder="Nhập tên sản phẩm..." required autofocus>
                <button type="submit" class="btn-search">Tìm Kiếm</button>
            </form>
        </div>

        <%
            ArrayList<Item> items = (ArrayList<Item>) request.getAttribute("items");
            String searchKeyword = (String) request.getAttribute("keyword");
        %>

        <div class="results-section">
            <%
                if (items != null && !items.isEmpty()) {
            %>
                <div class="results-header">Tìm thấy <%= items.size() %> kết quả cho "<%= searchKeyword %>"</div>
                <table class="product-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tên Sản Phẩm</th>
                            <th>Danh Mục</th>
                            <th>Giá</th>
                            <th style="text-align: center; padding-left: 5px;">Số Lượng</th>
                            <th>Chi Tiết</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Item item : items) {
                        %>
                            <tr>
                                <td><%= item.getId() %></td>
                                <td><%= item.getName() %></td>
                                <td><%= item.getCategory() %></td>
                                <td><%= item.getPrice() %> VNĐ</td>
                                <td style="text-align: center; padding-left: 5px;"><%= item.getQuantityLeft() %></td>
                                <td>
                                    <a href="detail-item?id=<%= item.getId() %>" style="color: #667eea; text-decoration: none; font-weight: 600;">Xem chi tiết →</a>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            <%
                } else if (searchKeyword != null) {
            %>
                <div class="empty-state">
                    <div class="empty-state-icon">🔍</div>
                    <div class="empty-state-message">
                        Không tìm thấy sản phẩm nào với từ khóa "<%= searchKeyword %>"
                    </div>
                </div>
            <%
                } else {
            %>
                <div class="empty-state">
                    <div class="empty-state-icon">📦</div>
                    <div class="empty-state-message">
                        Nhập từ khóa vào ô tìm kiếm phía trên để bắt đầu
                    </div>
                </div>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
