import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class RandomController {

    @GetMapping("/greet")
    public String greet() {
        return "Greetings from Spring Boot!";
    }
}
