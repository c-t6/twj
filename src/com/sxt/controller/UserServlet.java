package com.sxt.controller;

import com.sxt.pojo.User;
import com.sxt.service.UserService;
import com.sxt.service.impl.UserServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet {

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
            if ("list".equals(action)) {
                List<User> data = userService.getAllUsers();
                StringBuilder json = new StringBuilder();
                json.append("{\"data\":[");
                for (int i = 0; i < data.size(); i++) {
                    User user = data.get(i);
                    if (i > 0) json.append(",");
                    json.append(String.format(
                            "{\"uid\":%d,\"username\":\"%s\",\"password\":\"%s\",\"realname\":\"%s\",\"role\":%d,\"status\":%d}",
                            user.getUid(),
                            escapeJson(user.getUsername()),
                            escapeJson(user.getPassword()),
                            escapeJson(user.getRealname()),
                            user.getRole(),
                            user.getStatus()
                    ));
                }
                json.append("]}");
                resp.setContentType("application/json;charset=utf-8");
                out.print(json.toString());

            } else if ("add".equals(action)) {
                String username = req.getParameter("username");
                String password = req.getParameter("password");
                String realname = req.getParameter("realname");
                String roleStr = req.getParameter("role");
                String statusStr = req.getParameter("status");

                int role = roleStr != null ? Integer.parseInt(roleStr) : 3;
                int status = statusStr != null ? Integer.parseInt(statusStr) : 1;

                User user = new User(null, username, password, realname, role, status, null);
                int result = userService.addUser(user);
                out.print(result > 0 ? "1" : "0");

            } else if ("update".equals(action)) {
                String uidStr = req.getParameter("uid");
                String username = req.getParameter("username");
                String password = req.getParameter("password");
                String realname = req.getParameter("realname");
                String roleStr = req.getParameter("role");
                String statusStr = req.getParameter("status");

                if (uidStr == null || uidStr.trim().isEmpty()) {
                    out.print("0");
                    return;
                }
                int uid = Integer.parseInt(uidStr);
                int role = roleStr != null ? Integer.parseInt(roleStr) : 3;
                int status = statusStr != null ? Integer.parseInt(statusStr) : 1;

                User user = new User(uid, username, password, realname, role, status, null);
                int result = userService.updateUser(user);
                out.print(result > 0 ? "1" : "0");

            } else if ("delete".equals(action)) {
                String uidStr = req.getParameter("uid");
                if (uidStr != null && !uidStr.trim().isEmpty()) {
                    int uid = Integer.parseInt(uidStr);
                    int result = userService.deleteUser(uid);
                    if (result > 0) {
                        resp.sendRedirect("listUser.jsp");
                        return;
                    }
                }
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);

            } else if ("getById".equals(action)) {
                String uidStr = req.getParameter("uid");
                if (uidStr != null && !uidStr.trim().isEmpty()) {
                    int uid = Integer.parseInt(uidStr);
                    User user = userService.getUserById(uid);
                    if (user != null) {
                        String json = String.format(
                                "{\"uid\":%d,\"username\":\"%s\",\"password\":\"%s\",\"realname\":\"%s\",\"role\":%d,\"status\":%d}",
                                user.getUid(),
                                escapeJson(user.getUsername()),
                                escapeJson(user.getPassword()),
                                escapeJson(user.getRealname()),
                                user.getRole(),
                                user.getStatus()
                        );
                        resp.setContentType("application/json;charset=utf-8");
                        out.print(json);
                        return;
                    }
                }
                resp.setStatus(HttpServletResponse.SC_NOT_FOUND);

            } else {
                out.print("0");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.print("0");
        }
    }

    private String escapeJson(String str) {
        if (str == null) return "";
        return str.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r");
    }
}
