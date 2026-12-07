package calculator.web;

import calculator.core.Calculator;
import calculator.core.Calculator.Operator;
import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.Executors;

public final class WebCalculator {

    private final Calculator calculator = new Calculator();

    public static void main(String[] args) throws IOException {
        int port = 8080;
        if (args.length >= 2 && args[1].startsWith("--port=")) {
            port = Integer.parseInt(args[1].substring("--port=".length()));
        }
        new WebCalculator().start(port);
    }

    public void start(int port) throws IOException {
        HttpServer server = HttpServer.create(new InetSocketAddress("localhost", port), 0);
        server.createContext("/", this::handleIndex);
        server.createContext("/api", this::handleApi);
        server.setExecutor(Executors.newFixedThreadPool(4));
        server.start();
        System.out.println("Calculator web app running at http://localhost:" + port);
    }

    private void handleIndex(HttpExchange exchange) throws IOException {
        if (!"GET".equals(exchange.getRequestMethod())) {
            respond(exchange, 405, "Method Not Allowed");
            return;
        }
        try (InputStream in = WebCalculator.class.getResourceAsStream("/web/index.html")) {
            if (in == null) {
                respond(exchange, 500, "index.html not found");
                return;
            }
            byte[] body = in.readAllBytes();
            exchange.getResponseHeaders().set("Content-Type", "text/html; charset=utf-8");
            exchange.sendResponseHeaders(200, body.length);
            try (OutputStream out = exchange.getResponseBody()) {
                out.write(body);
            }
        }
    }

    private void handleApi(HttpExchange exchange) throws IOException {
        if (!"POST".equals(exchange.getRequestMethod())) {
            respond(exchange, 405, "Method Not Allowed");
            return;
        }
        String command = new String(exchange.getRequestBody().readAllBytes(), StandardCharsets.UTF_8).trim();
        String result = apply(command);
        respond(exchange, 200, result);
    }

    private synchronized String apply(String command) {
        try {
            if (command.startsWith("digit:")) {
                char digit = command.substring("digit:".length()).charAt(0);
                calculator.digit(digit);
            } else if (command.equals("decimal")) {
                calculator.decimalSeparator();
            } else if (command.startsWith("op:")) {
                calculator.setOperator(Operator.fromSymbol(command.substring("op:".length())));
            } else if (command.equals("sqrt")) {
                calculator.sqrt();
            } else if (command.equals("equals")) {
                calculator.equals();
            } else if (command.equals("clear")) {
                calculator.clear();
            } else {
                return "Unknown command: " + command;
            }
            return calculator.display();
        } catch (RuntimeException e) {
            return "Error: " + e.getMessage();
        }
    }

    private void respond(HttpExchange exchange, int status, String body) throws IOException {
        byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
        exchange.getResponseHeaders().set("Content-Type", "text/plain; charset=utf-8");
        exchange.sendResponseHeaders(status, bytes.length);
        try (OutputStream out = exchange.getResponseBody()) {
            out.write(bytes);
        }
    }
}
