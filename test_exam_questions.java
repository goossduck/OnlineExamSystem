import com.exam.dao.ExamDAO;
import com.exam.entity.Exam;
import com.exam.entity.Paper;
import com.exam.entity.PaperQuestion;
import com.exam.entity.Question;

public class test_exam_questions {
    public static void main(String[] args) {
        System.out.println("========== 测试考试题目查看功能 ==========");
        
        try {
            ExamDAO examDAO = new ExamDAO();
            
            // 测试查询考试及试卷题目
            Exam exam = examDAO.findWithPaper(1L);
            
            if (exam == null) {
                System.out.println("❌ 未找到考试ID=1");
                return;
            }
            
            System.out.println("✅ 找到考试: " + exam.getTitle());
            
            Paper paper = exam.getPaper();
            if (paper == null) {
                System.out.println("❌ 试卷为空");
                return;
            }
            
            System.out.println("✅ 试卷标题: " + paper.getTitle());
            System.out.println("✅ 试卷科目: " + paper.getSubject());
            System.out.println("✅ 题目总数: " + paper.getQuestionCount());
            System.out.println("✅ 试卷总分: " + paper.getTotalScore());
            
            // 遍历题目
            int questionIndex = 1;
            for (PaperQuestion pq : paper.getPaperQuestions()) {
                Question q = pq.getQuestion();
                
                System.out.println("\n--- 第 " + pq.getQuestionNo() + " 题 ---");
                System.out.println("✅ 题型: " + q.getQuestionTypeDesc());
                System.out.println("✅ 题目内容: " + q.getContent());
                System.out.println("✅ 分值: " + pq.getScore() + "分");
                System.out.println("✅ 难度: " + q.getDifficultyDesc());
                
                // 检查选项（单选题和多选题）
                if (q.getOptions() != null && !q.getOptions().isEmpty()) {
                    System.out.println("✅ 选项:");
                    for (var opt : q.getOptions()) {
                        String isCorrect = opt.getIsCorrect() ? "(正确)" : "";
                        System.out.println("  - " + opt.getOptionLabel() + ". " + opt.getOptionContent() + isCorrect);
                    }
                }
                
                questionIndex++;
            }
            
            System.out.println("\n========== 测试完成 ==========");
            System.out.println("✅ 考试题目查看功能正常！");
            
        } catch (Exception e) {
            System.out.println("❌ 测试失败: " + e.getMessage());
            e.printStackTrace();
        }
    }
}