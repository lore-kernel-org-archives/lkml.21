Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414282;
	b=KloUxeHKLFrJO5oYcjKWL/gpMD2j6dVDvJ7AAh8Qg96UvQ4N35OF4J+SjX1MlN1q8+2G
	 IKxTh4BZXZEt0JvTI7dTx1PnYpo4kLassImJg17Lmxx2LmyF0XqmMNQFz081Sh46Cj4Ta
	 bT6fzmtVMo11By7iq/qqNBhCXyidxJW8EnOO3z9i85c9B9GGgDtdP/zMlz29zpZcekZ0j
	 DaFkWhj9u/THKzDyD4M3E9EeLgh4R46+z7DXMAzIAvi5N/ESUyM+83cR2ctN90wonXupR
	 SzgOlVPeKdgVBTSGhhAQmoyW7dMK+zHK0FUZH+zZO/gx0EiTCBcYaFUx3VknsJ30Row==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414282;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ad2vGB54CWYCSvz7xjpe5tWFJnz6FkXzFDdOdeqV9w8=;
	b=aA6CtiLBxvibkeIQUC2aqw9b+RMBDoimEL+MOvuHANx0ZGMEfXIgjMtihUENVnyz+NGo
	 VzEISblJRmjghc5pxYW8Tw7DnovCz5EvAkL47Qt7+JKcjAtgC0MZSyoJ6BWP9OcndGqpj
	 bhvXpDErNtUQCMEhTx9kQEsdKeIqEqQcOvFqqiRcVNIDTXEuDUdbIe9qzDtkPzNm6wXPT
	 nDT05ii0QzOsiSjB5Ouj1X+bPUhfipJ33Adxv18J0tZZRJHri/I3q1Jm22nQ0nlvUHHED
	 J0yUX/Jvttu8TLIozWMM8tGv/pm24pBYQalUtoAC8eZ8dKJz21bMUXpweYT9FH2wBhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrJRzVVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F30606A31F;
	Wed, 16 Dec 2026 09:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrJRzVVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E05C1F00936;
	Wed, 16 Dec 2026 09:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414282;
	bh=ad2vGB54CWYCSvz7xjpe5tWFJnz6FkXzFDdOdeqV9w8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hrJRzVVbnRMv5+UASUzIB8fjEdwM/vj+0Gbsb6EIZD+GHbDRfp11RRSM6pyHCVyF/
	 0IY5loSibF9Tau/1kjCWKlby9SN2ZC7SQ40w8cJGYxrkO88YIRwsrEEiMJaTCs4RAg
	 55lse9gfrlOE8dKYoy57rubwcCL4RUvmr6lU+g3IihjcODS0D2/LJ40L2jmDljfDz2
	 enR4n5L2M8zXpg8Q88jMhD3VCzxb3L2e1lq9A14nH+wqKqDm6ido5pu6oeN2rgbzjG
	 71BSkrXCOEfxZTxUL4uLt0fd7WJ81r2akkpVA8mSMb4hQVLkeyGsfCrSRDaDTDu7yo
	 Jj6xTZP3OPgKQ==
Subject: Re: [PATCH net-next V5 1/5] net/mlx5: nodnic: Introduce the
 mlx5_nodnic driver
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, shshitrit@nvidia.com, horms@kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
Date: Wed, 16 Dec 2026 09:44:40 +0000
Message-ID: <179741428060.3136.4835692590302456840@kernel.org>
In-Reply-To: <20261214094222.264902-2-tariqt@nvidia.com>
References: <20261214094222.264902-2-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/mlx5: unvalidated log_cq_size truncation in
  mlx5_nodnic_read_cq_ring_size()
- [Medium] net/mlx5: nodnic: missing PCIe 0xffffffff checks in VSC
  accessors
- [Medium] net/mlx5: nodnic: missing PCI reset handling for mlx5_core
  sync FW reset
- [Medium] net/mlx5: unvalidated UAR shift and BAR0 bounds in
  mlx5_nodnic_init_uar_map()
- [Medium] net/mlx5: nodnic: pcie_flr() without pci_cfg_access_lock() or
  FLR check
- [Low] Opening the interface while the link is down records a link flap
  that never happened.
- [Low] mlx5_nodnic_open_queues() acquires the VSC context (en_cfg.c:485)
  before it allocates anything.
- [Low] net/mlx5: nodnic: dead VSC helper and over-exported file-local
  functions
- [Low] net/mlx5: unvalidated log_max_ring_size shift in
  mlx5_nodnic_calc_ring_size()
- [Low] net/mlx5: nodnic: unvalidated FW MAC address and missing
  ndo_validate_addr
- [Low] net/mlx5: mlx5_nodnic_free_dbr() leaves stale pointers breaking
  NULL guard

--

net/mlx5: nodnic: Introduce the mlx5_nodnic driver

This commit adds mlx5_nodnic, a driver for DRAM-less ConnectX NIC
functions. It covers PCI probe and remove, FLR, firmware readiness,
interface negotiation and capability discovery. It also adds a VSC access
layer for config-space access to the init segment and the NODNIC
registers, an event IRQ for link-state notifications, and the
ndo_open/ndo_stop netdev lifecycle.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
> new file mode 100644
> index 0000000000000..a4634c069049a
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c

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
Does the VSC context need to be held across these allocations?

mlx5_nodnic_vsc_context_acquire() calls mlx5_nodnic_vsc_gw_lock(), which
takes pci_cfg_access_lock() and the shared VSC hardware semaphore. Both
stay held while these helpers make GFP_KERNEL dma_alloc_coherent() calls:

mlx5_nodnic_open_sq()->mlx5_nodnic_init_ring()->mlx5_nodnic_alloc_ring()
mlx5_nodnic_open_rq()->mlx5_nodnic_init_ring()->mlx5_nodnic_alloc_ring()
mlx5_nodnic_open_cq()->mlx5_nodnic_init_cq_ring()->mlx5_nodnic_alloc_ring()
mlx5_nodnic_open_cq()->mlx5_nodnic_init_cq_dbr()->mlx5_nodnic_alloc_dbr()
mlx5_nodnic_init_working_buffer()->mlx5_nodnic_alloc_ring()

None of these allocations need VSC access, but they can sleep in direct
reclaim or compaction. While they sleep, user config-space accesses to
the function (lspci, sysfs config) block on block_cfg_access. Other users
of the VSC gateway semaphore spin until VSC_MAX_RETRIES and then fail
with -EBUSY.

In the later "net/mlx5: nodnic: Implement data path" commit, this section
also covers kvcalloc() for the SQ wqe_info array,
netif_napi_add_config_locked() and request_irq().

Could the buffers be allocated before mlx5_nodnic_vsc_context_acquire(),
keeping only the config-register reads and writes inside the critical
section? The mlx5 core crdump code works this way: its buffer is
allocated before mlx5_vsc_gw_lock().

> +
> +	return 0;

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

[Severity: Low]
Can this record a link flap that never happened when the interface is
opened with the link down?

The open path samples the port state synchronously:

mlx5_nodnic_open()
  mlx5_nodnic_open_locked()
    mlx5_nodnic_refresh_carrier_locked()
      mlx5_nodnic_update_carrier()

The carrier is always off at this point, because both
mlx5_nodnic_create_netdev() and mlx5_nodnic_close_locked() call
netif_carrier_off(). If port_state is not ACTIVE, the check
up == netif_carrier_ok() compares false with false and passes. So
netif_carrier_event() runs on a registered netdev.

That increments both carrier_up_count and carrier_down_count and fires a
linkwatch event. As a result, every ifup with the link down sends an
RTM_NEWLINK and adds 2 to carrier_changes.

Should the forced re-notification run only on the event IRQ path
(mlx5_nodnic_event_irq_thread()) and not on the sample taken from
ndo_open?

In the later "net/mlx5: nodnic: Implement data path" commit, the open
path still calls mlx5_nodnic_refresh_carrier_locked() with the carrier
off, so the behavior is unchanged at the end of the series.

> +	if (up) {
> +		netif_carrier_on(priv->netdev);
> +		netdev_info(priv->netdev, "Link up\n");
> +	} else {
> +		netif_carrier_off(priv->netdev);
> +		netdev_info(priv->netdev, "Link down\n");
> +	}
> +}

[ ... ]

