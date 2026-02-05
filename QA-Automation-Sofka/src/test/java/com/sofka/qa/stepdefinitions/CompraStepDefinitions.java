package com.sofka.qa.stepdefinitions;

import io.cucumber.java.Before;
import com.sofka.qa.tasks.AgregarProductos;
import com.sofka.qa.tasks.VisualizarCarrito;
import com.sofka.qa.ui.CheckoutCompletePage;
import com.sofka.qa.tasks.CompletarFormularioCompra;
import com.sofka.qa.questions.MensajeConfirmacion;
import com.sofka.qa.tasks.FinalizarCompra;
import static net.serenitybdd.screenplay.matchers.WebElementStateMatchers.isVisible;
import static org.hamcrest.Matchers.containsString;

import static net.serenitybdd.screenplay.GivenWhenThen.seeThat;

import net.serenitybdd.screenplay.abilities.BrowseTheWeb;
import net.serenitybdd.screenplay.actors.OnStage;
import net.serenitybdd.screenplay.actors.OnlineCast;
import net.serenitybdd.screenplay.waits.WaitUntil;
import net.thucydides.core.annotations.Managed;
import static net.serenitybdd.screenplay.actors.OnStage.theActorInTheSpotlight;

import org.openqa.selenium.WebDriver;

import com.sofka.qa.tasks.Autenticarse;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;

public class CompraStepDefinitions {

    @Managed
    WebDriver driver;

    @Before
    public void setUp() {
        OnStage.setTheStage(new OnlineCast());
        OnStage.theActorCalled("Usuario")
                .can(BrowseTheWeb.with(driver));
    }

    @Given("que el usuario se autentica en SauceDemo con credenciales válidas")
    public void queElUsuarioSeAutenticaEnSauceDemoConCredencialesValidas() {
        theActorInTheSpotlight().attemptsTo(
                Autenticarse.conCredenciales("standard_user", "secret_sauce"));
    }

    @When("agrega dos productos al carrito de compras")
    public void agregaDosProductosAlCarritoDeCompras() {
        theActorInTheSpotlight().attemptsTo(
                AgregarProductos.alCarrito());
    }

    @When("visualiza el carrito")
    public void visualizaElCarrito() {
        theActorInTheSpotlight().attemptsTo(
                VisualizarCarrito.yContinuar());
    }

    @And("completa el formulario de compra")
    public void completaFormulario() {
        theActorInTheSpotlight().attemptsTo(
                CompletarFormularioCompra.conDatos(),
                FinalizarCompra.ahora());
    }

    @Then("debería visualizar el mensaje de confirmación {string}")
    public void deberiaVisualizarElMensajeDeConfirmacion(String mensaje) {

        theActorInTheSpotlight().attemptsTo(
                WaitUntil.the(
                        CheckoutCompletePage.CONFIRMATION_MESSAGE,
                        isVisible()).forNoMoreThan(10).seconds());

        theActorInTheSpotlight().should(
                seeThat(
                        MensajeConfirmacion.texto(),
                        containsString(mensaje)));
    }
}
