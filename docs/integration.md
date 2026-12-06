# Integration

## 1. Integration Philosophy

Hybrid Intent Router V3 is designed as an independent classification and routing component for enterprise AI systems.

Its purpose is to provide governed intent classification without imposing a particular application architecture, agent framework or downstream execution model.

The router can be integrated into existing AI applications or incorporated into newly designed systems.

Existing application components, knowledge retrieval mechanisms, agents and business services can remain in place.

## 2. Integration Scenarios

### Enterprise AI Assistants

Enterprise assistants frequently handle requests spanning multiple business domains and operational responsibilities.

Hybrid Intent Router V3 can provide a classification layer that helps the application determine the appropriate processing path before initiating downstream operations.

This enables intent-dependent processing while reducing the need for unconditional external classification.

### Multi-Agent Systems

Multi-agent architectures require reliable mechanisms for determining which capabilities are appropriate for a given request.

The router can provide governed intent classifications and routing recommendations to an existing agent orchestration layer.

Agent selection, task delegation and execution remain under the control of the integrating system.

### RAG-Enabled Applications

Not every request submitted to a knowledge-enabled application requires the same processing path.

Intent classification can help an application distinguish between requests that require knowledge retrieval, analytical processing, domain-specific support or conversational handling.

The router provides classification evidence for these downstream decisions without replacing retrieval mechanisms or determining retrieval necessity independently.

### AI Workflow Orchestration

The router can serve as an initial classification component within AI-enabled business workflows.

Structured classification outcomes allow existing workflow engines to select appropriate processing paths according to application-specific business rules.

### Existing LLM-Based Classification Systems

Applications that already use external LLMs for intent classification can integrate Hybrid Intent Router V3 as an alternative classification layer.

This provides an opportunity to introduce local classification capabilities, explicit abstention and governed external inference without redesigning the complete application.

## 3. Integration Interfaces

Hybrid Intent Router V3 provides two integration approaches.

| Interface | Intended Application |
|---|---|
| HTTP API | Integration with independently deployed applications and services |
| Python Service Interface | Direct integration into compatible Python-based application architectures |

The HTTP API provides a language-independent integration boundary.

The Python service interface supports closer integration where the application architecture and operational requirements justify it.

Both approaches use the same underlying routing architecture and functional decision principles.

## 4. Functional Integration Contract

The integrating application submits a request for intent classification.

The router evaluates the request and returns a structured outcome.

Three fundamental outcome categories are distinguished:

| Outcome | Meaning |
|---|---|
| Classification | An intent has been accepted based on the available evidence and applicable decision policy |
| Explicit Abstention | The available evidence does not justify an accepted classification |
| Technical Failure | A technical or operational condition prevented successful classification |

The integrating application retains responsibility for handling these outcomes according to its own business requirements.

An explicit abstention may, for example, lead to a clarification request, an alternative processing path or human review.

A technical failure may require application-specific error handling or an operational fallback.

The router does not autonomously execute these actions.

## 5. Responsibility Boundaries

Clear responsibility boundaries are essential for reliable enterprise integration.

| Responsibility | Hybrid Intent Router V3 | Integrating Application |
|---|:---:|:---:|
| Intent classification | Yes | |
| Classification evidence evaluation | Yes | |
| Functional decision authority | Yes | |
| Explicit abstention | Yes | |
| Authorization of router-originated external inference | Yes | |
| Routing outcome reporting | Yes | |
| Business process execution | | Yes |
| Downstream agent orchestration | | Yes |
| Knowledge retrieval and context acquisition | | Yes |
| Application-level access control | | Yes |
| Business-specific fallback handling | | Yes |

The router governs its own classification operations. It does not assume authority over the complete AI application or its downstream components.

## 6. Application-Specific Configuration

Enterprise applications differ in their terminology, business domains, operational constraints and acceptable routing risks.

Integration therefore includes configuration and validation of the router against the intended application context.

Relevant configuration dimensions include:

- Application-specific intent taxonomy.
- Functional routing requirements.
- Classification quality and risk acceptance criteria.
- External provider configuration and authorization.
- Operational budgets.
- Request-processing capacity.
- Technical timeouts and request limits.
- Operational logging and retention requirements.

Local classification and reuse capabilities can be adapted to the intended workload through controlled configuration and validation.

This allows the router to support different enterprise environments without requiring a redesign of its fundamental architecture.

## 7. Operational Integration

The reference implementation provides operational controls that support integration into enterprise environments.

These include authenticated service access, configurable concurrent request processing, request-rate controls, external inference authorization and auditable provider activity.

The production deployment must additionally address customer-specific infrastructure and security requirements, including:

- Secure transport and network exposure.
- Credential management.
- Data protection and external data-processing requirements.
- Infrastructure monitoring and operational alerting.
- Persistence, backup and recovery.
- Availability and capacity requirements.

External inference requires explicit operational authorization.

Provider authorization budgets govern authorized dispatch commitments rather than guaranteeing a maximum external invoice amount.

Deployment topology and infrastructure requirements are determined according to the integrating organization's operational environment.

## 8. Integration Approach

A customer-specific integration can be structured into five stages.

### Stage 1 — Architecture and Feasibility Assessment

Evaluate the existing application architecture, classification mechanisms, request distribution and operational requirements.

Identify where hybrid intent routing can provide measurable technical or economic value.

### Stage 2 — Taxonomy and Governance Alignment

Define the relevant intent taxonomy, classification requirements, acceptable routing risks and operational authorization boundaries.

Align the router's functional responsibilities with those of the integrating application.

### Stage 3 — Technical Integration

Connect the router through the appropriate integration interface.

Establish request processing, outcome handling, operational configuration and application-specific fallback behavior.

### Stage 4 — Workload-Specific Evaluation

Evaluate classification quality, explicit abstention, inference efficiency, latency and operational behavior using representative customer workloads.

Compare the results with the existing classification approach or an appropriate reference baseline.

### Stage 5 — Production Deployment

Establish the required deployment configuration, operational procedures and monitoring.

Approve the customer-specific deployment based on the agreed functional, technical and operational acceptance criteria.

## 9. Economic Feasibility

The economic value of hybrid intent routing depends on the characteristics of the integrating application.

Relevant factors include request volume, recurring intent patterns, external inference costs, achievable local resolution rates and integration expenditure.

Hybrid Intent Router V3 does not require a particular reuse rate to be technically applicable.

Economic feasibility should instead be assessed against the actual workload and operational cost structure.

An interactive calculator is available to support initial feasibility assessments:

**[Hybrid Intent Router – Economics Calculator](https://vadim-ott.de/hybrid-intent-router/)**

## 10. Integration Readiness

Hybrid Intent Router V3 has been implemented, evaluated and approved for production use within its intended application scope.

Its modular architecture and defined integration boundaries provide a foundation for customer-specific deployment.

The objective is not to replace an organization's existing AI architecture, but to improve its classification layer where hybrid processing and operational governance provide measurable value.

## Further Information

- [Product Overview](../README.md)
- [Architecture](architecture.md)
- [Evaluation](evaluation.md)
- [Economics Calculator](https://vadim-ott.de/hybrid-intent-router/)

## Contact

For architecture assessments, technical integration discussions or customer-specific implementation inquiries:

**Vadim Ott**\
Senior AI & Data Architect / Engineer

[https://vadim-ott.de](https://vadim-ott.de)
