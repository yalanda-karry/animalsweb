<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f8f9fa;
            padding: 20px 0;
        }

        .login-container {
            display: flex;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            width: 800px;
            max-width: 90%;
            overflow: hidden;
        }

        .login-form {
            padding: 3rem 2rem;
            flex: 1;
        }

        .login-image {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f0f5ff;
        }

        .login-image img {
            max-width: 80%;
            max-height: 80%;
            object-fit: contain;
        }
        @media (max-width: 768px) {
            .login-container {
                flex-direction: column;
            }

            .login-image {
                padding: 2rem;
                min-height: 200px;
            }

            .login-image img {
                max-height: 150px;
            }
        }

        .login-title {
            color: #0066FF;
            margin-bottom: 2rem;
            text-align: center;
        }

        .form-label {
            color: #333;
            font-weight: 500;
        }

        .btn-primary {
            background-color: #0066FF;
            border-color: #0066FF;
            width: 100%;
            margin-top: 1.5rem;
            padding: 0.5rem 0;
            font-weight: 500;
        }

        .btn-primary:hover {
            background-color: #0056d2;
        }

        .register-link {
            color: #0066FF;
            text-align: center;
            margin-top: 1.5rem;
        }

        .error-message {
            color: #dc3545;
            text-align: center;
            margin-top: 1rem;
            padding: 0.5rem;
            border-radius: 5px;
            background-color: #ffebee;
        }
    </style>
</head>
<body>
<div class="login-container">
    <div class="login-form">
        <h2 class="login-title">用户登录</h2>
        <form method="post" action="${pageContext.request.contextPath}/login" class="row g-3" name="loginForm" onSubmit="return checkLogin()">
            <div class="col-12">
                <label for="username" class="form-label">用户名</label>
                <input type="text" class="form-control" id="username" name="username" required
                       placeholder="请输入用户名">
            </div>
            <div class="col-12">
                <label for="password" class="form-label">密码</label>
                <input type="password" class="form-control" id="password" name="password" required
                       placeholder="请输入密码">
            </div>
            <div class="col-12">
                <button type="submit" class="btn btn-primary">登录</button>
            </div>
        </form>
        <div class="register-link">
            尚未注册？ <a href="${pageContext.request.contextPath}/common/addlogin.jsp" style="text-decoration: none; font-weight: 500;">立即注册</a>
        </div>
        <c:if test="${!empty param.error && param.error=='yes'}">
            <div class="error-message">
                用户名或密码不正确！请重新输入
            </div>
        </c:if>
    </div>
    <div class="login-image">
        <img src="${pageContext.request.contextPath}/p/login.png" alt="登录相关图片">
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function checkLogin() {
        const username = document.getElementById('username').value.trim();
        const password = document.getElementById('password').value.trim();

        if (username === '') {
            alert('用户名不能为空！');
            document.getElementById('username').focus();
            return false;
        } else if (password === '') {
            alert('密码不能为空！');
            document.getElementById('password').focus();
            return false;
        }
        return true;
    }
</script>
</body>
</html>