<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Supplier" %>
<%@ page import="model.ImportedInvoice" %>
<%@ page import="model.ImportedItem" %>
<%@ page import="model.Item" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Locale" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Tiết Hóa Đơn - Supermarket</title>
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

        .invoice-info {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .invoice-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e0e0e0;
        }

        .invoice-header h2 {
            color: #333;
            font-size: 28px;
        }

        .invoice-date {
            color: #666;
            font-size: 14px;
        }

        .invoice-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 15px;
            color: #666;
        }

        .detail-item {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .detail-label {
            font-weight: 600;
            color: #555;
            font-size: 13px;
        }

        .detail-value {
            color: #333;
            font-size: 15px;
        }

        .items-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .items-section h3 {
            color: #333;
            margin-bottom: 20px;
        }

        .items-table {
            width: 100%;
            border-collapse: collapse;
        }

        .items-table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .items-table th {
            padding: 15px;
            text-align: left;
            color: white;
            font-weight: 600;
            font-size: 14px;
        }

        .items-table th:first-child {
            border-top-left-radius: 10px;
        }

        .items-table th:last-child {
            border-top-right-radius: 10px;
        }

        .items-table td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
            color: #555;
            font-size: 14px;
        }

        .items-table tbody tr:hover {
            background-color: #f8f9fa;
        }

        .items-table tbody tr:last-child td {
            border-bottom: none;
        }

        .total-row {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            font-weight: 700;
        }

        .total-row td {
            border-bottom: none;
        }

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }

            .invoice-header {
                flex-direction: column;
                gap: 10px;
            }

            .items-section {
                padding: 20px 15px;
                overflow-x: auto;
            }

            .items-table {
                min-width: 700px;
            }
        }
    </style>
</head>
<body>
    <%
        ImportedInvoice invoice = (ImportedInvoice) request.getAttribute("invoice");
        Supplier supplier = (Supplier) request.getAttribute("supplier");
        ArrayList<ImportedItem> importedItems = (ArrayList<ImportedItem>) request.getAttribute("importedItems");
        ArrayList<Item> products = (ArrayList<Item>) request.getAttribute("products");
        NumberFormat formatter = NumberFormat.getInstance(new Locale("vi", "VN"));
        SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
    %>

    <div class="navbar">
        <div class="navbar-brand">🧾 Chi Tiết Hóa Đơn Nhập Hàng</div>
        <a href="javascript:history.back()" class="btn-back">← Quay Lại</a>
    </div>

    <div class="container">
        <% if (invoice != null && supplier != null) { %>
            <div class="invoice-info">
                <div class="invoice-header">
                    <h2>Hóa Đơn #<%= invoice.getId() %></h2>
                    <div class="invoice-date">
                        Ngày nhập: <%= dateFormat.format(invoice.getImportedDate()) %>
                    </div>
                </div>

                <div class="invoice-details">
                    <div class="detail-item">
                        <span class="detail-label">Nhà Cung Cấp:</span>
                        <span class="detail-value"><%= supplier.getName() %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Mã NCC:</span>
                        <span class="detail-value"><%= supplier.getId() %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Địa Chỉ:</span>
                        <span class="detail-value"><%= supplier.getAddress() %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Email:</span>
                        <span class="detail-value"><%= supplier.getEmail() %></span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Số Điện Thoại:</span>
                        <span class="detail-value"><%= supplier.getPhone() %></span>
                    </div>
                </div>
            </div>

            <div class="items-section">
                <h3>Danh Sách Sản Phẩm</h3>

                <%
                    if (importedItems != null && !importedItems.isEmpty() && products != null) {
                %>
                    <table class="items-table">
                        <thead>
                            <tr>
                                <th>STT</th>
                                <th>Mã SP</th>
                                <th>Tên Sản Phẩm</th>
                                <th>Danh Mục</th>
                                <th>Đơn Giá</th>
                                <th>Số Lượng</th>
                                <th>Thành Tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int index = 0;
                                for (ImportedItem importedItem : importedItems) {
                                    Item product = products.get(index);
                            %>
                                <tr>
                                    <td><%= (index + 1) %></td>
                                    <td><%= product.getId() %></td>
                                    <td><%= product.getName() %></td>
                                    <td><%= product.getCategory() %></td>
                                    <td><%= formatter.format(importedItem.getUnitPrice()) %> VNĐ</td>
                                    <td><%= importedItem.getQuantity() %></td>
                                    <td><%= formatter.format(importedItem.getTotal()) %> VNĐ</td>
                                </tr>
                            <%
                                    index++;
                                }
                            %>
                            <tr class="total-row">
                                <td colspan="6" style="text-align: right; font-size: 16px;">
                                    TỔNG CỘNG:
                                </td>
                                <td style="font-size: 16px;">
                                    <%= formatter.format(invoice.getTotalAmount()) %> VNĐ
                                </td>
                            </tr>
                        </tbody>
                    </table>
                <%
                    } else {
                %>
                    <div style="text-align: center; padding: 40px; color: #666;">
                        Không có sản phẩm nào trong hóa đơn này
                    </div>
                <%
                    }
                %>
            </div>
        <% } %>
    </div>
</body>
</html>
