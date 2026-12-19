Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723702;
	b=dG8D0+FSJmnLgVzzwTMhZfqzMTWA94QG1jVE/o6IkI2P7QzjdFh/7CwgjeD/rjuagUst
	 xps+8clFSkwT1Q6OAxtYUPGMxT3InxRG16OR8ti8aanFAuoD9mNEIdXWw2b7CtMR+71m1
	 08ZiyIETCcONF1DJ4R9ZE7jGKEAFlzpuLjQMY6AH0zsiN0BzCH6nOWz/RZ0Od70hklsuF
	 8MB4boUxbC285dDyGM/tajv7opZj6ii7zl78nhBN2KrQgiPEhSwtLX8Tuwmg1QvgCAgbt
	 1fSprK2zKwTmiilElYnlBwIRkKDKk2qtErut1+12yb+WdZT4RZio4MKEw66KDj+XpKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723702;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SzsEziwuNFN9z3yK0H3TPSVkWu7TuBVb3z9n/Ztu6+w=;
	b=Btz9Qqlg7TjfqivrR6IA84Gx4QRT+AbgHx00cB+onaUXMA/PJRTSVIG+HrLBgAkB1UpC
	 1ACKwY4cqw13ZpkDKbOs3busoGJrBdv14lHf1GVyi8aNgeUjb4rCE3AYjSiwudqyxUGyz
	 nt20nysCOml4hHza/QNzebGwnyLeEoSrituEfezAXHIo5tWtLxILRYlGOreijZD+PHgLr
	 Oov4jIRYjRI9o7XVdPnLC7nXrgZKc/0BZa/sIoL3E3Fw9EntCr/wdm+8D6PRejpcqnjgc
	 gJv7/+yrLMGtsuPYsTLEWMx4v6FF1VkaiHOAdWJaG3VPnNtfYjtalnqVvMuecwtkZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iubkUL2E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43041606A688;
	Sat, 19 Dec 2026 23:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iubkUL2E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFDF21F000DB;
	Sat, 19 Dec 2026 23:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723701;
	bh=SzsEziwuNFN9z3yK0H3TPSVkWu7TuBVb3z9n/Ztu6+w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iubkUL2EAQT6a/XwVV5H92KtOmld5ERC97FPRY9gkV0Q7R5zuopfY3Z18Ec3rTIp0
	 yiNDdG3bYLIQSNm9FLqjmxlgudimSrCXuh/Ylzo9V0iw94DuMyvXCJed6XcM670FCc
	 gZ9BEspZy5jtCwxPB81Fk0S0KqE4JZlpzlzcmqThMveD0SaNUNGuCQ0WvbsXGY48MD
	 MMx6rBuDLClFzgKEkxZ7XhqjlCABWPWczkN62VwZs/AcDI/S/ZwA+5aIDwzuBIBNZE
	 YKrz+r5amuL0calkb/TcPNBj3ho7S5PgY9mJtAzvwfFy/8/KMwq2iANKeexmY/h4kv
	 W1xNja6A8cRww==
Subject: Re: [PATCH net-next V6 2/5] net/mlx5: nodnic: Implement data path
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, shshitrit@nvidia.com, horms@kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
Date: Sat, 19 Dec 2026 23:41:40 +0000
Message-ID: <179772370056.3147.14937591445637517559@kernel.org>
In-Reply-To: <20261218060445.2261979-3-tariqt@nvidia.com>
References: <20261218060445.2261979-3-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Error CQEs never trigger any queue recovery.
- [Medium] The CQ arm doorbell sequence number starts from two values
  that disagree.
- [Medium] net/mlx5: nodnic: GFP_ATOMIC RX ring alloc in
  mlx5_nodnic_rq_alloc_pages()
- [Low] The commit message does not mention that this patch now turns the
  NODNIC port on and off from ndo_open and ndo_stop.
- [Low] net/mlx5: nodnic: missing bounds checks on VSC ring, CQ, and UAR
  config

--

net/mlx5: nodnic: Implement data path

This patch adds the TX and RX data paths to the mlx5_nodnic driver. It
adds WQE posting, page-pool backed RX buffers, a shared-CQ NAPI poll
loop with CQ re-arming, and TX/RX checksum offload. It also wires up
ndo_start_xmit and ndo_features_check and sets IFF_DISABLE_NETPOLL.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> new file mode 100644
> index 0000000000000..cbea731fbdd2c
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> @@ -0,0 +1,269 @@

[ ... ]

