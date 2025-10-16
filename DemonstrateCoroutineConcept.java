import java.io.File;
import java.util.Random;

public class DemonstrateCoroutineConcept {
    
    // 模拟协程中的异步网络请求
    public static String performNetworkRequest() throws InterruptedException {
        System.out.println("发起网络请求...");
        
        // 模拟网络延迟
        Thread.sleep(1000);
        
        // 模拟从网络获取的数据
        String response = "{\n" +
                "    \"status\": \"success\",\n" +
                "    \"data\": {\n" +
                "        \"message\": \"Hello from network request!\",\n" +
                "        \"timestamp\": \"" + System.currentTimeMillis() + "\",\n" +
                "        \"userId\": " + (1000 + new Random().nextInt(9000)) + "\n" +
                "    }\n" +
                "}";
        
        System.out.println("收到响应");
        return response;
    }

    // 生成随机文件名
    public static String generateRandomFileName(String extension) {
        Random random = new Random();
        String fileName = "NetworkResult_" + System.currentTimeMillis() + "_" + random.nextInt(1000);
        return fileName + "." + extension;
    }

    // 将内容保存到文件
    public static String saveToFile(String content, String directory) throws Exception {
        String fileName = generateRandomFileName("kt");
        String filePath = directory + "/" + fileName;
        File file = new File(filePath);
        java.nio.file.Files.write(file.toPath(), content.getBytes());
        System.out.println("文件已保存到: " + filePath);
        return filePath;
    }

    public static void main(String[] args) {
        try {
            System.out.println("开始网络请求...");
            String result = performNetworkRequest();
            
            System.out.println("保存结果到文件...");
            String filePath = saveToFile(result, "/workspace");
            
            System.out.println("操作完成！结果已保存到: " + filePath);
        } catch (Exception e) {
            System.out.println("发生错误: " + e.getMessage());
            e.printStackTrace();
        }
    }
}