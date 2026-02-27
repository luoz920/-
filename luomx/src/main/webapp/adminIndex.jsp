<%--
  Created by IntelliJ IDEA.
  User: 罗臻
  Date: 2026/1/6
  Time: 下午10:32
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.luomx.obj.SysUser" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<html>
<head>
    <title>主任医师管理后台 - 私人健康诊所CRM</title>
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
            height: 100vh;
            overflow: hidden;
            margin: 0;
            padding: 0;
        }

        /* 全局容器：顶部通栏 + 下方左右布局 */
        .global-container {
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        /* ========== 顶部通栏（蓝色风格） ========== */
        .top-header {
            background: linear-gradient(135deg, #165DFF, #007bff);
            color: white;
            padding: 0.8rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            width: 100%;
            position: sticky;
            top: 0;
            z-index: 100;
        }
        /* 左侧标题区：主任医生菜单 + 页面名称 */
        .top-header-left {
            display: flex;
            align-items: center;
            gap: 1.5rem;
        }
        .menu-main-title {
            font-size: 1.2rem;
            font-weight: 600;
        }
        /* 页面名称（适配不同长度） */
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
            gap: 8px;
            font-size: 1rem;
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
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background-color: white;
            color: #165DFF;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 0.9rem;
        }
        .logout-btn {
            background-color: rgba(255,255,255,0.2);
            color: white;
            border: none;
            padding: 6px 14px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            font-size: 0.9rem;
            border: 1px solid rgba(255,255,255,0.3);
        }
        .logout-btn:hover {
            background-color: rgba(255,255,255,0.3);
            transform: translateY(-1px);
        }

        /* ========== 下方主体布局：左侧菜单 + 右侧内容 ========== */
        .main-layout {
            display: flex;
            flex: 1;
            height: calc(100% - 60px); /* 减去顶部通栏高度 */
        }

        /* 左侧功能菜单（纯蓝色背景，匹配截图样式） */
        .menu-sidebar {
            width: 200px;
            background-color: #0066FF;
            color: white;
            height: 100%;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            padding-top: 1rem;
            position: relative;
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
            background-color: #005CE6;
        }
        .menu-item.active {
            background-color: #005CE6;
            border-left-color: white;
            font-weight: 600;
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
            overflow: auto;
            background-color: #F5F7FA;
            margin-left: 0;
        }

        /* iframe核心内容区 */
        .content-iframe {
            flex: 1;
            width: 100%;
            border: none;
            overflow: auto;
        }

        /* ========== 首页样式（完全匹配截图） ========== */
        .welcome-page {
            width: 100%;
            height: 100%;
            padding: 2rem 4rem;
            background-color: #F5F7FA;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .welcome-main-title {
            font-size: 2rem;
            color: #0066FF;
            text-align: center;
            margin-bottom: 2rem;
            font-weight: 600;
        }
        /* 主任形象SVG + 聊天气泡（匹配截图样式） */
        .director-bubble-container {
            display: flex;
            align-items: center;
            gap: 2rem;
            margin: 1rem 0 2rem 0;
            position: relative;
        }
        .director-svg {
            width: 180px;
            height: 180px;
            animation: float 3s ease-in-out infinite;
        }
        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
        }
        .chat-bubble {
            background-color: white;
            padding: 1rem 1.5rem;
            border-radius: 15px;
            border-top-left-radius: 0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            font-size: 1rem;
            color: #333;
            position: relative;
            max-width: 350px;
            border: 1px solid #E8E8E8;
        }
        .chat-bubble::before {
            content: '';
            position: absolute;
            left: -10px;
            top: 15px;
            width: 0;
            height: 0;
            border-top: 10px solid transparent;
            border-right: 10px solid white;
            border-bottom: 10px solid transparent;
        }
        .chat-bubble span {
            color: #0066FF;
            font-weight: 600;
        }

        /* 今日提示模块（完全匹配截图样式） */
        .today-tip {
            background: white;
            border-radius: 8px;
            padding: 15px 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            margin-bottom: 2rem;
            border-left: 4px solid #0066FF;
            max-width: 1000px;
            width: 100%;
            border: 1px solid #E8E8E8;
        }
        .today-tip h3 {
            color: #333;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 1rem;
            font-weight: 600;
        }
        .today-tip h3 i {
            color: #0066FF;
        }
        .today-tip p {
            color: #666;
            font-size: 0.9rem;
            line-height: 1.5;
        }
        .today-tip p span {
            color: #0066FF;
            font-weight: 600;
        }
    </style>
    <!-- 引入图标库 -->
    <link rel="stylesheet" href="https://cdn.bootcdn.net/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<%
    // 安全验证：未登录直接跳登录页
    SysUser loginUser = (SysUser) session.getAttribute("loginUser");
    if (loginUser == null || loginUser.getRole() != 1) {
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
    // 获取用户信息
    String userName = loginUser.getName();
    String avatarText = userName.substring(0, 1);

    // 聊天气泡动态文案（匹配截图）
    String bubbleText = greetings + "，<span>" + userName + "主任</span>！今天需要我帮忙处理管理事务吗？";
    if (hour >= 22 || hour < 6) {
        bubbleText = "夜深了，<span>" + userName + "主任</span>！注意休息，管理事务明天再处理也可以～";
    }

    // 默认页面名称
    String defaultPageName = "首页";
%>

<!-- 全局容器：顶部通栏 + 下方主体 -->
<div class="global-container">
    <!-- 顶部通栏（匹配截图蓝色风格） -->
    <div class="top-header">
        <!-- 左侧：主任医生菜单 + 页面名称 + 欢迎语 -->
        <div class="top-header-left">
            <div class="menu-main-title">主任医生菜单</div>
            <div id="pageTitle" class="page-title"><%= defaultPageName %></div>
            <div class="welcome">
                <%= greetings %>，<%= userName %>主任！
                <span style="font-size:0.8rem;opacity:0.8;margin-left:8px;">私人健康诊所CRM管理系统 - 主任医师专属后台</span>
            </div>
        </div>
        <!-- 右侧：用户信息 + 退出登录 -->
        <div class="user-actions">
            <div class="user-info">
                <div class="user-avatar"><%= avatarText %></div>
                <span><%= userName %>（主任医师）</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> 退出登录
            </a>
        </div>
    </div>

    <!-- 下方主体布局：左侧菜单 + 右侧内容 -->
    <div class="main-layout">
        <!-- 左侧功能菜单（修改：医生账号管理 → 科室管理） -->
        <div class="menu-sidebar">
            <div class="menu-item active" onclick="switchContent('welcome')">
                <i class="fas fa-home"></i>
                <span>首页</span>
            </div>
            <div class="menu-item" onclick="switchContent('department')">
                <i class="fas fa-building"></i>
                <span>科室管理</span>
            </div>
            <div class="menu-item" onclick="switchContent('customerArchive')">
                <i class="fas fa-folder-medical"></i>
                <span>全诊所客户档案</span>
            </div>
            <div class="menu-item" onclick="switchContent('knowledgeBase')">
                <i class="fas fa-book-medical"></i>
                <span>医疗知识库管理</span>
            </div>
            <div class="menu-item" onclick="switchContent('systemLog')">
                <i class="fas fa-file-alt"></i>
                <span>系统操作日志</span>
            </div>
            <div class="menu-item" onclick="switchContent('dataStat')">
                <i class="fas fa-chart-pie"></i>
                <span>客户数据统计</span>
            </div>
            <div class="menu-item" onclick="switchContent('systemSetting')">
                <i class="fas fa-cog"></i>
                <span>系统基础设置</span>
            </div>
        </div>

        <!-- 右侧内容容器 -->
        <div class="content-wrapper">
            <!-- iframe核心内容区（移除功能方块，仅保留SVG+气泡+提示栏） -->
            <iframe id="mainContent" class="content-iframe" srcdoc="
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset='UTF-8'>
                    <style>
                        * {margin:0;padding:0;box-sizing:border-box;font-family:'Microsoft YaHei','PingFang SC',sans-serif;}
                        body {background-color: #F5F7FA;}
                        .welcome-page {width: 100%;height: 100%;padding: 2rem 4rem;display: flex;flex-direction: column;align-items: center;}
                        .welcome-main-title {font-size: 2rem;color: #0066FF;text-align: center;margin-bottom: 2rem;font-weight: 600;}
                        .director-bubble-container {display: flex;align-items: center;gap: 2rem;margin: 1rem 0 2rem 0;position: relative;}
                        .director-svg {width: 180px;height: 180px;animation: float 3s ease-in-out infinite;}
                        @keyframes float {
                            0% { transform: translateY(0px); }
                            50% { transform: translateY(-10px); }
                            100% { transform: translateY(0px); }
                        }
                        .chat-bubble {
                            background-color: white;
                            padding: 1rem 1.5rem;
                            border-radius: 15px;
                            border-top-left-radius: 0;
                            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                            font-size: 1rem;
                            color: #333;
                            position: relative;
                            max-width: 350px;
                            border: 1px solid #E8E8E8;
                        }
                        .chat-bubble::before {
                            content: '';
                            position: absolute;
                            left: -10px;
                            top: 15px;
                            width: 0;
                            height: 0;
                            border-top: 10px solid transparent;
                            border-right: 10px solid white;
                            border-bottom: 10px solid transparent;
                        }
                        .chat-bubble span {color: #0066FF;font-weight: 600;}
                        .today-tip {
                            background: white;
                            border-radius: 8px;
                            padding: 15px 20px;
                            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                            margin-bottom: 2rem;
                            border-left: 4px solid #0066FF;
                            max-width: 1000px;
                            width: 100%;
                            border: 1px solid #E8E8E8;
                        }
                        .today-tip h3 {
                            color: #333;
                            margin-bottom: 8px;
                            display: flex;
                            align-items: center;
                            gap: 8px;
                            font-size: 1rem;
                            font-weight: 600;
                        }
                        .today-tip h3 i {color: #0066FF;}
                        .today-tip p {color: #666;font-size: 0.9rem;line-height: 1.5;}
                        .today-tip p span {color: #0066FF;font-weight: 600;}
                    </style>
                    <link rel='stylesheet' href='https://cdn.bootcdn.net/ajax/libs/font-awesome/6.4.0/css/all.min.css'>
                </head>
                <body>
                    <div class='welcome-page'>
                        <h1 class='welcome-main-title'>私人健康诊所CRM管理系统</h1>
                        <!-- 主任形象SVG + 聊天气泡（匹配截图） -->
                        <div class='director-bubble-container'>
                            <svg class='director-svg' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'>
                                <circle cx='50' cy='30' r='15' fill='#FFDFC4'/>
                                <path d='M30 20 L70 20 L65 10 L35 10 Z' fill='#0066FF'/>
                                <rect x='45' y='10' width='10' height='5' fill='white'/>
                                <circle cx='45' cy='28' r='2' fill='#333'/>
                                <circle cx='55' cy='28' r='2' fill='#333'/>
                                <path d='M45 35 Q50 38 55 35' stroke='#333' stroke-width='1' fill='none'/>
                                <rect x='35' y='45' width='30' height='40' fill='#0066FF' rx='5'/>
                                <path d='M40 45 L50 50 L60 45' fill='white'/>
                                <rect x='25' y='45' width='10' height='25' fill='#FFDFC4' rx='2'/>
                                <rect x='65' y='45' width='10' height='25' fill='#FFDFC4' rx='2'/>
                                <circle cx='25' cy='70' r='4' fill='#333'/>
                                <circle cx='75' cy='70' r='4' fill='#333'/>
                                <path d='M25 70 Q50 80 75 70' stroke='#333' stroke-width='2' fill='none'/>
                                <path d='M50 50 Q50 60 50 70' stroke='#333' stroke-width='2' fill='none'/>
                                <!-- 主任专属：领带 -->
                                <path d='M50 55 L50 70' stroke='white' stroke-width='2' fill='none'/>
                                <path d='M48 60 L52 60' stroke='white' stroke-width='2' fill='none'/>
                            </svg>
                            <div class='chat-bubble'><%= bubbleText %></div>
                        </div>
                        <!-- 今日提示模块（仅保留此模块，移除下方功能方块） -->
                        <div class='today-tip'>
                            <h3><i class='fas fa-lightbulb'></i> 今日管理提示</h3>
                            <p>今日共有 <span>8</span> 条待审核医生账号申请，<span>12</span> 条新增客户档案需查看，请及时处理。</p>
                        </div>
                    </div>
                </body>
                </html>
            "></iframe>
        </div>
    </div>
</div>

<!-- 菜单切换JS（适配修改后的菜单） -->
<script>
    // 页面名称映射表（新增科室管理）
    function getPageName(pageType) {
        const nameMap = {
            welcome: '首页',
            department: '科室管理',
            customerArchive: '全诊所客户档案',
            knowledgeBase: '医疗知识库管理',
            systemLog: '系统操作日志',
            dataStat: '客户数据统计',
            systemSetting: '系统基础设置'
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
            // 首页：仅保留SVG+气泡+今日提示（移除功能方块）
            iframe.srcdoc = `
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset='UTF-8'>
                    <style>
                        * {margin:0;padding:0;box-sizing:border-box;font-family:'Microsoft YaHei','PingFang SC',sans-serif;}
                        body {background-color: #F5F7FA;}
                        .welcome-page {width: 100%;height: 100%;padding: 2rem 4rem;display: flex;flex-direction: column;align-items: center;}
                        .welcome-main-title {font-size: 2rem;color: #0066FF;text-align: center;margin-bottom: 2rem;font-weight: 600;}
                        .director-bubble-container {display: flex;align-items: center;gap: 2rem;margin: 1rem 0 2rem 0;position: relative;}
                        .director-svg {width: 180px;height: 180px;animation: float 3s ease-in-out infinite;}
                        @keyframes float {
                            0% { transform: translateY(0px); }
                            50% { transform: translateY(-10px); }
                            100% { transform: translateY(0px); }
                        }
                        .chat-bubble {
                            background-color: white;
                            padding: 1rem 1.5rem;
                            border-radius: 15px;
                            border-top-left-radius: 0;
                            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                            font-size: 1rem;
                            color: #333;
                            position: relative;
                            max-width: 350px;
                            border: 1px solid #E8E8E8;
                        }
                        .chat-bubble::before {
                            content: '';
                            position: absolute;
                            left: -10px;
                            top: 15px;
                            width: 0;
                            height: 0;
                            border-top: 10px solid transparent;
                            border-right: 10px solid white;
                            border-bottom: 10px solid transparent;
                        }
                        .chat-bubble span {color: #0066FF;font-weight: 600;}
                        .today-tip {
                            background: white;
                            border-radius: 8px;
                            padding: 15px 20px;
                            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                            margin-bottom: 2rem;
                            border-left: 4px solid #0066FF;
                            max-width: 1000px;
                            width: 100%;
                            border: 1px solid #E8E8E8;
                        }
                        .today-tip h3 {
                            color: #333;
                            margin-bottom: 8px;
                            display: flex;
                            align-items: center;
                            gap: 8px;
                            font-size: 1rem;
                            font-weight: 600;
                        }
                        .today-tip h3 i {color: #0066FF;}
                        .today-tip p {color: #666;font-size: 0.9rem;line-height: 1.5;}
                        .today-tip p span {color: #0066FF;font-weight: 600;}
                    </style>
                    <link rel='stylesheet' href='https://cdn.bootcdn.net/ajax/libs/font-awesome/6.4.0/css/all.min.css'>
                </head>
                <body>
                    <div class='welcome-page'>
                        <h1 class='welcome-main-title'>私人健康诊所CRM管理系统</h1>
                        <div class='director-bubble-container'>
                            <svg class='director-svg' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'>
                                <circle cx='50' cy='30' r='15' fill='#FFDFC4'/>
                                <path d='M30 20 L70 20 L65 10 L35 10 Z' fill='#0066FF'/>
                                <rect x='45' y='10' width='10' height='5' fill='white'/>
                                <circle cx='45' cy='28' r='2' fill='#333'/>
                                <circle cx='55' cy='28' r='2' fill='#333'/>
                                <path d='M45 35 Q50 38 55 35' stroke='#333' stroke-width='1' fill='none'/>
                                <rect x='35' y='45' width='30' height='40' fill='#0066FF' rx='5'/>
                                <path d='M40 45 L50 50 L60 45' fill='white'/>
                                <rect x='25' y='45' width='10' height='25' fill='#FFDFC4' rx='2'/>
                                <rect x='65' y='45' width='10' height='25' fill='#FFDFC4' rx='2'/>
                                <circle cx='25' cy='70' r='4' fill='#333'/>
                                <circle cx='75' cy='70' r='4' fill='#333'/>
                                <path d='M25 70 Q50 80 75 70' stroke='#333' stroke-width='2' fill='none'/>
                                <path d='M50 50 Q50 60 50 70' stroke='#333' stroke-width='2' fill='none'/>
                                <path d='M50 55 L50 70' stroke='white' stroke-width='2' fill='none'/>
                                <path d='M48 60 L52 60' stroke='white' stroke-width='2' fill='none'/>
                            </svg>
                            <div class='chat-bubble'><%= bubbleText %></div>
                        </div>
                        <div class='today-tip'>
                            <h3><i class='fas fa-lightbulb'></i> 今日管理提示</h3>
                            <p>今日共有 <span>8</span> 条待审核医生账号申请，<span>12</span> 条新增客户档案需查看，请及时处理。</p>
                        </div>
                    </div>
                </body>
                </html>
            `;
        } else {
            // 其他功能页面（示例：科室管理等）
            iframe.srcdoc = `
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset='UTF-8'>
                    <style>
                        * {margin:0;padding:0;box-sizing:border-box;font-family:'Microsoft YaHei','PingFang SC',sans-serif;}
                        body {background-color: #F5F7FA;display:flex;align-items:center;justify-content:center;height:100%;}
                        .page-tip {background:white;padding:2rem;border-radius:8px;box-shadow:0 2px 8px rgba(0,0,0,0.08);text-align:center;border:1px solid #E8E8E8;}
                        .page-tip h2 {color:#0066FF;margin-bottom:1rem;}
                        .page-tip p {color:#666;}
                    </style>
                    <link rel='stylesheet' href='https://cdn.bootcdn.net/ajax/libs/font-awesome/6.4.0/css/all.min.css'>
                </head>
                <body>
                    <div class='page-tip'>
                        <h2><i class='fas fa-cog'></i> ${pageName}</h2>
                        <p>该功能页面正在开发中，敬请期待～</p>
                    </div>
                </body>
                </html>
            `;
            // 如需跳转实际jsp，替换为：iframe.src = `${pageType}.jsp`;
        }
    }
</script>
</body>
</html>