package com.fpoly.demoJava4.dao;

import java.util.ArrayList;
import java.util.List;

import com.fpoly.demoJava4.entities.CategoryEntity;
import com.fpoly.demoJava4.utils.JpaUtils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;

public class CategoryDAO {

	public List<CategoryEntity> getList() {
		List<CategoryEntity> categoryEntity = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM category";
			Query query = manager.createNativeQuery(sql, CategoryEntity.class);
			categoryEntity = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return categoryEntity;
	}

	/** Chỉ lấy thể loại đang hoạt động (status = 1) - dùng cho form đăng video */
	public List<CategoryEntity> getActiveList() {
		List<CategoryEntity> categoryEntity = new ArrayList<CategoryEntity>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM category WHERE status = 1";
			Query query = manager.createNativeQuery(sql, CategoryEntity.class);
			categoryEntity = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return categoryEntity;
	}

	public CategoryEntity getCategoryById(int id) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			CategoryEntity categoryEntity = manager.find(CategoryEntity.class, id);
			return categoryEntity;
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return null;
	}

	public boolean create(CategoryEntity category) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.persist(category);
			manager.getTransaction().commit();
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
		} finally {
			manager.close();
		}
		return false;
	}

	public boolean update(CategoryEntity category) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.merge(category);
			manager.getTransaction().commit();
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
		} finally {
			manager.close();
		}
		return false;
	}

	public boolean delete(int id) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			CategoryEntity category = manager.find(CategoryEntity.class, id);
			if (category != null) {
				// Delete or nullify videos references if any
				manager.createNativeQuery("UPDATE video SET category_id = NULL WHERE category_id = ?").setParameter(1, id).executeUpdate();
				
				manager.remove(category);
				manager.getTransaction().commit();
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
		} finally {
			manager.close();
		}
		return false;
	}
}