> @@ -0,0 +1,841 @@
> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
> +// Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
> +
> +#include <linux/bitops.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/etherdevice.h>
> +#include <linux/ethtool.h>
> +#include <linux/interrupt.h>
> +#include <linux/log2.h>
> +#include <linux/pci.h>
> +#include <linux/sizes.h>
> +#include <net/netdev_lock.h>
> +#include <net/net_namespace.h>
> +
> +#include "en.h"
> +#include "nodnic_ifc.h"
> +#include "nodnic.h"
> +#include "nodnic_pci_vsc.h"
> +
> +#define MLX5_NODNIC_CQ_INIT_CMD_SN cpu_to_be32(2 << 28)
> +
> +static int mlx5_nodnic_write_ring_addr(struct mlx5_nodnic_core_dev *dev,
> +				       dma_addr_t dma_handle, u32 offset_h,
> +				       u32 offset_l)
> +{
> +	__be32 addr_h, addr_l;
> +	int err;
> +
> +	addr_h = cpu_to_be32(upper_32_bits(dma_handle));
> +	err = mlx5_nodnic_vsc_cfg_write_be32(dev->vsc_ctx, offset_h, addr_h);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write ring addr high: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, offset_l, &addr_l);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read ring addr low: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	MLX5_SET(nodnic_q_addr_l, &addr_l, q_addr_l,
> +		 lower_32_bits(dma_handle) >> 12);
> +
> +	err = mlx5_nodnic_vsc_cfg_write_be32(dev->vsc_ctx, offset_l, addr_l);
> +	if (err)
> +		mlx5_nodnic_core_err(dev, "failed to write ring addr low: %d\n",
> +				     err);
> +	return err;
> +}
> +
> +static u32 mlx5_nodnic_calc_ring_size(struct mlx5_nodnic_core_dev *dev,
> +				      int stride)
> +{
> +	u32 ring_size = MLX5_NODNIC_RING_ENTRIES * stride;
> +	u32 max_supported = 1U << dev->log_max_ring_size;

[Severity: Low]
Can dev->log_max_ring_size fall outside the range this computation
assumes?

mlx5_nodnic_read_ring_config() stores the 6-bit log_max_ring_size
field (0..63) without any check, and here it is used as the shift
count for a 32-bit 1U. For values of 32 and above the shift is
undefined. In practice the count usually wraps modulo 32, so a value
of 32 gives a max_supported of 1 byte.

At the other end, log_max_ring_size can be smaller than ilog2(stride):
6 for the SQ with 64-byte WQEBBs, 4 for the RQ with 16-byte strides.
In that case size ends up smaller than one stride, and
mlx5_nodnic_init_ring() sets ring->num_entries to 0 without returning
an error. If size reaches 0, mlx5_nodnic_write_ring_size() also ends
up calling ilog2(0).

In the later "net/mlx5: nodnic: Implement data path" commit, the TX
and RX paths mask their indices with ring->num_entries - 1, which
underflows to 0xffffffff for an empty ring.

Should mlx5_nodnic_read_ring_config() validate the value against the
range the spec allows and fail probe otherwise? Alternatively, should
mlx5_nodnic_init_ring() refuse a ring that holds less than one entry?

> +
> +	return min(ring_size, max_supported);
> +}
> +
> +static int mlx5_nodnic_write_ring_size(struct mlx5_nodnic_core_dev *dev,
> +				       int offset, int size)
> +{
> +	__be32 addr_l;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, offset, &addr_l);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read ring size: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	MLX5_SET(nodnic_q_addr_l, &addr_l, log_size, ilog2(size));
> +
> +	err = mlx5_nodnic_vsc_cfg_write_be32(dev->vsc_ctx, offset, addr_l);
> +	if (err)
> +		mlx5_nodnic_core_err(dev, "failed to write ring size: %d\n",
> +				     err);
> +	return err;
> +}
> +
> +static int mlx5_nodnic_read_qn(struct mlx5_nodnic_core_dev *dev,
> +			       struct mlx5_nodnic_ring *ring, u32 offset)
> +{
> +	__be32 qn_dword;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, offset, &qn_dword);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read queue number: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	ring->qn = MLX5_GET(nodnic_ring_q_number, &qn_dword, queue_number);
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_write_ring_dbr_addr(struct mlx5_nodnic_core_dev *dev,
> +					   u32 ring_offset)
> +{
> +	int off_h = ring_offset + MLX5_NODNIC_RING_DBR_ADDR_H;
> +	int off_l = ring_offset + MLX5_NODNIC_RING_DBR_ADDR_L;
> +	struct mlx5_nodnic_dbr *dbr = &dev->priv->dbr;
> +	__be32 dbr_h, dbr_l;
> +	int err;
> +
> +	dbr_l = 0;
> +	MLX5_SET(nodnic_ring_dbr_addr_l, &dbr_l, db_record_addr_l,
> +		 (u32)(dbr->dma_handle >> 2));
> +	err = mlx5_nodnic_vsc_cfg_write_be32(dev->vsc_ctx, off_l, dbr_l);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write ring DBR addr low: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	dbr_h = cpu_to_be32(upper_32_bits(dbr->dma_handle));
> +	err = mlx5_nodnic_vsc_cfg_write_be32(dev->vsc_ctx, off_h, dbr_h);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write ring DBR addr high: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_alloc_ring(struct mlx5_nodnic_core_dev *dev,
> +				  struct mlx5_nodnic_ring *ring, size_t size)
> +{
> +	dma_addr_t dma_handle;
> +	void *buf;
> +
> +	buf = dma_alloc_coherent(dev->device, size, &dma_handle, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	*ring = (struct mlx5_nodnic_ring) {
> +		.wq		= buf,
> +		.dma_handle	= dma_handle,
> +		.size		= size,
> +	};
> +
> +	return 0;
> +}
> +
> +static void mlx5_nodnic_free_ring(struct mlx5_nodnic_core_dev *dev,
> +				  struct mlx5_nodnic_ring *ring)
> +{
> +	dma_free_coherent(dev->device, ring->size, ring->wq,
> +			  ring->dma_handle);
> +	memset(ring, 0, sizeof(*ring));
> +}
> +
> +static int mlx5_nodnic_init_ring(struct mlx5_nodnic_core_dev *dev,
> +				 struct mlx5_nodnic_ring *ring, u32 ring_offset,
> +				 int stride)
> +{
> +	int ring_addr_h = ring_offset + MLX5_NODNIC_RING_ADDR_H;
> +	int ring_addr_l = ring_offset + MLX5_NODNIC_RING_ADDR_L;
> +	int size, err;
> +
> +	size = mlx5_nodnic_calc_ring_size(dev, stride);
> +
> +	err = mlx5_nodnic_alloc_ring(dev, ring, size);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_write_ring_addr(dev, ring->dma_handle, ring_addr_h,
> +					  ring_addr_l);
> +	if (err)
> +		goto err_ring_free;
> +
> +	err = mlx5_nodnic_write_ring_size(dev, ring_addr_l, size);
> +	if (err)
> +		goto err_ring_free;
> +
> +	ring->num_entries = size / stride;
> +
> +	err = mlx5_nodnic_read_qn(dev, ring,
> +				  ring_offset + MLX5_NODNIC_RING_QUEUE_NUMBER);
> +	if (err)
> +		goto err_ring_free;
> +
> +	err = mlx5_nodnic_write_ring_dbr_addr(dev, ring_offset);
> +	if (err)
> +		goto err_ring_free;
> +
> +	return 0;
> +
> +err_ring_free:
> +	mlx5_nodnic_free_ring(dev, ring);
> +	return err;
> +}
> +
> +static int mlx5_nodnic_alloc_dbr(struct mlx5_nodnic_core_dev *dev,
> +				 struct mlx5_nodnic_dbr *dbr)
> +{
> +	const u32 bytes = MLX5_NODNIC_DBR_WORDS * sizeof(__be32);
> +	dma_addr_t dma_handle;
> +	void *buf;
> +
> +	buf = dma_alloc_coherent(dev->device, bytes, &dma_handle, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	*dbr = (struct mlx5_nodnic_dbr) {
> +		.db		= (__be32 *)buf,
> +		.alloc_size	= bytes,
> +		.dma_handle	= dma_handle,
> +	};
> +
> +	return 0;
> +}
> +
> +static void mlx5_nodnic_free_dbr(struct mlx5_nodnic_core_dev *dev,
> +				 struct mlx5_nodnic_dbr *dbr)
> +{
> +	if (!dbr->db)
> +		return;
> +
> +	dma_free_coherent(dev->device, dbr->alloc_size, dbr->db,

[Severity: Low]
mlx5_nodnic_free_dbr() starts with an if (!dbr->db) guard, but never
clears dbr->db after dma_free_coherent(). After ndo_stop, or after an
unwind in mlx5_nodnic_open_queues() or mlx5_nodnic_init_cq_dbr(),
priv->dbr and priv->cq.dbr still hold the freed CPU address and DMA
handle, so the guard cannot catch a second call.

Every current caller is paired with a successful
mlx5_nodnic_alloc_dbr(), so there is no double free today. The guard
does suggest the helper is meant to be safe to call on a record that
was never allocated or was already freed, but that only holds the
first time.

Could this clear *dbr after freeing it? mlx5_nodnic_free_ring() does
the same with memset(), and mlx5_nodnic_cleanup_uar_map() resets
dev->uar_base.

> +			  dbr->dma_handle);
> +}
> +
> +static int mlx5_nodnic_init_cq_dbr(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_dbr *dbr = &dev->priv->cq.dbr;
> +	__be32 dbr_h, dbr_l;
> +	int err;
> +
> +	err = mlx5_nodnic_alloc_dbr(dev, dbr);
> +	if (err)
> +		return err;
> +
> +	dbr_l = cpu_to_be32(lower_32_bits(dbr->dma_handle));
> +	err = mlx5_nodnic_vsc_cfg_write_be32(dev->vsc_ctx,
> +					     MLX5_NODNIC_CQ_DBR_ADDR_L,
> +					     dbr_l);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write CQ DBR addr low: %d\n",
> +				     err);
> +		goto err_free_dbr;
> +	}
> +
> +	dbr_h = cpu_to_be32(upper_32_bits(dbr->dma_handle));
> +	err = mlx5_nodnic_vsc_cfg_write_be32(dev->vsc_ctx,
> +					     MLX5_NODNIC_CQ_DBR_ADDR_H,
> +					     dbr_h);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write CQ DBR addr high: %d\n",
> +				     err);
> +		goto err_free_dbr;
> +	}
> +
> +	dev->priv->cq.dbr.db[1] = MLX5_NODNIC_CQ_INIT_CMD_SN;
> +
> +	return 0;
> +
> +err_free_dbr:
> +	mlx5_nodnic_free_dbr(dev, &dev->priv->cq.dbr);
> +	return err;
> +}
> +
> +static void mlx5_nodnic_cleanup_cq_dbr(struct mlx5_nodnic_core_dev *dev)
> +{
> +	mlx5_nodnic_free_dbr(dev,  &dev->priv->cq.dbr);
> +}
> +
> +/* log_cq_size should be read after rq and sq ring sizes were set. */
> +static int mlx5_nodnic_read_cq_ring_size(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_cq *cq = &dev->priv->cq;
> +	__be32 cq_addr_l;
> +	u32 log_cq_size;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx,
> +					    MLX5_NODNIC_PORT_CQ_ADDR_L,
> +					    &cq_addr_l);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read CQ ring size: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	log_cq_size = MLX5_GET(nodnic_q_addr_l, &cq_addr_l, log_size);

[Severity: Medium]
What happens to the VSC accessors when the device stops answering
config reads? This can happen on a surprise removal, or on a link
drop before the PCI core has marked the device as disconnected.

In that window pci_read_config_dword() still returns success with
*val set to 0xffffffff. Neither mlx5_nodnic_vsc_gw_set_space() nor
mlx5_nodnic_vsc_wait_on_flag() checks for that value:

- In mlx5_nodnic_vsc_gw_set_space(), MLX5_NODNIC_VSC_CTRL_STATUS
  reads back as 0x7, so the space selection is treated as a success.

