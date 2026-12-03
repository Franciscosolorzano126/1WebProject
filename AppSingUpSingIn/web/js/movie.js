class Movie {

    // Constructor: inicializa los datos de una película.
    constructor(
        id,
        title,
        year,
        filmDirector,
        gender
    ) {
        this.id = id;
        this.title = title;
        this.year = year;
        this.filmDirector = filmDirector;
        this.gender = gender;
    }

    // Convierte los datos JSON recibidos del servidor en un objeto de tipo Movie.
    static fromJSON(json) {
        return new Movie(
            json.id,
            json.title,
            json.year,
            json.filmDirector,
            json.gender
        );
    }
}

// Exportamos la clase para poder utilizarla
// desde otros archivos JavaScript.
export { Movie };

