// Importamos el modelo Review para gestionar las reseñas.
import { Review } from './reviews.js';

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

// Exportamos la clase para poder utilizarla
// desde otros archivos JavaScript.
export { Movie };