- In mlx5_nodnic_vsc_wait_on_flag(), MLX5_NODNIC_VSC_ADDR_FLAG reads
  back as 1. Every mlx5_nodnic_vsc_read() completes immediately and
  returns 0xffffffff as valid data. Every mlx5_nodnic_vsc_write()
  spins through all VSC_MAX_RETRIES iterations (128 sleeps of
  1-2 ms) before failing, with pci_cfg_access_lock() held.

The bogus values then feed the config parsing. In probe,
mlx5_nodnic_read_config() accepts all the 1-bit feature caps and
stores log_max_ring_size == 63 and log_uar_page_size == 255. These
are later used as shift counts in mlx5_nodnic_calc_ring_size() and
mlx5_nodnic_init_uar_map(). In ndo_open,
mlx5_nodnic_read_cq_ring_size() sees log_cq_size == 63 and truncates
cq->num_entries to 0.

The pci_channel_offline() check in mlx5_nodnic_vsc_gw_lock() only runs
while acquiring the gateway, and only once the error state has been
updated.

The data register can legitimately hold all-ones. Would it make sense
to check PCI_POSSIBLE_ERROR() on the control and address register
reads in mlx5_nodnic_vsc_gw_set_space() and
mlx5_nodnic_vsc_wait_on_flag(), and fail with -ENODEV there?

> +	cq->num_entries = 1ULL << log_cq_size;
> +	cq->log_num_entries = log_cq_size;
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_init_cq_ring(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_cq *cq = &dev->priv->cq;
> +	struct mlx5_nodnic_ring *ring;
> +	int err;
> +
> +	ring = &cq->ring;
> +
> +	err = mlx5_nodnic_read_cq_ring_size(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_alloc_ring(dev, ring,
> +				     (size_t)cq->num_entries *
> +				     MLX5_NODNIC_CQE_SIZE_B);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_write_ring_addr(dev, ring->dma_handle,
> +					  MLX5_NODNIC_PORT_CQ_ADDR_H,
> +					  MLX5_NODNIC_PORT_CQ_ADDR_L);
> +	if (err)
> +		goto err_free_cq;
> +
> +	return 0;
> +
> +err_free_cq:
> +	mlx5_nodnic_free_ring(dev, &cq->ring);
> +	return err;
> +}
> +
> +static void mlx5_nodnic_cleanup_cq_ring(struct mlx5_nodnic_core_dev *dev)
> +{
> +	mlx5_nodnic_free_ring(dev, &dev->priv->cq.ring);
> +}
> +
> +static int mlx5_nodnic_read_cq_n(struct mlx5_nodnic_core_dev *dev)
> +{
> +	__be32 cq_n;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, MLX5_NODNIC_CQ_N,
> +					    &cq_n);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read CQ number: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	dev->priv->cq.cqn = MLX5_GET(nodnic_cqn, &cq_n, cq_n);
> +
> +	return 0;
> +}
> +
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
> +	if (err)
> +		goto err_free_working_buffer;
> +
> +	return 0;
> +
> +err_free_working_buffer:
> +	mlx5_nodnic_free_ring(dev, work_buf);
> +	return err;
> +}
> +
> +int mlx5_nodnic_open_cq(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_cq *cq = &dev->priv->cq;
> +	int err;
> +
> +	cq->cc = 0;
> +
> +	err = mlx5_nodnic_init_cq_ring(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_init_cq_dbr(dev);
> +	if (err)
> +		goto err_cleanup_ring;
> +
> +	err = mlx5_nodnic_read_cq_n(dev);
> +	if (err)
> +		goto err_cleanup_dbr;
> +
> +	return 0;
> +
> +err_cleanup_dbr:
> +	mlx5_nodnic_cleanup_cq_dbr(dev);
> +err_cleanup_ring:
> +	mlx5_nodnic_cleanup_cq_ring(dev);
> +	return err;
> +}
> +
> +static void mlx5_nodnic_close_cq(struct mlx5_nodnic_cq *cq)
> +{
> +	struct mlx5_nodnic_core_dev *dev =
> +		container_of(cq, struct mlx5_nodnic_priv, cq)->core_dev;
> +
> +	mlx5_nodnic_cleanup_cq_dbr(dev);
> +	mlx5_nodnic_cleanup_cq_ring(dev);
> +}
> +
> +int mlx5_nodnic_open_sq(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_priv *priv = dev->priv;
> +	struct mlx5_nodnic_sq *sq = &priv->sq;
> +	struct mlx5_nodnic_ring *ring;
> +	int err;
> +
> +	sq->netdev = priv->netdev;
> +	sq->device = dev->device;
> +	sq->pc = 0;
> +	sq->cc = 0;
> +	ring = &sq->ring;
> +
> +	err = mlx5_nodnic_init_ring(dev, ring, MLX5_NODNIC_SEND_RING_OFFSET,
> +				    MLX5_NODNIC_SQ_WQEBB_B);
> +	if (err)
> +		return err;
> +
> +	ring->lkey = dev->lkey;
> +
> +	return 0;
> +}
> +
> +static void mlx5_nodnic_close_sq(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_sq *sq = &dev->priv->sq;
> +
> +	mlx5_nodnic_free_ring(dev, &sq->ring);
> +}
> +
> +int mlx5_nodnic_open_rq(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_rq *rq = &dev->priv->rq;
> +	struct mlx5_nodnic_ring *ring;
> +	int err;
> +
> +	rq->pc = 0;
> +	rq->cc = 0;
> +	ring = &rq->ring;
> +
> +	err = mlx5_nodnic_init_ring(dev, ring, MLX5_NODNIC_RECEIVE_RING_OFFSET,
> +				    MLX5_NODNIC_RQ_STRIDE_BYTES);
> +	if (err)
> +		return err;
> +
> +	ring->lkey = dev->lkey;
> +
> +	return 0;
> +}
> +
> +static void mlx5_nodnic_close_rq(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_rq *rq = &dev->priv->rq;
> +
> +	mlx5_nodnic_free_ring(dev, &rq->ring);
> +}
> +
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
> +
> +	return 0;
> +
> +err_close_cq:
> +	mlx5_nodnic_close_cq(&dev->priv->cq);
> +err_close_rq:
> +	mlx5_nodnic_close_rq(dev);
> +err_close_sq:
> +	mlx5_nodnic_close_sq(dev);
> +err_release_vsc:
> +	mlx5_nodnic_vsc_context_release(vsc_ctx);
> +err_free_dbr:
> +	mlx5_nodnic_free_dbr(dev, &dev->priv->dbr);
> +
> +	return err;
> +}
> +
> +static void mlx5_nodnic_close_queues(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_priv *priv = dev->priv;
> +
> +	mlx5_nodnic_free_ring(dev, &priv->working_buffer);
> +	mlx5_nodnic_close_cq(&priv->cq);
> +	mlx5_nodnic_close_rq(dev);
> +	mlx5_nodnic_close_sq(dev);
> +	mlx5_nodnic_free_dbr(dev, &priv->dbr);
> +}
> +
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
> +	if (up) {
> +		netif_carrier_on(priv->netdev);
> +		netdev_info(priv->netdev, "Link up\n");
> +	} else {
> +		netif_carrier_off(priv->netdev);
> +		netdev_info(priv->netdev, "Link down\n");
> +	}
> +}
> +
> +static int mlx5_nodnic_refresh_carrier_locked(struct mlx5_nodnic_priv *priv)
> +{
> +	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
> +	struct mlx5_nodnic_vsc_ctx *vsc_ctx;
> +	__be32 event;
> +	int err;
> +
> +	vsc_ctx = dev->vsc_ctx;
> +	err = mlx5_nodnic_vsc_context_acquire(vsc_ctx);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(vsc_ctx, MLX5_NODNIC_PORT_EVENT,
> +					    &event);
> +	mlx5_nodnic_vsc_context_release(vsc_ctx);
> +
> +	if (!err)
> +		mlx5_nodnic_update_carrier(priv, event);
> +
> +	return err;
> +}
> +
> +void mlx5_nodnic_refresh_carrier(struct mlx5_nodnic_priv *priv)
> +{
> +	mutex_lock(&priv->state_lock);
> +	if (test_bit(MLX5_NODNIC_STATE_OPENED, &priv->state))
> +		mlx5_nodnic_refresh_carrier_locked(priv);
> +	mutex_unlock(&priv->state_lock);
> +}
> +
> +int mlx5_nodnic_enable_port(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_vsc_ctx *vsc_ctx = dev->vsc_ctx;
> +	__be32 val = 0;
> +	int err;
> +
> +	/* data_msix_en, event_msix_en must be set before activating port */
> +	MLX5_SET(nodnic_port_network, &val, data_msix_en, 1);
> +	MLX5_SET(nodnic_port_network, &val, event_msix_en, 1);
> +	err = mlx5_nodnic_vsc_cfg_write_be32(vsc_ctx, MLX5_NODNIC_PORT_NETWORK,
> +					     val);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write port network (msix): %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	MLX5_SET(nodnic_port_network, &val, network_en, 1);
> +
> +	err = mlx5_nodnic_vsc_cfg_write_be32(vsc_ctx, MLX5_NODNIC_PORT_NETWORK,
> +					     val);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write port network (enable): %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	/* Enable bus mastering only now, after the writes above, so the
> +	 * device can't resume DMA with stale state.
> +	 */
> +	pci_set_master(dev->pdev);
> +
> +	/* dma enabling requires a separate write */
> +	MLX5_SET(nodnic_port_network, &val, dma_en, 1);
> +
> +	err = mlx5_nodnic_vsc_cfg_write_be32(vsc_ctx, MLX5_NODNIC_PORT_NETWORK,
> +					     val);
> +	if (err)
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write port network (dma): %d\n",
> +				     err);
> +
> +	return err;
> +}
> +
> +void mlx5_nodnic_disable_port(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_vsc_ctx *vsc_ctx = dev->vsc_ctx;
> +	__be32 val;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(vsc_ctx, MLX5_NODNIC_PORT_NETWORK,
> +					    &val);
> +	if (err)
> +		goto out;
> +
> +	MLX5_SET(nodnic_port_network, &val, dma_en, 0);
> +	MLX5_SET(nodnic_port_network, &val, network_en, 0);
> +	err = mlx5_nodnic_vsc_cfg_write_be32(vsc_ctx, MLX5_NODNIC_PORT_NETWORK,
> +					     val);
> +	if (err)
> +		goto out;
> +
> +	/* data_msix_en, event_msix_en can't be modified while port is active */
> +	MLX5_SET(nodnic_port_network, &val, data_msix_en, 0);
> +	MLX5_SET(nodnic_port_network, &val, event_msix_en, 0);
> +	err = mlx5_nodnic_vsc_cfg_write_be32(vsc_ctx, MLX5_NODNIC_PORT_NETWORK,
> +					     val);
> +
> +out:
> +	if (err)
> +		mlx5_nodnic_core_warn(dev,
> +				      "failed to read/write to vsc err %d\n",
> +				      err);
> +}
> +
> +static int mlx5_nodnic_init_uar_map(struct mlx5_nodnic_core_dev *dev)
> +{
> +	void __iomem *base;
> +	phys_addr_t paddr;
> +	u32 uar_page_size;
> +
> +	uar_page_size = 1U << dev->log_uar_page_size;
> +
> +	paddr = dev->bar_addr +
> +		((phys_addr_t)dev->send_ring0_uar_index * uar_page_size);
> +
> +	base = ioremap(paddr, uar_page_size);

[Severity: Medium]
Can the UAR page size and index read from the device place this
mapping outside BAR 0?

mlx5_nodnic_read_uar_size() stores the 8-bit log_uar_page_size field
without a check, and mlx5_nodnic_read_uar_index() does the same for
the 32-bit send_ring0_uar_index. In mlx5_nodnic_init_uar_map():

- 1U << dev->log_uar_page_size is undefined for values of 32 and
  above.

- Neither send_ring0_uar_index * uar_page_size nor its sum with
  dev->bar_addr is checked for overflow.

- The resulting range is never compared against
  pci_resource_len(dev->pdev, 0).

So ioremap() can be handed a physical range that does not belong to
this function. The data path later rings doorbells through
dev->uar_base, for example mlx5_nodnic_arm_cq() in the later
"net/mlx5: nodnic: Implement data path" commit.

This is not limited to misbehaving firmware. Suppose config reads
start returning all-ones partway through mlx5_nodnic_read_config(),
after the CQE format check:

- mlx5_nodnic_validate_feature_caps() passes, because every
  capability bit reads as 1.
- log_uar_page_size becomes 0xff.
- send_ring0_uar_index becomes 0xffffffff.
- mlx5_nodnic_port_init() also succeeds.

Similarly, mlx5_nodnic_pci_init() maps sizeof(*dev->iseg) bytes of
BAR 0 without checking that pci_resource_len(pdev, 0) is at least
that large.

Could the UAR parameters be bounds-checked against the BAR 0 length in
mlx5_nodnic_read_config(), so that probe fails cleanly? The BAR length
could also be checked before the init segment is mapped.

> +	if (!base) {
> +		mlx5_nodnic_core_err(dev, "failed to map UAR\n");
> +		return -ENOMEM;
> +	}
> +
> +	dev->uar_base = base;
> +
> +	return 0;
> +}
> +
> +static void mlx5_nodnic_cleanup_uar_map(struct mlx5_nodnic_core_dev *dev)
> +{
> +	if (!dev->uar_base)
> +		return;
> +
> +	iounmap(dev->uar_base);
> +	dev->uar_base = NULL;
> +}
> +
> +static int mlx5_nodnic_open_locked(struct net_device *netdev)
> +{
> +	struct mlx5_nodnic_priv *priv = netdev_priv(netdev);
> +	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
> +	int err;
> +
> +	err = mlx5_nodnic_init_uar_map(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_open_queues(dev);
> +	if (err)
> +		goto err_uar;
> +
> +	set_bit(MLX5_NODNIC_STATE_OPENED, &priv->state);
> +
> +	err = mlx5_nodnic_refresh_carrier_locked(priv);
> +	if (err)
> +		netdev_err(netdev, "Failed to query carrier, err=%d\n", err);
> +
> +	return 0;
> +
> +err_uar:
> +	mlx5_nodnic_cleanup_uar_map(dev);
> +	return err;
> +}
> +
> +int mlx5_nodnic_open(struct net_device *netdev)
> +{
> +	struct mlx5_nodnic_priv *priv = netdev_priv(netdev);
> +	int err;
> +
> +	mutex_lock(&priv->state_lock);
> +	err = mlx5_nodnic_open_locked(netdev);
> +	mutex_unlock(&priv->state_lock);
> +
> +	return err;
> +}
> +
> +static int mlx5_nodnic_close_locked(struct net_device *netdev)
> +{
> +	struct mlx5_nodnic_priv *priv = netdev_priv(netdev);
> +	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
> +
> +	clear_bit(MLX5_NODNIC_STATE_OPENED, &priv->state);
> +	netif_carrier_off(netdev);
> +	netdev_info(netdev, "Link down\n");
> +	mlx5_nodnic_close_queues(dev);
> +
> +	return 0;
> +}
> +
> +int mlx5_nodnic_close(struct net_device *netdev)
> +{
> +	struct mlx5_nodnic_priv *priv = netdev_priv(netdev);
> +	int err = 0;
> +
> +	mutex_lock(&priv->state_lock);
> +	if (!test_bit(MLX5_NODNIC_STATE_OPENED, &priv->state)) {
> +		mutex_unlock(&priv->state_lock);
> +		return 0;
> +	}
> +
> +	err = mlx5_nodnic_close_locked(netdev);
> +	mutex_unlock(&priv->state_lock);
> +
> +	mlx5_nodnic_cleanup_uar_map(priv->core_dev);
> +
> +	return err;
> +}
> +
> +static const struct net_device_ops mlx5_nodnic_netdev_ops = {
> +	.ndo_open		= mlx5_nodnic_open,
> +	.ndo_stop		= mlx5_nodnic_close,
> +};
> +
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
Should the MAC address reported by the device be validated before it
is installed on the netdev?

mlx5_nodnic_read_mac_address() builds dev->mac_address from mac_h and
mac_l with u64_to_ether_addr() and never checks the result. The
function may be unprovisioned, or the firmware may report a zero,
multicast or broadcast address. In either case that address is
installed here as is. An all-ones config read after a link drop is
enough to produce ff:ff:ff:ff:ff:ff.

mlx5_nodnic_netdev_ops has no ndo_validate_addr, so __dev_open() does
not reject the bad address when the interface is brought up. There is
also no ndo_set_mac_address, so userspace cannot replace it.

Would it be better to check is_valid_ether_addr() here and fall back
to eth_hw_addr_random() with a warning, similar to what mlx5e does?
It would also help to set .ndo_validate_addr = eth_validate_addr.

> +}
> +
> +static void mlx5_nodnic_init_priv(struct mlx5_nodnic_priv *priv,
> +				  struct net_device *netdev,
> +				  struct mlx5_nodnic_core_dev *core_dev)
> +{
> +	priv->netdev = netdev;
> +	priv->core_dev = core_dev;
> +	mutex_init(&priv->state_lock);
> +}
> +
> +static void mlx5_nodnic_cleanup_priv(struct mlx5_nodnic_priv *priv)
> +{
> +	mutex_destroy(&priv->state_lock);
> +}
> +
> +struct net_device *mlx5_nodnic_create_netdev(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_priv *priv;
> +	struct net_device *netdev;
> +
> +	netdev = alloc_etherdev_mqs(sizeof(struct mlx5_nodnic_priv), 1, 1);
> +	if (!netdev)
> +		return NULL;
> +
> +	priv = netdev_priv(netdev);
> +	mlx5_nodnic_init_priv(priv, netdev, dev);
> +	dev->priv = priv;
> +
> +	netif_carrier_off(netdev);
> +	netif_tx_disable(netdev);
> +	dev_net_set(netdev, &init_net);
> +
> +	return netdev;
> +}
> +
> +void mlx5_nodnic_cleanup_netdev(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_priv *priv;
> +	struct net_device *netdev;
> +
> +	if (!dev->priv)
> +		return;
> +
> +	priv = dev->priv;
> +	netdev = priv->netdev;
> +	if (!netdev)
> +		return;
> +
> +	if (dev->netdev_registered) {
> +		netif_device_detach(netdev);
> +		unregister_netdev(netdev);
> +		dev->netdev_registered = false;
> +	}
> +
> +	mlx5_nodnic_cleanup_priv(priv);
> +	dev->priv = NULL;
> +
> +	free_netdev(netdev);
> +}