> +static void mlx5_nodnic_handle_err_cqe(struct mlx5_nodnic_cq *cq,
> +				       struct mlx5_cqe64 *cqe64,
> +				       int napi_budget)
> +{

[ ... ]

> +	if (opcode == OPCODE_CQ_SEND_ERR) {
> +		struct mlx5_nodnic_sq *sq = &priv->sq;
> +		u16 sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
> +
> +		mlx5_nodnic_complete_send_wqe(sq, &sq->wqe_info[sq_pi],
> +					      napi_budget);
> +	} else {
> +		struct mlx5_nodnic_rq *rq = &priv->rq;
> +		u16 ci = wqe_counter & (rq->ring.num_entries - 1);
> +
> +		mlx5_nodnic_release_rx_wqe(rq, ci);
> +	}
> +}

[Severity: Medium]

After an SQ or RQ error completion, is anything expected to recover the
queue? mlx5_nodnic_handle_err_cqe() releases only the one slot named by
wqe_counter. Nothing resets the SQ or RQ, cycles the port, or schedules
recovery work. There is also no ndo_tx_timeout handler.

mlx5_nodnic_napi_poll() then reposts every free RX slot unconditionally:

    if (!mlx5_nodnic_rq_post_wqes(priv))
        return budget;

mlx5e treats LOCAL_QP_OP_ERR, LOCAL_LENGTH_ERR, LOCAL_PROT_ERR and
WR_FLUSH_ERR as needing recovery (see cqe_syndrome_needs_recover() in
core/en/health.h).

Suppose the NODNIC hardware also leaves the work queue in an error state
after one of these completions. Would each reposted RX buffer then come
back as another flush error CQE? NAPI would keep cycling through
release, repost and flush in softirq, with only rate-limited logs. On the
TX side, every later transmit would be flushed silently. Only ifdown/ifup
would recover.

There might also be a remote trigger. mlx5_nodnic_rq_post_one() gives
each RX WQE a fixed-size buffer:

    wqe->byte_count = cpu_to_be32(MLX5_NODNIC_HW_MTU);

As far as I can see, no MTU or maximum frame size is programmed into the
port, and nodnic_ifc.h has no field for one. If the firmware default
accepts frames larger than 1522 bytes, could a single oversized frame
from a peer cause LOCAL_LENGTH_ERR on the RQ?

This looks the same at the end of the series. Later patches only add
stats calls to this path, and the health monitoring patch says recovery
from fatal errors is not handled.

[ ... ]

