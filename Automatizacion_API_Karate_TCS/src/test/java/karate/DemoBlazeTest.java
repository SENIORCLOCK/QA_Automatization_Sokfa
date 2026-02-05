package karate;

import com.intuit.karate.junit5.Karate;

public class DemoBlazeTest {

    @Karate.Test
    Karate testAll() {
        return Karate.run("demoblaze/signup_login.feature").relativeTo(getClass());
    }
}