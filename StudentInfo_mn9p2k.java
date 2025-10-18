/**
 * 学生信息类
 */
public class StudentInfo_mn9p2k {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 无参构造函数
    public StudentInfo_mn9p2k() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // 有参构造函数
    public StudentInfo_mn9p2k(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    // 显示学生信息的方法
    public void displayStudentInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }

    // 判断学生是否为优秀学生（GPA >= 3.5）
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    // 计算学生等级
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "D";
        }
    }

    // 修改学生GPA的方法
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA已更新为: " + newGpa);
        } else {
            System.out.println("无效的GPA值，请输入0.0到4.0之间的数值。");
        }
    }

    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建一个学生对象
        StudentInfo_mn9p2k student1 = new StudentInfo_mn9p2k("张三", 20, "20230001", "计算机科学", 3.8);

        // 显示学生信息
        student1.displayStudentInfo();

        // 检查是否为优秀学生
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());

        // 获取学生等级
        System.out.println("学生等级: " + student1.getGradeLevel());

        // 更新GPA
        student1.updateGpa(3.9);

        System.out.println("\n更新后的信息:");
        student1.displayStudentInfo();

        // 创建另一个学生对象并测试
        StudentInfo_mn9p2k student2 = new StudentInfo_mn9p2k();
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("20230002");
        student2.setMajor("数学");
        student2.setGpa(3.2);

        System.out.println("\n第二个学生的信息:");
        student2.displayStudentInfo();
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
        System.out.println("学生等级: " + student2.getGradeLevel());
    }
}