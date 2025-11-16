<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.User" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ - Supermarket</title>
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

        .navbar-user {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-info {
            font-size: 15px;
            color: #666;
        }

        .user-info strong {
            color: #333;
        }

        .btn-logout {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .btn-logout:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(245, 87, 108, 0.4);
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .welcome-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        .welcome-section h1 {
            font-size: 36px;
            color: #333;
            margin-bottom: 10px;
        }

        .welcome-section p {
            font-size: 16px;
            color: #666;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }

        .feature-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            padding: 35px 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            text-decoration: none;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.25);
        }

        .feature-card.primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .feature-card.secondary {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
        }

        .feature-card.disabled {
            background: rgba(200, 200, 200, 0.5);
            cursor: not-allowed;
        }

        .feature-card.disabled:hover {
            transform: none;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
        }

        .feature-icon {
            font-size: 60px;
            margin-bottom: 20px;
        }

        .feature-title {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .feature-card.primary .feature-title,
        .feature-card.secondary .feature-title {
            color: white;
        }

        .feature-card:not(.primary):not(.secondary) .feature-title {
            color: #333;
        }

        .feature-description {
            font-size: 14px;
            opacity: 0.9;
        }

        .feature-card.primary .feature-description,
        .feature-card.secondary .feature-description {
            color: rgba(255, 255, 255, 0.95);
        }

        .feature-card:not(.primary):not(.secondary) .feature-description {
            color: #666;
        }

        .badge {
            background: rgba(255, 255, 255, 0.3);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            margin-top: 10px;
            font-weight: 600;
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }

            .navbar-user {
                flex-direction: column;
                gap: 10px;
            }

            .welcome-section h1 {
                font-size: 28px;
            }

            .features-grid {
                grid-template-columns: 1fr;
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
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        String userName = user.getName();
        String userRole = user.getRole();
        boolean isEmployee = "Employee".equals(userRole);
    %>

    <div class="navbar">
        <div class="navbar-brand">🏪 Supermarket</div>
        <div class="navbar-user">
            <div class="user-info">
                Xin chào, <strong><%= userName %></strong>
                (<%= isEmployee ? "Nhân viên" : "Khách hàng" %>)
            </div>
            <a href="logout" class="btn-logout">Đăng xuất</a>
        </div>
    </div>

    <div class="container">
        <div class="welcome-section">
            <h1>Chào mừng trở lại!</h1>
            <p>Chọn chức năng bạn muốn sử dụng bên dưới</p>
        </div>

        <div class="features-grid">
            <a href="search-products" class="feature-card primary">
                <div class="feature-icon">🔍</div>
                <div class="feature-title">Tìm Kiếm Sản Phẩm</div>
                <div class="feature-description">
                    Tìm kiếm và xem thông tin chi tiết các sản phẩm trong hệ thống
                </div>
            </a>

            <%
                if (isEmployee) {
            %>
                <a href="supplier-stats" class="feature-card secondary">
                    <div class="feature-icon">📊</div>
                    <div class="feature-title">Thống Kê Nhà Cung Cấp</div>
                    <div class="feature-description">
                        Xem báo cáo và thống kê chi tiết về các nhà cung cấp
                    </div>
                    <div class="badge">Chỉ dành cho nhân viên</div>
                </a>
            <%
                } else {
            %>
                <div class="feature-card disabled" onclick="alert('❌ Chức năng này chỉ dành cho Nhân viên!')">
                    <div class="feature-icon">📊</div>
                    <div class="feature-title">Thống Kê Nhà Cung Cấp</div>
                    <div class="feature-description">
                        Chức năng này yêu cầu quyền nhân viên
                    </div>
                    <div class="badge">Chỉ dành cho nhân viên</div>
                </div>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
