//go:build !js

package main

import (
	"errors"
	"net"
	"time"
)

// MUGEN-ONLINE: fuera del navegador se usa TCP (netplay.go).
func webNetAvailable() bool { return false }

func webNetDial() (net.Conn, error) { return nil, errors.New("web netplay no disponible") }

func loadingYield() {}

func webNetIsMulti() bool { return false }

func webNetMulti() (slot, players int, peers []*netPeer, remotes []int, ok bool) { return }

func perfSleep(time.Duration)       {}
func perfNow() (t time.Time)        { return }
func perfSeg(int, time.Time)        {}
func perfSkip()                     {}
func perfTick()                     {}
func perfNetWait()                  {}
func perfNetDelay(d int32, a int32) {}

func tierHUDNotify() {}

func matchResultNotify() {}

func webSpeedMul() float32 { return 1 } // MUGEN-ONLINE: el botón de velocidad es solo web
