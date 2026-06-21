package com.exam.dao;

import com.exam.entity.Exam;
import com.exam.entity.User;
import org.hibernate.Session;
import org.hibernate.query.Query;

import java.util.List;

public class ExamDAO extends BaseDAO<Exam> {

    @SuppressWarnings("unchecked")
    public List<Exam> findByStatus(String status) {
        Session session = getSession();
        try {
            Query<Exam> query = session.createQuery("from Exam where status = :status order by startTime desc");
            query.setParameter("status", status);
            return query.list();
        } finally {
            session.close();
        }
    }

    @SuppressWarnings("unchecked")
    public List<Exam> findByCreator(Long creatorId) {
        Session session = getSession();
        try {
            Query<Exam> query = session.createQuery("from Exam where createdBy = :createdBy order by startTime desc");
            query.setParameter("createdBy", creatorId);
            return query.list();
        } finally {
            session.close();
        }
    }

    @SuppressWarnings("unchecked")
    public List<Exam> findAvailableExamsForStudent(User student) {
        Session session = getSession();
        try {
            String hql = "from Exam e where e.status = 'ongoing' order by e.startTime";
            Query<Exam> query = session.createQuery(hql);
            return query.list();
        } finally {
            session.close();
        }
    }

    @SuppressWarnings("unchecked")
    public List<Exam> findByPaper(Long paperId) {
        Session session = getSession();
        try {
            Query<Exam> query = session.createQuery("from Exam where paper.id = :paperId order by startTime desc");
            query.setParameter("paperId", paperId);
            return query.list();
        } finally {
            session.close();
        }
    }

    public Exam findWithPaper(Long examId) {
        Session session = getSession();
        try {
            Exam exam = session.get(Exam.class, examId);
            if (exam != null && exam.getPaper() != null) {
                // 延迟加载关联数据
                exam.getPaper().getPaperQuestions().size();
            }
            return exam;
        } finally {
            session.close();
        }
    }
}