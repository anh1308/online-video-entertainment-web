package com.fpoly.demoJava4.config;

import com.fpoly.demoJava4.utils.JpaUtils;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

/**
 * Listener vòng đời ứng dụng.
 * Đảm bảo EntityManagerFactory được đóng đúng cách khi app dừng,
 * tránh memory leak và cảnh báo "Hibernate Connection Pool Validation Thread".
 */
@WebListener
public class AppLifecycleListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // Khởi tạo JpaUtils (tạo EMF một lần duy nhất khi app bắt đầu)
        jakarta.persistence.EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.createNativeQuery("IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('users') AND name = 'avatar') ALTER TABLE users ADD avatar VARCHAR(500) NULL").executeUpdate();
            em.getTransaction().commit();
        } catch (Exception e) {
            System.out.println("[AppLifecycleListener] Checked avatar column: " + e.getMessage());
        } finally {
            em.close();
        }
        System.out.println("[AppLifecycleListener] JPA EntityManagerFactory đã được khởi tạo.");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Đóng EMF khi ứng dụng dừng => giải phóng tất cả connection pool
        JpaUtils.shutdown();
        System.out.println("[AppLifecycleListener] JPA EntityManagerFactory đã được đóng.");
    }
}
