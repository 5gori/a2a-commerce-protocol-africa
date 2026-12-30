// Java Escrow Service for A2A Commerce Protocol Africa
package com.a2a.africa;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

public class EscrowService {
    private Map<String, Escrow> escrows = new HashMap<>();

    public static class Escrow {
        public String id;
        public String payer;
        public String payee;
        public double amountKes;
        public String status = "OPEN";
        public String proofHash;
    }

    public Escrow createEscrow(String payer, String payee, double amountKes, String task) {
        Escrow e = new Escrow();
        e.id = UUID.randomUUID().toString().substring(0, 12);
        e.payer = payer;
        e.payee = payee;
        e.amountKes = amountKes;
        escrows.put(e.id, e);
        System.out.println("[STEALTH] Java Escrow created: " + e.id + " for " + amountKes + " KES");
        return e;
    }

    public boolean releaseOnProof(String escrowId, String proof) {
        Escrow e = escrows.get(escrowId);
        if (e != null && "OPEN".equals(e.status)) {
            e.proofHash = Integer.toHexString(proof.hashCode());
            e.status = "RELEASED";
            System.out.println("[STEALTH] Funds released to " + e.payee);
            return true;
        }
        return false;
    }
}
