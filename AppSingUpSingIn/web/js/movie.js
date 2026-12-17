// Importamos el modelo Review para gestionar las reseñas.
import { Review } from './review.js';

class Movie {
    // Constructor: inicializa los datos de una película.
    constructor(
        id,
        title,
        year,
        filmDirector,
        gender,
    ) {
        this.id = id;
        this.title = title;
        this.year = year;
        this.filmDirector = filmDirector;
        this.gender = gender;
        this.reviewList = [];
    }

    // Convierte los datos JSON recibidos del servidor en un objeto de tipo Movie.
    static fromJSON(json) {
        // Comprobamos si reviewList es un array.
        let reviews = [];
        if (Array.isArray(json.reviewList)) {

            // Convertimos cada reseña en un objeto de tipo Review.
            reviews = json.reviewList.map(review => Review.fromJSON(review));
        }

        return new Movie(
            json.id,
            json.title,
            json.year,
            json.filmDirector,
            json.gender,
            reviews
        );
    }
}


// Clase para generar la tabla de películas.
class Movies {

    constructor() {
        this.getMovies();
    }

    // Obtenemos las películas de la base de datos.
    async getMovies() {

    const API_URL = '/AppSignUpSignIn/webresources/model.movie';

    const response = await fetch(API_URL,
        {
            method: 'GET',
            headers: {
                'Accept': 'application/json'
            }
        }
    );

    this.movieArray = await response.json();

    console.log(this.movieArray);

    for (const movie of this.generateMovieRows(this.movieArray)) {
        document.getElementById("movieDataContainer").appendChild(movie);
    }
}

    // Función generadora de filas.
    *generateMovieRows(movies) {

        for (const movie of movies) {

            const tr = document.createElement("tr");

            // ID
            const tdID = document.createElement("td");
            tdID.appendChild(document.createTextNode(movie.id));
            tr.appendChild(tdID);

            // Title
            const tdTitle = document.createElement("td");
            tdTitle.appendChild(document.createTextNode(movie.title));
            tr.appendChild(tdTitle);

            // Year
            const tdYear = document.createElement("td");
            tdYear.appendChild(document.createTextNode(movie.year));
            tr.appendChild(tdYear);

            // FilmDirector
            const tdFilmDirector = document.createElement("td");
            tdFilmDirector.appendChild(document.createTextNode(movie.filmDirector));
            tr.appendChild(tdFilmDirector);

            // Gender
            const tdGender = document.createElement("td");
            tdGender.appendChild(document.createTextNode(movie.gender));
            tr.appendChild(tdGender);

            // ReviewList
            const tdReviewList = document.createElement("td");
            const a = document.createElement("a");
            a.href = "reviews.html#movie-" + movie.id;
            a.appendChild(document.createTextNode("View reviews"));
            tdReviewList.appendChild(a);
            tr.appendChild(tdReviewList);

            // Devolvemos la fila.
            yield tr;
        }
    }
}


// Generamos la tabla cuando se carga el documento.
document.addEventListener("DOMContentLoaded", () => {

    if (document.getElementById("movieDataContainer")) {
        new Movies();
    }
});


// Exportamos la clase para poder utilizarla
// desde otros archivos JavaScript.
export { Movie };