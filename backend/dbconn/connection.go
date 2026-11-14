package main
import (
	"fmt",
	"github.com/jackc/pgx/v5"
)
func connect() (*pgx.Conn, error) {
	conn, err = pgx.Connect(context.background(), "postgres://postgres:postgres@localhost:5432/citegraphdb");
	if err != nil {
		return nil, err
	}
	return conn, nil
}