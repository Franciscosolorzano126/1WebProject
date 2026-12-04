/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/ClientSide/javascript.js to edit this template
 */


class Review{
        constructor(
        id,
        dateTime,
        comentary,
        puntuation,
        id_movie,
        id_user

    ){
    this.id=id;
    this.dateTime = dateTime;
    this.comentary = comentary;
    this.puntuation = puntuation;
    this.id_movie = id_movie;
    this.id_user = id_user;
    }
    
   
    static fromJSON(json) {
        return new Review(
            json.id,
            json.dateTime,
            json.comentary,
            json.puntuation,
            json.id_movie,
            json.id_user
            
            );
        
    }
}

export {Review};
