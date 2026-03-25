/**
 * Premier Destination Swiper
 * Handles dynamic loading of tour cards and Swiper initialization
 */

// Wait for the DOM to be fully loaded
document.addEventListener('DOMContentLoaded', function() {
    // Configuration
    const CONFIG = {
        swiperId: 'premierDestinationSwiper',
        containerId: 'premierTourContainer',
        nextButtonClass: '.premier-destination-button-next',
        prevButtonClass: '.premier-destination-button-prev',
        cardClass: '.premier-destination-card',
        expandClass: 'slide-expand'
    };

    /**
     * Initialize the Swiper instance
     * This should be called AFTER content is loaded into the container
     */
    function initPremierDestinationSwiper() {
        const swiperElement = document.getElementById(CONFIG.swiperId);
        
        if (!swiperElement) {
            console.warn(`Swiper element with id "${CONFIG.swiperId}" not found.`);
            return false;
        }

        // Check if Swiper is already initialized and destroy it to prevent duplicates
        if (swiperElement.swiper) {
            console.log('Existing Swiper instance found. Destroying...');
            swiperElement.swiper.destroy(true, true);
        }

        // Check if there are slides to display
        const slides = swiperElement.querySelectorAll('.swiper-slide');
        if (slides.length === 0) {
            console.warn('No slides found in swiper container');
            return false;
        }

        // Create new Swiper instance
        const swiper = new Swiper(swiperElement, {
            loop: true,
            slidesPerView: "auto",
            spaceBetween: 30,
            grabCursor: true,
            watchSlidesProgress: true,
            navigation: {
                nextEl: CONFIG.nextButtonClass,
                prevEl: CONFIG.prevButtonClass,
            },
            on: {
                init: function() {
                    console.log(`Premier Destination Swiper initialized with ${slides.length} slides`);
                    // Add click handlers after initialization
                    addCardClickHandlers();
                }
            }
        });

        return true;
    }

    /**
     * Add click event handlers to all destination cards
     */
    function addCardClickHandlers() {
        const swiperElement = document.getElementById(CONFIG.swiperId);
        if (!swiperElement) return;

        // Remove any existing click listeners first (to prevent duplicates)
        const allCards = swiperElement.querySelectorAll(CONFIG.cardClass);
        allCards.forEach(card => {
            card.removeEventListener('click', handleCardClick);
            card.addEventListener('click', handleCardClick);
        });
        
        console.log(`Added click handlers to ${allCards.length} cards`);
    }

    /**
     * Handle card click event - expands the clicked card
     */
    function handleCardClick(event) {
        const swiperElement = document.getElementById(CONFIG.swiperId);
        const clickedCard = event.currentTarget;
        
        // Remove expand class from all cards
        swiperElement.querySelectorAll(CONFIG.cardClass).forEach(card => {
            card.classList.remove(CONFIG.expandClass);
        });
        
        // Add expand class to clicked card
        clickedCard.classList.add(CONFIG.expandClass);
    }

    /**
     * Remove expand class from all cards
     */
    function removeExpandClassFromAllCards() {
        const swiperElement = document.getElementById(CONFIG.swiperId);
        if (!swiperElement) return;
        
        swiperElement.querySelectorAll(CONFIG.cardClass).forEach(card => {
            card.classList.remove(CONFIG.expandClass);
        });
    }

    // Export functions for use in other parts of your application
    window.PremierDestinationSwiper = {
        init: initPremierDestinationSwiper,
        addCardHandlers: addCardClickHandlers
    };

    console.log('Premier Destination Swiper module loaded');
});