using catalogo from '../db/schema';

service CatalogoService @(path: '/catalogo') {

    @readonly
    entity Productos as projection on
        catalogo.Productos;
 
    entity Categorias as select from
        catalogo.Categorias { 
            ID, 
            nombre,
            productos
        };
}