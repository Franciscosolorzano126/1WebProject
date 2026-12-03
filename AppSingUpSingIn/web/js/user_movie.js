class UserMovie {

    // Constructor: inicializa la relación entre usuario y película.
    constructor(
        idUser,
        idMovie
    ) {
        this.idUser = idUser;
        this.idMovie = idMovie;
    }

    // Convierte los datos JSON recibidos del servidor
    // en un objeto UserMovie.
    static fromJSON(json) {
        return new UserMovie(
            json.idUser,
            json.idMovie
        );
    }
}

// Exportamos la clase para utilizarla desde otros archivos.
export { UserMovie };
