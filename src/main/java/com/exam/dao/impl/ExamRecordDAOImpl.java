package com.exam.dao.impl;

import com.exam.dao.ExamRecordDAO;
import com.exam.entity.ExamRecord;
import com.exam.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.query.Query;

import java.util.List;

public class ExamRecordDAOImpl implements ExamRecordDAO {
    @Override
    public void save(ExamRecord examRecord) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            session.save(examRecord);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void update(ExamRecord examRecord) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            session.update(examRecord);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public ExamRecord findById(Long id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<ExamRecord> query = session.createQuery(
                "FROM ExamRecord er LEFT JOIN FETCH er.answerRecords WHERE er.id = :id", ExamRecord.class);
            query.setParameter("id", id);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }

    @Override
    public List<ExamRecord> findByStudentId(Long studentId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<ExamRecord> query = session.createQuery(
                "FROM ExamRecord er LEFT JOIN FETCH er.paper WHERE er.studentId = :studentId ORDER BY er.startTime DESC", ExamRecord.class);
            query.setParameter("studentId", studentId);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public List<ExamRecord> findByPaperId(Long paperId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<ExamRecord> query = session.createQuery(
                "FROM ExamRecord er LEFT JOIN FETCH er.paper WHERE er.paperId = :paperId ORDER BY er.submitTime DESC", ExamRecord.class);
            query.setParameter("paperId", paperId);
            return query.list();
        } finally {
            session.close();
        }
    }

    @Override
    public ExamRecord findByStudentAndPaper(Long studentId, Long paperId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<ExamRecord> query = session.createQuery(
                "FROM ExamRecord er WHERE er.studentId = :studentId AND er.paperId = :paperId", ExamRecord.class);
            query.setParameter("studentId", studentId);
            query.setParameter("paperId", paperId);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }

    @Override
    public List<ExamRecord> findAll() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<ExamRecord> query = session.createQuery(
                "FROM ExamRecord er LEFT JOIN FETCH er.paper ORDER BY er.startTime DESC", ExamRecord.class);
            return query.list();
        } finally {
            session.close();
        }
    }
    
    @Override
    public long count() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<Long> query = session.createQuery("SELECT COUNT(*) FROM ExamRecord", Long.class);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }
    
    @Override
    public long countRecent(int days) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            // 计算days天前的日期
            java.util.Calendar cal = java.util.Calendar.getInstance();
            cal.add(java.util.Calendar.DAY_OF_YEAR, -days);
            java.util.Date startDate = cal.getTime();
            
            Query<Long> query = session.createQuery(
                "SELECT COUNT(*) FROM ExamRecord er WHERE er.startTime >= :startDate", 
                Long.class);
            query.setParameter("startDate", startDate);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }
}