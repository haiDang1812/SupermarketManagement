<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Ký - Supermarket</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url("images/bg-login.jpg") no-repeat center center/cover;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
            position: relative;
        }

        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.4);
            z-index: 0;
        }

        .register-container {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            width: 100%;
            max-width: 550px;
            padding: 40px;
            backdrop-filter: blur(10px);
            position: relative;
            z-index: 1;
        }

        .register-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .register-header h1 {
            font-size: 32px;
            color: #333;
            margin-bottom: 8px;
            font-weight: 700;
        }

        .register-header p {
            color: #666;
            font-size: 15px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #444;
            font-weight: 600;
            font-size: 14px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #667eea;
            background: #fff;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .form-group select {
            cursor: pointer;
        }

        .btn-primary {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }

        .btn-primary:active {
            transform: translateY(0);
        }

        .btn-secondary {
            width: 100%;
            padding: 14px;
            background: #fff;
            border: 2px solid #667eea;
            border-radius: 10px;
            color: #667eea;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 12px;
        }

        .btn-secondary:hover {
            background: #667eea;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
        }

        .role-toggle {
            margin-bottom: 25px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 12px;
            border: 2px solid #e0e0e0;
        }

        .role-toggle label {
            display: block;
            margin-bottom: 12px;
            color: #444;
            font-weight: 600;
            font-size: 14px;
        }

        .toggle-options {
            display: flex;
            gap: 15px;
        }

        .toggle-option {
            flex: 1;
            position: relative;
        }

        .toggle-option input[type="radio"] {
            position: absolute;
            opacity: 0;
            width: 0;
            height: 0;
        }

        .toggle-option label {
            display: block;
            padding: 12px 20px;
            background: white;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 600;
            margin-bottom: 0;
        }

        .toggle-option input[type="radio"]:checked + label {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-color: #667eea;
        }

        .toggle-option label:hover {
            border-color: #667eea;
        }

        .employee-fields {
            display: none;
        }

        .employee-fields.active {
            display: block;
        }

        .divider {
            text-align: center;
            margin: 20px 0;
            position: relative;
        }

        .divider::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 1px;
            background: #e0e0e0;
        }

        .divider span {
            background: rgba(255, 255, 255, 0.95);
            padding: 0 15px;
            color: #999;
            font-size: 14px;
            position: relative;
            z-index: 1;
        }

        @media (max-width: 600px) {
            .register-container {
                padding: 30px 25px;
            }

            .register-header h1 {
                font-size: 26px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="register-header">
            <h1>Đăng Ký Tài Khoản</h1>
            <p>Tạo tài khoản mới để bắt đầu mua sắm</p>
        </div>

        <form action="register" method="post">
            <!-- Role Toggle -->
            <div class="role-toggle">
                <label>Loại tài khoản *</label>
                <div class="toggle-options">
                    <div class="toggle-option">
                        <input type="radio" id="roleCustomer" name="role" value="Customer" checked onchange="toggleEmployeeFields()">
                        <label for="roleCustomer">👤 Khách Hàng</label>
                    </div>
                    <div class="toggle-option">
                        <input type="radio" id="roleEmployee" name="role" value="Employee" onchange="toggleEmployeeFields()">
                        <label for="roleEmployee">👨‍💼 Nhân Viên</label>
                    </div>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="username">Tên đăng nhập *</label>
                    <input type="text" id="username" name="username" placeholder="Nhập tên đăng nhập" required autofocus>
                </div>

                <div class="form-group">
                    <label for="password">Mật khẩu *</label>
                    <input type="password" id="password" name="password" placeholder="Nhập mật khẩu" required>
                </div>
            </div>

            <div class="form-group">
                <label for="name">Họ và tên *</label>
                <input type="text" id="name" name="name" placeholder="Nhập họ và tên đầy đủ" required>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="dob">Ngày sinh *</label>
                    <input type="date" id="dob" name="dob" required>
                </div>

                <div class="form-group">
                    <label for="phone">Số điện thoại *</label>
                    <input type="tel" id="phone" name="phone" placeholder="Nhập số điện thoại" required>
                </div>
            </div>

            <!-- Customer Fields -->
            <div id="customerFields">
                <div class="form-row">
                    <div class="form-group">
                        <label for="gender">Giới tính *</label>
                        <select id="gender" name="gender">
                            <option value="">-- Chọn giới tính --</option>
                            <option value="Male">Nam</option>
                            <option value="Female">Nữ</option>
                            <option value="Other">Khác</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="address">Địa chỉ *</label>
                        <input type="text" id="address" name="address" placeholder="Nhập địa chỉ">
                    </div>
                </div>
            </div>

            <!-- Employee Fields -->
            <div id="employeeFields" class="employee-fields">
                <div class="form-row">
                    <div class="form-group">
                        <label for="employeeType">Loại nhân viên *</label>
                        <select id="employeeType" name="employeeType">
                            <option value="">-- Chọn loại --</option>
                            <option value="ManagementStaff">Quản lý</option>
                            <option value="WarehouseStaff">Nhân viên kho</option>
                            <option value="Seller">Nhân viên bán hàng</option>
                            <option value="DeliveryStaff">Nhân viên giao hàng</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="salary">Lương *</label>
                        <input type="number" id="salary" name="salary" placeholder="Nhập mức lương" min="0">
                    </div>
                </div>
            </div>

            <button type="submit" class="btn-primary">Đăng Ký</button>
        </form>

        <script>
            function toggleEmployeeFields() {
                const roleEmployee = document.getElementById('roleEmployee').checked;
                const employeeFields = document.getElementById('employeeFields');
                const customerFields = document.getElementById('customerFields');

                if (roleEmployee) {
                    employeeFields.classList.add('active');
                    customerFields.style.display = 'none';
                    // Set employee fields as required
                    document.getElementById('employeeType').required = true;
                    document.getElementById('salary').required = true;
                    // Remove customer fields required
                    document.getElementById('gender').required = false;
                    document.getElementById('address').required = false;
                } else {
                    employeeFields.classList.remove('active');
                    customerFields.style.display = 'block';
                    // Set customer fields as required
                    document.getElementById('gender').required = true;
                    document.getElementById('address').required = true;
                    // Remove employee fields required
                    document.getElementById('employeeType').required = false;
                    document.getElementById('salary').required = false;
                }
            }

            // Initialize on page load
            toggleEmployeeFields();
        </script>

        <div class="divider">
            <span>Đã có tài khoản?</span>
        </div>

        <form action="login" method="get">
            <button type="submit" class="btn-secondary">Đăng Nhập</button>
        </form>
    </div>
</body>
</html>
