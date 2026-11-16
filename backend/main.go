package main

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

func startServer() {
	router := gin.Default()
	router.GET("/health", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{
			"message": "server is healthy",
		})
	})
	router.Run("localhost:8080")
}
func main() {
	startServer()
}
