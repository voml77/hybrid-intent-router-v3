# Evaluation

## 1. Evaluation Objectives

Hybrid Intent Router V3 has been evaluated across three complementary dimensions:

- **Classification Quality** — The ability to correctly identify intents and handle requests outside the configured taxonomy.
- **Inference Efficiency** — The potential to reduce external LLM invocations through local request processing.
- **Operational Reliability** — The effectiveness of authorization, budget governance, concurrent request processing and technical failure handling.

These dimensions are evaluated separately to ensure that improvements in inference efficiency are not mistaken for improvements in classification quality or operational reliability.

## 2. Classification Quality

### Evaluation Methodology

The final quality evaluation was conducted using the complete Hybrid Intent Router V3 processing architecture.

The frozen evaluation cohort consisted of 200 requests, distributed equally across four configured intents and an additional group of requests for which no configured intent was expected to apply.

The evaluation included functional classification outcomes, explicit abstentions, routing recommendations and technical failures.

### Observed Results

| Metric | Result |
|---|---:|
| Evaluated Requests | 200 |
| Correct Classification Outcomes | 197 |
| Overall Classification Accuracy | **98.50%** |
| Intent Macro-F1 | **98.78%** |
| Routing Recommendations | 82 |
| Incorrect Routing Recommendations | 2 |
| False-Routing Rate | **2.44%** |
| Critical Routing Errors (R3) | **0 observed** |
| Technical Failures | **0** |

Macro-F1 is calculated across the four configured intents. Overall accuracy additionally accounts for the correct handling of requests outside the configured taxonomy.

### Handling Requests Outside the Taxonomy

The ability to abstain is an important quality characteristic of a governed routing system.

A router that assigns every request to an existing intent may achieve high classification coverage while introducing inappropriate routing decisions.

| Metric | Result |
|---|---:|
| Requests Outside the Configured Taxonomy | 40 |
| Correctly Abstained Requests | 38 |
| Correct Abstention Rate | **95.00%** |

The two incorrect routing recommendations were associated with requests outside the configured taxonomy.

Both were classified as non-critical routing errors under the evaluation's risk classification.

### Interpretation

The final evaluation demonstrates high classification quality within the evaluated taxonomy and request cohort.

The observed false-routing rate slightly exceeded the internal target of 2%. The remaining non-critical routing risk was explicitly assessed and accepted as part of the production release decision.

The evaluation cohort was also used during classification refinement. Consequently, these results characterize the evaluated configuration and do not constitute an independent estimate of generalization to previously unseen workloads.

## 3. Inference Efficiency

### Evaluation Objective

Hybrid Intent Router V3 is designed to avoid external LLM invocations when sufficient local classification evidence is available.

The achievable reduction depends on the characteristics of the request distribution, including recurring and semantically related requests.

A separate efficiency benchmark was conducted using a workload containing 300 requests with a high degree of recurrence.

### Observed Results

| Metric | Result |
|---|---:|
| Evaluated Requests | 300 |
| External Invocations — Reference Approach | 300 |
| External Invocations — Hybrid Approach | 196 |
| Avoided External Invocations | **104** |
| External Invocation Reduction | **34.67%** |
| Correct Locally Reused Classifications | 102 / 104 |
| Reuse Accuracy | **98.08%** |

### Classification Latency

| Metric | Observed Median |
|---|---:|
| Reference Approach | 4,295 ms |
| Hybrid Approach | 3,413 ms |
| Local Reuse Path | **100 ms** |

The local reuse path demonstrates the latency potential of resolving eligible requests without external inference.

Overall latency remains dependent on workload composition, external provider response times and local processing overhead.

### Interpretation

The efficiency benchmark demonstrates that hybrid classification can substantially reduce external inference requirements for suitable workloads.

Two incorrect reuse outcomes were observed, including one classified as critical under the evaluation's risk classification.

This benchmark was conducted using an earlier evaluated configuration and a different request cohort from the final quality evaluation. Its results must therefore not be interpreted as simultaneous achievement of the final quality metrics and the observed invocation reduction.

The final quality cohort did not produce local reuse opportunities under the evaluated configuration.

These results demonstrate workload-dependent efficiency potential rather than a universal reduction rate.

## 4. Economic Impact

Avoiding external LLM invocations can reduce recurring inference expenditure.

However, avoided inference expenditure is not equivalent to net operational savings.

A complete economic assessment must account for:

- Request volume and distribution.
- External inference pricing and token consumption.
- Achievable local resolution rate.
- Local infrastructure and processing costs.
- Integration and operational expenditure.

An interactive economics calculator is available to assess different deployment scenarios using configurable assumptions.

**[Hybrid Intent Router – Economics Calculator](https://vadim-ott.de/hybrid-intent-router/)**

The calculator provides scenario-based economic estimates rather than guaranteed savings.

## 5. Operational Validation

Operational governance has been validated through controlled integration testing and a live external-provider pilot.

The validation focused on architectural properties relevant to enterprise operation.

| Validated Capability | Result |
|---|---|
| Authorized external provider invocation | Verified |
| Budget exhaustion preventing further external dispatch | Verified |
| Local routing remaining available after external budget exhaustion | Verified |
| Shared budget enforcement across concurrent workers | Verified |
| Request-rate enforcement across concurrent workers | Verified |
| Cancellation of expired queued requests | Verified |
| Recovery of processing capacity following request expiration | Verified |
| Auditable external provider activity | Verified |
| Controlled service shutdown | Verified |

The live pilot confirmed successful external classification through the governed provider path and prevention of further external dispatch after the configured authorization budget was exhausted.

Concurrent processing, request expiration and shutdown behavior were additionally verified through controlled integration tests.

Provider authorization budgets govern authorized dispatch commitments. Actual external billing remains subject to provider pricing and billing conditions.

## 6. Production Release

Hybrid Intent Router V3 has been approved for production use within its intended application scope following classification evaluation, architectural verification and operational validation.

The release decision explicitly accounts for the observed classification results, remaining routing risks and operational boundaries.

Customer-specific deployment requires validation against the intended taxonomy, request distribution, risk profile and infrastructure requirements.

## 7. Evaluation Summary

The evaluation establishes three complementary characteristics of Hybrid Intent Router V3:

- **High classification quality** within the evaluated intent taxonomy.
- **Demonstrated potential for inference reduction and lower classification latency** on suitable workloads.
- **Practically validated operational governance** for controlled external inference and concurrent request processing.

Together, these characteristics provide a foundation for integrating hybrid intent routing into enterprise AI systems where classification quality, inference efficiency and operational accountability are important requirements.

## Further Information

- [Product Overview](../README.md)
- [Architecture](architecture.md)
- [Integration](integration.md)
- [Economics Calculator](https://vadim-ott.de/hybrid-intent-router/)
