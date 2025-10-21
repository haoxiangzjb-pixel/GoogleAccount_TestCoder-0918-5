public class TestStudent {
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "2021001", "计算机科学", 3.7);
        Student student2 = new Student();
        
        // 设置第二个学生的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setMajor("数学");
        student2.setGpa(3.2);
        
        // 显示学生信息
        System.out.println("=== 学生1信息 ===");
        student1.displayInfo();
        System.out.println("学术状态: " + student1.getAcademicStatus());
        System.out.println("是否优秀学生: " + student1.isExcellentStudent());
        System.out.println("预计毕业年份: " + student1.getGraduationYear(2023));
        
        System.out.println("\n=== 学生2信息 ===");
        student2.displayInfo();
        System.out.println("学术状态: " + student2.getAcademicStatus());
        System.out.println("是否优秀学生: " + student2.isExcellentStudent());
        System.out.println("预计毕业年份: " + student2.getGraduationYear(2023));
        
        // 使用toString方法
        System.out.println("\n=== 学生信息字符串表示 ===");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}