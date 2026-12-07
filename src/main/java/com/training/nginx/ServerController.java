package com.training.nginx;

import java.time.Instant;
import java.util.Map;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class ServerController {
    @Value("${server.instance-name:local-instance}")
    private String instanceName;

    @GetMapping("/")
    public Map<String, Object> home() {
        return Map.of(
            "message", "Request successfully handled by Spring Boot",
            "instance", instanceName,
            "timestamp", Instant.now().toString()
        );
    }

    @GetMapping("/api/hello")
    public Map<String, String> hello() {
        return Map.of("message", "Hello from " + instanceName, "instance", instanceName);
    }

    @GetMapping("/health")
    public Map<String, String> health() {
        return Map.of("status", "UP", "instance", instanceName);
    }
}
