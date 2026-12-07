package calculator;

import calculator.swing.SwingCalculator;
import calculator.web.WebCalculator;

public final class Main {

    public static void main(String[] args) throws Exception {
        String mode = args.length > 0 ? args[0] : "swing";
        switch (mode) {
            case "swing" -> SwingCalculator.main(new String[0]);
            case "web" -> WebCalculator.main(args);
            default -> {
                System.err.println("Usage: java calculator.Main [swing|web] [--port=8080]");
                System.exit(1);
            }
        }
    }
}
