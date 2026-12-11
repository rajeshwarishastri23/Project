# ADR 0003: Separate stacks for cluster, addons and compute
**Status:** accepted
**Context:** Configuring the Helm/Kubernetes providers from a cluster created in the same apply is a known failure mode.
**Decision:** Three stacks per environment with separate state. `addons` reads the cluster through data sources.
**Consequences:** Apply order matters (cluster, then addons and compute); smaller blast radius per apply.
