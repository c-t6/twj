package com.sxt.controller;

import com.sxt.pojo.User;
import com.sxt.service.UserService;
import com.sxt.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("utf-8");
        resp.setContentType("text/plain;charset=utf-8");

        String action = req.getParameter("action");
        PrintWriter out = resp.getWriter();

        try {
            if ("login".equals(action)) {
                String username = req.getParameter("username");
                String password = req.getParameter("password");

                System.out.println("Login attempt: username=" + username + ", password=" + password);

                if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
                    System.out.println("Login failed: empty username or password");
                    out.print("0");
                    return;
                }

                try {
                    User user = userService.login(username, password);
                    System.out.println("Login service result: user=" + user);

                    if (user != null) {
                        HttpSession session = req.getSession();
                        session.setAttribute("user", user);
                        session.setAttribute("role", user.getRole());
                        System.out.println("-----------------------------");
                        System.out.println(user.getRole());
                        session.setAttribute("realname", user.getRealname());
                        System.out.println("Login successful: user=" + user.getUsername());
                        out.print("1");
                    } else {
                        System.out.println("Login failed: user not found or password incorrect");
                        out.print("0");
                    }
                } catch (Exception e) {
                    System.out.println("Login service exception: " + e.getMessage());
                    e.printStackTrace();
                    out.print("0");
                }

            } else if ("logout".equals(action)) {
                HttpSession session = req.getSession();
                session.invalidate();
                resp.sendRedirect("login.jsp");

            } else {
                out.print("0");
            }

        } catch (Exception e) {
            System.out.println("LoginServlet exception: " + e.getMessage());
            e.printStackTrace();
            out.print("0");
        }
    }
}
