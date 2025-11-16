<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Supplier" %>
<%@ page import="model.ImportedInvoice" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Locale" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Nhà Cung Cấp - Supermarket</title>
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

        .supplier-info {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .supplier-info h2 {
            color: #333;
            margin-bottom: 15px;
        }

        .supplier-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 15px;
            color: #666;
        }

        .filter-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .filter-section h3 {
            color: #333;
            margin-bottom: 20px;
        }

        .filter-form {
            display: flex;
            gap: 15px;
            align-items: flex-end;
        }

        .form-group {
            flex: 1;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 600;
            font-size: 14px;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .btn-filter {
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-filter:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }

        .invoice-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .invoice-section h3 {
            color: #333;
            margin-bottom: 20px;
        }

        .invoice-table {
            width: 100%;
            border-collapse: collapse;
        }

        .invoice-table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .invoice-table th {
            padding: 15px;
            text-align: left;
            color: white;
            font-weight: 600;
            font-size: 14px;
        }

        .invoice-table th:first-child {
            border-top-left-radius: 10px;
        }

        .invoice-table th:last-child {
            border-top-right-radius: 10px;
        }

        .invoice-table td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
            color: #555;
            font-size: 14px;
        }

        .invoice-table tbody tr:hover {
            background-color: #f8f9fa;
        }

        .invoice-table tbody tr:last-child td {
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

            .filter-form {
                flex-direction: column;
            }

            .invoice-section {
                padding: 20px 15px;
                overflow-x: auto;
            }

            .invoice-table {
                min-width: 600px;
            }
        }
    </style>
</head>
<body>
    <%
        Supplier supplier = (Supplier) request.getAttribute("supplier");
        ArrayList<ImportedInvoice> invoiceList = (ArrayList<ImportedInvoice>) request.getAttribute("invoiceList");
        String startDate = (String) request.getAttribute("startDate");
        String endDate = (String) request.getAttribute("endDate");
        NumberFormat formatter = NumberFormat.getInstance(new Locale("vi", "VN"));
        SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
    %>

    <div class="navbar">
        <div class="navbar-brand">📋 Chi Tiết Nhà Cung Cấp</div>
        <a href="supplier-stats" class="btn-back">← Quay Lại Danh Sách</a>
    </div>

    <div class="container">
        <% if (supplier != null) { %>
            <div class="supplier-info">
                <h2><%= supplier.getName() %></h2>
                <div class="supplier-details">
                    <div><strong>Mã NCC:</strong> <%= supplier.getId() %></div>
                    <div><strong>Địa chỉ:</strong> <%= supplier.getAddress() %></div>
                    <div><strong>Email:</strong> <%= supplier.getEmail() %></div>
                    <div><strong>Số điện thoại:</strong> <%= supplier.getPhone() %></div>
                </div>
            </div>

            <div class="filter-section">
                <h3>Lọc Hóa Đơn Nhập Hàng</h3>
                <form action="invoice-stats" method="get" class="filter-form">
                    <input type="hidden" name="action" value="viewInvoices">
                    <input type="hidden" name="supplierID" value="<%= supplier.getId() %>">

                    <div class="form-group">
                        <label for="startDate">Từ ngày:</label>
                        <input type="date" id="startDate" name="startDate" class="form-control"
                               value="<%= startDate != null ? startDate : "" %>" required>
                    </div>

                    <div class="form-group">
                        <label for="endDate">Đến ngày:</label>
                        <input type="date" id="endDate" name="endDate" class="form-control"
                               value="<%= endDate != null ? endDate : "" %>" required>
                    </div>

                    <button type="submit" class="btn-filter">Lọc</button>
                </form>
            </div>

            <div class="invoice-section">
                <h3>Danh Sách Hóa Đơn Nhập Hàng</h3>

                <%
                    if (invoiceList != null && !invoiceList.isEmpty()) {
                %>
                    <table class="invoice-table">
                        <thead>
                            <tr>
                                <th>Mã Hóa Đơn</th>
                                <th>Ngày Nhập</th>
                                <th>Tổng Giá Trị</th>
                                <th>Chi Tiết</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                for (ImportedInvoice invoice : invoiceList) {
                            %>
                                <tr>
                                    <td>#<%= invoice.getId() %></td>
                                    <td><%= dateFormat.format(invoice.getImportedDate()) %></td>
                                    <td><%= formatter.format(invoice.getTotalAmount()) %> VNĐ</td>
                                    <td>
                                        <a href="invoice-stats?action=viewInvoiceDetail&invoiceID=<%= invoice.getId() %>" class="view-link">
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
                    } else if (startDate != null && endDate != null) {
                %>
                    <div class="empty-state">
                        <div class="empty-state-icon">📦</div>
                        <div class="empty-state-message">
                            Không tìm thấy hóa đơn nào trong khoảng thời gian này
                        </div>
                    </div>
                <%
                    } else {
                %>
                    <div class="empty-state">
                        <div class="empty-state-icon">📅</div>
                        <div class="empty-state-message">
                            Vui lòng chọn khoảng thời gian để xem danh sách hóa đơn
                        </div>
                    </div>
                <%
                    }
                %>
            </div>
        <% } %>
    </div>
</body>
</html>
