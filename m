Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723700;
	b=o4wJVZAgFgmZIdIHP58tPdGpviRyU/Z9vfkG5XJyCU/rTkjZrnk6zTWAdZuJvPUBbKZa
	 5/+qIi6CUy/ZB0pqsLXoBrMQ1dNJA597hFmmhrMjNzfm94ffUv4aDwEFQgjX01r1PoiLN
	 EyfkRJcQZH5dfIUb0Zs0rFt3De4O/a5gj6JrIl+5qn5SZ5brSxZZBEcitJPubaP75/CrH
	 VO63gM5gn2+jWJ6LdZWAnTb5ElwaYs/DPkS9lfFKzxOf73IdVHTCsmZW/4HuVRmpHHfMS
	 zhNgFGsCMYEMooz6MgUVZQmY3I8H7H7+/EzWkodog+MTxLhvwv3O/VbmCr1su3WS3YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723700;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tROpZ3A/27u6reXHPEQJuJlutuYc13Gii5aP9Qi5rK4=;
	b=HxlkwrbqM6tgNsGN+KdOMcb/tqVRql/ai8aA/JFQ7NA5ft+YaBCYCiKhmKSQOfn/Dbm5
	 68hw1COyuXVYzuowCrfDxv5GF/gLquyX+8sGzSPwATxahUr5E+rRZW1XNnlUDndGKT0cb
	 JvTZHVLRo4o1zdWl5kKPWmupFEAGDpvM25B+0as1TjZEiQnTNuVXOanyt6FERb/TMMTju
	 efamER+aNJRhtjlS+f+T/8VOr8o04iMIGAAHckTUlXlb1QhcPARZlpah/HY+8RmaeGqO9
	 Nh23T8jo7z5EFOY3gzs8AkNIFHnuC3sH0D5eZ11HL5IfsVNFyTOzCK7P2FE5d+XTcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJwnlVjG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9987A606A32F;
	Sat, 19 Dec 2026 23:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJwnlVjG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ADB51F000D9;
	Sat, 19 Dec 2026 23:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723700;
	bh=tROpZ3A/27u6reXHPEQJuJlutuYc13Gii5aP9Qi5rK4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MJwnlVjGOnp923XsOnAleqWI+PtAkKKhMl8O6ENfqzqOQGHsv7kux+TWs0DJDccWf
	 GRZJ+VyTb/VxrwcjYrb5MeRCaYZ90LD+UYBhO39uIOoekxxMn8Flr0PZWS1G9oWXxD
	 SmNBPOaTyHp0Wpruf0ayQKNAv9+FwJW2TG9um8viIbHmSNp5k+XaxkSnvYXq11JPJj
	 C5KNqoawhsrIb8TPaBQfr6ij4UJ86TkL6upuVVgmp4wsxU1BywwnTF8kUDWQhlhWto
	 ozwIWR5z51l7y5KHH1wb0oiQKjipykdFra2b/LnPAqwYUn+ufrKZUQsh4BgCRt12Z4
	 3EQwqj4D4rNlA==
Subject: Re: [PATCH net-next V6 1/5] net/mlx5: nodnic: Introduce the
 mlx5_nodnic driver
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, shshitrit@nvidia.com, horms@kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
Date: Sat, 19 Dec 2026 23:41:38 +0000
Message-ID: <179772369895.3147.1216946824029104594@kernel.org>
In-Reply-To: <20261218060445.2261979-2-tariqt@nvidia.com>
References: <20261218060445.2261979-2-tariqt@nvidia.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 8

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mlx5_nodnic_update_carrier()
  (drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c, line 539) calls…
- [Medium] After writing nic_interface, the driver waits only for the
  iseg 'initializing' bit to read 0.
- [Medium] net/mlx5: nodnic: pcie_flr() without pci_cfg_access_lock() or
  FLR check
- [Medium] net/mlx5: nodnic: bus mastering not cleared before pcie_flr()
  in dev_init()
- [Low] Several values reported by the device are used in shifts, DMA
  sizing and ioremap() without range checks.
- [Low] The progress warning in mlx5_nodnic_wait_fw_init() (main.c:229)
  prints '(state=0x%x)' with fw_initializing.
