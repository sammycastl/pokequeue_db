CREATE PROCEDURE pokequeue.delete_poke_request(
    @id INT
)
AS
BEGIN
    SET NOCOUNT ON;

    -- Verifica si existe el registro con ese ID
    IF EXISTS (
        SELECT 1 FROM pokequeue.requests WHERE id = @id
    )
    BEGIN
        DELETE FROM pokequeue.requests WHERE id = @id;
        SELECT 1 AS completed; -- Eliminado exitosamente
    END
    ELSE
    BEGIN
        SELECT 0 AS completed, 'ID no encontrado' AS message;
    END
END