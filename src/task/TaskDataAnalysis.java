// في مجلد task، أنشئ ملف TaskDataAnalysis.java
package task;

public class TaskDataAnalysis extends TaskImpl {
    @Override
    public void execute() {
        try {
            String[] data = input.split(",");
            int sum = 0, max = Integer.MIN_VALUE, min = Integer.MAX_VALUE;

            for (String item : data) {
                int num = Integer.parseInt(item.trim());
                sum += num;
                if (num > max) max = num;
                if (num < min) min = num;
            }
            double avg = (double) sum / data.length;

            result = String.format("Sum: %d, Avg: %.2f, Max: %d, Min: %d",
                    sum, avg, max, min);
        } catch (Exception e) {
            result = "Error: " + e.getMessage();
        }
    }
}