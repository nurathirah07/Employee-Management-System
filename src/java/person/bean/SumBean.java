package person.bean;

import java.io.Serializable;

public class SumBean implements Serializable {
    private int totalSum = 0;

    public int add(int num1, int num2) {
        int result = num1 + num2;
        totalSum += result;
        return result;
    }

    public int getTotalSum() {
        return totalSum;
    }

    public void reset() {
        totalSum = 0;
    }
}

