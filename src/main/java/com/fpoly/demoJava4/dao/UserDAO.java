package com.fpoly.demoJava4.dao;

import java.util.ArrayList;
import java.util.List;

import com.fpoly.demoJava4.entities.UserEntity;
import com.fpoly.demoJava4.utils.JpaUtils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;

public class UserDAO {

	public List<UserEntity> getList(){
		List<UserEntity> userEntities = new ArrayList<UserEntity>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM users";
			Query query = manager.createNativeQuery(sql, UserEntity.class);
			userEntities = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return userEntities;
	}
	
	public boolean create(UserEntity userEntity) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if(!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.persist(userEntity);
			manager.getTransaction().commit();
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
			return false;
		} finally {
			manager.close();
		}
	}
	
	public boolean update(UserEntity userEntity) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if(!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.merge(userEntity);
			manager.getTransaction().commit();
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
			return false;
		} finally {
			manager.close();
		}
	}
	
	public boolean delete(UserEntity userEntity) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if(!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.remove(manager.merge(userEntity));
			manager.getTransaction().commit();
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			if (manager.getTransaction().isActive()) {
				manager.getTransaction().rollback();
			}
			return false;
		} finally {
			manager.close();
		}
	}
	
	public boolean emailExist(String email) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM users WHERE email=?";
			Query query = manager.createNativeQuery(sql, UserEntity.class);
			query.setParameter(1, email);
			List<UserEntity> list = query.getResultList();
			return !list.isEmpty();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return false;
	}

	public UserEntity getUserByEmail(String email) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM users WHERE email=?";
			Query query = manager.createNativeQuery(sql, UserEntity.class);
			query.setParameter(1, email);
			List<UserEntity> list = query.getResultList();
			return list.isEmpty() ? null : list.get(0);
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return null;
	}
	
	public UserEntity getUserById(int id) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			UserEntity userEntity = manager.find(UserEntity.class, id);
			return userEntity;
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return null;
	}

	public List<UserEntity> getPendingChannelRequests() {
		List<UserEntity> users = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT * FROM users WHERE channel_request_status = 1";
			Query query = manager.createNativeQuery(sql, UserEntity.class);
			users = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return users;
	}
}