<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.SupplierStat" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống Kê Nhà Cung Cấp - Supermarket</title>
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
            max-width: 1200px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .stats-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .stats-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e0e0e0;
        }

        .stats-header h1 {
            font-size: 32px;
            color: #333;
            margin-bottom: 8px;
        }

        .stats-header p {
            color: #666;
            font-size: 15px;
        }

        .stats-table {
            width: 100%;
            border-collapse: collapse;
        }

        .stats-table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .stats-table th {
            padding: 15px;
            text-align: left;
            color: white;
            font-weight: 600;
            font-size: 14px;
        }

        .stats-table th:first-child {
            border-top-left-radius: 10px;
        }

        .stats-table th:last-child {
            border-top-right-radius: 10px;
        }

        .stats-table td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
            color: #555;
            font-size: 14px;
        }

        .stats-table tbody tr:hover {
            background-color: #f8f9fa;
        }

        .stats-table tbody tr:last-child td {
            border-bottom: none;
        }

        .view-link {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .view-link:hover {
            color: #764ba2;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-state-icon {
            font-size: 80px;
            margin-bottom: 20px;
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

            .stats-section {
                padding: 25px 20px;
                overflow-x: auto;
            }

            .stats-table {
                min-width: 700px;
            }
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="navbar-brand">📊 Thống Kê Nhà Cung Cấp</div>
        <a href="home" class="btn-back">← Quay Lại Trang Chủ</a>
    </div>

    <div class="container">
        <div class="stats-section">
            <div class="stats-header">
                <h1>Danh Sách Nhà Cung Cấp</h1>
                <p>Thống kê tổng quan về các nhà cung cấp</p>
            </div>

            <%
                ArrayList<SupplierStat> statList = (ArrayList<SupplierStat>) request.getAttribute("statList");
                NumberFormat formatter = NumberFormat.getInstance(new Locale("vi", "VN"));

                if (statList != null && !statList.isEmpty()) {
            %>
                <table class="stats-table">
                    <thead>
                        <tr>
                            <th>Mã NCC</th>
                            <th>Tên Nhà Cung Cấp</th>
                            <th>Địa Chỉ</th>
                            <th>Email</th>
                            <th>Số Điện Thoại</th>
                            <th>Tổng Lần Nhập</th>
                            <th>Tổng Giá Trị</th>
                            <th>Chi Tiết</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (SupplierStat stat : statList) {
                        %>
                            <tr>
                                <td><%= stat.getSupplier().getId() %></td>
                                <td><%= stat.getSupplier().getName() %></td>
                                <td><%= stat.getSupplier().getAddress() %></td>
                                <td><%= stat.getSupplier().getEmail() %></td>
                                <td><%= stat.getSupplier().getPhone() %></td>
                                <td><%= stat.getTotalInvoices() %></td>
                                <td><%= formatter.format(stat.getTotalAmount()) %> VNĐ</td>
                                <td>
                                    <a href="invoice-stats?action=viewInvoices&supplierID=<%= stat.getSupplier().getId() %>" class="view-link">
                                        Xem chi tiết →
                                    </a>
                                </td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            <%
                } else {
            %>
                <div class="empty-state">
                    <div class="empty-state-icon">📦</div>
                    <div class="empty-state-message">
                        Chưa có dữ liệu nhà cung cấp
                    </div>
                </div>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
