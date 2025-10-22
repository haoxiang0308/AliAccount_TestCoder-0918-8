public class Student {
    // 学生信息属性
    private String studentId;
    private String name;
    private int age;
    private String major;
    private double gpa;

    // 构造函数
    public Student(String studentId, String name, int age, String major, double gpa) {
        this.studentId = studentId;
        this.name = name;
        this.age = age;
        this.major = major;
        this.gpa = gpa;
    }

    // Getter方法
    public String getStudentId() {
        return studentId;
    }

    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    // 自定义方法
    public void displayStudentInfo() {
        System.out.println("学生信息:");
        System.out.println("学号: " + studentId);
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }

    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    public int getGraduationYear(int currentYear) {
        // 假设学生需要4年毕业
        return currentYear + 4;
    }

    public String getAcademicLevel() {
        if (gpa >= 3.7) {
            return "优秀";
        } else if (gpa >= 3.0) {
            return "良好";
        } else if (gpa >= 2.0) {
            return "及格";
        } else {
            return "不及格";
        }
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "studentId='" + studentId + '\'' +
                ", name='" + name + '\'' +
                ", age=" + age +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Student student = (Student) obj;
        return studentId.equals(student.studentId);
    }

    // 重写hashCode方法
    @Override
    public int hashCode() {
        return studentId.hashCode();
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("2023001", "张三", 20, "计算机科学", 3.8);
        Student student2 = new Student("2023002", "李四", 19, "数学", 3.2);

        // 显示学生信息
        student1.displayStudentInfo();
        System.out.println();

        student2.displayStudentInfo();
        System.out.println();

        // 测试其他方法
        System.out.println(student1.getName() + " 是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println(student2.getName() + " 的学术等级: " + student2.getAcademicLevel());
        System.out.println(student1.getName() + " 的预计毕业年份: " + student1.getGraduationYear(2023));

        // 测试toString方法
        System.out.println("\n使用toString方法:");
        System.out.println(student1);
        System.out.println(student2);
    }
}