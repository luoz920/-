package org.example.luomx.obj;

import java.util.Date;

public class SysUser {
    private Integer id;         // 主键ID
    private String loginName;   // 登录名
    private String password;    // 密码
    private String name;        // 真实姓名
    private String gender;      // 性别
    private Date birthDate;     // 出生年月
    private String specialty;   // 擅长领域
    private String qualification; // 资质
    private Integer role;// 角色（1=主任医师，2=主治医生）

    @Override
    public String toString() {
        return "SysUser{" +
                "id=" + id +
                ", loginName='" + loginName + '\'' +
                ", password='" + password + '\'' +
                ", name='" + name + '\'' +
                ", gender='" + gender + '\'' +
                ", birthDate=" + birthDate +
                ", specialty='" + specialty + '\'' +
                ", qualification='" + qualification + '\'' +
                ", role=" + role +
                '}';
    }

    public SysUser(Integer id, String loginName, String password, String name, String gender, Date birthDate, String specialty, String qualification, Integer role) {
        this.id = id;
        this.loginName = loginName;
        this.password = password;
        this.name = name;
        this.gender = gender;
        this.birthDate = birthDate;
        this.specialty = specialty;
        this.qualification = qualification;
        this.role = role;
    }

    public SysUser() {
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getLoginName() {
        return loginName;
    }

    public void setLoginName(String loginName) {
        this.loginName = loginName;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public Date getBirthDate() {
        return birthDate;
    }

    public void setBirthDate(Date birthDate) {
        this.birthDate = birthDate;
    }

    public String getSpecialty() {
        return specialty;
    }

    public void setSpecialty(String specialty) {
        this.specialty = specialty;
    }

    public String getQualification() {
        return qualification;
    }

    public void setQualification(String qualification) {
        this.qualification = qualification;
    }

    public Integer getRole() {
        return role;
    }

    public void setRole(Integer role) {
        this.role = role;
    }
}
