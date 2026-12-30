// Go High-Performance Escrow Engine for A2A Commerce Protocol Africa
package main

import (
	"crypto/sha256"
	"fmt"
	"sync"
)

type Escrow struct {
	ID        string
	Payer     string
	Payee     string
	AmountKES float64
	Status    string
	Proof     string
}

type Engine struct {
	mu      sync.RWMutex
	escrows map[string]*Escrow
}

func NewEngine() *Engine {
	return &Engine{escrows: make(map[string]*Escrow)}
}

func (e *Engine) Create(payer, payee string, amount float64, task string) string {
	h := sha256.Sum256([]byte(payer + payee + task))
	id := fmt.Sprintf("%x", h[:8])
	e.mu.Lock()
	defer e.mu.Unlock()
	e.escrows[id] = &Escrow{ID: id, Payer: payer, Payee: payee, AmountKES: amount, Status: "OPEN"}
	fmt.Printf("[STEALTH] Go Escrow %s locked: %.0f KES\n", id, amount)
	return id
}

func (e *Engine) VerifyAndRelease(id, proof string) bool {
	e.mu.Lock()
	defer e.mu.Unlock()
	if esc, ok := e.escrows[id]; ok && esc.Status == "OPEN" {
		esc.Proof = proof
		esc.Status = "RELEASED"
		fmt.Println("[STEALTH] Released")
		return true
	}
	return false
}
