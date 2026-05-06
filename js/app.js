const productos = [
    {
        id: 1,
        titulo: "Parrilla a Carbón Clásica",
        descripcion: "Ideal para grandes grupos y cortes exigentes al carbón.",
        precio: "$150.000",
        imagen: "https://via.placeholder.com/300x200?text=Parrilla+Carbon",
        enlace: "detalle.html"
    },
    {
        id: 2,
        titulo: "Set de Cuchillos Profesionales",
        descripcion: "Acero inoxidable de alta resistencia para cortes precisos.",
        precio: "$45.000",
        imagen: "https://via.placeholder.com/300x200?text=Set+Cuchillos",
        enlace: "detalle.html"
    },
    {
        id: 3,
        titulo: "Kit de Utensilios Premium",
        descripcion: "Pinzas, espátula y tenedor con mango de madera.",
        precio: "$25.000",
        imagen: "https://via.placeholder.com/300x200?text=Kit+Utensilios",
        enlace: "detalle.html"
    }
];

// Variables de estado
let cartCount = 0;

// Seleccionar elementos del DOM
const cartCounterElement = document.querySelector('#cart-counter');
const productGrid = document.querySelector('#product-grid');

// Función para renderizar los productos en el HTML
function renderizarProductos() {
    // Solo ejecuta esto si estamos en la página de inicio (donde existe el product-grid)
    if (!productGrid) return; 

    productos.forEach(producto => {
        const article = document.createElement('article');
        article.classList.add('col-12', 'col-md-6', 'col-lg-4');
        
        article.innerHTML = `
            <div class="card h-100 shadow-sm">
                <img src="${producto.imagen}" class="card-img-top" alt="${producto.titulo}">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title">${producto.titulo}</h5>
                    <p class="card-text text-muted">${producto.descripcion}</p>
                    <h6 class="mb-3">${producto.precio}</h6>
                    <div class="mt-auto">
                        <a href="${producto.enlace}" class="btn btn-outline-secondary mb-2 w-100">Ver detalle</a>
                        <button class="btn btn-primary w-100 btn-add-cart">Agregar al carrito</button>
                    </div>
                </div>
            </div>
        `;
        productGrid.appendChild(article);
    });

    // Re-asignar eventos a los nuevos botones creados
    asignarEventosCarrito();
}

// Función para actualizar el contador
function updateCartCounter() {
    cartCount++;
    cartCounterElement.textContent = cartCount;
    localStorage.setItem('eagleGrill_cartCount', cartCount);
}

// Asignar eventos a los botones de agregar
function asignarEventosCarrito() {
    const addCartButtons = document.querySelectorAll('.btn-add-cart');
    addCartButtons.forEach(button => {
        button.addEventListener('click', (e) => {
            e.preventDefault(); 
            updateCartCounter();
            
            const originalText = button.textContent;
            button.textContent = "¡Agregado!";
            button.classList.replace('btn-primary', 'btn-success');
            
            setTimeout(() => {
                button.textContent = originalText;
                button.classList.replace('btn-success', 'btn-primary');
            }, 1000);
        });
    });
}

// Cargar estado inicial
document.addEventListener('DOMContentLoaded', () => {
    // 1. Cargar contador guardado
    const savedCount = localStorage.getItem('eagleGrill_cartCount');
    if (savedCount) {
        cartCount = parseInt(savedCount);
        cartCounterElement.textContent = cartCount;
    }
    
    // 2. Renderizar productos si estamos en el Home
    renderizarProductos();
    
    // 3. Si no estamos en el Home (ej. detalle.html), asegurar que los botones sueltos funcionen
    if (!productGrid) {
        asignarEventosCarrito();
    }
});