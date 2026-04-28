namespace org.lostupdates.db;

using {cuid, managed} from '@sap/cds/common';

entity Books : cuid, managed {
    name : String(100);
    genre : String(50);
    author : Association to Authors;
    publishedOn : Date;
    stock : Integer;
}


entity Authors : cuid, managed {
    name : String(100);
    country : String(10);
    books : Association to many Books on books.author = $self;
}

annotate Books with {
  modifiedAt @odata.etag ;
}