> +void mlx5_nodnic_arm_cq(struct mlx5_nodnic_cq *cq)
> +{
> +	struct mlx5_nodnic_core_dev *dev =
> +		container_of(cq, struct mlx5_nodnic_priv, cq)->core_dev;
> +	__be32 doorbell[2];
> +	u32 sn, ci, val;
> +
> +	sn = cq->arm_sn & 3;
> +	ci = cq->cc & 0xffffff;
> +	val = sn << 28 | MLX5_CQ_DB_REQ_NOT | ci;
> +
> +	/* arm_db is the second dword of the CQ doorbell record */
> +	cq->dbr.db[1] = cpu_to_be32(val);

[Severity: Medium]

Do the initial arm sequence numbers agree? On every open,
mlx5_nodnic_init_cq_dbr() seeds this same dword with cmd_sn 2:

    #define MLX5_NODNIC_CQ_INIT_CMD_SN cpu_to_be32(2 << 28)
    ...
    dev->priv->cq.dbr.db[1] = MLX5_NODNIC_CQ_INIT_CMD_SN;

This patch starts the software counter at 0 in mlx5_nodnic_open_cq():

    cq->arm_sn = 0;

The first arm after open comes from the napi_schedule() in
mlx5_nodnic_activate_queues(). No interrupt has incremented arm_sn yet,
so the arm is written with sn 0:

ndo_open
  mlx5_nodnic_activate_queues()
    napi_schedule()
      mlx5_nodnic_napi_poll()
        napi_complete_done()
        mlx5_nodnic_arm_cq()    <- sn = 0, DBR was seeded with sn = 2

The mlx5 arm protocol uses cmd_sn to tell new arm requests from stale
ones. The firmware might take its expected sn from the seeded value, or
keep CQ sn state across close/open while arm_sn goes back to 0. Could
this first arm be ignored in either case?

If so, no data interrupt would arrive after the first NAPI completion.
RX would stall, TX completions would never be reaped, and the TX queue
would eventually stop.

If the firmware accepts sn 0 as a new request because it differs from
2, this is harmless. Could a comment explain why the seed is 2 while
arm_sn starts at 0?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
> index 5aa954732cce1..41d3730d0b843 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c

[ ... ]

> @@ -578,6 +648,152 @@ void mlx5_nodnic_refresh_carrier(struct mlx5_nodnic_priv *priv)

[ ... ]

> +/* If the port can't be disabled, stop the device from mastering the bus,
> + * so it can't DMA into the buffers that are about to be freed.
> + * Bus mastering is restored on the next open.
> + */
> +static void mlx5_nodnic_quiesce_port(struct mlx5_nodnic_core_dev *dev)
> +{
> +	int err;
> +
> +	err = mlx5_nodnic_vsc_context_acquire(dev->vsc_ctx);
> +	if (!err) {
> +		err = mlx5_nodnic_disable_port(dev);
> +		mlx5_nodnic_vsc_context_release(dev->vsc_ctx);
> +	}
> +
> +	if (err)
> +		pci_clear_master(dev->pdev);
> +}
> +
> +static int mlx5_nodnic_activate_queues(struct mlx5_nodnic_core_dev *dev)
> +{

[ ... ]

> +	err = mlx5_nodnic_enable_port(dev);
> +	mlx5_nodnic_vsc_context_release(dev->vsc_ctx);
> +	if (err)
> +		goto err_port;

[Severity: Low]

This isn't a bug, but should the commit message describe the port
enable/disable changes? In the parent commit, mlx5_nodnic_enable_port()
and mlx5_nodnic_disable_port() had no callers.

With this patch:

- ndo_open turns on data/event MSI-X, network_en, receive_filter_en,
  dma_en and bus mastering through mlx5_nodnic_activate_queues().
- mlx5_nodnic_disable_port() now returns int instead of void.
- ndo_stop and the open error path call mlx5_nodnic_quiesce_port().
  If the VSC acquire or the port disable fails, that function calls
  pci_clear_master() on the PCI function.

Clearing bus mastering also blocks the event interrupt until the next
successful open. The changelog only covers the TX/RX/NAPI work.

[ ... ]

> @@ -432,14 +488,28 @@ int mlx5_nodnic_open_sq(struct mlx5_nodnic_core_dev *dev)
>  
>  	ring->lkey = dev->lkey;
>  
> +	sq->wqe_info = kvcalloc(ring->num_entries,
> +				sizeof(struct mlx5_nodnic_tx_wqe_info),
> +				GFP_KERNEL);
> +	if (!sq->wqe_info) {
> +		err = -ENOMEM;
> +		goto err_free_ring;
> +	}
> +
>  	return 0;
> +
> +err_free_ring:
> +	mlx5_nodnic_free_ring(dev, ring);
> +	return err;
>  }
>  
>  static void mlx5_nodnic_close_sq(struct mlx5_nodnic_core_dev *dev)
>  {
>  	struct mlx5_nodnic_sq *sq = &dev->priv->sq;
>  
> +	mlx5_nodnic_sq_free_pending(sq);
>  	mlx5_nodnic_free_ring(dev, &sq->ring);
> +	kvfree(sq->wqe_info);
>  }
>  
>  int mlx5_nodnic_open_rq(struct mlx5_nodnic_core_dev *dev)

[Severity: Low]
Should the ring, CQ and UAR geometry read over the VSC be sanity
checked before the new data path starts indexing with it?

dev->log_max_ring_size, log_cq_size, dev->log_uar_page_size and
dev->send_ring0_uar_index come straight from VSC reads, and nothing
range checks them. This patch adds several consumers that trust them:

- mlx5_nodnic_calc_ring_size() computes 1U << dev->log_max_ring_size
  from a 6-bit field, which is undefined for values of 32 and above.
  For small values the ring size drops below the stride and
  ring->num_entries becomes 0. kvcalloc() in mlx5_nodnic_open_sq()
  and mlx5_nodnic_rq_alloc_pages() then returns ZERO_SIZE_PTR, and
  the num_entries - 1 masks in mlx5_nodnic_sq_get_pi(),
  mlx5_nodnic_rq_get_pi(), mlx5_nodnic_handle_recv_cqe() and
  mlx5_nodnic_handle_err_cqe() turn into 0xffffffff. A wqe_counter
  from the CQE would then index far past the end of wqe_info and
  rq->pages.

- For log_cq_size of 32 or more, mlx5_nodnic_read_cq_ring_size()
  truncates cq->num_entries to 0, and the shift in
  mlx5_nodnic_cq_get_sw_ownership_val() is undefined. On 32-bit
  builds (the Kconfig doesn't depend on 64BIT), values from 26 to 31
  overflow the size_t allocation size in mlx5_nodnic_init_cq_ring(),
  while mlx5_nodnic_init_cqes_ownership() still writes op_own for all
  cq->num_entries entries.

- mlx5_nodnic_init_uar_map() maps 1U << dev->log_uar_page_size bytes
  at page send_ring0_uar_index of BAR0. It doesn't check that the
  page is at least MLX5_BF_OFFSET + 8 bytes or that the window fits
  inside pci_resource_len(pdev, 0). mlx5_nodnic_tx_notify_hw() and
  mlx5_nodnic_arm_cq() then do 64-bit MMIO writes at MLX5_BF_OFFSET
  and MLX5_CQ_DOORBELL into that mapping.

With conforming firmware none of this triggers, so this is a
robustness issue rather than a security one. The more realistic case
is a link drop in the middle of mlx5_nodnic_read_config(). Config
reads then return 0xffffffff, and mlx5_nodnic_vsc_wait_on_flag() sees
the flag bit set and succeeds. The driver would then store
log_uar_page_size = 255 and send_ring0_uar_index = 0xffffffff for the
next ndo_open.

Would it make sense to reject log sizes outside the range the driver
supports when reading the config, including rings smaller than one
stride? Could the UAR window also be checked against the BAR length
before ioremap()? This looks the same at the end of the series.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
> @@ -0,0 +1,169 @@
> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
> +// Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
> +
> +#include <linux/errno.h>
> +#include <linux/if_vlan.h>
> +#include <linux/kernel.h>
> +#include <linux/netdevice.h>
> +#include <linux/skbuff.h>
> +#include <linux/types.h>
> +
> +#include "en.h"
> +#include "nodnic.h"
> +#include "rx.h"
> +
> +int mlx5_nodnic_rq_alloc_pages(struct mlx5_nodnic_rq *rq)
> +{
> +	int entries = rq->ring.num_entries;
> +	struct page *page;
> +
> +	rq->pages = kvcalloc(rq->ring.num_entries, sizeof(*rq->pages),
> +			     GFP_KERNEL);
> +	if (!rq->pages)
> +		return -ENOMEM;
> +
> +	for (int i = 0; i < entries; i++) {
> +		page = page_pool_dev_alloc_pages(rq->page_pool);
> +		if (unlikely(!page))
> +			goto err_free_pages;
> +
> +		rq->pages[i] = page;
> +	}
> +
> +	return 0;
> +
> +err_free_pages:
> +	mlx5_nodnic_rq_free_pages(rq);
> +	return -ENOMEM;
> +}
> +
> +void mlx5_nodnic_rq_free_pages(struct mlx5_nodnic_rq *rq)
> +{
> +	u32 i;
> +
> +	for (i = 0; i < rq->ring.num_entries; i++) {
> +		if (!rq->pages[i])
> +			continue;
> +
> +		page_pool_put_full_page(rq->page_pool,
> +					rq->pages[i], false);
> +	}
> +
> +	kvfree(rq->pages);
> +}
> +
> +static void mlx5_nodnic_rq_push_db(struct mlx5_nodnic_priv *priv)
> +{
> +	struct mlx5_nodnic_rq *rq = &priv->rq;
> +
> +	/* ensure wqes are visible to device before updating dbr */
> +	dma_wmb();
> +
> +	/* update local DB record */
> +	priv->dbr.db[MLX5_NODNIC_RCV_DBR] = cpu_to_be32(rq->pc & 0xffff);
> +}
> +
> +static u16 mlx5_nodnic_rq_get_pi(struct mlx5_nodnic_rq *rq)
> +{
> +	return rq->pc & (rq->ring.num_entries - 1);
> +}
> +
> +static int mlx5_nodnic_rq_post_one(struct mlx5_nodnic_rq *rq)
> +{
> +	u16 pi = mlx5_nodnic_rq_get_pi(rq);
> +	struct mlx5_nodnic_rx_wqe *wqe;
> +
> +	if (!rq->pages[pi]) {
> +		rq->pages[pi] = page_pool_dev_alloc_pages(rq->page_pool);
> +		if (unlikely(!rq->pages[pi]))
> +			return -ENOMEM;
> +	}
> +
> +	wqe = (struct mlx5_nodnic_rx_wqe *)
> +	      ((u8 *)rq->ring.wq + pi * MLX5_NODNIC_RQ_STRIDE_BYTES);
> +	wqe->byte_count = cpu_to_be32(MLX5_NODNIC_HW_MTU);
> +	wqe->lkey = cpu_to_be32(rq->ring.lkey);
> +	wqe->addr = cpu_to_be64(page_pool_get_dma_addr(rq->pages[pi]) +
> +				MLX5_NODNIC_SKB_HEADROOM_BYTES);
> +	rq->pc++;
> +
> +	return 0;
> +}
> +
> +bool mlx5_nodnic_rq_post_wqes(struct mlx5_nodnic_priv *priv)
> +{
> +	struct mlx5_nodnic_rq *rq = &priv->rq;
> +	u32 avail;
> +	int i;
> +
> +	avail = rq->ring.num_entries - (u16)(rq->pc - rq->cc);
> +	for (i = 0; i < avail; i++) {
> +		if (mlx5_nodnic_rq_post_one(rq))
> +			break;
> +	}
> +
> +	if (i)
> +		mlx5_nodnic_rq_push_db(priv);
> +
> +	return i == avail;
> +}
> +
> +static void nodnic_handle_rx_csum(struct net_device *netdev,
> +				  const struct mlx5_cqe64 *cqe,
> +				  struct sk_buff *skb)
> +{
> +	skb->ip_summed = CHECKSUM_NONE;
> +
> +	if (unlikely(!(netdev->features & NETIF_F_RXCSUM)))
> +		return;
> +
> +	if (likely((cqe->hds_ip_ext & CQE_L3_OK) &&
> +		   (cqe->hds_ip_ext & CQE_L4_OK)))
> +		skb->ip_summed = CHECKSUM_UNNECESSARY;
> +}
> +
> +void mlx5_nodnic_handle_recv_cqe(struct mlx5_nodnic_cq *cq,
> +				 struct mlx5_cqe64 *cqe)
> +{
> +	struct mlx5_nodnic_priv *priv = container_of(cq,
> +						     struct mlx5_nodnic_priv,
> +						     cq);
> +	u32 byte_count = be32_to_cpu(cqe->byte_cnt);
> +	struct mlx5_nodnic_rq *rq = &priv->rq;
> +	u16 wqe_counter, ci;
> +	struct sk_buff *skb;
> +	struct page *page;
> +
> +	wqe_counter = be16_to_cpu(cqe->wqe_counter);
> +	ci = wqe_counter & (rq->ring.num_entries - 1);
> +	page = rq->pages[ci];
> +
> +	page_pool_dma_sync_for_cpu(rq->page_pool, page, 0, byte_count);
> +
> +	skb = napi_build_skb(page_address(page), PAGE_SIZE);
> +	if (unlikely(!skb))
> +		goto err_recycle;
> +
> +	skb_mark_for_recycle(skb);
> +	rq->pages[ci] = NULL;
> +
> +	skb_reserve(skb, MLX5_NODNIC_SKB_HEADROOM_BYTES);
> +	skb_put(skb, byte_count);
> +	skb->protocol = eth_type_trans(skb, priv->netdev);
> +	nodnic_handle_rx_csum(priv->netdev, cqe, skb);
> +
> +	napi_gro_receive(&cq->napi, skb);
> +	rq->cc++;
> +
> +	return;
> +
> +err_recycle:
> +	mlx5_nodnic_release_rx_wqe(rq, ci);
> +}
> +
> +void mlx5_nodnic_release_rx_wqe(struct mlx5_nodnic_rq *rq, u16 ci)
> +{
> +	page_pool_put_full_page(rq->page_pool, rq->pages[ci], true);
> +	rq->pages[ci] = NULL;
> +	rq->cc++;
> +}

[Severity: Medium]
Is there a reason to fill the whole RX ring with GFP_ATOMIC here?

mlx5_nodnic_rq_alloc_pages() is only called from ndo_open, through
mlx5_nodnic_open_locked() -> mlx5_nodnic_activate_queues() ->
mlx5_nodnic_activate_rq(). It runs with state_lock held and before
the port or NAPI is enabled. That is sleepable process context, and
the rq->pages array just above is already allocated with GFP_KERNEL.

page_pool_dev_alloc_pages() hardcodes GFP_ATOMIC | __GFP_NOWARN. Every
page for the ring is therefore taken without direct reclaim and can
dip into the atomic reserves. For a 1024 entry ring that is 4MB with
4K pages, or 64MB on arm64 with 64K pages.

Under memory pressure, ndo_open can then fail with -ENOMEM where a
GFP_KERNEL allocation would have succeeded after reclaim. The open
also drains reserves that genuine atomic callers rely on.

The failure path unwinds cleanly through mlx5_nodnic_rq_free_pages(),
so nothing leaks. Could the initial fill use
page_pool_alloc_pages(rq->page_pool, GFP_KERNEL) instead, like mlx4,
mvneta and stmmac do? The refill in mlx5_nodnic_rq_post_one() runs
from NAPI and should keep using page_pool_dev_alloc_pages().

This looks the same at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218060445.2261979-1-tariqt%40nvidia.com
