package bdd;

import com.intuit.karate.junit5.Karate;

public class TestRunner {
    @Karate.Test
    Karate testOrder() {
        return Karate.run("order").relativeTo(getClass());
    }

}
