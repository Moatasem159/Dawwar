package com.backend.dawwar.core.util;

import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import org.springframework.transaction.support.TransactionSynchronizationManager;

/**
 * Named locks held for the rest of the current database transaction (PostgreSQL advisory locks).
 * For serialising work on something that has no row of its own to lock, such as "attempts for this
 * phone number": two transactions that lock the same key run one after the other.
 */
@Component
@RequiredArgsConstructor
public class TransactionLocks {

    private final JdbcTemplate jdbcTemplate;

    /**
     * Waits until this transaction holds the lock for {@code key}. Released automatically when the
     * transaction commits or rolls back. Keep the transaction short: other holders of the key wait.
     */
    public void lock(String key) {
        if (!TransactionSynchronizationManager.isActualTransactionActive()) {
            throw new IllegalStateException("TransactionLocks.lock must be called inside a transaction");
        }
        jdbcTemplate.query("SELECT pg_advisory_xact_lock(hashtextextended(?, 0))", rs -> null, key);
    }
}
