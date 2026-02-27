package org.example.luomx.mapper;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import java.io.IOException;
import java.io.InputStream;

public class MyBatisUtil {
    private static SqlSessionFactory sqlSessionFactory;

    // 静态代码块：程序启动时加载配置文件，创建SqlSessionFactory
    static {
        try {
            // 读取MyBatis核心配置文件
            String resource = "mybatis-config.xml";
            InputStream inputStream = Resources.getResourceAsStream(resource);
            // 构建SqlSessionFactory
            sqlSessionFactory = new SqlSessionFactoryBuilder().build(inputStream);
        } catch (IOException e) {
            e.printStackTrace();
            throw new RuntimeException("MyBatis配置文件加载失败！");
        }
    }

    // 获取SqlSession（数据库会话）
    public static SqlSession getSqlSession() {
        // true：自动提交事务（简化开发，初学者先用这个）
        return sqlSessionFactory.openSession(true);
    }
}
