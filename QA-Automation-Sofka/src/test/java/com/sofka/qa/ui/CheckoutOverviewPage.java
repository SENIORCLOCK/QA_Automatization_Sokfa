package com.sofka.qa.ui;

import net.serenitybdd.screenplay.targets.Target;
import org.openqa.selenium.By;

public class CheckoutOverviewPage {

        public static final Target FINISH_BUTTON = Target.the("botón finish")
                        .located(By.id("finish"));
}
