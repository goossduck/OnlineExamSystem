package com.exam.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

import java.io.Serializable;
import java.util.List;

public class BaseDAO<T> {

    private SessionFactory sessionFactory;

    public BaseDAO() {
        this.sessionFactory = com.exam.util.HibernateUtil.getSessionFactory();
    }

    public void save(T entity) {
        Session session = sessionFactory.openSession();
        try {
            session.beginTransaction();
            session.save(entity);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    public void update(T entity) {
        Session session = sessionFactory.openSession();
        try {
            session.beginTransaction();
            session.update(entity);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    public void delete(T entity) {
        Session session = sessionFactory.openSession();
        try {
            session.beginTransaction();
            session.delete(entity);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    public T findById(Class<T> clazz, Serializable id) {
        Session session = sessionFactory.openSession();
        try {
            return session.get(clazz, id);
        } finally {
            session.close();
        }
    }

    @SuppressWarnings("unchecked")
    public List<T> findAll(Class<T> clazz) {
        Session session = sessionFactory.openSession();
        try {
            Query<T> query = session.createQuery("from " + clazz.getName());
            return query.list();
        } finally {
            session.close();
        }
    }

    @SuppressWarnings("unchecked")
    public List<T> findByHQL(String hql, Object... params) {
        Session session = sessionFactory.openSession();
        try {
            Query<T> query = session.createQuery(hql);
            for (int i = 0; i < params.length; i++) {
                query.setParameter(i, params[i]);
            }
            return query.list();
        } finally {
            session.close();
        }
    }

    public int executeUpdate(String hql, Object... params) {
        Session session = sessionFactory.openSession();
        try {
            session.beginTransaction();
            Query<?> query = session.createQuery(hql);
            for (int i = 0; i < params.length; i++) {
                query.setParameter(i, params[i]);
            }
            int result = query.executeUpdate();
            session.getTransaction().commit();
            return result;
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    public Session getSession() {
        return sessionFactory.openSession();
    }
}