package pck;

import java.sql.Date;

public class Batch {
    private int id;
    private String batchName;
    private String course;
    private Date startDate;
    private Date endDate;

    public Batch() {
    }

    public Batch(int id, String batchName, String course, Date startDate, Date endDate) {
        this.id = id;
        this.batchName = batchName;
        this.course = course;
        this.startDate = startDate;
        this.endDate = endDate;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getBatchName() {
        return batchName;
    }

    public void setBatchName(String batchName) {
        this.batchName = batchName;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }
}
