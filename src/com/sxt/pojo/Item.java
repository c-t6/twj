package com.sxt.pojo;

public class Item {

    private Integer iid;
    private String iname;
    private String icategory;
    private String ispec;
    private Integer iquantity;
    private String iunit;
    private Double iprice;
    private Integer wid;
    private String remark;
    private String wname;

    public Item(Integer iid, String iname, String icategory, String ispec, Integer iquantity, String iunit, Double iprice, Integer wid, String remark) {
        this.iid = iid;
        this.iname = iname;
        this.icategory = icategory;
        this.ispec = ispec;
        this.iquantity = iquantity;
        this.iunit = iunit;
        this.iprice = iprice;
        this.wid = wid;
        this.remark = remark;
    }

    public Item() {
    }

    public Integer getIid() {
        return iid;
    }

    public void setIid(Integer iid) {
        this.iid = iid;
    }

    public String getIname() {
        return iname;
    }

    public void setIname(String iname) {
        this.iname = iname;
    }

    public String getIcategory() {
        return icategory;
    }

    public void setIcategory(String icategory) {
        this.icategory = icategory;
    }

    public String getIspec() {
        return ispec;
    }

    public void setIspec(String ispec) {
        this.ispec = ispec;
    }

    public Integer getIquantity() {
        return iquantity;
    }

    public void setIquantity(Integer iquantity) {
        this.iquantity = iquantity;
    }

    public String getIunit() {
        return iunit;
    }

    public void setIunit(String iunit) {
        this.iunit = iunit;
    }

    public Double getIprice() {
        return iprice;
    }

    public void setIprice(Double iprice) {
        this.iprice = iprice;
    }

    public Integer getWid() {
        return wid;
    }

    public void setWid(Integer wid) {
        this.wid = wid;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public String getWname() {
        return wname;
    }

    public void setWname(String wname) {
        this.wname = wname;
    }

    @Override
    public String toString() {
        return "Item{" +
                "iid=" + iid +
                ", iname='" + iname + '\'' +
                ", icategory='" + icategory + '\'' +
                ", ispec='" + ispec + '\'' +
                ", iquantity=" + iquantity +
                ", iunit='" + iunit + '\'' +
                ", iprice=" + iprice +
                ", wid=" + wid +
                ", remark='" + remark + '\'' +
                ", wname='" + wname + '\'' +
                '}';
    }
}
