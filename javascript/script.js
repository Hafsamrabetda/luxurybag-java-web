const favorites = [];

function toggleFavorite(event){
    event.preventDefault();
    event.stopPropagation();

    const fav = event.target;
    const product = fav.closest(".bottom-product");

    if(!fav.classList.contains("active")){
        fav.classList.add("active");
        fav.textContent="♥";
        alert("Añadido a la wishlist");

        favorites.push(product.cloneNode(true));
        renderFavorites();
    }else{
        fav.classList.remove("active");
        fav.textContent="♡";
    }
}

function renderFavorites(){
    const container = document.getElementById("favorites-container");
    container.innerHTML="";
    favorites.forEach(item=>{
        const clone=item.cloneNode(true);
        clone.querySelector(".fav").remove();
        container.appendChild(clone);
    });
}
document.addEventListener("DOMContentLoaded", () => {
    document.querySelectorAll(".fav").forEach(fav => {
        fav.addEventListener("click", e => {
            e.preventDefault();
            e.stopPropagation();

            fav.classList.toggle("active");
            fav.textContent = fav.classList.contains("active") ? "♥" : "♡";
        });
    });
    
});

