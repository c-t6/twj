package com.sxt.pojo;

public class Warehouse {

    private Integer wid;
    private String wname;
    private String waddress;
    private String wmanager;
    private String wphone;
    private String remark;

    public Warehouse(Integer wid, String wname, String waddress, String wmanager, String wphone, String remark) {
        this.wid = wid;
        this.wname = wname;
        this.waddress = waddress;
        this.wmanager = wmanager;
        this.wphone = wphone;
        this.remark = remark;
    }

    public Warehouse() {
    }

    public Integer getWid() {
        return wid;
    }

    public void setWid(Integer wid) {
        this.wid = wid;
    }

    public String getWname() {
        return wname;
    }

    public void setWname(String wname) {
        this.wname = wname;
    }

    public String getWaddress() {
        return waddress;
    }

    public void setWaddress(String waddress) {
        this.waddress = waddress;
    }

    public String getWmanager() {
        return wmanager;
    }

    public void setWmanager(String wmanager) {
        this.wmanager = wmanager;
    }

    public String getWphone() {
        return wphone;
    }

    public void setWphone(String wphone) {
        this.wphone = wphone;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    @Override
    public String toString() {
        return "Warehouse{" +
                "wid=" + wid +
                ", wname='" + wname + '\'' +
                ", waddress='" + waddress + '\'' +
                ", wmanager='" + wmanager + '\'' +
                ", wphone='" + wphone + '\'' +
                ", remark='" + remark + '\'' +
                '}';
    }
}
