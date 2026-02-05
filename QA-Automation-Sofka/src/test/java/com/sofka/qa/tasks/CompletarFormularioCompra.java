package com.sofka.qa.tasks;

import com.sofka.qa.ui.CheckoutInformationPage;
import net.serenitybdd.screenplay.Actor;
import net.serenitybdd.screenplay.Task;
import net.serenitybdd.screenplay.actions.Enter;
import net.serenitybdd.screenplay.actions.Click;

import static net.serenitybdd.screenplay.Tasks.instrumented;

public class CompletarFormularioCompra implements Task {

    public static CompletarFormularioCompra conDatos() {
        return instrumented(CompletarFormularioCompra.class);
    }

    @Override
    public <T extends Actor> void performAs(T actor) {
        actor.attemptsTo(
                Enter.theValue("Jose").into(CheckoutInformationPage.FIRST_NAME),
                Enter.theValue("Macas").into(CheckoutInformationPage.LAST_NAME),
                Enter.theValue("170101").into(CheckoutInformationPage.POSTAL_CODE),
                Click.on(CheckoutInformationPage.CONTINUE_BUTTON));
    }
}
