<%--
  Created by IntelliJ IDEA.
  User: 罗臻
  Date: 2026/1/6
  Time: 下午10:27
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>私人健康诊所CRM系统 - 医生登录</title>
    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "微软雅黑", Arial, sans-serif;
        }
        body {
            background: linear-gradient(to right, #e8f4f8, #f0f8fb);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        /* 登录框样式 */
        .login-box {
            width: 420px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 123, 255, 0.1);
            padding: 40px 30px;
            border-top: 5px solid #007bff;
        }
        /* 诊所logo/标题 */
        .login-title {
            text-align: center;
            margin-bottom: 30px;
        }
        .login-title h2 {
            color: #007bff;
            font-size: 26px;
            margin-bottom: 5px;
        }
        .login-title p {
            color: #6c757d;
            font-size: 14px;
        }
        /* 表单样式 */
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #343a40;
            font-weight: 500;
            font-size: 14px;
        }
        .form-control {
            width: 100%;
            height: 45px;
            padding: 0 15px;
            border: 1px solid #ced4da;
            border-radius: 5px;
            font-size: 15px;
            transition: border-color 0.3s;
        }
        .form-control:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.1);
        }
        /* 按钮样式 */
        .btn {
            width: 100%;
            height: 45px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .btn-login {
            background-color: #007bff;
            color: white;
            margin-bottom: 10px;
        }
        .btn-login:hover {
            background-color: #0069d9;
        }
        .btn-reset {
            background-color: #6c757d;
            color: white;
        }
        .btn-reset:hover {
            background-color: #5a6268;
        }
        /* 错误提示 */
        .error-msg {
            text-align: center;
            color: #dc3545;
            font-size: 14px;
            margin-bottom: 15px;
            min-height: 20px;
        }
        /* 底部版权 */
        .copyright {
            text-align: center;
            margin-top: 20px;
            color: #6c757d;
            font-size: 12px;
        }
    </style>
</head>
<body>
<div class="login-box">
    <!-- 诊所标题 -->
    <div class="login-title">
        <h2>私人健康诊所CRM系统</h2>
        <p>医生专用登录入口</p>
    </div>

    <!-- 错误提示 -->
    <div class="error-msg">${errorMsg}</div>

    <!-- 登录表单 -->
    <form action="${pageContext.request.contextPath}/login" method="post">
        <!-- 登录名 -->
        <div class="form-group">
            <label for="loginName">登录账号</label>
            <input type="text" id="loginName" name="loginName" class="form-control"
                   placeholder="请输入您的登录账号" required>
        </div>
        <!-- 密码 -->
        <div class="form-group">
            <label for="password">登录密码</label>
            <input type="password" id="password" name="password" class="form-control"
                   placeholder="请输入您的登录密码（不少于6位）" required>
        </div>

        <!-- 角色选择 -->
        <div class="form-group">
            <label for="role">用户角色</label>
            <select id="role" name="role" class="form-control" required>
                <option value="">请选择您的角色</option>
                <option value="1">主任医师</option>
                <option value="2">主治医生</option>
                <option value="3">超级管理员</option>
            </select>
        </div>
        <!-- 按钮 -->
        <button type="submit" class="btn btn-login">登录系统</button>
        <button type="reset" class="btn btn-reset">清空信息</button>
    </form>

    <!-- 底部版权 -->
    <div class="copyright">
        © 2026 私人健康诊所 版权所有
    </div>
</div>
</body>
</html>