- [Low] nodnic_ifc.h (line 233) declares working_buffer_addr_l in
  mlx5_ifc_nodnic_port_settings_bits as a plain 32-bit address (u8…
- [Low] mlx5_nodnic_vsc_read() and mlx5_nodnic_vsc_write()
  (nodnic_pci_vsc.c:248 and :277) quietly clear bits 30 and 31…
- [Low] mlx5_nodnic_read_mac_address() (main.c:670) builds the MAC from
  two raw VSC reads and stores it with u64_to_ether_addr().
- [Low] mlx5_nodnic_pci_init() (main.c:105) runs
  mutex_init(&dev->pci_status_mutex).
- [Low] mlx5_nodnic_open_queues() (en_cfg.c:482) calls
  mlx5_nodnic_vsc_context_acquire(), which takes pci_cfg_access_lock()…
- [Low] net/mlx5: nodnic: 15 file-local helpers unnecessarily declared
  non-static

--

net/mlx5: nodnic: Introduce the mlx5_nodnic driver

This adds a new PCI driver, mlx5_nodnic, for DRAM-less NVIDIA Mellanox NIC
functions. It implements probe and remove, which cover FLR, firmware
readiness polling, interface negotiation and capability discovery through a
VSC config-space gateway. It also adds ring setup, a link-event IRQ and
ndo_open/ndo_stop.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
> new file mode 100644
> index 0000000000000..5aa954732cce1
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
> @@ -0,0 +1,839 @@

[ ... ]

> +static u32 mlx5_nodnic_calc_ring_size(struct mlx5_nodnic_core_dev *dev,
> +				      int stride)
> +{
> +	u32 ring_size = MLX5_NODNIC_RING_ENTRIES * stride;
> +	u32 max_supported = 1U << dev->log_max_ring_size;

[Severity: Low]
dev->log_max_ring_size comes straight from the 6-bit log_max_ring_size field
read in mlx5_nodnic_read_ring_config(). Is this shift undefined if the device
reports 32 or more?

If it reports less than log2(stride), wouldn't ring->num_entries in
mlx5_nodnic_init_ring() end up as 0?

mlx5_nodnic_read_cq_ring_size() has a similar pattern:

	log_cq_size = MLX5_GET(nodnic_q_addr_l, &cq_addr_l, log_size);
	cq->num_entries = 1ULL << log_cq_size;
	cq->log_num_entries = log_cq_size;

cq->num_entries is a u32, so this truncates to 0 for log_cq_size >= 32, but
log_num_entries keeps the full value. mlx5_nodnic_init_cq_ring() then sizes
the CQ DMA buffer from the truncated count, while the device would still use
2^log_cq_size entries.

mlx5_nodnic_init_uar_map() has the same issue:

	uar_page_size = 1U << dev->log_uar_page_size;

	paddr = dev->bar_addr +
		((phys_addr_t)dev->send_ring0_uar_index * uar_page_size);

	base = ioremap(paddr, uar_page_size);

log_uar_page_size is an 8-bit field, and send_ring0_uar_index is a raw 32-bit
value. Neither is checked against pci_resource_len(pdev, 0). Later in the
series, the TX doorbell in mlx5_nodnic_tx_notify_hw() and the CQ arm path
write through this mapping.

Could these device-reported values be range-checked when they are read?
Firmware that follows its spec shouldn't report them, so this is mostly
hardening. Even so, storing a 1ULL shift in a u32 looks inconsistent.

> +
> +	return min(ring_size, max_supported);
> +}

[ ... ]

> +int mlx5_nodnic_init_working_buffer(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_ring *work_buf = &dev->priv->working_buffer;
> +	u32 size = SZ_1K << dev->log_working_buffer_size;
> +	int err;
> +
> +	err = mlx5_nodnic_alloc_ring(dev, work_buf, size);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_write_ring_addr(dev, work_buf->dma_handle,
> +					  MLX5_NODNIC_PORT_WORK_BUF_ADDR_H,
> +					  MLX5_NODNIC_PORT_WORK_BUF_ADDR_L);

[Severity: Medium]
Bus mastering isn't cleared before the FLR. mlx5_nodnic_pci_init()
only calls pci_enable_device(), which leaves PCI_COMMAND_MASTER as it
was. Pre-boot firmware might have left it enabled on this PF, and
the commit message lists pre-boot as a target environment. A
previous kernel via kexec/kdump might have too. In either case the
function can keep issuing DMA while pcie_flr() waits for pending
transactions.

pci_save_state() also captures PCI_COMMAND with MASTER still set.
pci_restore_state() then turns bus mastering back on right after the
reset, before any rings or port state exist. That contradicts the
comment in mlx5_nodnic_enable_port(), which defers pci_set_master()
until the port configuration writes are done so the device can't
resume DMA with stale state.

The PCI core clears the command register in
pci_dev_save_and_disable() before it resets a function. Should
mlx5_nodnic_dev_init() call pci_clear_master() before
pci_save_state()? Bus mastering would then be off across the reset
and stay off after the restore until mlx5_nodnic_enable_port() sets
it.

[Severity: Medium]
mlx5_nodnic_dev_init() runs pci_save_state(), pcie_flr() and
pci_restore_state() with only the driver core device lock held.
pcie_flr() doesn't take pci_cfg_access_lock(). The userspace
config accessors, pci_user_read_config_*() and
pci_user_write_config_*(), don't look at device_lock(). They only
block when dev->block_cfg_access is set.

That leaves two races. A concurrent lspci, setpci or udev access to
the config space can land in the FLR window, where PCIe r4.0 sec
6.6.2 allows the function to silently discard requests. It can also
race with pci_restore_state() while it rewrites the BARs,
PCI_COMMAND and the MSI-X state. Reads can return garbage, and a
userspace write can be lost or can clobber what was just restored.

pcie_flr() is also called directly. That skips the
PCI_DEV_FLAGS_NO_FLR_RESET and PCI_EXP_DEVCAP_FLR checks that
pcie_reset_flr() does. If a quirk ever marks this function as not
FLR-safe, probe would still reset it.

Could the save/reset/restore sequence be wrapped in
pci_cfg_access_lock() and pci_cfg_access_unlock(), and use
pcie_reset_flr(dev->pdev, false) for the reset itself? The core
reset paths do this through pci_dev_lock(). The in-kernel config
accessors that pcie_flr() and pci_restore_state() use don't wait on
block_cfg_access, so they keep working while it is held.

[Severity: Low]
nodnic_ifc.h declares this register as a plain 32-bit address:

mlx5_ifc_nodnic_port_settings_bits {
	...
	u8 working_buffer_addr_h[0x20];
	u8 working_buffer_addr_l[0x20];
	...
}

mlx5_nodnic_write_ring_addr() instead treats it as a nodnic_q_addr_l register.
It reads the low dword back, puts address bits 31:12 into the 20-bit q_addr_l
field and keeps whatever was already in the low 12 bits:

	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, offset_l, &addr_l);
	...
	MLX5_SET(nodnic_q_addr_l, &addr_l, q_addr_l,
		 lower_32_bits(dma_handle) >> 12);

If the low 12 bits are address bits for the working buffer, could non-zero
contents read back from them end up OR'd into the programmed DMA address?

Which one is wrong here, the ifc definition or the reuse of this helper?

[ ... ]

> +static int mlx5_nodnic_open_queues(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_vsc_ctx *vsc_ctx = dev->vsc_ctx;
> +	int err;
> +
> +	/* one doorbell record shared by both SQ and RQ */
> +	err = mlx5_nodnic_alloc_dbr(dev, &dev->priv->dbr);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_vsc_context_acquire(vsc_ctx);
> +	if (err)
> +		goto err_free_dbr;
> +
> +	err = mlx5_nodnic_open_sq(dev);
> +	if (err)
> +		goto err_release_vsc;
> +
> +	err = mlx5_nodnic_open_rq(dev);
> +	if (err)
> +		goto err_close_sq;
> +
> +	err = mlx5_nodnic_open_cq(dev);
> +	if (err)
> +		goto err_close_rq;
> +
> +	err = mlx5_nodnic_init_working_buffer(dev);
> +	if (err)
> +		goto err_close_cq;
> +
> +	mlx5_nodnic_vsc_context_release(vsc_ctx);

[Severity: Low]
mlx5_nodnic_vsc_context_acquire() takes pci_cfg_access_lock() and the hardware
VSC semaphore. Both stay held across every dma_alloc_coherent(GFP_KERNEL) call
in mlx5_nodnic_open_sq(), mlx5_nodnic_open_rq(), mlx5_nodnic_open_cq() and
mlx5_nodnic_init_working_buffer(). By the end of the series this section also
covers kvcalloc(), netif_napi_add_config_locked() and request_irq().

While block_cfg_access is set, userspace config-space accesses (lspci,
setpci, sysfs config) wait in pci_wait_cfg(). Other users of the gateway
also have to wait, such as the link-event IRQ thread through
mlx5_nodnic_refresh_carrier_locked(), or FW tools that share the semaphore.
They can give up with -EBUSY after VSC_MAX_RETRIES.

Could the DMA buffers be allocated before the gateway is acquired, so that
only the register I/O happens inside it?

[ ... ]

> +static void mlx5_nodnic_update_carrier(struct mlx5_nodnic_priv *priv,
> +				       __be32 event)
> +{
> +	u32 port_state = MLX5_GET(nodnic_port_event, &event, port_state);
> +	bool up = port_state == MLX5_NODNIC_PORT_STATE_ACTIVE;
> +
> +	/* Force re-notification if state is unchanged */
> +	if (up == netif_carrier_ok(priv->netdev)) {
> +		netif_carrier_event(priv->netdev);
> +		return;
> +	}

[Severity: Medium]
netif_carrier_event() is meant for the case where the device detected a
carrier event but the state didn't change. Does that hold for every caller
here?

mlx5_nodnic_open_locked() reaches this function through
mlx5_nodnic_refresh_carrier_locked() with no hardware event involved. Carrier
is always off at that point, because mlx5_nodnic_create_netdev() and
mlx5_nodnic_close_locked() both call netif_carrier_off(). So every ndo_open
with the link down takes this branch:

net/sched/sch_generic.c:netif_carrier_event() {
	...
	atomic_inc(&dev->carrier_up_count);
	atomic_inc(&dev->carrier_down_count);
	linkwatch_fire_event(dev);
}

Wouldn't that bump carrier_up_count and carrier_down_count and send a link
notification for a flap that never happened?

The same applies to event IRQs raised for other port_event causes, such as
port_management_change or driver_reset_needed.

[ ... ]

> +void mlx5_nodnic_build_netdev(struct net_device *netdev)
> +{
> +	struct mlx5_nodnic_priv *priv = netdev_priv(netdev);
> +	struct mlx5_nodnic_core_dev *core_dev;
> +
> +	core_dev = priv->core_dev;
> +
> +	SET_NETDEV_DEV(netdev, core_dev->device);
> +
> +	netdev->netdev_ops = &mlx5_nodnic_netdev_ops;
> +	netdev->request_ops_lock = true;
> +
> +	eth_hw_addr_set(netdev, core_dev->mac_address);

[Severity: Low]
mlx5_nodnic_read_mac_address() builds dev->mac_address from two raw VSC reads
with u64_to_ether_addr(). Here it is installed without an
is_valid_ether_addr() check. mlx5_nodnic_netdev_ops has no .ndo_validate_addr
either, so __dev_open() won't reject the address.

If an unprovisioned function reports an all-zero, broadcast or multicast MAC,
would the netdev come up and transmit with that source address?

mlx5e falls back to eth_hw_addr_random() when the queried MAC is zero. Would
something similar make sense here?

> +}

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c
> new file mode 100644
> index 0000000000000..b905deda56dcd
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c
> @@ -0,0 +1,867 @@

[ ... ]

> +static void mlx5_nodnic_pci_close(struct mlx5_nodnic_core_dev *dev)
> +{
> +	pci_free_irq_vectors(dev->pdev);
> +	iounmap(dev->iseg);
> +	release_bar(dev->pdev);
> +	mlx5_nodnic_pci_disable_device(dev);
> +	mlx5_nodnic_vsc_cleanup(dev->vsc_ctx);
> +}
> +
> +static int
> +mlx5_nodnic_pci_init(struct mlx5_nodnic_core_dev *dev, struct pci_dev *pdev)
> +{
> +	int err;
> +
> +	mutex_init(&dev->pci_status_mutex);

[Severity: Low]
This isn't a bug, but pci_status_mutex is never passed to mutex_destroy().
Neither mlx5_nodnic_pci_close() nor the paths that kfree(dev) do it. Those
paths are the probe error path and mlx5_nodnic_remove_one().

priv->state_lock does get a matching mutex_destroy() in
mlx5_nodnic_cleanup_priv(). Should pci_status_mutex be destroyed the same
way?

[ ... ]

> +		if (time_after(jiffies, warn)) {
> +			mlx5_nodnic_core_warn(dev,
> +					      "FW still in %s state, %u ms remaining (state=0x%x)\n",
> +					      init_state,
> +					      jiffies_to_msecs(end - jiffies),
> +					      fw_initializing);

[Severity: Low]
fw_initializing is the 1-bit initializing flag from
mlx5_nodnic_get_fw_initializing(). This warning only fires while that flag is
non-zero, so won't it always print state=0x1?

Was the intent to report the 4-bit initializing_state field (or
reset_state_machine) from the same mlx5_ifc_nodnic_iseg_initializing_word_bits
word?

[ ... ]

> +static void mlx5_nodnic_dev_cleanup(struct mlx5_nodnic_core_dev *dev)
> +{
> +	int interface = MLX5_NODNIC_ISEG_NIC_INTERFACE_DISABLED;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_context_acquire(dev->vsc_ctx);
> +	if (err)
> +		return;
> +
> +	err = mlx5_nodnic_write_nic_interface(dev, interface);
> +	mlx5_nodnic_vsc_context_release(dev->vsc_ctx);
> +	if (err)
> +		return;
> +
> +	mlx5_nodnic_wait_fw_init(dev, "teardown");
> +}

[Severity: Medium]
After the DISABLED write, mlx5_nodnic_wait_fw_init() returns on the first
poll that reads initializing == 0. nic_interface is never read back to
confirm that it actually became DISABLED.

Suppose firmware hasn't raised the initializing bit yet when the first poll
runs. Would the wait return immediately? The remove path would then free the
IRQ vectors, unmap and disable the PCI device while the interface change is
still in progress.

For the equivalent teardown request, mlx5 core waits until mlx5_get_nic_state()
reports MLX5_INITIAL_SEG_NIC_INTERFACE_DISABLED.

mlx5_nodnic_dev_init() follows the same pattern after writing NO_DRAM_NIC:

	err = mlx5_nodnic_wait_fw_init(dev, "post-MLX5_NODNIC setup");
	...
	err = mlx5_nodnic_read_config(dev);

Could mlx5_nodnic_read_config() read no_dram_nic_offset and the capability
registers before firmware has published them?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_pci_vsc.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_pci_vsc.c
> new file mode 100644
> index 0000000000000..2c608dd61260c
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_pci_vsc.c
> @@ -0,0 +1,341 @@

[ ... ]

> +static int mlx5_nodnic_vsc_read(struct mlx5_nodnic_vsc_ctx *ctx,
> +				unsigned int address, u32 *data)
> +{
> +	int err;
> +
> +	/* Write the address with the flag and syndrome bits cleared */
> +	address &= ~(MLX5_NODNIC_VSC_ADDR_FLAG | MLX5_NODNIC_VSC_ADDR_SYND);

[Severity: Low]
In mlx5 core, mlx5_vsc_gw_read() and mlx5_vsc_gw_write() return -EINVAL when
the requested address has the flag or syndrome bits set. Here those bits are
silently cleared instead, and mlx5_nodnic_vsc_write() does the same.

Every *_cfg_* accessor passes ctx->offset + address. ctx->offset is the raw
no_dram_nic_offset that mlx5_nodnic_vsc_read_offset() stores without
validation.

If that offset had bit 30 or 31 set, wouldn't every NODNIC config read and
write go to an aliased register and still report success?

Should these helpers reject such addresses the way the core gateway does?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
> @@ -0,0 +1,105 @@
> +/* SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB */
> +// Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
> +
> +#ifndef __MLX5_NODNIC_H__
> +#define __MLX5_NODNIC_H__
> +
> +#include <linux/mlx5/device.h>
> +#include <linux/pci.h>
> +#include <linux/sched.h>
> +
> +struct mlx5_nodnic_priv;
> +
> +#define mlx5_nodnic_core_dbg(__dev, format, ...)		\
> +	dev_dbg((__dev)->device, "%s:%d:(pid %d): " format,	\
> +		 __func__, __LINE__, current->pid,		\
> +		 ##__VA_ARGS__)
> +
> +#define mlx5_nodnic_core_err(__dev, format, ...)		\
> +	dev_err((__dev)->device, "%s:%d:(pid %d): " format,	\
> +		__func__, __LINE__, current->pid,		\
> +	       ##__VA_ARGS__)
> +
> +#define mlx5_nodnic_core_warn(__dev, format, ...)		\
> +	dev_warn((__dev)->device, "%s:%d:(pid %d): " format,	\
> +		__func__, __LINE__, current->pid,		\
> +		##__VA_ARGS__)
> +
> +enum {
> +	MLX5_NODNIC_PORT_STATE_DOWN,
> +	MLX5_NODNIC_PORT_STATE_INITIALIZE,
> +	MLX5_NODNIC_PORT_STATE_ARMED,
> +	MLX5_NODNIC_PORT_STATE_ACTIVE,
> +};
> +
> +enum mlx5_nodnic_pci_status {
> +	MLX5_NODNIC_PCI_STATUS_DISABLED,
> +	MLX5_NODNIC_PCI_STATUS_ENABLED,
> +};
> +
> +enum mlx5_nodnic_device_state {
> +	NODNIC_DEVICE_STATE_UP = 1,
> +	NODNIC_DEVICE_STATE_INTERNAL_ERROR,
> +};
> +
> +enum mlx5_nodnic_msix {
> +	MLX5_NODNIC_DATA_MSIX,
> +	MLX5_NODNIC_EVENT_MSIX,
> +	MLX5_NODNIC_NUM_MSIX,
> +};
> +
> +struct mlx5_nodnic_vsc_ctx;
> +
> +struct mlx5_nodnic_core_dev {
> +	struct mlx5_nodnic_priv		*priv;
> +	struct device			*device;
> +	struct pci_dev			*pdev;
> +	bool				netdev_registered;
> +
> +	/* sync pci state */
> +	struct mutex			pci_status_mutex;
> +	enum mlx5_nodnic_pci_status	pci_status;
> +
> +	struct mlx5_init_seg __iomem	*iseg;
> +	phys_addr_t			bar_addr;
> +	struct mlx5_nodnic_vsc_ctx	*vsc_ctx;
> +	void __iomem			*uar_base;
> +
> +	u8				log_working_buffer_size;
> +	u8				log_max_ring_size;
> +	u8				log_uar_page_size;
> +	u32				send_ring0_uar_index;
> +
> +	u8				mac_address[6];
> +	u32				lkey;
> +
> +	int				event_irqn;
> +
> +	enum mlx5_nodnic_device_state	state;
> +};
> +
> +void mlx5_nodnic_start_health_poll(struct mlx5_nodnic_core_dev *dev);
> +void mlx5_nodnic_stop_health_poll(struct mlx5_nodnic_core_dev *dev);
> +
> +/*
> + * VSC-gated helpers: the caller must hold the VSC context across these calls.
> + */
> +int mlx5_nodnic_open_rq(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_open_sq(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_open_cq(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_init_working_buffer(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_enable_port(struct mlx5_nodnic_core_dev *dev);
> +void mlx5_nodnic_disable_port(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_get_fw_initializing(struct mlx5_nodnic_core_dev *dev,
> +				    u8 *initializing);
> +int mlx5_nodnic_set_nic_interface(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_check_supported(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_write_nic_interface(struct mlx5_nodnic_core_dev *dev,
> +				    int interface);
> +int mlx5_nodnic_read_config(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_validate_port_link_type(struct mlx5_nodnic_core_dev *dev);
> +int mlx5_nodnic_read_mac_address(struct mlx5_nodnic_core_dev *dev);
> +
> +/* end of VSC-gated helpers */
> +
> +#endif /* __MLX5_NODNIC_H__ */

[Severity: Low]
Most of the prototypes in this block, plus mlx5_nodnic_open() and
mlx5_nodnic_close() in en.h, are for functions that are only used
inside the .c file that defines them. As far as I can tell that
stays true through the end of the series.

These are only referenced from en_cfg.c:

  mlx5_nodnic_open_rq()
  mlx5_nodnic_open_sq()
  mlx5_nodnic_open_cq()
  mlx5_nodnic_init_working_buffer()
  mlx5_nodnic_enable_port()
  mlx5_nodnic_disable_port()

The last two have no callers at all in this patch.

These are only referenced from main.c:

  mlx5_nodnic_get_fw_initializing()
  mlx5_nodnic_set_nic_interface()
  mlx5_nodnic_check_supported()
  mlx5_nodnic_write_nic_interface()
  mlx5_nodnic_read_config()
  mlx5_nodnic_validate_port_link_type()
  mlx5_nodnic_read_mac_address()

mlx5_nodnic_open() and mlx5_nodnic_close() are only used by
mlx5_nodnic_netdev_ops in en_cfg.c.

Could these be made static and dropped from the headers? That keeps
the module's global namespace small. The "VSC-gated helpers" note
could then move next to the definitions it applies to.

mlx5_nodnic_enable_port() and mlx5_nodnic_disable_port() would then
warn as unused in this patch. Would it be better to introduce them
in the patch that first calls them?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218060445.2261979-1-tariqt%40nvidia.com
