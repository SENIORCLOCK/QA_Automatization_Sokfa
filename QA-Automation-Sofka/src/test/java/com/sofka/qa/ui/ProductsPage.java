package com.sofka.qa.ui;

import net.serenitybdd.screenplay.targets.Target;
import org.openqa.selenium.By;

public class ProductsPage {

    public static final Target ADD_BACKPACK = Target.the("botón agregar backpack")
            .located(By.id("add-to-cart-sauce-labs-backpack"));

    public static final Target ADD_BIKE_LIGHT = Target.the("botón agregar bike light")
            .located(By.id("add-to-cart-sauce-labs-bike-light"));

    public static final Target CART_ICON = Target.the("icono del carrito")
            .located(By.id("shopping_cart_container"));
}
