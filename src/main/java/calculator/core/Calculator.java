package calculator.core;

import java.math.BigDecimal;
import java.math.MathContext;
import java.math.RoundingMode;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
import java.util.Locale;

public final class Calculator {

    public enum Operator {
        ADD("+"), SUBTRACT("-"), MULTIPLY("*"), DIVIDE("/");

        private final String symbol;

        Operator(String symbol) {
            this.symbol = symbol;
        }

        public String symbol() {
            return symbol;
        }

        public static Operator fromSymbol(String symbol) {
            for (Operator op : values()) {
                if (op.symbol.equals(symbol)) {
                    return op;
                }
            }
            throw new IllegalArgumentException("Unknown operator: " + symbol);
        }
    }

    private static final MathContext MC = new MathContext(20, RoundingMode.HALF_UP);
    private static final int DISPLAY_SCALE = 12;

    private BigDecimal accumulator = BigDecimal.ZERO;
    private Operator pendingOperator;
    private BigDecimal lastOperand;
    private boolean lastActionWasEquals;
    private boolean startNewNumber = true;
    /** true once a digit or the decimal separator has been typed for the operand under construction */
    private boolean operandStarted;
    private StringBuilder currentInput = new StringBuilder("0");
    private String errorState;

    public void digit(char digit) {
        if (digit < '0' || digit > '9') {
            throw new IllegalArgumentException("Not a digit: " + digit);
        }
        if (errorState != null) {
            clear();
        }
        if (startNewNumber) {
            currentInput = new StringBuilder();
            startNewNumber = false;
        }
        if (currentInput.toString().equals("0")) {
            currentInput.setLength(0);
        }
        if (currentInput.toString().equals("-0")) {
            currentInput.setLength(1);
        }
        if (currentInput.length() < 15) {
            currentInput.append(digit);
        }
        operandStarted = true;
    }

    public void decimalSeparator() {
        if (errorState != null) {
            clear();
        }
        if (startNewNumber) {
            currentInput = new StringBuilder("0");
            startNewNumber = false;
        }
        if (currentInput.indexOf(".") < 0) {
            currentInput.append('.');
        }
        operandStarted = true;
    }

    public void setOperator(Operator operator) {
        if (errorState != null) {
            return;
        }
        if (!operandStarted) {
            String text = currentInput.toString();
            if (operator == Operator.SUBTRACT
                    && (pendingOperator != null || text.equals("0") || text.equals("-0"))) {
                // '-' pressed before any digit of the operand under
                // construction is the SIGN of that operand, not a
                // subtraction: 6 * - 4 = -24. Each further '-' flips the
                // sign, so '--' acts as '+' (4---4 = 0, 15----5 = 20). At
                // the start of a calculation it makes the first operand
                // negative (-16 * --4 = -64).
                negateInput();
                return;
            }
            if (pendingOperator != null) {
                // '+', '*', '/' (or a '-' that cannot be a sign) while the
                // operand has not been started: replace the pending operator
                // and drop a pending sign (6 * - + 3 = 9, same as 6 + 3)
                pendingOperator = operator;
                startNewNumber = true;
                lastActionWasEquals = false;
                currentInput = new StringBuilder(format(accumulator));
                return;
            }
            // no pending operator and no operand started (e.g. right after
            // '='): classic behaviour — the operator continues the chain
            // (6 * 4 = - 2 = 22)
        }
        BigDecimal operand = currentValue();
        if (pendingOperator != null && !startNewNumber) {
            operand = apply(pendingOperator, accumulator, operand);
            if (operand == null) {
                return;
            }
        }
        accumulator = operand;
        pendingOperator = operator;
        startNewNumber = true;
        lastActionWasEquals = false;
        operandStarted = false;
        currentInput = new StringBuilder(format(accumulator));
    }

    public void sqrt() {
        if (errorState != null) {
            return;
        }
        BigDecimal value = currentValue();
        if (value.signum() < 0) {
            errorState = "Error";
            currentInput = new StringBuilder("Error");
            startNewNumber = true;
            return;
        }
        BigDecimal result = value.sqrt(MC);
        currentInput = new StringBuilder(format(result));
        startNewNumber = true;
        lastActionWasEquals = false;
        operandStarted = false;
    }

