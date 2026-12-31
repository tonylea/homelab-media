# Cluster values

The homelab's domains and the cluster's internal details (IP addresses, NFS exports, and the names of StorageClasses, Gateways and Multus networks) are kept in 1Password and reach the code three ways.

- **Charts:** Argo passes them to every chart as these Helm values. A chart's own templates read them directly and fail with `required` when one is missing; each chart's `ci/test-values.yaml` gives made-up values for its tests.

  | Value | Holds |
  | --- | --- |
  | `global.baseDomain` | The app domain |
  | `global.infraDomain` | The infrastructure domain |
  | `global.gateways.internal.name`, `global.gateways.internal.namespace` | The internal Gateway |
  | `global.gateways.external.name`, `global.gateways.external.namespace` | The external Gateway |
  | `global.storageClasses.longhorn` | Longhorn's StorageClass |
  | `global.nfs.exports.<share>` | Each NFS export's path, by share name |
  | `global.multus.iotVlan` | The Multus network on the IoT VLAN |

  A chart reaches the NFS server as `nfs.internal.<baseDomain>`, built from `global.baseDomain`; there is no value for its address.

- **Terraform:** reads them from 1Password with the read-only token `op_service_account_token`, which `terraform/terrakube` in `homelab-platform` sets on every workspace.
- **Playbooks:** Semaphore passes them as variables named after the `global` keys in snake_case, such as `nfs_exports`, set from 1Password by `terraform/semaphore` in `homelab-platform`.

Nodes carry the labels `iot-vlan: "true"`, `drives: "true"` and `k3s-data-disk` (`ssd`, `hdd` or `microsd`), which charts select on.
