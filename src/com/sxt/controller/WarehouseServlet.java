package com.sxt.controller;

import com.sxt.pojo.Warehouse;
import com.sxt.service.WarehouseService;
import com.sxt.service.impl.WarehouseServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/WarehouseServlet")
public class WarehouseServlet extends HttpServlet {

    private WarehouseService warehouseService = new WarehouseServiceImpl();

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
                List<Warehouse> data = warehouseService.getAllWarehouses();
                StringBuilder json = new StringBuilder();
                json.append("{\"data\":[");
                for (int i = 0; i < data.size(); i++) {
                    Warehouse warehouse = data.get(i);
                    if (i > 0) json.append(",");
                    json.append(String.format(
                            "{\"wid\":%d,\"wname\":\"%s\",\"waddress\":\"%s\",\"wmanager\":\"%s\",\"wphone\":\"%s\",\"remark\":\"%s\"}",
                            warehouse.getWid(),
                            escapeJson(warehouse.getWname()),
                            escapeJson(warehouse.getWaddress()),
                            escapeJson(warehouse.getWmanager()),
                            escapeJson(warehouse.getWphone()),
                            escapeJson(warehouse.getRemark())
                    ));
                }
                json.append("]}");
                resp.setContentType("application/json;charset=utf-8");
                out.print(json.toString());

            } else if ("add".equals(action)) {
                String wname = req.getParameter("wname");
                String waddress = req.getParameter("waddress");
                String wmanager = req.getParameter("wmanager");
                String wphone = req.getParameter("wphone");
                String remark = req.getParameter("remark");

                Warehouse warehouse = new Warehouse(null, wname, waddress, wmanager, wphone, remark);
                int result = warehouseService.addWarehouse(warehouse);
                out.print(result > 0 ? "1" : "0");

            } else if ("update".equals(action)) {
                String widStr = req.getParameter("wid");
                String wname = req.getParameter("wname");
                String waddress = req.getParameter("waddress");
                String wmanager = req.getParameter("wmanager");
                String wphone = req.getParameter("wphone");
                String remark = req.getParameter("remark");

                if (widStr == null || widStr.trim().isEmpty()) {
                    out.print("0");
                    return;
                }
                int wid = Integer.parseInt(widStr);
                Warehouse warehouse = new Warehouse(wid, wname, waddress, wmanager, wphone, remark);
                int result = warehouseService.updateWarehouse(warehouse);
                out.print(result > 0 ? "1" : "0");

            } else if ("delete".equals(action)) {
                String widStr = req.getParameter("wid");
                if (widStr != null && !widStr.trim().isEmpty()) {
                    int wid = Integer.parseInt(widStr);
                    int result = warehouseService.deleteWarehouse(wid);
                    if (result > 0) {
                        resp.sendRedirect("listWarehouse.jsp");
                        return;
                    }
                }
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);

            } else if ("getById".equals(action)) {
                String widStr = req.getParameter("wid");
                if (widStr != null && !widStr.trim().isEmpty()) {
                    int wid = Integer.parseInt(widStr);
                    Warehouse warehouse = warehouseService.getWarehouseById(wid);
                    if (warehouse != null) {
                        String json = String.format(
                                "{\"wid\":%d,\"wname\":\"%s\",\"waddress\":\"%s\",\"wmanager\":\"%s\",\"wphone\":\"%s\",\"remark\":\"%s\"}",
                                warehouse.getWid(),
                                escapeJson(warehouse.getWname()),
                                escapeJson(warehouse.getWaddress()),
                                escapeJson(warehouse.getWmanager()),
                                escapeJson(warehouse.getWphone()),
                                escapeJson(warehouse.getRemark())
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
