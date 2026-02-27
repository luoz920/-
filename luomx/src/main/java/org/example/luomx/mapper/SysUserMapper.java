package org.example.luomx.mapper;


import org.apache.ibatis.annotations.Param;
import org.example.luomx.obj.SysUser;

// MyBatis映射接口：定义查询方法
public interface SysUserMapper {
    /**
     * 根据登录名、密码、角色查询用户
     * @param loginName 登录名
     * @param password 密码
     * @param role 角色（1=主任医师，2=主治医生）
     * @return 匹配的用户对象（null表示无匹配）
     */
    SysUser selectUserByLoginInfo(
            @Param("loginName") String loginName,
            @Param("password") String password,
            @Param("role") Integer role
    );
}