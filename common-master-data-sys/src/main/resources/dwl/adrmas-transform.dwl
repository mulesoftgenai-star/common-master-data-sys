%dw 2.0
output application/json
---
{
    messageType: "ADRMAS",
    correlationId: vars.correlationId default uuid(),
    clientId: vars.clientId,
    timestamp: now(),
    payload: payload,
    headers: {
        "Content-Type": "application/json",
        "X-Correlation-ID": vars.correlationId default uuid(),
        "X-Client-ID": vars.clientId,
        "X-Message-Type": "ADRMAS"
    }
}
