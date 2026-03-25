function enablePremierCards(){

    const cards = document.querySelectorAll(".premier-destination-card");

    cards.forEach(card => {

        card.addEventListener("click", function(){

            cards.forEach(c => c.classList.remove("active"));

            this.classList.add("active");

        });

    });

}












function enablePremierCards(){

    const cards = document.querySelectorAll(".premier-destination-card");

    cards.forEach(card => {

        card.addEventListener("click", function(){

            cards.forEach(c => c.classList.remove("active"));
            this.classList.add("active");

        });

    });

}