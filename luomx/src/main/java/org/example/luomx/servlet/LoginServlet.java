package org.example.luomx.servlet;

import org.example.luomx.obj.SysUser;
import org.example.luomx.mapper.SysUserMapper;
import org.example.luomx.mapper.MyBatisUtil;
import org.apache.ibatis.session.SqlSession;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

// 登录Servlet：URL路径为/login
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 解决中文乱码（必须！）
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 2. 接收前端输入的参数
        String loginName = request.getParameter("loginName"); // 登录名
        String password = request.getParameter("password");   // 密码
        String roleStr = request.getParameter("role");        // 角色（1=主任，2=主治）

        // 3. 基础验证：不能为空
        if (loginName == null || loginName.trim().isEmpty()
                || password == null || password.trim().isEmpty()
                || roleStr == null || roleStr.trim().isEmpty()) {
            request.setAttribute("errorMsg", "登录名、密码、角色都不能为空！");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        // 4. 验证密码长度≥6位（文档要求）
        if (password.length() < 6) {
            request.setAttribute("errorMsg", "密码长度必须不少于6位！");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        // 5. 调用MyBatis查数据库
        SqlSession sqlSession = null;
        try {
            sqlSession = MyBatisUtil.getSqlSession();
            SysUserMapper userMapper = sqlSession.getMapper(SysUserMapper.class);

            Integer role = Integer.parseInt(roleStr); // 转成数字
            SysUser user = userMapper.selectUserByLoginInfo(loginName, password, role);

            // 6. 判断登录结果：核心是「不同角色跳不同首页」
            if (user != null) {
                // 登录成功：把用户信息存到Session（后续页面判断权限用）
                HttpSession session = request.getSession();
                session.setAttribute("loginUser", user);

                // 关键：根据角色跳转不同首页
                if (role == 1) { // 主任医师
                    response.sendRedirect(request.getContextPath() + "/adminIndex.jsp");
                } else if (role == 2) { // 主治医生
                    response.sendRedirect(request.getContextPath() + "/doctorIndex.jsp");
                } else if (role == 3) {
                    response.sendRedirect(request.getContextPath() + "/superAdminIndex.jsp");
                }
            } else {
                // 登录失败：返回登录页提示错误
                request.setAttribute("errorMsg", "登录名/密码/角色不匹配，请重新输入！");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMsg", "系统出错，请联系管理员！");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        } finally {
            // 关闭SqlSession，释放资源
            if (sqlSession != null) {
                sqlSession.close();
            }
        }
    }

    // 处理GET请求（直接访问/login也跳登录页）
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }
}