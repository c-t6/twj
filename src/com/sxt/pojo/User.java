package com.sxt.pojo;

import java.util.Date;

public class User {

    private Integer uid;
    private String username;
    private String password;
    private String realname;
    private Integer role;
    private Integer status;
    private Date createTime;

    public User(Integer uid, String username, String password, String realname, Integer role, Integer status, Date createTime) {
        this.uid = uid;
        this.username = username;
        this.password = password;
        this.realname = realname;
        this.role = role;
        this.status = status;
        this.createTime = createTime;
    }

    public User() {
    }

    public Integer getUid() {
        return uid;
    }

    public void setUid(Integer uid) {
        this.uid = uid;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRealname() {
        return realname;
    }

    public void setRealname(String realname) {
        this.realname = realname;
    }

    public Integer getRole() {
        return role;
    }

    public void setRole(Integer role) {
        this.role = role;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    @Override
    public String toString() {
        return "User{" +
                "uid=" + uid +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", realname='" + realname + '\'' +
                ", role=" + role +
                ", status=" + status +
                ", createTime=" + createTime +
                '}';
    }
}
