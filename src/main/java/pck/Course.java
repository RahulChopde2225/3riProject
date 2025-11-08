package pck;

public class Course {
    private int id;
    private String course_name;
    private String duration;
    private double fees;
    private String description;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCourse_name() { return course_name; }
    public void setCourse_name(String course_name) { this.course_name = course_name; }

    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }

    public double getFees() { return fees; }
    public void setFees(double fees) { this.fees = fees; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
