<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #f8f9fa url("/photo/login.png") no-repeat center/cover;
        }

        .register-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            max-width: 600px;
            width: 100%;
            padding: 3rem 2rem;
        }

        .page-title {
            color: #0066FF;
            text-align: center;
            margin-bottom: 2.5rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            color: #333;
            font-weight: 500;
        }

        .form-control {
            border-color: #e0e0e0;
            box-shadow: none;
        }

        .form-control:focus {
            border-color: #0066FF;
            box-shadow: 0 0 0 0.2rem rgba(0, 102, 255, 0.2);
        }

        .btn-primary {
            background: #0066FF;
            border: none;
            width: 100%;
            padding: 0.8rem;
            font-weight: 500;
            transition: background 0.3s;
        }

        .btn-primary:hover {
            background: #0052cc;
        }

        .error-box {
            color: #dc3545;
            margin-top: 1.5rem;
            padding: 0.8rem;
            border-radius: 5px;
            border: 1px solid #ffe6e6;
        }

        .success-box {
            color: #28a745;
            margin-top: 1.5rem;
            padding: 0.8rem;
            border-radius: 5px;
            border: 1px solid #e6ffe6;
        }

        .login-link {
            text-align: center;
            margin-top: 2rem;
            color: #6c757d;
        }

        .login-link a {
            color: #0066FF;
            text-decoration: none;
            font-weight: 500;
        }
    </style>
</head>
<body>
<div class="register-container">
    <h2 class="page-title">用户注册</h2>
    <form name="registerForm" action="${pageContext.request.contextPath}/register" method="post" onsubmit="return checkRegister()" class="row g-3">
        <div class="col-12 form-group">
            <label for="username" class="form-label">用户名</label>
            <input type="text" class="form-control" id="username" name="username"
                   placeholder="请输入6-20位用户名" required
                   minlength="6" maxlength="20">
        </div>
        <div class="col-12 form-group">
            <label for="password" class="form-label">密码</label>
            <input type="password" class="form-control" id="password" name="password"
                   placeholder="请输入6-16位密码" required
                   minlength="6" maxlength="16">
        </div>
        <div class="col-12 form-group">
            <label for="confirmPassword" class="form-label">确认密码</label>
            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword"
                   placeholder="请再次输入密码" required>
        </div>
        <div class="col-12">
            <button type="submit" class="btn btn-primary">立即注册</button>
            <button type="reset" class="btn btn-secondary ms-2" style="background: #f8f9fa; border-color: #ddd;">重置</button>
        </div>
    </form>
    <c:if test="${!empty param.error}">
        <div class="error-box">
            <c:choose>
                <c:when test="${param.error == 'param'}">请填写完整的注册信息</c:when>
                <c:when test="${param.error == 'exists'}">用户名已存在，请选择其他用户名</c:when>
                <c:when test="${param.error == 'fail'}">注册失败，请稍后重试</c:when>
            </c:choose>
        </div>
    </c:if>
    <c:if test="${!empty param.msg && param.msg == 'success'}">
        <div class="success-box">
            注册成功！请<a href="${pageContext.request.contextPath}/common/login.jsp" class="text-primary">点击登录</a>
        </div>
    </c:if>
    <div class="login-link">
        已有账号？ <a href="${pageContext.request.contextPath}/common/login.jsp">立即登录</a>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function checkRegister() {
        const username = document.getElementById('username').value.trim();
        const password = document.getElementById('password').value.trim();
        const confirmPassword = document.getElementById('confirmPassword').value.trim();

        if (username === '') {
            alert('用户名不能为空');
            return false;
        }

        if (password === '') {
            alert('密码不能为空');
            return false;
        }

        if (password.length < 6) {
            alert('密码长度不能少于6位');
            return false;
        }

        if (password !== confirmPassword) {
            alert('两次输入的密码不一致');
            return false;
        }

        if (username.length < 6 || username.length > 20) {
            alert('用户名需6-20位字符');
            return false;
        }

        return true;
    }
</script>
</body>
</html>