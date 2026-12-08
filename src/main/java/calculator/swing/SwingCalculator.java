package calculator.swing;

import calculator.core.Calculator;
import calculator.core.Calculator.Operator;

import javax.swing.BorderFactory;
import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JPanel;
import javax.swing.JTextField;
import javax.swing.SwingConstants;
import javax.swing.UIManager;
import java.awt.BorderLayout;
import java.awt.Color;
import java.awt.Dimension;
import java.awt.Font;
import java.awt.GridLayout;
import java.awt.event.WindowAdapter;
import java.awt.event.WindowEvent;

public final class SwingCalculator {

    private final Calculator calculator = new Calculator();
    private final JTextField display = new JTextField("0");

    public static void main(String[] args) {
        new SwingCalculator().show();
    }

    public void show() {
        try {
            UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName());
        } catch (Exception ignored) {
        }

        JFrame frame = new JFrame("Calculator");
        frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        frame.setContentPane(buildUi());
        frame.setSize(320, 440);
        frame.setMinimumSize(new Dimension(280, 400));
        frame.setLocationRelativeTo(null);
        frame.setVisible(true);
    }

    private JPanel buildUi() {
        JPanel panel = new JPanel(new BorderLayout(8, 8));
        panel.setBorder(BorderFactory.createEmptyBorder(10, 10, 10, 10));

        display.setName("display");
        display.setEditable(false);
        display.setHorizontalAlignment(SwingConstants.RIGHT);
        display.setFont(new Font(Font.SANS_SERIF, Font.PLAIN, 28));
        display.setBackground(Color.WHITE);
        display.setBorder(BorderFactory.createCompoundBorder(
                BorderFactory.createLineBorder(Color.GRAY),
                BorderFactory.createEmptyBorder(6, 6, 6, 6)));

        JPanel keypad = new JPanel(new GridLayout(4, 4, 6, 6));
        keypad.add(button("7", e -> digit('7')));
        keypad.add(button("8", e -> digit('8')));
        keypad.add(button("9", e -> digit('9')));
        keypad.add(button("/", e -> operator(Operator.DIVIDE)));

        keypad.add(button("4", e -> digit('4')));
        keypad.add(button("5", e -> digit('5')));
        keypad.add(button("6", e -> digit('6')));
        keypad.add(button("*", e -> operator(Operator.MULTIPLY)));

        keypad.add(button("1", e -> digit('1')));
        keypad.add(button("2", e -> digit('2')));
        keypad.add(button("3", e -> digit('3')));
        keypad.add(button("-", e -> operator(Operator.SUBTRACT)));

        keypad.add(button("0", e -> digit('0')));
        keypad.add(button(".", e -> decimalSeparator()));
        keypad.add(button("=", e -> equals()));
        keypad.add(button("+", e -> operator(Operator.ADD)));

        JPanel utilityRow = new JPanel(new GridLayout(1, 2, 6, 6));
        utilityRow.add(button("C", e -> clear()));
        utilityRow.add(button("\u221A", e -> sqrt()));

        panel.add(display, BorderLayout.NORTH);
        panel.add(keypad, BorderLayout.CENTER);
        panel.add(utilityRow, BorderLayout.SOUTH);
        return panel;
    }

    private void digit(char digit) {
        calculator.digit(digit);
        refresh();
    }

    private void decimalSeparator() {
        calculator.decimalSeparator();
        refresh();
    }

    private void operator(Operator operator) {
        calculator.setOperator(operator);
        refresh();
    }

    private void sqrt() {
        calculator.sqrt();
        refresh();
    }

    private void equals() {
        calculator.equals();
        refresh();
    }

    private void clear() {
        calculator.clear();
        refresh();
    }

    private void refresh() {
        display.setText(calculator.display());
        display.setForeground(calculator.hasError() ? Color.RED : Color.BLACK);
    }

    private JButton button(String label, java.awt.event.ActionListener action) {
        JButton button = new JButton(label);
        button.setName("button_" + label);
        button.setFont(new Font(Font.SANS_SERIF, Font.PLAIN, 18));
        button.setFocusPainted(false);
        button.addActionListener(action);
        return button;
    }
}
