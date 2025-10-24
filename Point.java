import java.io.PrintWriter;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

// 定义一个类表示坐标点，类似于Scala的样例类
public class Point {
    private final double x;
    private final double y;
    
    public Point(double x, double y) {
        this.x = x;
        this.y = y;
    }
    
    public double getX() {
        return x;
    }
    
    public double getY() {
        return y;
    }
    
    @Override
    public String toString() {
        return String.format("Point(%.2f, %.2f)", x, y);
    }
    
    // 保存到随机命名的文件中
    public void saveToRandomFile() throws IOException {
        Random random = new Random();
        String fileName = "point_file_" + random.nextInt(100000) + ".txt";
        
        try (PrintWriter writer = new PrintWriter(new FileWriter(fileName))) {
            writer.print(this.toString());
        }
        
        System.out.println("坐标点已保存到文件: " + fileName);
        System.out.println("坐标点信息: " + this.toString());
    }
    
    public static void main(String[] args) {
        try {
            Point point = new Point(3.5, 7.2);
            point.saveToRandomFile();
        } catch (IOException e) {
            System.err.println("保存文件时出错: " + e.getMessage());
        }
    }
}