# terraform-libvirt-selton-groundwork

Terraform module that creates the libvirt storage pool and one bridged network per node for the VMs of the kubernetes module.

## Changes versus upstream

Net differences from upstream `main`, by commit:

| Commit | Subject | Effect |
|---|---|---|
| `adf0dcd` | variables: make the default pool path absolute | The default `libvirt_disk_path` is absolute: `/var/lib/libvirt/pool/kubernetes`. |
| `1b36715` | main: start the networks with the host | libvirt starts `<node>-net` when it starts itself. |

## What it creates

| Object | Name | Settings |
|---|---|---|
| Storage pool | `pool-<pool>` | Type `dir`, directory `libvirt_disk_path`. |
| Network, one per node | `<node>-net` | Mode `bridge` on `br0`, DHCP enabled, autostart. |

The VM cleanup of the on-demand pipeline finds a group by `pool-<group>` and `<node>-net`, where `<group>` is the value of `pool`. It refuses a pool whose directory is not `/var/lib/libvirt/pool/<group>`.

## Prerequisite

The libvirt host needs a Linux bridge `br0`.

## Usage

```hcl
module "groundwork" {
  source            = "git::https://github.com/<owner>/terraform-libvirt-selton-groundwork.git?ref=<tag>"
  pool              = var.pool
  libvirt_disk_path = var.libvirt_disk_path
  nodes             = var.nodes
}
```

The kubernetes module calls it this way and uses the outputs `pool` and `network`.

## Release

1. Tag this repository: `git tag <tag> && git push origin <tag>`.
2. In the kubernetes module, set `ref=<tag>` in the `groundwork` source in `main.tf` and commit.
3. Tag the kubernetes module.
4. In the pipeline repository, set the kubernetes tag as `ref` in the `kubernetes` source in `main.tf`.

Never move a published tag. A fix gets its own tag.

## Reference

Regenerate the tables below with `terraform-docs markdown table --output-file README.md --output-mode inject .`. Do not edit them by hand.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_libvirt"></a> [libvirt](#requirement\_libvirt) | 0.8.3 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_libvirt"></a> [libvirt](#provider\_libvirt) | 0.8.3 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [libvirt_network.network](https://registry.terraform.io/providers/dmacvicar/libvirt/0.8.3/docs/resources/network) | resource |
| [libvirt_pool.pool](https://registry.terraform.io/providers/dmacvicar/libvirt/0.8.3/docs/resources/pool) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_libvirt_disk_path"></a> [libvirt\_disk\_path](#input\_libvirt\_disk\_path) | Path to libvirt the pool | `string` | `"/var/lib/libvirt/pool/kubernetes"` | no |
| <a name="input_nodes"></a> [nodes](#input\_nodes) | List with the names of each node that will be created | `list(any)` | <pre>[<br/>  "edge01",<br/>  "edge02"<br/>]</pre> | no |
| <a name="input_pool"></a> [pool](#input\_pool) | Name of the pool that will be created | `string` | `"kubernetes"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_network"></a> [network](#output\_network) | Name of the network created |
| <a name="output_pool"></a> [pool](#output\_pool) | Name of the pool created |
<!-- END_TF_DOCS -->
