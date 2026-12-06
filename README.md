# Hybrid Intent Router V3

**Governance-driven intent routing for enterprise AI systems.**

An implemented, evaluated and production-approved routing solution designed to reduce unnecessary LLM invocations while maintaining classification quality, operational control and predictable integration boundaries.

## Why Hybrid Intent Routing?

Not every request in an AI system requires an LLM invocation to determine its intent.

Using an LLM for every classification introduces additional latency, recurring inference costs and dependencies on external model providers.

Hybrid Intent Router V3 addresses this challenge by combining local classification capabilities with a governed LLM fallback.

The objective is not to eliminate LLM usage, but to use it where it provides actual value.

## Key Capabilities

- **Hybrid Intent Classification** — Combines local classification evidence with external LLM capabilities.
- **Governed LLM Fallback** — External inference is requested only when required by the routing policy and permitted by operational controls.
- **Explicit Abstention** — Returns an explicit abstention when the available evidence does not justify a classification.
- **Budget Governance** — Enforces configurable authorization budgets for external provider invocations.
- **Configurable Intent Taxonomy** — Supports application-specific intent definitions and routing requirements.
- **Operational Transparency** — Provides structured routing outcomes, decision-source attribution and auditable provider activity.
- **Concurrent Request Processing** — Supports configurable worker-based request processing.
- **Enterprise Integration** — Provides an authenticated HTTP API and a Python service interface.

## Business Value

Hybrid Intent Router V3 is designed to address four operational challenges in enterprise AI systems:

| Challenge | Architectural Response |
|---|---|
| Recurring inference costs | Avoid unnecessary external LLM invocations |
| Classification latency | Resolve eligible requests through local processing |
| Uncontrolled provider usage | Enforce configurable authorization and budget controls |
| Unreliable routing decisions | Apply governed evidence evaluation and explicit abstention |

The economic benefit depends on the request distribution, achievable local resolution rate, provider pricing and operational costs.

An interactive calculator is available to explore different deployment scenarios:

**[Hybrid Intent Router – Economics Calculator](https://vadim-ott.de/hybrid-intent-router/)**

## Evaluation Results

Hybrid Intent Router V3 has been evaluated using a frozen quality cohort of 200 requests.

| Metric | Observed Result |
|---|---:|
| Intent Macro-F1 | **98.78%** |
| Overall Classification Accuracy | **98.50%** |
| False-Routing Rate | **2.44%** |
| Critical Routing Errors (R3) | **0 observed** |
| Technical Failures | **0 / 200** |

Classification quality and routing quality are evaluated separately.

These results describe the evaluated configuration and request cohort. Performance and economic benefits in individual deployments depend on application-specific requirements and workload characteristics.

Further information: [Evaluation](docs/evaluation.md).

## Architecture

The architecture separates request orchestration, classification evidence, decision authority and operational authorization.

External LLM responses provide classification evidence rather than directly controlling routing decisions.

This separation enables governed decision-making, explicit abstention and controlled provider usage within a consistent service architecture.

### System Context

![System Context](architecture/diagrams/system-context.svg)

### Container Architecture

![Container Architecture](architecture/diagrams/containers.svg)

### Component Architecture

![Component Architecture](architecture/diagrams/components.svg)

### Request Processing

Two representative execution paths illustrate how the router handles requests with and without external inference.

- [Local Routing](architecture/diagrams/dynamic-local-routing.svg)
- [Governed LLM Fallback](architecture/diagrams/dynamic-llm-fallback.svg)

The architecture is documented using the C4 model, with Structurizr DSL as its canonical modeling source.

Further information: [Architecture](docs/architecture.md).

## Integration

Hybrid Intent Router V3 is designed to operate as an independent routing component within existing AI and enterprise application architectures.

It can support:

- Enterprise AI assistants
- Multi-agent systems
- RAG-enabled applications
- AI workflow orchestration
- Domain-specific request routing

The router provides classification and routing recommendations. Execution of downstream tasks remains the responsibility of the integrating application.

Further information: [Integration](docs/integration.md).

## Project Status

**Version 3 — Released**

The implementation has been completed, evaluated and approved for production use within its intended application scope.

Customer-specific configuration, operational integration and workload validation remain part of the individual deployment process.

This repository contains the public architecture and product documentation of Hybrid Intent Router V3. The implementation itself is maintained privately.

## Contact

For technical discussions, integration assessments or project inquiries:

**Vadim Ott**\
Senior AI & Data Architect / Engineer

[https://vadim-ott.de](https://vadim-ott.de)
