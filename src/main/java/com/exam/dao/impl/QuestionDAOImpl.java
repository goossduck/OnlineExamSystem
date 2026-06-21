package com.exam.dao.impl;

import com.exam.dao.QuestionDAO;
import com.exam.entity.Question;
import com.exam.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.query.Query;

import java.util.List;

public class QuestionDAOImpl implements QuestionDAO {
    @Override
    public void save(Question question) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            session.save(question);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void update(Question question) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            session.update(question);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void delete(Long id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            Question question = session.get(Question.class, id);
            if (question != null) {
                session.delete(question);
            }
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public Question findById(Long id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.get(Question.class, id);
        } finally {
            session.close();
        }
    }

    @Override
    public List<Question> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Question> query = session.createQuery("FROM Question ORDER BY createTime DESC", Question.class);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<Question> findByType(Integer type) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Question> query = session.createQuery("FROM Question WHERE type = :type ORDER BY createTime DESC", Question.class);
            query.setParameter("type", type);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<Question> findByDifficulty(String difficulty) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Question> query = session.createQuery("FROM Question WHERE difficulty = :difficulty ORDER BY createTime DESC", Question.class);
            query.setParameter("difficulty", difficulty);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<Question> findBySubject(String subject) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Question> query = session.createQuery("FROM Question WHERE subject = :subject ORDER BY createTime DESC", Question.class);
            query.setParameter("subject", subject);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<Question> findByKnowledge(String knowledge) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Question> query = session.createQuery("FROM Question WHERE knowledge = :knowledge ORDER BY createTime DESC", Question.class);
            query.setParameter("knowledge", knowledge);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<Question> findByConditions(Integer type, String difficulty, String subject, String knowledge) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            StringBuilder hql = new StringBuilder("FROM Question WHERE 1=1");
            if (type != null) {
                hql.append(" AND type = :type");
            }
            if (difficulty != null) {
                hql.append(" AND difficulty = :difficulty");
            }
            if (subject != null && !subject.isEmpty()) {
                hql.append(" AND subject = :subject");
            }
            if (knowledge != null && !knowledge.isEmpty()) {
                hql.append(" AND knowledge = :knowledge");
            }
            hql.append(" ORDER BY createTime DESC");
            
            Query<Question> query = session.createQuery(hql.toString(), Question.class);
            if (type != null) {
                query.setParameter("type", type);
            }
            if (difficulty != null) {
                query.setParameter("difficulty", difficulty);
            }
            if (subject != null && !subject.isEmpty()) {
                query.setParameter("subject", subject);
            }
            if (knowledge != null && !knowledge.isEmpty()) {
                query.setParameter("knowledge", knowledge);
            }
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<Question> findRandomByType(Integer type, int count) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Question> query = session.createQuery("FROM Question WHERE type = :type ORDER BY RAND()", Question.class);
            query.setParameter("type", type);
            query.setMaxResults(count);
            return query.list();
        } finally {
            session.close();
        }
    }
    
    @Override
    public long count() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Long> query = session.createQuery("SELECT COUNT(*) FROM Question", Long.class);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }
}