    public void equals() {
        if (errorState != null) {
            return;
        }
        BigDecimal result;
        if (lastActionWasEquals) {
            result = apply(pendingOperator, currentValue(), lastOperand);
        } else {
            lastOperand = currentValue();
            result = apply(pendingOperator, accumulator, lastOperand);
        }
        if (result == null) {
            return;
        }
        accumulator = result;
        lastActionWasEquals = true;
        startNewNumber = true;
        currentInput = new StringBuilder(format(result));
    }

    public void clear() {
        accumulator = BigDecimal.ZERO;
        pendingOperator = null;
        lastOperand = null;
        lastActionWasEquals = false;
        startNewNumber = true;
        operandStarted = false;
        currentInput = new StringBuilder("0");
        errorState = null;
    }

    public String display() {
        if (errorState != null) {
            return errorState;
        }
        // While a number is being typed it is shown exactly as typed
        // ("-123.3328000", "12.0000", "-0", "5."). Once the number is
        // finished — an operator, '=' or sqrt was pressed — the buffer is
        // replaced with the formatted value ("-123.3328", "12"), so showing
        // the raw buffer gives formatted output at exactly the right moments.
        return currentInput.toString();
    }

    public boolean hasError() {
        return errorState != null;
    }

    /**
     * Toggles the sign of the operand being entered. Called only while the
     * operand has not been started, where the display is a placeholder
     * (stale accumulator value, or an already-toggled "0"/"-0") — the buffer
     * is reset to the canonical form with the flipped sign so subsequently
     * typed digits attach to the new operand, not to the placeholder. The
     * sign of a stale placeholder is deliberately irrelevant.
     */
    private void negateInput() {
        String text = currentInput.toString();
        if (text.equals("-0")) {
            currentInput = new StringBuilder("0");
        } else {
            // "0", or a stale placeholder such as "6" or "-24"
            currentInput = new StringBuilder("-0");
        }
        startNewNumber = false;
    }

    private BigDecimal currentValue() {
        if (errorState != null) {
            return BigDecimal.ZERO;
        }
        String text = currentInput.toString();
        try {
            return new BigDecimal(text.isEmpty() ? "0" : text);
        } catch (NumberFormatException e) {
            return BigDecimal.ZERO;
        }
    }

    private BigDecimal apply(Operator operator, BigDecimal left, BigDecimal right) {
        if (operator == null) {
            return right;
        }
        BigDecimal result;
        switch (operator) {
            case ADD -> result = left.add(right);
            case SUBTRACT -> result = left.subtract(right);
            case MULTIPLY -> result = left.multiply(right);
            case DIVIDE -> {
                if (right.signum() == 0) {
                    errorState = "Error";
                    currentInput = new StringBuilder("Error");
                    startNewNumber = true;
                    pendingOperator = null;
                    return null;
                }
                result = left.divide(right, MC);
            }
            default -> throw new IllegalStateException();
        }
        pendingOperator = null;
        return result;
    }

    private String format(BigDecimal value) {
        BigDecimal rounded = value.round(MC).stripTrailingZeros();
        if (rounded.signum() == 0) {
            rounded = BigDecimal.ZERO;
        }
        DecimalFormatSymbols symbols = new DecimalFormatSymbols(Locale.US);
        DecimalFormat format = new DecimalFormat("0.##########E0#;-0.##########E0#", symbols);
        BigDecimal abs = rounded.abs();
        if (abs.compareTo(BigDecimal.valueOf(1e12)) >= 0 || (abs.signum() > 0 && abs.compareTo(BigDecimal.valueOf(1e-9)) < 0)) {
            return format.format(rounded);
        }
        if (rounded.scale() > DISPLAY_SCALE) {
            rounded = rounded.setScale(DISPLAY_SCALE, RoundingMode.HALF_UP).stripTrailingZeros();
        }
        return rounded.toPlainString();
    }
}
