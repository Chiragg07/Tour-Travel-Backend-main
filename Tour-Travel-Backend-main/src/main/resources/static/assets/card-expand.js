function enablePremierCards(){

    const cards = document.querySelectorAll(".premier-destination-card");

    cards.forEach(function(card){

        card.addEventListener("click", function(){

            cards.forEach(function(c){
                c.classList.remove("active");
            });

            this.classList.add("active");

        });

    });

}