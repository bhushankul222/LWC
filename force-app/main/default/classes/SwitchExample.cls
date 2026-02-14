public class SwitchExample {

    public static Integer m1(Integer a, Integer b, String operation) {
        switch on operation {
            when 'addition' {
                return a + b;
            }
            when 'subtraction' {
                return a - b;
            }
            when 'multiplication' {
                return a * b;
            }
            when 'division' {
                if (b != 0) {
                    return a / b;
                } else {
                    return null; // Or throw an exception
                }
            }
            when else {
                return null; // Invalid operation
            }
        }
    }
}