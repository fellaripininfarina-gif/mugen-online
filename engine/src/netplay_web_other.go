//go:build !js

package main

import (
	"errors"
	"net"
)

// MUGEN-ONLINE: fuera del navegador se usa TCP (netplay.go).
func webNetAvailable() bool { return false }

func webNetDial() (net.Conn, error) { return nil, errors.New("web netplay no disponible") }

func loadingYield() {}
