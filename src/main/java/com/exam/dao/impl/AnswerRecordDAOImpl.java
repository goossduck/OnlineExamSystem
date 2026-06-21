package com.exam.dao.impl;

import com.exam.dao.AnswerRecordDAO;
import com.exam.entity.AnswerRecord;
import com.exam.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.query.Query;

import java.util.List;

public class AnswerRecordDAOImpl implements AnswerRecordDAO {
    @Override
    public void save(AnswerRecord answerRecord) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            session.save(answerRecord);
            session.getTransaction().commit();
        } catch (Exception e) {
            session.getTransaction().rollback();
            throw e;
        } finally {
            session.close();
        }
    }

    @Override
    public void saveAll(List<AnswerRecord> answerRecords) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            session.beginTransaction();
            for (AnswerRecord record : answerRecords) {
                session.save(record);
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
    public List<AnswerRecord> findByExamRecordId(Long examRecordId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query<AnswerRecord> query = session.createQuery(
                "FROM AnswerRecord ar LEFT JOIN FETCH ar.question WHERE ar.examRecordId = :examRecordId", AnswerRecord.class);
            query.setParameter("examRecordId", examRecordId);
            return query.list();
        } finally {
            session.close();
        }
    }
}