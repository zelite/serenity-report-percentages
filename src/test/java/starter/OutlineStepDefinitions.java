package starter;

import io.cucumber.java.en.When;

public class OutlineStepDefinitions {

    @When("the value {word} is checked")
    public void theValueIsChecked(String value) {
        if ("fails".equals(value)) {
            throw new AssertionError("expected failure");
        }
    }
}
