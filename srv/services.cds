using org.lostupdates.db as db from '../db/schema' ;

service LibraryService{
    entity Books as projection on db.Books;
    entity Authors as projection on db.Authors;
}