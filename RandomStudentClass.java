public class RandomStudentClass {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private double gpa;
    private String major;

    // 构造函数
    public RandomStudentClass() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.gpa = 0.0;
        this.major = "";
    }

    public RandomStudentClass(String name, int age, String studentId, double gpa, String major) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
        this.major = major;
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

    public double getGpa() {
        return gpa;
    }

    public String getMajor() {
        return major;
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

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    public void setMajor(String major) {
        this.major = major;
    }

    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
        System.out.println("专业: " + major);
    }

    // 判断学生是否优秀的方法
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    // 计算与另一个GPA的差值
    public double calculateGpaDifference(double otherGpa) {
        return Math.abs(this.gpa - otherGpa);
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "RandomStudentClass{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", gpa=" + gpa +
                ", major='" + major + '\'' +
                '}';
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        RandomStudentClass student1 = new RandomStudentClass("张三", 20, "2021001", 3.8, "计算机科学");
        RandomStudentClass student2 = new RandomStudentClass();

        // 设置第二个学生的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setGpa(3.2);
        student2.setMajor("数学");

        // 显示学生信息
        student1.displayInfo();
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println();

        student2.displayInfo();
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
        System.out.println();

        // 计算GPA差值
        double gpaDiff = student1.calculateGpaDifference(student2.getGpa());
        System.out.println(student1.getName() + "和" + student2.getName() + "的GPA差值为: " + gpaDiff);

        // 使用toString方法
        System.out.println("\n使用toString方法:");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}