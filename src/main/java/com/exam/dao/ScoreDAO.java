package com.exam.dao;

import com.exam.entity.Exam;
import com.exam.entity.Score;
import com.exam.entity.User;
import org.hibernate.Session;
import org.hibernate.query.Query;

import java.util.List;

public class ScoreDAO extends BaseDAO<Score> {

    @SuppressWarnings("unchecked")
    public List<Score> findByStudent(Long studentId) {
        Session session = getSession();
        try {
            Query<Score> query = session.createQuery("from Score s left join fetch s.exam where s.student.id = :studentId order by s.submitTime desc");
            query.setParameter("studentId", studentId);
            return query.list();
        } finally {
            session.close();
        }
    }

    @SuppressWarnings("unchecked")
    public List<Score> findByExam(Long examId) {
        Session session = getSession();
        try {
            Query<Score> query = session.createQuery("from Score s left join fetch s.student where s.exam.id = :examId order by s.totalScore desc");
            query.setParameter("examId", examId);
            return query.list();
        } finally {
            session.close();
        }
    }

    public Score findByExamAndStudent(Long examId, Long studentId) {
        Session session = getSession();
        try {
            Query<Score> query = session.createQuery("from Score where exam.id = :examId and student.id = :studentId");
            query.setParameter("examId", examId);
            query.setParameter("studentId", studentId);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }

    public ScoreStatistics getStatistics(Long examId) {
        Session session = getSession();
        try {
            String hql = "select min(s.totalScore), max(s.totalScore), avg(s.totalScore), count(s.id) from Score s where s.exam.id = :examId and s.status = 'graded'";
            Query<Object[]> query = session.createQuery(hql);
            query.setParameter("examId", examId);
            
            Object[] result = query.uniqueResult();
            if (result == null) {
                return new ScoreStatistics();
            }
            
            ScoreStatistics stats = new ScoreStatistics();
            stats.setMinScore(result[0] != null ? ((Number) result[0]).intValue() : 0);
            stats.setMaxScore(result[1] != null ? ((Number) result[1]).intValue() : 0);
            stats.setAvgScore(result[2] != null ? ((Number) result[2]).doubleValue() : 0.0);
            stats.setTotalCount(result[3] != null ? ((Number) result[3]).intValue() : 0);
            
            long passCount = countByExamAndScoreRange(examId, 60, Integer.MAX_VALUE);
            stats.setPassCount((int) passCount);
            stats.setPassRate(stats.getTotalCount() > 0 ? (passCount * 100.0 / stats.getTotalCount()) : 0.0);
            
            return stats;
        } finally {
            session.close();
        }
    }

    private long countByExamAndScoreRange(Long examId, int minScore, int maxScore) {
        Session session = getSession();
        try {
            String hql = "select count(*) from Score s where s.exam.id = :examId and s.totalScore >= :minScore and s.totalScore <= :maxScore and s.status = 'graded'";
            Query<Long> query = session.createQuery(hql, Long.class);
            query.setParameter("examId", examId);
            query.setParameter("minScore", minScore);
            query.setParameter("maxScore", maxScore);
            return query.uniqueResult();
        } finally {
            session.close();
        }
    }

    public int[] getScoreDistribution(Long examId) {
        int[] distribution = new int[5];
        distribution[0] = (int) countByExamAndScoreRange(examId, 0, 59);
        distribution[1] = (int) countByExamAndScoreRange(examId, 60, 69);
        distribution[2] = (int) countByExamAndScoreRange(examId, 70, 79);
        distribution[3] = (int) countByExamAndScoreRange(examId, 80, 89);
        distribution[4] = (int) countByExamAndScoreRange(examId, 90, 100);
        return distribution;
    }

    public static class ScoreStatistics {
        private int minScore;
        private int maxScore;
        private double avgScore;
        private int totalCount;
        private int passCount;
        private double passRate;

        public int getMinScore() {
            return minScore;
        }

        public void setMinScore(int minScore) {
            this.minScore = minScore;
        }

        public int getMaxScore() {
            return maxScore;
        }

        public void setMaxScore(int maxScore) {
            this.maxScore = maxScore;
        }

        public double getAvgScore() {
            return avgScore;
        }

        public void setAvgScore(double avgScore) {
            this.avgScore = avgScore;
        }

        public int getTotalCount() {
            return totalCount;
        }

        public void setTotalCount(int totalCount) {
            this.totalCount = totalCount;
        }

        public int getPassCount() {
            return passCount;
        }

        public void setPassCount(int passCount) {
            this.passCount = passCount;
        }

        public double getPassRate() {
            return passRate;
        }

        public void setPassRate(double passRate) {
            this.passRate = passRate;
        }
    }
}