CREATE DATABASE IF NOT EXISTS inventory_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE inventory_db;

-- 角色表
CREATE TABLE IF NOT EXISTS role (
    rid INT PRIMARY KEY AUTO_INCREMENT COMMENT '角色ID',
    rname VARCHAR(50) NOT NULL COMMENT '角色名称',
    description VARCHAR(200) COMMENT '角色描述'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 用户表
CREATE TABLE IF NOT EXISTS user (
    uid INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    realname VARCHAR(50) NOT NULL COMMENT '真实姓名',
    role INT NOT NULL COMMENT '角色ID',
    status INT DEFAULT 1 COMMENT '状态(1:启用,0:禁用)',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (role) REFERENCES role(rid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 仓库表
CREATE TABLE IF NOT EXISTS warehouse (
    wid INT PRIMARY KEY AUTO_INCREMENT COMMENT '仓库ID',
    wname VARCHAR(50) NOT NULL COMMENT '仓库名称',
    waddress VARCHAR(200) NOT NULL COMMENT '仓库地址',
    wmanager VARCHAR(50) NOT NULL COMMENT '仓库管理员',
    wphone VARCHAR(20) COMMENT '联系电话',
    remark VARCHAR(500) COMMENT '备注'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='仓库表';

-- 物品表
CREATE TABLE IF NOT EXISTS item (
    iid INT PRIMARY KEY AUTO_INCREMENT COMMENT '物品ID',
    iname VARCHAR(100) NOT NULL COMMENT '物品名称',
    icategory VARCHAR(50) NOT NULL COMMENT '物品分类',
    ispec VARCHAR(50) COMMENT '规格型号',
    iquantity INT NOT NULL DEFAULT 0 COMMENT '库存数量',
    iunit VARCHAR(20) COMMENT '单位',
    iprice DECIMAL(10,2) COMMENT '单价',
    wid INT NOT NULL COMMENT '所属仓库ID',
    remark VARCHAR(500) COMMENT '备注',
    FOREIGN KEY (wid) REFERENCES warehouse(wid) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='物品表';

-- 插入角色数据
INSERT INTO role (rname, description) VALUES
('超级管理员', '拥有所有权限'),
('仓库管理员', '管理仓库和物品'),
('普通用户', '仅查看权限');

-- 插入用户数据 (密码: 123456，使用明文存储)
INSERT INTO user (username, password, realname, role, status) VALUES
('admin', '123456', '管理员', 1, 1),
('warehouse', '123456', '仓库管理员', 2, 1),
('user', '123456', '普通用户', 3, 1);

-- 插入仓库数据
INSERT INTO warehouse (wname, waddress, wmanager, wphone, remark) VALUES
('主仓库', '北京市朝阳区科技园1号', '张三', '13800138001', '主要存放原材料'),
('二号仓库', '北京市海淀区创业路88号', '李四', '13800138002', '存放成品和半成品'),
('临时仓库', '北京市丰台区物流中心', '王五', '13800138003', '临时周转使用');

-- 插入物品数据
INSERT INTO item (iname, icategory, ispec, iquantity, iunit, iprice, wid, remark) VALUES
('钢材', '原材料', 'Φ16mm', 5000, '吨', 4500.00, 1, '建筑用钢材'),
('水泥', '原材料', '42.5号', 10000, '袋', 35.00, 1, '普通硅酸盐水泥'),
('成品A', '成品', '标准型', 200, '件', 1200.00, 2, '主要产品A'),
('成品B', '成品', '豪华型', 150, '件', 2500.00, 2, '高端产品B'),
('包装箱', '辅助材料', '大号', 3000, '个', 15.00, 3, '产品包装用');
