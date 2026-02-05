package com.sofka.qa.tasks;

import com.sofka.qa.ui.ProductsPage;
import net.serenitybdd.screenplay.Actor;
import net.serenitybdd.screenplay.Task;
import net.serenitybdd.screenplay.actions.Click;

import static net.serenitybdd.screenplay.Tasks.instrumented;

public class AgregarProductos implements Task {

    public static AgregarProductos alCarrito() {
        return instrumented(AgregarProductos.class);
    }

    @Override
    public <T extends Actor> void performAs(T actor) {
        actor.attemptsTo(
                Click.on(ProductsPage.ADD_BACKPACK),
                Click.on(ProductsPage.ADD_BIKE_LIGHT),
                Click.on(ProductsPage.CART_ICON));
    }
}
