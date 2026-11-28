package com.fpoly.demoJava4.dao;

import java.util.ArrayList;
import java.util.List;

import com.fpoly.demoJava4.entities.FavoriteEntity;
import com.fpoly.demoJava4.utils.JpaUtils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;

public class FavoriteDAO {

	public boolean add(FavoriteEntity favorite) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			manager.persist(favorite);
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

	public boolean remove(int userId, int videoId) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			if (!manager.getTransaction().isActive()) {
				manager.getTransaction().begin();
			}
			String sql = "SELECT f FROM FavoriteEntity f WHERE f.user.id = :userId AND f.video.id = :videoId";
			Query query = manager.createQuery(sql, FavoriteEntity.class);
			query.setParameter("userId", userId);
			query.setParameter("videoId", videoId);
			
			List<FavoriteEntity> list = query.getResultList();
			if (!list.isEmpty()) {
				FavoriteEntity favorite = list.get(0);
				manager.remove(manager.merge(favorite));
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

	public boolean isFavorited(int userId, int videoId) {
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT f FROM FavoriteEntity f WHERE f.user.id = :userId AND f.video.id = :videoId";
			Query query = manager.createQuery(sql, FavoriteEntity.class);
			query.setParameter("userId", userId);
			query.setParameter("videoId", videoId);
			
			List<FavoriteEntity> list = query.getResultList();
			return !list.isEmpty();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return false;
	}

	public List<FavoriteEntity> getListByUser(int userId) {
		List<FavoriteEntity> list = new ArrayList<>();
		EntityManager manager = JpaUtils.getEntityManager();
		try {
			String sql = "SELECT f FROM FavoriteEntity f "
					+ "JOIN FETCH f.video v "
					+ "LEFT JOIN FETCH v.userEntity "
					+ "LEFT JOIN FETCH v.categoryEnitity "
					+ "WHERE f.user.id = :userId";
			Query query = manager.createQuery(sql, FavoriteEntity.class);
			query.setParameter("userId", userId);
			
			list = query.getResultList();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			manager.close();
		}
		return list;
	}
}