[Severity: Medium]
Is log_cq_size range-checked anywhere before it is used here?

log_size is a 6-bit field, so log_cq_size can be anything from 0 to
63. cq->num_entries is a u32, so for log_cq_size >= 32 the result of
1ULL << log_cq_size is truncated to 0. On 32-bit kernels, where size_t
is 32 bits wide, log_cq_size values from 26 to 31 also wrap the
(size_t)cq->num_entries * MLX5_NODNIC_CQE_SIZE_B product in
mlx5_nodnic_init_cq_ring() to 0.

In both cases mlx5_nodnic_alloc_ring() is called with size 0.
Depending on the DMA backend, a zero-size dma_alloc_coherent() can
return a non-NULL address that does not own any memory. That address
is then programmed into the device as the CQ base by
mlx5_nodnic_write_ring_addr(), or passed back to dma_free_coherent()
by mlx5_nodnic_free_ring() if that write fails.

This does not need broken firmware. If the link drops during ndo_open,
the VSC read of MLX5_NODNIC_PORT_CQ_ADDR_L returns 0xffffffff and
log_cq_size becomes 63.

If open does succeed with cq->num_entries == 0, the later
"net/mlx5: nodnic: Implement data path" commit masks cq->cc with
cq->num_entries - 1 and shifts it by cq->log_num_entries. The mask
then underflows to 0xffffffff and the shift count is out of range.

