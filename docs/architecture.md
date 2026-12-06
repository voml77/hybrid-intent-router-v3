# Architecture

## 1. Architectural Overview

Hybrid Intent Router V3 is an independent, governance-driven routing system designed for integration into enterprise AI architectures.

Its architecture combines local classification capabilities with controlled external inference while maintaining explicit decision boundaries and operational accountability.

The system is built around a fundamental principle:

**Classification evidence, decision authority and operational authorization are separate responsibilities.**

This separation allows the router to evaluate heterogeneous classification evidence without delegating routing authority to an external model.

## 2. Architectural Principles

### Evidence-Based Decision-Making

Classification mechanisms provide evidence rather than autonomous routing decisions.

A dedicated decision authority evaluates the available evidence and determines whether a classification can be accepted or whether an explicit abstention is appropriate.

### Controlled External Inference

External LLM invocations are not an unconditional part of request processing.

They are initiated when required by the routing policy and permitted by operational authorization.

This approach enables workload-dependent reductions in external inference costs and classification latency.

### Explicit Abstention

The system does not require every request to be assigned to an intent.

When the available evidence does not justify a classification, the router can explicitly abstain.

Abstention is a valid functional outcome, distinct from a technical failure.

### Governance by Design

Operational controls are integrated into the architecture rather than added as an external monitoring layer.

Provider authorization, configurable budgets and auditable dispatch records support controlled and accountable operation.

### Separation of Routing and Execution

The router determines or recommends an intent. It does not execute downstream business processes or agent tasks.

This responsibility remains with the integrating application.

## 3. System Context

![System Context](../architecture/diagrams/system-context.svg)

Hybrid Intent Router V3 interacts with three external participants:

- **Client System** — Submits classification requests and consumes structured routing outcomes.
- **Service Operator** — Manages configuration and operational governance.
- **External LLM Provider** — Supplies classification evidence through an authorized fallback path.

The system boundary deliberately excludes downstream task execution.

This enables integration into existing application and orchestration architectures without imposing a particular agent framework or execution model.

## 4. Container Architecture

![Container Architecture](../architecture/diagrams/containers.svg)

The reference architecture uses a compact service-oriented deployment model.

| Container | Responsibility |
|---|---|
| Router Service | Request processing, classification, decision-making and operational governance |
| Correction Store | Persistence of reviewed classification corrections |
| Semantic Store | Optional persistence supporting semantic reuse |
| Service Journal | Budget accounting and auditable provider activity |
| Operations CLI | Operational inspection and transparency |

The service uses a Python runtime with configurable worker-based request processing and embedded SQLite persistence.

The architecture does not require independently deployed services for its internal classification components.

This keeps the reference deployment compact while preserving clearly defined internal responsibilities.

## 5. Component Architecture

![Component Architecture](../architecture/diagrams/components.svg)

The Router Service separates technical request processing from functional decision-making and operational authorization.

| Component | Architectural Responsibility |
|---|---|
| HTTP API Adapter | Authenticated request handling, validation and response mapping |
| Worker Management | Controlled concurrent request processing |
| Routing Orchestrator | Coordination of classification and decision processing |
| Decision Policy | Evaluation of classification evidence and functional decision authority |
| Local Evidence | Provision of locally available classification evidence |
| Service Authorization | Authorization and budget control for external inference |
| LLM Provider Adapter | Controlled communication with an external classification provider |
| Routing Outcome | Structured representation of functional and technical outcomes |

These responsibilities establish clear architectural boundaries without requiring separate network services for every component.

In particular, external model responses cannot independently determine the final routing outcome.

## 6. Representative Request Flows

### Local Routing

![Local Routing](../architecture/diagrams/dynamic-local-routing.svg)

When sufficient local evidence is available, the router can resolve a request without invoking an external LLM.

The resulting decision remains subject to the same decision authority and outcome contract used for externally supported classification.

This enables eligible requests to be processed without external inference costs.

### Governed LLM Fallback

![Governed LLM Fallback](../architecture/diagrams/dynamic-llm-fallback.svg)

When external classification evidence is required, the request passes through operational authorization before an external provider invocation can occur.

The provider response is returned as classification evidence and evaluated within the local decision boundary.

External inference remains subject to configurable authorization budgets and auditable dispatch controls.

The use of an external model therefore does not transfer routing authority outside the system.

## 7. Operational Characteristics

The architecture supports:

- Authenticated HTTP-based integration.
- Configurable concurrent request processing.
- Application-specific intent taxonomies.
- Optional semantic reuse capabilities.
- Configurable provider authorization budgets.
- Traceable external provider activity.
- Explicit differentiation between functional abstention and technical failure.

Provider authorization budgets control authorized dispatch commitments. Actual provider billing remains subject to the applicable external pricing and billing conditions.

Customer-specific security requirements, deployment topology, workload characteristics and operational policies are addressed during integration.

## 8. Architectural Value

Hybrid Intent Router V3 provides an architectural foundation for balancing classification quality, inference efficiency and operational control.

Its primary architectural advantages are:

- Reduced dependence on unconditional external inference.
- Independent functional decision authority.
- Explicit and controlled handling of uncertain classifications.
- Operational governance within the request-processing architecture.
- Clear integration boundaries between classification and downstream execution.

The achievable economic and performance benefits depend on the characteristics of the integrating application and its request distribution.

## 9. Architecture Documentation Scope

This document describes the implemented architecture at the system, container and component levels.

The C4 diagrams are maintained using Structurizr DSL as the canonical modeling source:

[Structurizr Workspace](../architecture/workspace.dsl)

Detailed classification algorithms, internal decision mechanisms, calibration parameters and provider-specific configurations are outside the scope of this public documentation.

## Further Information

- [Product Overview](../README.md)
- [Evaluation](evaluation.md)
- [Integration](integration.md)
- [Economics Calculator](https://vadim-ott.de/hybrid-intent-router/)
