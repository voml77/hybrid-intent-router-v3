workspace "Hybrid Intent Router V3" "Public architecture of the released routing service." {
    !impliedRelationships false

    model {
        client = softwareSystem "Client System" "Submits text for intent routing." "External"
        operator = person "Service Operator" "Manages configuration and operational governance."
        provider = softwareSystem "External LLM Provider" "Supplies classification evidence for authorized fallback requests." "External"

        router = softwareSystem "Hybrid Intent Router V3" "Returns an intent classification, a routing recommendation where requested, or an explicit abstention." {
            service = container "Router Service" "Hosts the HTTP API, worker pool, routing core, and service governance in one process." "Python" {
                api = component "HTTP API Adapter" "Authenticates requests, validates input, and maps results to HTTP responses."
                workers = component "Worker Management" "Queues requests and runs them in worker-local routing runtimes."
                orchestration = component "Routing Orchestrator" "Coordinates processing and gathers evidence as directed by the policy."
                policy = component "Decision Policy" "Evaluates evidence and owns the intent decision."
                local = component "Local Evidence" "Supplies configured rules, reviewed corrections, and optional semantic evidence."
                authorization = component "Service Authorization" "Enforces provider authorization and budget controls."
                adapter = component "LLM Provider Adapter" "Sends authorized fallback requests and validates provider replies." {
                    tags "Provider boundary"
                }
                outcome = component "Routing Outcome" "Typed result contract for decisions, explicit abstentions, and technical failures."
            }
            corrections = container "Correction Store" "Holds reviewed corrections in an embedded database." "SQLite" "Store"
            semantics = container "Semantic Store" "Optional embedded store for semantic evidence." "SQLite" "Store,Optional"
            journal = container "Service Journal" "Records budget reservations, dispatches, and provider attempt outcomes in an embedded database." "SQLite" "Store"
            operations = container "Operations CLI" "Reports budget status and dispatch evidence." "Python CLI"
        }

        client -> router "Requests intent routing"
        operator -> router "Manages configuration and operating controls"
        router -> provider "Requests classification through authorized fallback" "HTTPS"
        client -> service "Submits text and receives a routing result" "HTTP/JSON API"
        operator -> service "Configures approved runtime settings and operating controls"
        operator -> operations "Inspects budget status and dispatch evidence"
        service -> corrections "Reads reviewed corrections" "Embedded SQLite"
        service -> semantics "Reads semantic evidence when enabled" "Embedded SQLite"
        service -> journal "Records provider activity and enforces budget controls" "Embedded SQLite"
        operations -> journal "Reads budget status and dispatch evidence" "Embedded SQLite"
        service -> provider "Sends authorized fallback requests" "HTTPS"

        client -> api "Submits text and receives a routing result" "HTTP/JSON API"
        api -> workers "Submits a validated routing request"
        workers -> orchestration "Runs routing in a worker-local runtime"
        orchestration -> policy "Requests the next action and submits evidence"
        orchestration -> local "Requests local evidence"
        local -> corrections "Reads reviewed corrections" "Embedded SQLite"
        local -> semantics "Reads semantic evidence when enabled" "Embedded SQLite"
        orchestration -> authorization "Requests governed fallback"
        authorization -> journal "Reserves budget and records provider activity" "Embedded SQLite"
        authorization -> adapter "Authorizes and invokes provider execution"
        adapter -> provider "Requests classification evidence" "HTTPS"
        orchestration -> outcome "Builds the typed routing result"
        api -> outcome "Maps the typed result to the HTTP contract"
    }

    views {
        systemContext router "system-context" {
            include client operator router provider
            autoLayout lr
        }

        container router "containers" {
            include client operator provider service corrections semantics journal operations
            autoLayout lr
        }

        component service "components" {
            include client api workers orchestration policy local authorization adapter outcome corrections semantics journal provider
        }

        dynamic service "dynamic-local-routing" "An intent decision based on local evidence." {
            client -> api "Submit text for routing"
            api -> workers "Queue the validated request"
            workers -> orchestration "Run routing"
            orchestration -> policy "Start the decision"
            orchestration -> local "Gather local evidence"
            local -> corrections "Read a reviewed correction"
            orchestration -> policy "Submit local evidence for the intent decision"
            orchestration -> outcome "Build the intent result"
            api -> outcome "Map the intent result to the HTTP response"
            autoLayout lr
        }

        dynamic service "dynamic-llm-fallback" "A local intent decision informed by authorized external classification evidence." {
            client -> api "Submit text for routing"
            api -> workers "Queue the validated request"
            workers -> orchestration "Run routing"
            orchestration -> local "Gather available local evidence"
            orchestration -> policy "Evaluate local evidence and request fallback"
            orchestration -> authorization "Request governed fallback"
            authorization -> journal "Reserve budget"
            authorization -> adapter "Start authorized execution"
            authorization -> journal "Confirm dispatch before sending"
            adapter -> provider "Request classification and receive evidence"
            authorization -> journal "Record the provider attempt outcome"
            orchestration -> policy "Submit returned provider evidence for the intent decision"
            orchestration -> outcome "Build the intent result"
            api -> outcome "Map the intent result to the HTTP response"
        }

        styles {
            element "Element" {
                background #1E293B
                color #F8FAFC
                stroke #3B82F6
                shape RoundedBox
            }
            element "Person" {
                shape Person
            }
            element "External" {
                stroke #94A3B8
            }
            element "Store" {
                shape Cylinder
            }
            element "Optional" {
                border Dashed
                stroke #94A3B8
            }
            element "Provider boundary" {
                stroke #10B981
            }
            relationship "Relationship" {
                color #94A3B8
            }
        }
    }

    !script groovy {
        def place = { view, positions ->
            view.elements.each { item ->
                def point = positions[item.element.name]
                assert point != null
                item.setX(point[0])
                item.setY(point[1])
            };
        };

        def components = workspace.views.views.find { it.key == 'components' }
        components.setDimensions(new com.structurizr.view.Dimensions(6800, 2850))
        place(components, [
            'Client System': [200, 1660],
            'HTTP API Adapter': [1090, 1660],
            'Worker Management': [1880, 1485],
            'Routing Orchestrator': [2670, 1485],
            'Decision Policy': [3460, 960],
            'Local Evidence': [3460, 1310],
            'Service Authorization': [3460, 1660],
            'Routing Outcome': [3460, 2010],
            'LLM Provider Adapter': [4250, 1835],
            'Correction Store': [4900, 940],
            'Semantic Store': [4900, 1310],
            'Service Journal': [4950, 2310],
            'External LLM Provider': [6050, 1835]
        ])
        def journalAccess = components.relationships.find { it.relationship.destination.name == 'Service Journal' }
        journalAccess.setVertices([
            new com.structurizr.view.Vertex(4100, 1950),
            new com.structurizr.view.Vertex(4100, 2435)
        ])
        journalAccess.setPosition(65)

        def fallback = workspace.views.views.find { it.key == 'dynamic-llm-fallback' }
        fallback.setDimensions(new com.structurizr.view.Dimensions(6800, 1920))
        place(fallback, [
            'Client System': [199, 942],
            'HTTP API Adapter': [1089, 942],
            'Worker Management': [1879, 592],
            'Routing Orchestrator': [2669, 592],
            'Decision Policy': [3459, 242],
            'Local Evidence': [3459, 592],
            'Service Authorization': [3459, 942],
            'Routing Outcome': [3459, 1292],
            'LLM Provider Adapter': [4249, 523],
            'Service Journal': [5139, 1430],
            'External LLM Provider': [6050, 523]
        ])
        // Keep both policy annotations legible in the manual layout.
        def policyRoutes = [
            '5': [[3090, 485], [3290, 390]],
            '12': [[3170, 680], [3370, 565]]
        ]
        fallback.relationships.findAll { it.relationship.destination.name == 'Decision Policy' }.each { edge ->
            edge.setVertices(policyRoutes[edge.order].collect { point ->
                new com.structurizr.view.Vertex(point[0], point[1])
            })
        };
        // Separate the three journal interactions without changing their order.
        def journalRoutes = [
            '7': [4450, 1110, 4780, 1240, 65],
            '9': [4350, 1290, 4710, 1480, 58],
            '11': [4190, 1460, 4550, 1690, 70]
        ]
        fallback.relationships.findAll { it.relationship.destination.name == 'Service Journal' }.each { edge ->
            def route = journalRoutes[edge.order]
            edge.setVertices([
                new com.structurizr.view.Vertex(route[0], route[1]),
                new com.structurizr.view.Vertex(route[2], route[3])
            ])
            edge.setPosition(route[4])
        };
    }
}