Could mlx5_nodnic_read_cq_ring_size() reject values outside the range
the hardware spec allows, or at least anything that does not fit a
u32 entry count and a size_t byte count, instead of using them as is?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_pci_vsc.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_pci_vsc.c
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_pci_vsc.c
> @@ -0,0 +1,347 @@
> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
> +// Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
> +
> +#include <linux/bitfield.h>
> +#include <linux/delay.h>
> +#include <linux/pci.h>
> +#include <linux/slab.h>
> +
> +#include "nodnic_ifc.h"
> +#include "nodnic_pci_vsc.h"
> +
> +struct mlx5_nodnic_vsc_ctx {
> +	struct pci_dev		*pdev;
> +	u32			 addr;   /* VSC init segment address */
> +	u32			 offset; /* NODNIC config offset */
> +};
> +
> +#define VSC_MAX_RETRIES 2048
> +
> +enum {
> +	MLX5_NODNIC_VSC_CTRL_OFFSET = 0x4,
> +	MLX5_NODNIC_VSC_COUNTER_OFFSET = 0x8,
> +	MLX5_NODNIC_VSC_SEM_OFFSET = 0xc,
> +	MLX5_NODNIC_VSC_ADDR_OFFSET = 0x10,
> +	MLX5_NODNIC_VSC_DATA_OFFSET = 0x14,
> +};
> +
> +/* MLX5_NODNIC_VSC_CTRL_OFFSET fields */
> +#define MLX5_NODNIC_VSC_CTRL_SPACE	GENMASK(15, 0)
> +#define MLX5_NODNIC_VSC_CTRL_STATUS	GENMASK(31, 29)
> +
> +/* MLX5_NODNIC_VSC_ADDR_OFFSET fields */
> +#define MLX5_NODNIC_VSC_ADDR_SYND	BIT(30)
> +#define MLX5_NODNIC_VSC_ADDR_FLAG	BIT(31)
> +
> +static int mlx5_nodnic_vsc_pci_read(struct mlx5_nodnic_vsc_ctx *ctx,
> +				    unsigned int offset, u32 *val)
> +{
> +	int ret = pci_read_config_dword(ctx->pdev, ctx->addr + offset, val);
> +
> +	return pcibios_err_to_errno(ret);
> +}
> +
> +static int mlx5_nodnic_vsc_pci_write(struct mlx5_nodnic_vsc_ctx *ctx,
> +				     unsigned int offset, u32 val)
> +{
> +	int ret = pci_write_config_dword(ctx->pdev, ctx->addr + offset, val);
> +
> +	return pcibios_err_to_errno(ret);
> +}
> +
> +struct mlx5_nodnic_vsc_ctx *mlx5_nodnic_vsc_init(struct pci_dev *pdev)
> +{
> +	struct mlx5_nodnic_vsc_ctx *ctx;
> +
> +	ctx = kzalloc_obj(struct mlx5_nodnic_vsc_ctx, GFP_KERNEL);
> +	if (!ctx)
> +		return NULL;
> +
> +	ctx->pdev = pdev;
> +	ctx->addr = pci_find_capability(ctx->pdev, PCI_CAP_ID_VNDR);
> +	if (!ctx->addr) {
> +		dev_err(&ctx->pdev->dev,
> +			"failed to get valid vendor specific ID\n");
> +		kfree(ctx);
> +		return NULL;
> +	}
> +
> +	return ctx;
> +}
> +
> +void mlx5_nodnic_vsc_cleanup(struct mlx5_nodnic_vsc_ctx *ctx)
> +{
> +	kfree(ctx);
> +}
> +
> +int mlx5_nodnic_vsc_read_offset(struct mlx5_nodnic_vsc_ctx *ctx)
> +{
> +	u32 offset;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_read_cpu32(ctx,
> +					 MLX5_NODNIC_ISEG_NO_DRAM_NIC_OFFSET,
> +					 &offset);
> +	if (err) {
> +		dev_warn(&ctx->pdev->dev,
> +			 "failed to read no_dram_nic_offset err %d\n", err);
> +		return err;
> +	}
> +
> +	ctx->offset = offset;
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_vsc_gw_lock(struct mlx5_nodnic_vsc_ctx *ctx)
> +{
> +	struct pci_dev *pdev = ctx->pdev;
> +	u32 lock_val, counter = 0;
> +	int err, retries = 0;
> +
> +	pci_cfg_access_lock(pdev);
> +
> +	do {
> +		if (retries > VSC_MAX_RETRIES) {
> +			err = -EBUSY;
> +			goto pci_unlock;
> +		}
> +		if (pci_channel_offline(pdev)) {
> +			err = -EACCES;
> +			goto pci_unlock;
> +		}
> +
> +		/* Check if semaphore is already locked */
> +		err = mlx5_nodnic_vsc_pci_read(ctx, MLX5_NODNIC_VSC_SEM_OFFSET,
> +					       &lock_val);
> +		if (err)
> +			goto pci_unlock;
> +
> +		if (lock_val) {
> +			retries++;
> +			usleep_range(1000, 2000);
> +			continue;
> +		}
> +
> +		/* Read and write counter value, if written value is
> +		 * the same, semaphore was acquired successfully.
> +		 */
> +		err = mlx5_nodnic_vsc_pci_read(ctx,
> +					       MLX5_NODNIC_VSC_COUNTER_OFFSET,
> +					       &counter);
> +		if (err)
> +			goto pci_unlock;
> +
> +		err = mlx5_nodnic_vsc_pci_write(ctx, MLX5_NODNIC_VSC_SEM_OFFSET,
> +						counter);
> +		if (err)
> +			goto pci_unlock;
> +
> +		err = mlx5_nodnic_vsc_pci_read(ctx, MLX5_NODNIC_VSC_SEM_OFFSET,
> +					       &lock_val);
> +		if (err)
> +			goto pci_unlock;
> +
> +		retries++;
> +	} while (counter != lock_val);
> +
> +	return 0;
> +
> +pci_unlock:
> +	pci_cfg_access_unlock(pdev);
> +	return err;
> +}
> +
> +static int mlx5_nodnic_vsc_gw_unlock(struct mlx5_nodnic_vsc_ctx *ctx)
> +{
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_pci_write(ctx, MLX5_NODNIC_VSC_SEM_OFFSET,
> +					MLX5_NODNIC_VSC_UNLOCK);
> +	pci_cfg_access_unlock(ctx->pdev);
> +
> +	return err;
> +}
> +
> +static int
> +mlx5_nodnic_vsc_gw_set_space(struct mlx5_nodnic_vsc_ctx *ctx, u16 space)
> +{
> +	u32 val;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_pci_read(ctx, MLX5_NODNIC_VSC_CTRL_OFFSET, &val);
> +	if (err)
> +		return err;
> +
> +	val = u32_replace_bits(val, space, MLX5_NODNIC_VSC_CTRL_SPACE);
> +	err = mlx5_nodnic_vsc_pci_write(ctx, MLX5_NODNIC_VSC_CTRL_OFFSET, val);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_vsc_pci_read(ctx, MLX5_NODNIC_VSC_CTRL_OFFSET, &val);
> +	if (err)
> +		return err;
> +
> +	if (!FIELD_GET(MLX5_NODNIC_VSC_CTRL_STATUS, val))
> +		return -EINVAL;
> +
> +	return 0;
> +}
> +
> +int mlx5_nodnic_vsc_context_acquire(struct mlx5_nodnic_vsc_ctx *ctx)
> +{
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_gw_lock(ctx);
> +	if (err) {
> +		dev_warn(&ctx->pdev->dev, "failed to lock vsc, err %d\n", err);
> +		return err;
> +	}
> +
> +	err = mlx5_nodnic_vsc_gw_set_space(ctx, MLX5_NODNIC_VSC_SPACE_NODNIC);
> +	if (err) {
> +		dev_warn(&ctx->pdev->dev,
> +			 "failed to set vsc space, err %d\n", err);
> +		mlx5_nodnic_vsc_gw_unlock(ctx);
> +		return err;
> +	}
> +
> +	return err;
> +}
> +
> +void mlx5_nodnic_vsc_context_release(struct mlx5_nodnic_vsc_ctx *ctx)
> +{
> +	mlx5_nodnic_vsc_gw_unlock(ctx);
> +}
> +
> +static int mlx5_nodnic_vsc_wait_on_flag(struct mlx5_nodnic_vsc_ctx *ctx,
> +					u8 expected_val)
> +{
> +	int err, retries = 0;
> +	u32 flag;
> +
> +	do {
> +		if (retries > VSC_MAX_RETRIES)
> +			return -EBUSY;
> +
> +		err = mlx5_nodnic_vsc_pci_read(ctx,
> +					       MLX5_NODNIC_VSC_ADDR_OFFSET,
> +					       &flag);
> +		if (err)
> +			return err;
> +		flag = FIELD_GET(MLX5_NODNIC_VSC_ADDR_FLAG, flag);
> +		retries++;
> +
> +		if ((retries & 0xf) == 0)
> +			usleep_range(1000, 2000);
> +
> +	} while (flag != expected_val);
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_vsc_read(struct mlx5_nodnic_vsc_ctx *ctx,
> +				unsigned int address, u32 *data)
> +{
> +	int err;
> +
> +	/* Write the address with the flag and syndrome bits cleared */
> +	address &= ~(MLX5_NODNIC_VSC_ADDR_FLAG | MLX5_NODNIC_VSC_ADDR_SYND);
> +
> +	err = mlx5_nodnic_vsc_pci_write(ctx,
> +					MLX5_NODNIC_VSC_ADDR_OFFSET,
> +					address);
> +	if (err)
> +		goto out;
> +
> +	err = mlx5_nodnic_vsc_wait_on_flag(ctx, 1);
> +	if (err)
> +		goto out;
> +
> +	err = mlx5_nodnic_vsc_pci_read(ctx, MLX5_NODNIC_VSC_DATA_OFFSET, data);
> +out:
> +	return err;
> +}
> +
> +static int mlx5_nodnic_vsc_write(struct mlx5_nodnic_vsc_ctx *ctx,
> +				 unsigned int address, u32 data)
> +{
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_pci_write(ctx, MLX5_NODNIC_VSC_DATA_OFFSET, data);
> +	if (err)
> +		goto out;
> +
> +	/* Write the address with the flag bit set and the syndrome bit
> +	 * cleared.
> +	 */
> +	address &= ~(MLX5_NODNIC_VSC_ADDR_FLAG | MLX5_NODNIC_VSC_ADDR_SYND);
> +	address |= MLX5_NODNIC_VSC_ADDR_FLAG;
> +
> +	err = mlx5_nodnic_vsc_pci_write(ctx,
> +					MLX5_NODNIC_VSC_ADDR_OFFSET,
> +					address);
> +	if (err)
> +		return err;
> +
> +	/* Wait for the hardware to clear the flag to 0x0,
> +	 * indicating the write operation has completed.
> +	 */
> +	err = mlx5_nodnic_vsc_wait_on_flag(ctx, 0);
> +
> +out:
> +	return err;
> +}
> +
> +/* The PCI config space accessors already convert between the little-endian
> + * bus and CPU byte order. The *_cpu32 accessors hold the dword value in CPU
> + * byte order. The *_be32 accessors hold it in the big-endian layout used by
> + * MLX5_GET() and MLX5_SET().
> + */
> +int mlx5_nodnic_vsc_read_be32(struct mlx5_nodnic_vsc_ctx *ctx,
> +			      unsigned int address, __be32 *data)
> +{
> +	u32 val;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_read(ctx, address, &val);
> +	if (!err)
> +		*data = cpu_to_be32(val);
> +
> +	return err;
> +}
> +
> +int mlx5_nodnic_vsc_read_cpu32(struct mlx5_nodnic_vsc_ctx *ctx,
> +			       unsigned int address, u32 *data)
> +{
> +	return mlx5_nodnic_vsc_read(ctx, address, data);
> +}
> +
> +int mlx5_nodnic_vsc_write_be32(struct mlx5_nodnic_vsc_ctx *ctx,
> +			       unsigned int address, __be32 data)
> +{
> +	return mlx5_nodnic_vsc_write(ctx, address, be32_to_cpu(data));
> +}
> +
> +int mlx5_nodnic_vsc_cfg_read_be32(struct mlx5_nodnic_vsc_ctx *ctx,
> +				  unsigned int address, __be32 *data)
> +{
> +	return mlx5_nodnic_vsc_read_be32(ctx, ctx->offset + address, data);
> +}
> +
> +int mlx5_nodnic_vsc_cfg_write_be32(struct mlx5_nodnic_vsc_ctx *ctx,
> +				   unsigned int address, __be32 data)
> +{
> +	return mlx5_nodnic_vsc_write_be32(ctx, ctx->offset + address, data);
> +}
> +
> +int mlx5_nodnic_vsc_cfg_read_cpu32(struct mlx5_nodnic_vsc_ctx *ctx,
> +				   unsigned int address, u32 *data)
> +{
> +	return mlx5_nodnic_vsc_read(ctx, ctx->offset + address, data);
> +}
> +
> +int mlx5_nodnic_vsc_cfg_write_cpu32(struct mlx5_nodnic_vsc_ctx *ctx,
> +				    unsigned int address, u32 data)
> +{
> +	return mlx5_nodnic_vsc_write(ctx, ctx->offset + address, data);
> +}

[Severity: Low]
mlx5_nodnic_vsc_cfg_write_cpu32() has no callers in this patch or in
the rest of the series. Can it be dropped, together with its
prototype in nodnic_pci_vsc.h?

Most of the helpers declared in nodnic.h are also only used in the
file that defines them:

- mlx5_nodnic_open_rq(), mlx5_nodnic_open_sq(), mlx5_nodnic_open_cq(),
  mlx5_nodnic_init_working_buffer(), mlx5_nodnic_enable_port() and
  mlx5_nodnic_disable_port() are only referenced from en_cfg.c.

- mlx5_nodnic_get_fw_initializing(), mlx5_nodnic_set_nic_interface(),
  mlx5_nodnic_check_supported(), mlx5_nodnic_write_nic_interface(),
  mlx5_nodnic_read_config(), mlx5_nodnic_validate_port_link_type()
  and mlx5_nodnic_read_mac_address() are only referenced from main.c.

The same goes for mlx5_nodnic_open() and mlx5_nodnic_close() in en.h,
which are only used through mlx5_nodnic_netdev_ops in en_cfg.c.

mlx5_nodnic_enable_port() and mlx5_nodnic_disable_port() also have no
callers at all in this patch. They are only wired up later in the
series.

Could these be made static, with the prototypes dropped from the
headers, and each helper introduced in the patch that first uses it?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c
> @@ -0,0 +1,867 @@
> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
> +// Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
> +
> +#include <linux/dma-mapping.h>
> +#include <linux/etherdevice.h>
> +#include <linux/init.h>
> +#include <linux/module.h>
> +#include <linux/pci.h>
> +
> +#include "en.h"
> +#include "nodnic_ifc.h"
> +#include "nodnic.h"
> +#include "nodnic_pci_vsc.h"
> +
> +MODULE_DESCRIPTION("Nvidia Mellanox MLX5_NODNIC core driver");
> +MODULE_LICENSE("Dual BSD/GPL");
> +
> +#define MLX5_NODNIC_FW_INIT_TIMEOUT_MS 120000
> +#define MLX5_NODNIC_FW_INIT_WARN_MS 20000
> +#define MLX5_NODNIC_FW_PRE_INIT_WAIT_MS 2
> +
> +static int mlx5_nodnic_pci_enable_device(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct pci_dev *pdev = dev->pdev;
> +	int err = 0;
> +
> +	mutex_lock(&dev->pci_status_mutex);
> +	if (dev->pci_status == MLX5_NODNIC_PCI_STATUS_DISABLED) {
> +		err = pci_enable_device(pdev);
> +		if (!err)
> +			dev->pci_status = MLX5_NODNIC_PCI_STATUS_ENABLED;
> +	}
> +	mutex_unlock(&dev->pci_status_mutex);
> +
> +	return err;
> +}
> +
> +static void mlx5_nodnic_pci_disable_device(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct pci_dev *pdev = dev->pdev;
> +
> +	mutex_lock(&dev->pci_status_mutex);
> +	if (dev->pci_status == MLX5_NODNIC_PCI_STATUS_ENABLED) {
> +		pci_disable_device(pdev);
> +		dev->pci_status = MLX5_NODNIC_PCI_STATUS_DISABLED;
> +	}
> +	mutex_unlock(&dev->pci_status_mutex);
> +}
> +
> +static int request_bar(struct pci_dev *pdev)
> +{
> +	int err;
> +
> +	if (!(pci_resource_flags(pdev, 0) & IORESOURCE_MEM)) {
> +		dev_err(&pdev->dev, "Missing registers BAR, aborting\n");
> +		return -ENODEV;
> +	}
> +
> +	err = pci_request_regions(pdev, KBUILD_MODNAME);
> +	if (err)
> +		dev_err(&pdev->dev, "Couldn't get PCI resources, aborting\n");
> +
> +	return err;
> +}
> +
> +static void release_bar(struct pci_dev *pdev)
> +{
> +	pci_release_regions(pdev);
> +}
> +
> +static int set_dma_caps(struct pci_dev *pdev)
> +{
> +	if (dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64))) {
> +		int err;
> +
> +		dev_warn(&pdev->dev,
> +			 "couldn't set 64-bit PCI DMA mask\n");
> +		err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
> +		if (err) {
> +			dev_err(&pdev->dev,
> +				"can't set PCI DMA mask, aborting\n");
> +			return err;
> +		}
> +	}
> +
> +	dma_set_max_seg_size(&pdev->dev, 2u * 1024 * 1024 * 1024);
> +
> +	return 0;
> +}
> +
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
> +	pci_set_drvdata(dev->pdev, dev);
> +
> +	dev->bar_addr = pci_resource_start(pdev, 0);
> +
> +	err = mlx5_nodnic_pci_enable_device(dev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "cannot enable PCI device, aborting\n");
> +		return err;
> +	}
> +
> +	err = request_bar(pdev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "error requesting BARs, aborting\n");
> +		goto err_disable;
> +	}
> +
> +	err = set_dma_caps(pdev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed setting DMA capabilities mask, aborting\n");
> +		goto err_release_bar;
> +	}
> +
> +	dev->iseg = ioremap(dev->bar_addr, sizeof(*dev->iseg));
> +	if (!dev->iseg) {
> +		err = -ENOMEM;
> +		mlx5_nodnic_core_err(dev,
> +				     "failed mapping initialization segment, aborting\n");
> +		goto err_release_bar;
> +	}
> +
> +	dev->vsc_ctx = mlx5_nodnic_vsc_init(dev->pdev);
> +	if (!dev->vsc_ctx) {
> +		err = -EINVAL;
> +		goto err_unmap;
> +	}
> +
> +	if (!pci_find_capability(dev->pdev, PCI_CAP_ID_MSIX)) {
> +		mlx5_nodnic_core_err(dev,
> +				     "msi-x support is not supported in pci, aborting\n");
> +		err = -EOPNOTSUPP;
> +		goto err_vsc_cleanup;
> +	}
> +
> +	err = pci_alloc_irq_vectors(pdev,
> +				    MLX5_NODNIC_NUM_MSIX, MLX5_NODNIC_NUM_MSIX,
> +				    PCI_IRQ_MSIX);
> +	if (err < 0) {
> +		mlx5_nodnic_core_err(dev, "pci_alloc_irq_vectors failed: %d\n",
> +				     err);
> +		goto err_vsc_cleanup;
> +	}
> +
> +	return 0;
> +
> +err_vsc_cleanup:
> +	mlx5_nodnic_vsc_cleanup(dev->vsc_ctx);
> +err_unmap:
> +	iounmap(dev->iseg);
> +err_release_bar:
> +	release_bar(dev->pdev);
> +err_disable:
> +	mlx5_nodnic_pci_disable_device(dev);
> +	return err;
> +}
> +
> +int mlx5_nodnic_get_fw_initializing(struct mlx5_nodnic_core_dev *dev,
> +				    u8 *initializing)
> +{
> +	__be32 data;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_read_be32(dev->vsc_ctx,
> +					MLX5_NODNIC_ISEG_INITIALIZING,
> +					&data);
> +	if (err)
> +		return err;
> +
> +	*initializing = MLX5_GET(nodnic_iseg_initializing_word, &data,
> +				 initializing);
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_wait_fw_init(struct mlx5_nodnic_core_dev *dev,
> +				    const char *init_state)
> +{
> +	unsigned long timeout =
> +		msecs_to_jiffies(MLX5_NODNIC_FW_INIT_TIMEOUT_MS);
> +	unsigned long warn_interval =
> +		msecs_to_jiffies(MLX5_NODNIC_FW_INIT_WARN_MS);
> +	unsigned long warn = jiffies + warn_interval;
> +	unsigned long end = jiffies + timeout;
> +	u8 fw_initializing;
> +	int err;
> +
> +	do {
> +		err = mlx5_nodnic_vsc_context_acquire(dev->vsc_ctx);
> +		if (err)
> +			return err;
> +
> +		err = mlx5_nodnic_get_fw_initializing(dev, &fw_initializing);
> +		mlx5_nodnic_vsc_context_release(dev->vsc_ctx);
> +		if (err) {
> +			mlx5_nodnic_core_err(dev,
> +					     "failed to read FW initializing state: %d\n",
> +					     err);
> +			return err;
> +		}
> +
> +		if (!fw_initializing)
> +			break;
> +
> +		if (time_after(jiffies, end)) {
> +			mlx5_nodnic_core_err(dev,
> +					     "timeout waiting for FW to exit %s state (%u ms)\n",
> +					     init_state,
> +					     MLX5_NODNIC_FW_INIT_TIMEOUT_MS);
> +			return -ETIMEDOUT;
> +		}
> +		if (time_after(jiffies, warn)) {
> +			mlx5_nodnic_core_warn(dev,
> +					      "FW still in %s state, %u ms remaining (state=0x%x)\n",
> +					      init_state,
> +					      jiffies_to_msecs(end - jiffies),
> +					      fw_initializing);
> +
> +			warn = jiffies + warn_interval;
> +		}
> +		msleep(MLX5_NODNIC_FW_PRE_INIT_WAIT_MS);
> +	} while (true);
> +
> +	return 0;
> +}
> +
> +int mlx5_nodnic_check_supported(struct mlx5_nodnic_core_dev *dev)
> +{
> +	__be32 initializing_word;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_read_be32(dev->vsc_ctx,
> +					MLX5_NODNIC_ISEG_INITIALIZING,
> +					&initializing_word);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed reading NODNIC initializing word: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	if (!(MLX5_GET(nodnic_iseg_initializing_word, &initializing_word,
> +		       nic_interface_supported) &
> +		       BIT(MLX5_NODNIC_ISEG_NIC_INTERFACE_NO_DRAM_NIC))) {
> +		mlx5_nodnic_core_err(dev,
> +				     "NODNIC is not supported, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return 0;
> +}
> +
> +int mlx5_nodnic_write_nic_interface(struct mlx5_nodnic_core_dev *dev,
> +				    int interface)
> +{
> +	__be32 dword;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_read_be32(dev->vsc_ctx,
> +					MLX5_NODNIC_ISEG_NIC_INTERFACE,
> +					&dword);
> +	if (err)
> +		return err;
> +
> +	MLX5_SET(nodnic_iseg_cmdq_addr_l, &dword, nic_interface, interface);
> +
> +	err = mlx5_nodnic_vsc_write_be32(dev->vsc_ctx,
> +					 MLX5_NODNIC_ISEG_NIC_INTERFACE,
> +					 dword);
> +
> +	return err;
> +}
> +
> +int mlx5_nodnic_set_nic_interface(struct mlx5_nodnic_core_dev *dev)
> +{
> +	int interface = MLX5_NODNIC_ISEG_NIC_INTERFACE_NO_DRAM_NIC;
> +	int err;
> +
> +	err = mlx5_nodnic_check_supported(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_write_nic_interface(dev, interface);
> +	if (err)
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to write nic_interface err %d\n",
> +				     err);
> +
> +	return err;
> +}
> +
> +static int mlx5_nodnic_read_general_caps(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u8 hardware_format, revision;
> +	bool support_receive_filters;
> +	__be32 caps;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx,
> +					    MLX5_NODNIC_GENERAL_CONFIG_CAPS,
> +					    &caps);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read general caps: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	revision = MLX5_GET(nodnic_gen_cfg_caps, &caps, revision);
> +	hardware_format = MLX5_GET(nodnic_gen_cfg_caps, &caps, hardware_format);
> +	if (revision != 1) {
> +		mlx5_nodnic_core_err(dev, "revision is not 1, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (hardware_format != 1) {
> +		mlx5_nodnic_core_err(dev,
> +				     "hardware format is not 1, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	dev->log_working_buffer_size = MLX5_GET(nodnic_gen_cfg_caps, &caps,
> +						log_working_buffer_size);
> +	support_receive_filters = MLX5_GET(nodnic_gen_cfg_caps, &caps,
> +					   support_receive_filter);
> +	if (!support_receive_filters) {
> +		mlx5_nodnic_core_err(dev,
> +				     "receive filters are not supported, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_read_ring_config(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u32 addr = MLX5_NODNIC_GENERAL_CONFIG_LOG_MAX_RING_SIZE;
> +	__be32 data;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, addr, &data);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read ring config: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	dev->log_max_ring_size = MLX5_GET(nodnic_gen_cfg_log_max_ring_size,
> +					  &data, log_max_ring_size);
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_read_lkey(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u32 lkey;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_cpu32(dev->vsc_ctx,
> +					     MLX5_NODNIC_GENERAL_CONFIG_LKEY,
> +					     &lkey);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read lkey: %d\n", err);
> +		return err;
> +	}
> +
> +	dev->lkey = lkey;
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_read_cqe_format(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u32 addr = MLX5_NODNIC_GENERAL_CONFIG_CQE_FORMAT;
> +	u8 cqe_format;
> +	__be32 data;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, addr, &data);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read CQE format: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	cqe_format = MLX5_GET(nodnic_gen_cfg_cqe_format, &data, cqe_format);
> +	if (cqe_format != 0) {
> +		mlx5_nodnic_core_err(dev,
> +				     "cqe format is not legacy (0x0), aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_read_uar_index(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u32 addr = MLX5_NODNIC_PORT_SEND_RING0_UAR_INDEX;
> +	u32 uar_index;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_cpu32(dev->vsc_ctx, addr, &uar_index);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read UAR index: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	dev->send_ring0_uar_index = uar_index;
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_read_uar_size(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u32 addr = MLX5_NODNIC_GENERAL_CONFIG_LOG_UAR_PAGE_SIZE;
> +	__be32 uar_size;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, addr, &uar_size);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read UAR size: %d\n", err);
> +		return err;
> +	}
> +
> +	dev->log_uar_page_size = MLX5_GET(nodnic_gen_cfg_log_uar_page_size,
> +					  &uar_size, log_uar_page_size);
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_validate_feature_caps(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u32 addr = MLX5_NODNIC_GENERAL_CONFIG_FEATURE_CAPS;
> +	u8 support_uar_tx_doorbell, support_bar_cq_ctrl;
> +	u8 data_msix_support, event_msix_support;
> +	__be32 data;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx, addr, &data);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read feature caps: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	support_uar_tx_doorbell = MLX5_GET(nodnic_gen_cfg_feature_caps, &data,
> +					   support_uar_tx_doorbell);
> +	if (!support_uar_tx_doorbell) {
> +		mlx5_nodnic_core_err(dev,
> +				     "UAR tx doorbell is not supported, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	support_bar_cq_ctrl = MLX5_GET(nodnic_gen_cfg_feature_caps, &data,
> +				       support_bar_cq_ctrl);
> +	if (!support_bar_cq_ctrl) {
> +		mlx5_nodnic_core_err(dev,
> +				     "UAR cq arming is not supported, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	data_msix_support = MLX5_GET(nodnic_gen_cfg_feature_caps, &data,
> +				     data_msix_support);
> +	if (!data_msix_support) {
> +		mlx5_nodnic_core_err(dev,
> +				     "data MSI-X is not supported, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	event_msix_support = MLX5_GET(nodnic_gen_cfg_feature_caps, &data,
> +				      event_msix_support);
> +	if (!event_msix_support) {
> +		mlx5_nodnic_core_err(dev,
> +				     "event MSI-X is not supported, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return 0;
> +}
> +
> +int mlx5_nodnic_read_config(struct mlx5_nodnic_core_dev *dev)
> +{
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_read_offset(dev->vsc_ctx);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to read VSC offset, err=%d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	err = mlx5_nodnic_read_general_caps(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_read_ring_config(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_read_lkey(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_read_cqe_format(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_validate_feature_caps(dev);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_read_uar_size(dev);
> +	if (err)
> +		return err;
> +
> +	return mlx5_nodnic_read_uar_index(dev);
> +}
> +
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
> +
> +static int mlx5_nodnic_dev_init(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_vsc_ctx *vsc_ctx = dev->vsc_ctx;
> +	int err;
> +
> +	err = mlx5_nodnic_wait_fw_init(dev, "pre-FLR");
> +	if (err)
> +		return err;
> +
> +	err = pci_save_state(dev->pdev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "pci_save_state failed: %d\n", err);
> +		return err;
> +	}
> +
> +	err = pcie_flr(dev->pdev);

[Severity: Medium]
Should this FLR run with user config space access blocked, and
through a helper that honours the FLR capability and reset quirks?

mlx5_nodnic_dev_init() runs pci_save_state(), pcie_flr() and
pci_restore_state() with only the device lock held, and pcie_flr()
does not take pci_cfg_access_lock() itself. The sysfs and procfs
config accessors (pci_user_read_config_*() and
pci_user_write_config_*()) only wait on dev->block_cfg_access, not on
the device lock.

So udev, lspci, setpci or VSC tools can touch the function while it
is in reset and may be discarding requests. They can also race with
pci_restore_state() rewriting the BARs, the command register and the
MSI-X state.

pcie_flr() also sets PCI_EXP_DEVCTL_BCR_FLR unconditionally. Unlike
pcie_reset_flr(), it does not check PCI_EXP_DEVCAP_FLR or
PCI_DEV_FLAGS_NO_FLR_RESET.

Would it cover both points to wrap the save/reset/restore sequence in
pci_cfg_access_lock()/pci_cfg_access_unlock(), and to call
pcie_reset_flr(dev->pdev, false) instead of pcie_flr()?

> +	pci_restore_state(dev->pdev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "pcie_flr failed with error code %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	err = mlx5_nodnic_wait_fw_init(dev, "post-FLR");
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_vsc_context_acquire(vsc_ctx);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_set_nic_interface(dev);
> +	mlx5_nodnic_vsc_context_release(vsc_ctx);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "mlx5_nodnic_set_nic_interface failed with error code %d\n",
> +				     err);
> +		goto disable_nic;
> +	}
> +
> +	err = mlx5_nodnic_wait_fw_init(dev, "post-MLX5_NODNIC setup");
> +	if (err)
> +		goto disable_nic;
> +
> +	err = mlx5_nodnic_vsc_context_acquire(vsc_ctx);
> +	if (err)
> +		goto disable_nic;
> +
> +	err = mlx5_nodnic_read_config(dev);
> +	if (err)
> +		mlx5_nodnic_core_err(dev,
> +				     "mlx5_nodnic_read_config failed with error code %d\n",
> +				     err);
> +
> +	mlx5_nodnic_vsc_context_release(vsc_ctx);
> +	if (err)
> +		goto disable_nic;
> +
> +	return 0;
> +
> +disable_nic:
> +	mlx5_nodnic_dev_cleanup(dev);
> +	return err;
> +}
> +
> +int mlx5_nodnic_validate_port_link_type(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u8 link_type;
> +	__be32 event;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_be32(dev->vsc_ctx,
> +					    MLX5_NODNIC_PORT_EVENT,
> +					    &event);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev, "failed to read port event: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	link_type = MLX5_GET(nodnic_port_event, &event, link_type);
> +	if (!link_type) {
> +		mlx5_nodnic_core_err(dev, "port is not Ethernet, aborting\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return 0;
> +}
> +
> +int mlx5_nodnic_read_mac_address(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u32 mac_h, mac_l;
> +	u64 mac;
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_cfg_read_cpu32(dev->vsc_ctx,
> +					     MLX5_NODNIC_PORT_MAC_ADDR_H,
> +					     &mac_h);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to read MAC address high: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	err = mlx5_nodnic_vsc_cfg_read_cpu32(dev->vsc_ctx,
> +					     MLX5_NODNIC_PORT_MAC_ADDR_L,
> +					     &mac_l);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "failed to read MAC address low: %d\n",
> +				     err);
> +		return err;
> +	}
> +
> +	mac = ((u64)mac_h << 32) | mac_l;
> +
> +	u64_to_ether_addr(mac, dev->mac_address);
> +
> +	return 0;
> +}
> +
> +static int mlx5_nodnic_port_init(struct mlx5_nodnic_core_dev *dev)
> +{
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_context_acquire(dev->vsc_ctx);
> +	if (err)
> +		return err;
> +
> +	err = mlx5_nodnic_validate_port_link_type(dev);
> +	if (err)
> +		goto release;
> +
> +	err = mlx5_nodnic_read_mac_address(dev);
> +	if (err)
> +		goto release;
> +
> +release:
> +	mlx5_nodnic_vsc_context_release(dev->vsc_ctx);
> +	return err;
> +}
> +
> +static irqreturn_t mlx5_nodnic_event_irq_thread(int irq, void *data)
> +{
> +	struct mlx5_nodnic_priv *priv = data;
> +
> +	if (!netif_device_present(priv->netdev))
> +		return IRQ_HANDLED;
> +
> +	mlx5_nodnic_refresh_carrier(priv);
> +
> +	return IRQ_HANDLED;
> +}
> +
> +static int mlx5_nodnic_event_irq_setup(struct mlx5_nodnic_core_dev *dev)
> +{
> +	int irqn, err;
> +
> +	irqn = pci_irq_vector(dev->pdev, MLX5_NODNIC_EVENT_MSIX);
> +	if (irqn < 0) {
> +		mlx5_nodnic_core_err(dev,
> +				     "pci_irq_vector for event failed: %d\n",
> +				     irqn);
> +		return irqn;
> +	}
> +
> +	err = request_threaded_irq(irqn, NULL, mlx5_nodnic_event_irq_thread,
> +				   IRQF_ONESHOT, "mlx5_nodnic-event",
> +				   dev->priv);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "request_threaded_irq for event failed\n");
> +		return err;
> +	}
> +
> +	dev->event_irqn = irqn;
> +
> +	return 0;
> +}
> +
> +static void mlx5_nodnic_event_irq_cleanup(struct mlx5_nodnic_core_dev *dev)
> +{
> +	if (dev->event_irqn < 0)
> +		return;
> +	free_irq(dev->event_irqn, dev->priv);
> +	dev->event_irqn = -1;
> +}
> +
> +static int mlx5_nodnic_probe_one(struct pci_dev *pdev,
> +				 const struct pci_device_id *id)
> +{
> +	struct mlx5_nodnic_core_dev *dev;
> +	struct net_device *netdev;
> +	int err;
> +
> +	dev = kzalloc_obj(struct mlx5_nodnic_core_dev, GFP_KERNEL);
> +	if (!dev)
> +		return -ENOMEM;
> +
> +	dev->device = &pdev->dev;
> +	dev->pdev = pdev;
> +	dev->event_irqn = -1;
> +
> +	err = mlx5_nodnic_pci_init(dev, pdev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "mlx5_nodnic_pci_init failed with error code %d\n",
> +				     err);
> +		goto err;
> +	}
> +
> +	err = mlx5_nodnic_dev_init(dev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "mlx5_nodnic_dev_init failed with error code %d\n",
> +				     err);
> +		goto err_pci_cleanup;
> +	}
> +
> +	err = mlx5_nodnic_port_init(dev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "mlx5_nodnic_port_init failed with error code %d\n",
> +				     err);
> +		goto err_dev_cleanup;
> +	}
> +
> +	netdev = mlx5_nodnic_create_netdev(dev);
> +	if (!netdev) {
> +		err = -ENOMEM;
> +		mlx5_nodnic_core_err(dev,
> +				     "mlx5_nodnic_create_netdev failed with error code %d\n",
> +				     err);
> +		goto err_dev_cleanup;
> +	}
> +
> +	mlx5_nodnic_build_netdev(netdev);
> +
> +	err = mlx5_nodnic_event_irq_setup(dev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "mlx5_nodnic_event_irq_setup failed with error code %d\n",
> +				     err);
> +		goto err_netdev_cleanup;
> +	}
> +
> +	err = register_netdev(netdev);
> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "register_netdev failed with error code %d\n",
> +				     err);
> +		goto err_irq_cleanup;
> +	}
> +	dev->netdev_registered = true;
> +
> +	dev->state = NODNIC_DEVICE_STATE_UP;
> +
> +	pci_save_state(pdev);
> +
> +	return 0;
> +
> +err_irq_cleanup:
> +	mlx5_nodnic_event_irq_cleanup(dev);
> +err_netdev_cleanup:
> +	mlx5_nodnic_cleanup_netdev(dev);
> +err_dev_cleanup:
> +	mlx5_nodnic_dev_cleanup(dev);
> +err_pci_cleanup:
> +	mlx5_nodnic_pci_close(dev);
> +err:
> +	kfree(dev);
> +	return err;
> +}
> +
> +static void mlx5_nodnic_remove_one(struct pci_dev *pdev)
> +{
> +	struct mlx5_nodnic_core_dev *dev = pci_get_drvdata(pdev);
> +
> +	if (!dev)
> +		return;
> +
> +	mlx5_nodnic_event_irq_cleanup(dev);
> +	mlx5_nodnic_cleanup_netdev(dev);
> +	mlx5_nodnic_dev_cleanup(dev);
> +	mlx5_nodnic_pci_close(dev);
> +	kfree(dev);
> +}
> +
> +static const struct pci_device_id mlx5_nodnic_core_pci_table[] = {
> +	{ PCI_VDEVICE(MELLANOX, 0xc2d6) }, /* BlueField-4 nodnic rshim PF */
> +	{ }
> +};
> +
> +MODULE_DEVICE_TABLE(pci, mlx5_nodnic_core_pci_table);
> +
> +static struct pci_driver mlx5_nodnic_core_driver = {
> +	.name = KBUILD_MODNAME,
> +	.id_table = mlx5_nodnic_core_pci_table,
> +	.probe = mlx5_nodnic_probe_one,
> +	.remove = mlx5_nodnic_remove_one,
> +};
> +
> +static int __init mlx5_nodnic_init(void)
> +{
> +	return pci_register_driver(&mlx5_nodnic_core_driver);
> +}
> +
> +static void __exit mlx5_nodnic_cleanup(void)
> +{
> +	pci_unregister_driver(&mlx5_nodnic_core_driver);
> +}
> +
> +module_init(mlx5_nodnic_init);
> +module_exit(mlx5_nodnic_cleanup);

[Severity: Medium]
How is this driver expected to cope with a sync firmware reset issued
through mlx5_core, e.g. devlink reload with action fw_activate?

mlx5_nodnic binds to device ID 0xc2d6, and mlx5_core's fw_reset.c
lists the same ID in mgt_ifc_device_ids[]. mlx5_check_dev_ids()
therefore skips this function, and mlx5_sync_pci_reset() goes ahead
with mlx5_pci_link_toggle() or mlx5_pci_reset_bus() on the shared
bridge while mlx5_nodnic is bound and may have its queues open.

mlx5_nodnic_core_driver has no err_handler. Nothing quiesces the
SQ/RQ/CQ DMA before the reset, and nothing re-runs the
mlx5_nodnic_dev_init() sequence afterwards. Restoring config space
does not bring back any of the following:

- the NO_DRAM_NIC interface selection
- the ring, CQ, doorbell record and working buffer addresses
  programmed over VSC
- the port network enable bits

Later in the series, mlx5_nodnic_poll_health() in health.c sees the
disabled or reset interface and latches dev->state to
NODNIC_DEVICE_STATE_INTERNAL_ERROR. From then on,
mlx5_nodnic_open_locked() returns -EIO until the driver is unbound and
rebound by hand.

Would reset_prepare/reset_done callbacks be enough here? The
pci_reset_bus() path should call them, but as far as I can tell the
link toggle path does not. Or does mlx5_core need to know that a
nodnic function is bound, and refuse or coordinate the reset?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214094222.264902-1-tariqt%40nvidia.com
