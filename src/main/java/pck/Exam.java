package pck;

public class Exam {
    private int id;
    private String examName;
    private String moduleName;
    private String date; // store as String here for simplicity (JSP -> SQL uses Date)
    private String time;
    private String examiner;

    public Exam() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getExamName() { return examName; }
    public void setExamName(String examName) { this.examName = examName; }

    public String getModuleName() { return moduleName; }
    public void setModuleName(String moduleName) { this.moduleName = moduleName; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getTime() { return time; }
    public void setTime(String time) { this.time = time; }

    public String getExaminer() { return examiner; }
    public void setExaminer(String examiner) { this.examiner = examiner; }
}
