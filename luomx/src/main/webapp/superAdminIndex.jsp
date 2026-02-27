<%--
  Created by IntelliJ IDEA.
  User: lenovo
  Date: 2026/1/9
  Time: 上午10:14
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.luomx.obj.SysUser" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<html>
<head>
    <title>超级管理员后台 - 私人健康诊所CRM</title>
    <style>
        /* 全局样式重置+基础配置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
        }
        body {
            background-color: #f5f8fa;
            color: #333;
            line-height: 1.6;
        }
        /* 顶部导航栏 */
        .header {
            background: linear-gradient(135deg, #6f42c1, #8e44ad);
            color: white;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        .header .welcome {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .header .welcome-icon {
            font-size: 1.5rem;
        }
        .header .welcome-text {
            font-size: 1.2rem;
            font-weight: 500;
        }
        .header .welcome-subtext {
            font-size: 0.9rem;
            opacity: 0.9;
            margin-top: 5px;
        }
        .header .user-actions {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .header .user-info {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .header .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: white;
            color: #6f42c1;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 1rem;
        }
        .logout-btn {
            background-color: rgba(255,255,255,0.2);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            font-size: 0.9rem;
        }
        .logout-btn:hover {
            background-color: rgba(255,255,255,0.3);
            transform: translateY(-1px);
        }
        /* 主体内容区 */
        .container {
            max-width: 1000px;
            margin: 2rem auto;
            padding: 0 2rem;
        }
        /* 功能卡片容器 */
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-top: 2rem;
        }
        /* 功能卡片样式 */
        .function-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            border-top: 4px solid #6f42c1;
            cursor: pointer;
            text-align: center;
        }
        .function-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        .card-icon {
            width: 70px;
            height: 70px;
            border-radius: 10px;
            background-color: #f3e5f5;
            color: #6f42c1;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin: 0 auto 20px;
        }
        .card-title {
            font-size: 1.2rem;
            font-weight: 600;
            color: #222;
            margin-bottom: 10px;
        }
        .card-desc {
            color: #666;
            font-size: 0.95rem;
            line-height: 1.5;
        }
        /* 系统提示模块 */
        .sys-tip {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            margin-bottom: 2rem;
            text-align: center;
        }
        .sys-tip h3 {
            color: #6f42c1;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .sys-tip p {
            color: #555;
            font-size: 0.95rem;
        }
    </style>
    <!-- 引入图标库 -->
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<%
    // 安全验证 跳登录页
    SysUser loginUser = (SysUser) session.getAttribute("loginUser");
    if (loginUser == null || loginUser.getRole() != 3) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    // 获取当前时间，做人性化欢迎
    SimpleDateFormat sdf = new SimpleDateFormat("HH");
    int hour = Integer.parseInt(sdf.format(new Date()));
    String greetings = "";
    if (hour >= 6 && hour < 12) {
        greetings = "上午好";
    } else if (hour >= 12 && hour < 18) {
        greetings = "下午好";
    } else if (hour >= 18 && hour < 22) {
        greetings = "晚上好";
    } else {
        greetings = "夜深了，注意休息";
    }
    // 获取用户姓氏（用于头像）
    String userName = loginUser.getName();
    String avatarText = userName.substring(0, 1);
%>

<!-- 顶部导航栏 -->
<div class="header">
    <div class="welcome">
        <div class="welcome-icon">
            <i class="fas fa-shield-halved"></i>
        </div>
        <div>
            <div class="welcome-text"><%= greetings %>，<%= userName %>！</div>
            <div class="welcome-subtext">私人健康诊所CRM系统 - 超级管理员专属后台</div>
        </div>
    </div>
    <div class="user-actions">
        <div class="user-info">
            <div class="user-avatar"><%= avatarText %></div>
            <span><%= userName %>（超级管理员）</span>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i> 退出登录
        </a>
    </div>
</div>

<!-- 主体内容 -->
<div class="container">
    <!-- 系统提示 -->
    <div class="sys-tip">
        <h3><i class="fas fa-info-circle"></i> 超级管理员权限说明</h3>
        <p>您拥有系统最高权限，可对主任医师、主治医生账号进行全量管理操作</p>
    </div>

    <!-- 核心功能卡片 -->
    <div class="card-grid">
        <!-- 添加医生（主任/主治） -->
        <div class="function-card">
            <div class="card-icon">
                <i class="fas fa-user-plus"></i>
            </div>
            <div class="card-title"><a href="right.jsp">添加医生账号</a></div>
            <div class="card-desc" >新增主任医师/主治医生账号，配置账号基本信息、角色权限和执业范围</div>

        </div>

        <!-- 删除/修改医生 -->
        <div class="function-card">
            <div class="card-icon">
                <i class="fas fa-user-cog"></i>
            </div>
            <div class="card-title">修改/删除医生账号</div>
            <div class="card-desc">编辑医生账号信息（姓名、执业范围等），或注销无效的医生账号</div>
        </div>
    </div>
</div>
</body>
</html>
