import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@RestController
@SpringBootApplication
public class Controller01439 {

    @GetMapping("/hello")
    public String getHello() {
        return "Hello, World!";
    }
    
    @GetMapping("/api/data")
    public String getData() {
        return "{\"message\": \"Sample data from Spring Boot controller\"}";
    }

    public static void main(String[] args) {
        SpringApplication.run(Controller01439.class, args);
    }
}