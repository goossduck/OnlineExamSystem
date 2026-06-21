package com.exam.dao.impl;

import com.exam.dao.PaperDAO;
import com.exam.entity.Paper;
import com.exam.entity.PaperQuestion;
import com.exam.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.query.Query;

import java.util.Date;
import java.util.List;

public class PaperDAOImpl implements PaperDAO {
    @Override
    public void save(Paper paper) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            
            // 临时保存 paperQuestions 列表，避免级联保存导致 paperId 为 null
            List<PaperQuestion> tempQuestions = paper.getPaperQuestions();
            paper.setPaperQuestions(null);
            
            // 保存试卷
            session.save(paper);
            session.flush();  // 确保 ID 被生成
            
            Long paperId = paper.getId();
            System.out.println("DEBUG: Paper saved with id: " + paperId);
            
            // 手动保存 PaperQuestion（设置正确的 paperId）
            if (tempQuestions != null && !tempQuestions.isEmpty()) {
                System.out.println("DEBUG: Saving " + tempQuestions.size() + " PaperQuestion(s)");
                for (PaperQuestion pq : tempQuestions) {
                    pq.setPaperId(paperId);
                    session.save(pq);
                    System.out.println("DEBUG: Saved PaperQuestion with paperId: " + paperId + ", questionId: " + pq.getQuestionId());
                }
            } else {
                System.out.println("DEBUG: No PaperQuestions to save");
            }
            
            // 恢复 paperQuestions 引用
            paper.setPaperQuestions(tempQuestions);
            
            session.getTransaction().commit();
            System.out.println("DEBUG: Transaction committed successfully");
            
        } catch (Exception e) {
            session.getTransaction().rollback();
            System.out.println("ERROR: Exception occurred while saving paper: " + e.getMessage());
            e.printStackTrace();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void savePaperQuestion(PaperQuestion pq) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            session.save(pq);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void update(Paper paper) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            session.update(paper);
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
            Paper paper = session.get(Paper.class, id);
            if (paper != null) {
                session.delete(paper);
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
    public Paper findById(Long id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Paper paper = session.get(Paper.class, id);
            if (paper != null && paper.getPaperQuestions() != null) {
                // 强制初始化paperQuestions集合及其关联的question属性
                for (PaperQuestion pq : paper.getPaperQuestions()) {
                    // 强制初始化question属性
                    if (pq.getQuestion() != null) {
                        pq.getQuestion().getTitle();
                    }
                }
            }
            return paper;
        } finally {
            session.close();
        }
    }

    @Override
    public List<Paper> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Paper> query = session.createQuery("FROM Paper ORDER BY createTime DESC", Paper.class);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<Paper> findByCreateUser(Long userId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Paper> query = session.createQuery("FROM Paper WHERE createUser = :userId ORDER BY createTime DESC", Paper.class);
            query.setParameter("userId", userId);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<Paper> findAvailableExams(Long studentId, Date now) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            String hql = "FROM Paper p WHERE p.startTime <= :now AND p.endTime >= :now " +
                         "AND NOT EXISTS (SELECT er FROM ExamRecord er WHERE er.paperId = p.id AND er.studentId = :studentId AND er.status = 'done') " +
                         "ORDER BY p.startTime DESC";
            Query<Paper> query = session.createQuery(hql, Paper.class);
            query.setParameter("now", now);
            query.setParameter("studentId", studentId);
            return query.list();
        } finally {
            session.close();
        }
    }
    
    @Override
    public long count() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Long> query = session.createQuery("SELECT COUNT(*) FROM Paper", Long.class);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }
    
    @Override
    public long countPublished() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Date now = new Date();
            Query<Long> query = session.createQuery(
                "SELECT COUNT(*) FROM Paper p WHERE p.startTime <= :now AND p.endTime >= :now", 
                Long.class);
            query.setParameter("now", now);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }
}