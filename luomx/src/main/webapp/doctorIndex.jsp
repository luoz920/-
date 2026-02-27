<%--
  Created by IntelliJ IDEA.
  User: 罗臻
  Date: 2026/1/6
  Time: 下午10:33
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.luomx.obj.SysUser" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<html>
<head>
    <title>主治医生工作台 - 私人健康诊所CRM</title>
    <style>
        /* 全局样式重置+基础配置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
        }
        body {
            background-color: #f8f9fa;
            color: #333;
            line-height: 1.6;
            height: 100vh;
            overflow: hidden;
            /* 消除body默认边距 */
            margin: 0;
            padding: 0;
        }

        /* 整体布局重构：顶部通栏 + 下方左右布局 */
        .global-container {
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        /* ========== 核心修复：顶部通栏绿色标题栏（消除所有空白） ========== */
        .top-header {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            width: 100%;
            position: sticky;
            top: 0;
            z-index: 100;
        }
        /* 左侧标题区：包含菜单名称 + 页面名称 */
        .top-header-left {
            display: flex;
            align-items: center;
            gap: 2rem;
        }
        .menu-main-title {
            font-size: 1.2rem;
            font-weight: 600;
        }
        /* 页面名称（填充原空白核心） */
        .page-title {
            font-size: 1.6rem;
            font-weight: 700;
            transition: font-size 0.2s ease;
        }
        .page-title.len-4 {
            font-size: 1.3rem;
        }
        .page-title.len-6 {
            font-size: 1.1rem;
        }
        /* 欢迎信息区 */
        .welcome {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .welcome-icon {
            font-size: 1.5rem;
        }
        .welcome-text {
            font-size: 1.2rem;
            font-weight: 500;
        }
        .welcome-subtext {
            font-size: 0.9rem;
            opacity: 0.9;
            margin-top: 5px;
        }
        /* 右侧用户操作区 */
        .user-actions {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .user-info {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: white;
            color: #28a745;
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

        /* 下方主体布局：左侧菜单 + 右侧内容 */
        .main-layout {
            display: flex;
            flex: 1;
            height: calc(100% - 70px); /* 减去顶部通栏高度 */
        }

        /* 左侧菜单样式（重构：去掉顶部标题，融入通栏） */
        .menu-sidebar {
            width: 220px;
            background-color: #28a745;
            color: white;
            height: 100%;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            padding-top: 1rem;
            position: relative; /* 取消fixed，避免层级问题 */
        }
        .menu-item {
            padding: 12px 20px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 0.95rem;
            border-left: 3px solid transparent;
        }
        .menu-item:hover {
            background-color: #20c997;
        }
        .menu-item.active {
            background-color: #20c997;
            border-left-color: white;
        }
        .menu-item i {
            font-size: 1rem;
            width: 20px;
            text-align: center;
        }

        /* 右侧内容容器 */
        .content-wrapper {
            flex: 1;
            height: 100%;
            display: flex;
            flex-direction: column;
            overflow: hidden;
            margin-left: 0; /* 取消原margin，消除空白 */
        }

        /* iframe容器 */
        .content-iframe {
            flex: 1;
            width: 100%;
            border: none;
            overflow: auto;
        }

        /* 欢迎页样式（保留） */
        .welcome-page {
            width: 100%;
            height: 100%;
            padding: 2rem;
            background-color: #f8f9fa;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .welcome-main-title {
            font-size: 2rem;
            color: #28a745;
            text-align: center;
            margin-bottom: 1rem;
            font-weight: 600;
        }
        .nurse-bubble-container {
            display: flex;
            align-items: center;
            gap: 2rem;
            margin: 2rem 0;
            position: relative;
        }
        .nurse-svg {
            width: 200px;
            height: 200px;
            animation: float 3s ease-in-out infinite;
        }
        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-15px); }
            100% { transform: translateY(0px); }
        }
        .chat-bubble {
            background-color: white;
            padding: 1.5rem 2rem;
            border-radius: 20px;
            border-top-left-radius: 0;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            font-size: 1.1rem;
            color: #333;
            position: relative;
            max-width: 400px;
        }
        .chat-bubble::before {
            content: '';
            position: absolute;
            left: -15px;
            top: 20px;
            width: 0;
            height: 0;
            border-top: 15px solid transparent;
            border-right: 15px solid white;
            border-bottom: 15px solid transparent;
        }
        .chat-bubble span {
            color: #28a745;
            font-weight: 600;
        }

        /* 待办提醒模块（保留） */
        .todo-reminder {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            margin-bottom: 2rem;
            border-left: 4px solid #28a745;
            max-width: 1200px;
            width: 100%;
        }
        .todo-reminder h3 {
            color: #28a745;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .todo-list {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }
        .todo-item {
            background-color: #f1f8f3;
            padding: 10px 15px;
            border-radius: 6px;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .todo-item .count {
            background-color: #28a745;
            color: white;
            width: 24px;
            height: 24px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.8rem;
        }

        /* 其他样式（保留） */
        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }
        .function-card {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            border-top: 4px solid #28a745;
            cursor: pointer;
        }
        .function-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }
        .card-icon {
            width: 60px;
            height: 60px;
            border-radius: 10px;
            background-color: #e6f7ef;
            color: #28a745;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            margin-bottom: 16px;
        }
        .card-title {
            font-size: 1.1rem;
            font-weight: 600;
            color: #222;
            margin-bottom: 8px;
        }
        .card-desc {
            color: #666;
            font-size: 0.9rem;
            line-height: 1.5;
        }
    </style>
    <!-- 引入图标库 -->
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<%
    // 安全验证（保留）
    SysUser loginUser = (SysUser) session.getAttribute("loginUser");
    if (loginUser == null || loginUser.getRole() != 2) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    // 动态问候语（保留）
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
    // 用户名（保留）
    String userName = loginUser.getName();
    String avatarText = userName.substring(0, 1);

    // 聊天气泡的动态文案（保留）
    String bubbleText = greetings + "，<span>" + userName + "医生</span>！今天需要我帮忙吗？";
    if (hour >= 22 || hour < 6) {
        bubbleText = "夜深了，<span>" + userName + "医生</span>！注意休息，别太劳累哦～";
    }

    // 默认页面名称（首页）
    String defaultPageName = "首页";
%>

<!-- 全局容器：顶部通栏 + 下方主体 -->
<div class="global-container">
    <!-- 顶部通栏绿色标题栏（消除所有空白核心） -->
    <div class="top-header">
        <!-- 左侧：主治医生菜单名称 + 页面名称 -->
        <div class="top-header-left">
            <div class="menu-main-title">主治医生菜单</div>
            <div id="pageTitle" class="page-title"><%= defaultPageName %></div>
            <div class="welcome">
                <div class="welcome-icon">
                    <i class="fas fa-stethoscope"></i>
                </div>
                <div>
                    <div class="welcome-text"><%= greetings %>，<%= userName %>医生！</div>
                    <div class="welcome-subtext">私人健康诊所CRM管理系统 - 您的专属工作台</div>
                </div>
            </div>
        </div>
        <!-- 右侧：用户信息 + 退出登录 -->
        <div class="user-actions">
            <div class="user-info">
                <div class="user-avatar"><%= avatarText %></div>
                <span><%= userName %>（主治医生）</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> 退出登录
            </a>
        </div>
    </div>

    <!-- 下方主体布局 -->
    <div class="main-layout">
        <!-- 左侧菜单（去掉顶部标题，融入通栏） -->
        <div class="menu-sidebar">
            <div class="menu-item active" onclick="switchContent('welcome')">
                <i class="fas fa-home"></i>
                <span>首页</span>
            </div>
            <div class="menu-item" onclick="switchContent('customerArchive')">
                <i class="fas fa-id-card-alt"></i>
                <span>我的客户档案</span>
            </div>
            <div class="menu-item" onclick="switchContent('customerReserve')">
                <i class="fas fa-calendar-check"></i>
                <span>客户预约安排</span>
            </div>
            <div class="menu-item" onclick="switchContent('physicalExam')">
                <i class="fas fa-notes-medical"></i>
                <span>体检信息录入</span>
            </div>
            <div class="menu-item" onclick="switchContent('consultRecord')">
                <i class="fas fa-comments-medical"></i>
                <span>咨询/回访记录</span>
            </div>
            <div class="menu-item" onclick="switchContent('customerCare')">
                <i class="fas fa-heart"></i>
                <span>客户关怀管理</span>
            </div>
            <div class="menu-item" onclick="switchContent('medicalKnowledge')">
                <i class="fas fa-book-open-medical"></i>
                <span>医疗知识库</span>
            </div>
        </div>

        <!-- 右侧内容容器 -->
        <div class="content-wrapper">
            <!-- iframe核心内容区 -->
            <iframe id="mainContent" class="content-iframe" srcdoc="
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset='UTF-8'>
                    <style>
                        * {margin:0;padding:0;box-sizing:border-box;font-family:'Microsoft YaHei','PingFang SC',sans-serif;}
                        body {background-color: #f8f9fa;}
                        .welcome-page {width: 100%;height: 100%;padding: 2rem;display: flex;flex-direction: column;align-items: center;}
                        .welcome-main-title {font-size: 2rem;color: #28a745;text-align: center;margin-bottom: 1rem;font-weight: 600;}
                        .nurse-bubble-container {display: flex;align-items: center;gap: 2rem;margin: 2rem 0;position: relative;}
                        .nurse-svg {width: 200px;height: 200px;animation: float 3s ease-in-out infinite;}
                        @keyframes float {
                            0% { transform: translateY(0px); }
                            50% { transform: translateY(-15px); }
                            100% { transform: translateY(0px); }
                        }
                        .chat-bubble {
                            background-color: white;
                            padding: 1.5rem 2rem;
                            border-radius: 20px;
                            border-top-left-radius: 0;
                            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
                            font-size: 1.1rem;
                            color: #333;
                            position: relative;
                            max-width: 400px;
                        }
                        .chat-bubble::before {
                            content: '';
                            position: absolute;
                            left: -15px;
                            top: 20px;
                            width: 0;
                            height: 0;
                            border-top: 15px solid transparent;
                            border-right: 15px solid white;
                            border-bottom: 15px solid transparent;
                        }
                        .chat-bubble span {color: #28a745;font-weight: 600;}
                        .todo-reminder {
                            background: white;
                            border-radius: 12px;
                            padding: 20px;
                            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
                            margin-bottom: 2rem;
                            border-left: 4px solid #28a745;
                            max-width: 1200px;
                            width: 100%;
                        }
                        .todo-reminder h3 {
                            color: #28a745;
                            margin-bottom: 12px;
                            display: flex;
                            align-items: center;
                            gap: 8px;
                        }
                        .todo-list {display: flex;gap: 20px;flex-wrap: wrap;}
                        .todo-item {
                            background-color: #f1f8f3;
                            padding: 10px 15px;
                            border-radius: 6px;
                            font-size: 0.9rem;
                            display: flex;
                            align-items: center;
                            gap: 6px;
                        }
                        .todo-item .count {
                            background-color: #28a745;
                            color: white;
                            width: 24px;
                            height: 24px;
                            border-radius: 50%;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            font-size: 0.8rem;
                        }
                    </style>
                    <link rel='stylesheet' href='https://cdn.bootcdn.net/ajax/libs/font-awesome/6.4.0/css/all.min.css'>
                </head>
                <body>
                    <div class='welcome-page'>
                        <h1 class='welcome-main-title'>私人健康诊所CRM管理系统</h1>
                        <!-- 护士SVG + 聊天气泡 -->
                        <div class='nurse-bubble-container'>
                            <svg class='nurse-svg' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'>
                                <circle cx='50' cy='30' r='15' fill='#FFDFC4'/>
                                <path d='M30 20 L70 20 L65 10 L35 10 Z' fill='#28a745'/>
                                <rect x='45' y='10' width='10' height='5' fill='white'/>
                                <circle cx='45' cy='28' r='2' fill='#333'/>
                                <circle cx='55' cy='28' r='2' fill='#333'/>
                                <path d='M45 35 Q50 38 55 35' stroke='#333' stroke-width='1' fill='none'/>
                                <rect x='35' y='45' width='30' height='40' fill='#28a745' rx='5'/>
                                <path d='M40 45 L50 50 L60 45' fill='white'/>
                                <rect x='25' y='45' width='10' height='25' fill='#FFDFC4' rx='2'/>
                                <rect x='65' y='45' width='10' height='25' fill='#FFDFC4' rx='2'/>
                                <circle cx='25' cy='70' r='4' fill='#333'/>
                                <circle cx='75' cy='70' r='4' fill='#333'/>
                                <path d='M25 70 Q50 80 75 70' stroke='#333' stroke-width='2' fill='none'/>
                                <path d='M50 50 Q50 60 50 70' stroke='#333' stroke-width='2' fill='none'/>
                            </svg>
                            <div class='chat-bubble'><%= bubbleText %></div>
                        </div>
                        <!-- 待办提醒 -->
                        <div class='todo-reminder'>
                            <h3><i class='fas fa-bell'></i> 今日待办提醒</h3>
                            <div class='todo-list'>
                                <div class='todo-item'><div class='count'>5</div><span>待回访客户</span></div>
                                <div class='todo-item'><div class='count'>3</div><span>待安排体检客户</span></div>
                                <div class='todo-item'><div class='count'>2</div><span>生日关怀客户</span></div>
                                <div class='todo-item'><div class='count'>8</div><span>未完善档案客户</span></div>
                            </div>
                        </div>
                    </div>
                </body>
                </html>
            "></iframe>
        </div>
    </div>
</div>

<!-- 菜单切换JS（保留标题自适应） -->
<script>
    // 页面名称映射表
    function getPageName(pageType) {
        const nameMap = {
            welcome: '首页',
            customerArchive: '我的客户档案',
            customerReserve: '客户预约安排',
            physicalExam: '体检信息录入',
            consultRecord: '咨询/回访记录',
            customerCare: '客户关怀管理',
            medicalKnowledge: '医疗知识库'
        };
        return nameMap[pageType] || '功能页面';
    }

    // 切换页面+更新标题
    function switchContent(pageType) {
        // 1. 菜单高亮
        document.querySelectorAll('.menu-item').forEach(item => {
            item.classList.remove('active');
        });
        event.target.classList.add('active');

        // 2. 更新顶部页面标题
        const pageName = getPageName(pageType);
        const titleElement = document.getElementById('pageTitle');
        titleElement.textContent = pageName;

        // 3. 字体自适应
        titleElement.className = 'page-title';
        if (pageName.length >= 4) {
            titleElement.classList.add('len-4');
        }
        if (pageName.length >= 6) {
            titleElement.classList.add('len-6');
        }

        // 4. 切换iframe内容
        const iframe = document.getElementById('mainContent');
        if (pageType === 'welcome') {
            iframe.srcdoc = `
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset='UTF-8'>
                    <style>
                        * {margin:0;padding:0;box-sizing:border-box;font-family:'Microsoft YaHei','PingFang SC',sans-serif;}
                        body {background-color: #f8f9fa;}
                        .welcome-page {width: 100%;height: 100%;padding: 2rem;display: flex;flex-direction: column;align-items: center;}
                        .welcome-main-title {font-size: 2rem;color: #28a745;text-align: center;margin-bottom: 1rem;font-weight: 600;}
                        .nurse-bubble-container {display: flex;align-items: center;gap: 2rem;margin: 2rem 0;position: relative;}
                        .nurse-svg {width: 200px;height: 200px;animation: float 3s ease-in-out infinite;}
                        @keyframes float {
                            0% { transform: translateY(0px); }
                            50% { transform: translateY(-15px); }
                            100% { transform: translateY(0px); }
                        }
                        .chat-bubble {
                            background-color: white;
                            padding: 1.5rem 2rem;
                            border-radius: 20px;
                            border-top-left-radius: 0;
                            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
                            font-size: 1.1rem;
                            color: #333;
                            position: relative;
                            max-width: 400px;
                        }
                        .chat-bubble::before {
                            content: '';
                            position: absolute;
                            left: -15px;
                            top: 20px;
                            width: 0;
                            height: 0;
                            border-top: 15px solid transparent;
                            border-right: 15px solid white;
                            border-bottom: 15px solid transparent;
                        }
                        .chat-bubble span {color: #28a745;font-weight: 600;}
                        .todo-reminder {
                            background: white;
                            border-radius: 12px;
                            padding: 20px;
                            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
                            margin-bottom: 2rem;
                            border-left: 4px solid #28a745;
                            max-width: 1200px;
                            width: 100%;
                        }
                        .todo-reminder h3 {
                            color: #28a745;
                            margin-bottom: 12px;
                            display: flex;
                            align-items: center;
                            gap: 8px;
                        }
                        .todo-list {display: flex;gap: 20px;flex-wrap: wrap;}
                        .todo-item {
                            background-color: #f1f8f3;
                            padding: 10px 15px;
                            border-radius: 6px;
                            font-size: 0.9rem;
                            display: flex;
                            align-items: center;
                            gap: 6px;
                        }
                        .todo-item .count {
                            background-color: #28a745;
                            color: white;
                            width: 24px;
                            height: 24px;
                            border-radius: 50%;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            font-size: 0.8rem;
                        }
                    </style>
                    <link rel='stylesheet' href='https://cdn.bootcdn.net/ajax/libs/font-awesome/6.4.0/css/all.min.css'>
                </head>
                <body>
                    <div class='welcome-page'>
                        <h1 class='welcome-main-title'>私人健康诊所CRM管理系统</h1>
                        <div class='nurse-bubble-container'>
                            <svg class='nurse-svg' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'>
                                <circle cx='50' cy='30' r='15' fill='#FFDFC4'/>
                                <path d='M30 20 L70 20 L65 10 L35 10 Z' fill='#28a745'/>
                                <rect x='45' y='10' width='10' height='5' fill='white'/>
                                <circle cx='45' cy='28' r='2' fill='#333'/>
                                <circle cx='55' cy='28' r='2' fill='#333'/>
                                <path d='M45 35 Q50 38 55 35' stroke='#333' stroke-width='1' fill='none'/>
                                <rect x='35' y='45' width='30' height='40' fill='#28a745' rx='5'/>
                                <path d='M40 45 L50 50 L60 45' fill='white'/>
                                <rect x='25' y='45' width='10' height='25' fill='#FFDFC4' rx='2'/>
                                <rect x='65' y='45' width='10' height='25' fill='#FFDFC4' rx='2'/>
                                <circle cx='25' cy='70' r='4' fill='#333'/>
                                <circle cx='75' cy='70' r='4' fill='#333'/>
                                <path d='M25 70 Q50 80 75 70' stroke='#333' stroke-width='2' fill='none'/>
                                <path d='M50 50 Q50 60 50 70' stroke='#333' stroke-width='2' fill='none'/>
                            </svg>
                            <div class='chat-bubble'><%= bubbleText %></div>
                        </div>
                        <div class='todo-reminder'>
                            <h3><i class='fas fa-bell'></i> 今日待办提醒</h3>
                            <div class='todo-list'>
                                <div class='todo-item'><div class='count'>5</div><span>待回访客户</span></div>
                                <div class='todo-item'><div class='count'>3</div><span>待安排体检客户</span></div>
                                <div class='todo-item'><div class='count'>2</div><span>生日关怀客户</span></div>
                                <div class='todo-item'><div class='count'>8</div><span>未完善档案客户</span></div>
                            </div>
                        </div>
                    </div>
                </body>
                </html>
            `;
        } else {
            iframe.src = `${pageType}.jsp`;
        }
    }
</script>
</body>
</html>