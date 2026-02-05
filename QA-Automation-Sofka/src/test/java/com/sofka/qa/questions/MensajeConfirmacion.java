package com.sofka.qa.questions;

import com.sofka.qa.ui.CheckoutCompletePage;
import net.serenitybdd.screenplay.Actor;
import net.serenitybdd.screenplay.Question;
import net.serenitybdd.screenplay.questions.Text;

public class MensajeConfirmacion implements Question<String> {

    public static MensajeConfirmacion texto() {
        return new MensajeConfirmacion();
    }

    @Override
    public String answeredBy(Actor actor) {
        return Text.of(CheckoutCompletePage.CONFIRMATION_MESSAGE)
                .answeredBy(actor);
    }
}
