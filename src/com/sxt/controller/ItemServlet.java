package com.sxt.controller;

import com.sxt.pojo.Item;
import com.sxt.service.ItemService;
import com.sxt.service.impl.ItemServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/ItemServlet")
public class ItemServlet extends HttpServlet {

    private ItemService itemService = new ItemServiceImpl();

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
                int pageNum = getIntParameter(req, "pageNum", 1);
                int pageSize = 5;

                List<Item> data = itemService.getAllItems();
                int totalRecords = data.size();
                int totalPage = (int) Math.ceil((double) totalRecords / pageSize);

                int fromIndex = (pageNum - 1) * pageSize;
                int toIndex = Math.min(fromIndex + pageSize, totalRecords);
                List<Item> pageData = data.subList(fromIndex, toIndex);

                StringBuilder json = new StringBuilder();
                json.append("{\"data\":[");
                for (int i = 0; i < pageData.size(); i++) {
                    Item item = pageData.get(i);
                    if (i > 0) json.append(",");
                    json.append(String.format(
                            "{\"iid\":%d,\"iname\":\"%s\",\"icategory\":\"%s\",\"ispec\":\"%s\",\"iquantity\":%d,\"iunit\":\"%s\",\"iprice\":%.2f,\"wid\":%d,\"wname\":\"%s\",\"remark\":\"%s\"}",
                            item.getIid(),
                            escapeJson(item.getIname()),
                            escapeJson(item.getIcategory()),
                            escapeJson(item.getIspec()),
                            item.getIquantity(),
                            escapeJson(item.getIunit()),
                            item.getIprice(),
                            item.getWid(),
                            escapeJson(item.getWname()),
                            escapeJson(item.getRemark())
                    ));
                }
                json.append("],\"totalPage\":").append(totalPage).append("}");
                resp.setContentType("application/json;charset=utf-8");
                out.print(json.toString());

            } else if ("add".equals(action)) {
                String iname = req.getParameter("iname");
                String icategory = req.getParameter("icategory");
                String ispec = req.getParameter("ispec");
                String iquantityStr = req.getParameter("iquantity");
                String iunit = req.getParameter("iunit");
                String ipriceStr = req.getParameter("iprice");
                String widStr = req.getParameter("wid");
                String remark = req.getParameter("remark");

                int iquantity = iquantityStr != null ? Integer.parseInt(iquantityStr) : 0;
                double iprice = ipriceStr != null ? Double.parseDouble(ipriceStr) : 0.0;
                int wid = widStr != null ? Integer.parseInt(widStr) : 0;

                Item item = new Item(null, iname, icategory, ispec, iquantity, iunit, iprice, wid, remark);
                int result = itemService.addItem(item);
                out.print(result > 0 ? "1" : "0");

            } else if ("update".equals(action)) {
                String iidStr = req.getParameter("iid");
                String iname = req.getParameter("iname");
                String icategory = req.getParameter("icategory");
                String ispec = req.getParameter("ispec");
                String iquantityStr = req.getParameter("iquantity");
                String iunit = req.getParameter("iunit");
                String ipriceStr = req.getParameter("iprice");
                String widStr = req.getParameter("wid");
                String remark = req.getParameter("remark");

                if (iidStr == null || iidStr.trim().isEmpty()) {
                    out.print("0");
                    return;
                }
                int iid = Integer.parseInt(iidStr);
                int iquantity = iquantityStr != null ? Integer.parseInt(iquantityStr) : 0;
                double iprice = ipriceStr != null ? Double.parseDouble(ipriceStr) : 0.0;
                int wid = widStr != null ? Integer.parseInt(widStr) : 0;

                Item item = new Item(iid, iname, icategory, ispec, iquantity, iunit, iprice, wid, remark);
                int result = itemService.updateItem(item);
                out.print(result > 0 ? "1" : "0");

            } else if ("delete".equals(action)) {
                String iidStr = req.getParameter("iid");
                if (iidStr != null && !iidStr.trim().isEmpty()) {
                    int iid = Integer.parseInt(iidStr);
                    int result = itemService.deleteItem(iid);
                    if (result > 0) {
                        resp.sendRedirect("listItem.jsp");
                        return;
                    }
                }
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);

            } else if ("getById".equals(action)) {
                String iidStr = req.getParameter("iid");
                if (iidStr != null && !iidStr.trim().isEmpty()) {
                    int iid = Integer.parseInt(iidStr);
                    Item item = itemService.getItemById(iid);
                    if (item != null) {
                        String json = String.format(
                                "{\"iid\":%d,\"iname\":\"%s\",\"icategory\":\"%s\",\"ispec\":\"%s\",\"iquantity\":%d,\"iunit\":\"%s\",\"iprice\":%.2f,\"wid\":%d,\"remark\":\"%s\"}",
                                item.getIid(),
                                escapeJson(item.getIname()),
                                escapeJson(item.getIcategory()),
                                escapeJson(item.getIspec()),
                                item.getIquantity(),
                                escapeJson(item.getIunit()),
                                item.getIprice(),
                                item.getWid(),
                                escapeJson(item.getRemark())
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

    private int getIntParameter(HttpServletRequest req, String name, int defaultValue) {
        String val = req.getParameter(name);
        if (val == null || val.trim().isEmpty()) return defaultValue;
        try {
            return Integer.parseInt(val.trim());
        } catch (NumberFormatException e) {
            return defaultValue;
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
