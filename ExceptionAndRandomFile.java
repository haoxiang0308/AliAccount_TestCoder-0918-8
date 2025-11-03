import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionAndRandomFile {
    
    public static void main(String[] args) {
        try {
            // Lançando uma exceção para demonstração
            throw new IllegalArgumentException("Esta é uma exceção de exemplo");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            String chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
            StringBuilder fileName = new StringBuilder();
            Random random = new Random();
            
            // Nome com 10 caracteres aleatórios
            for (int i = 0; i < 10; i++) {
                fileName.append(chars.charAt(random.nextInt(chars.length())));
            }
            
            // Adicionando extensão .txt
            fileName.append(".txt");
            
            String randomFileName = fileName.toString();
            System.out.println("Salvando conteúdo em: " + randomFileName);
            
            // Salvando a mensagem da exceção no arquivo com nome aleatório
            try (FileWriter writer = new FileWriter(randomFileName)) {
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("Timestamp: " + System.currentTimeMillis() + "\n");
                writer.write("StackTrace:\n");
                
                // Escrevendo o stack trace no arquivo
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                System.out.println("Conteúdo salvo com sucesso no arquivo " + randomFileName);
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
}