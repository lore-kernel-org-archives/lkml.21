Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155253;
	b=LBXrOwvSoJLRhx5f4arSJpK/VbTJiWfwKUND28lYUp4caxsgMvp1CYMF8jsj2l9b87c8
	 DlRZL3F/T4N2CNTXrXKseERtyK3lGa/QDY35TBqn/ndKbfQv/EE7A5TSKIX+FcCLnWVJn
	 10ahOd4+4n14DF6pap85oCGLwJE8KmRSEYLbHRssPDudPq4mr+lENNvcEwaA0hFqPqQwm
	 hVvkq98DD1TlmeypW5WqNuqTZY/91eUesTf9/E9VCGPYMqOIc3wq1kiJXgPzAxNvkDSIo
	 Htk4BabjkwToEfbhRugLAAWrc2gos/VZLKkXBHvcIISQ487ZdknYbrtgmVLAEzhJNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155253;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=x2EUaEy97U2awelD9IOj2OZned8gArA9q+V/RM6RLiU=;
	b=h40MHsLu5m1Z4yu5I6oKoMe1VsyuSHgF4idY+zbtAO/RbLyHc/3wMn0XLMPffSgtTC9a
	 w/wGWclbhRFgtf0DHwrTVaWNw4gtYA87PfqPcHkqlmSC9lErw+yrEaqsypfe2ZaBcu7As
	 h5ibnB3C4qSQqEU0WSp2r3YDA5B7jZYFVoxLl8Yo7mvFWZAez2FRoDJU94Dw/vnPEZNcS
	 qqph4d5UODPkvTk8m8149+44dXUDPyeetruje9f6jZEgdv2Q9HWrJzk1/oZ7OP9H1HKZy
	 a53QqnKr83nlBTtsZP7S8wM+LnPnP3Z/eBBA1khnb6k63F3okNrKZ1OuQRCFam6tC+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gSNR/WtF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8C3606A33F;
	Sun, 13 Dec 2026 09:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSNR/WtF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061331F01568;
	Sun, 13 Dec 2026 09:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155252;
	bh=x2EUaEy97U2awelD9IOj2OZned8gArA9q+V/RM6RLiU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gSNR/WtF5SPNqeuQ6B9j6c7weJQkDGYpRWurlaY7aIgyG5+PzENiEw/h6ipioZuna
	 6vtf2hljCKf65msRtXNSZ91nUUhrUiZY/kGCElim/KTcyzsxN6kWNDz66tsJY1m7Ih
	 dgmtLzQZzQuPyDryoKtpcqzyQfqk3t5gBJYImnImsMIxEu30pHr0VMplzEqkpw4KoU
	 BZZ7g1Z15l215mGV3+HzVin9vOBLRq7Onzq7lnMqXjZiIvhy2wqBmaOozJqiVgvhd+
	 lKqoHzrsq+LB70wfSTnpMsVyMYQ3sar4o0a+vbxYZIp29SxHJbaRf5T3+mbki+0JCL
	 Lri6/BM2btGFg==
Subject:
 Re: [PATCH net-next 5/5] bnge: add ethtool set_channels/get_channels support
From: netdev-bot+sashiko@kernel.org
To: vikas.gupta@broadcom.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Date: Sun, 13 Dec 2026 09:47:31 +0000
Message-ID: <179715525153.3136.15998332038477269266@kernel.org>
In-Reply-To: <20261212085541.500764-6-vikas.gupta@broadcom.com>
References: <20261212085541.500764-6-vikas.gupta@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says "Tables that the user did not set
  follow the new count".
- [Medium] In separate mode, bnge_max_separate_channels() grows RX and TX
  from (1,1), alternating one ring at a time, so it always reports a…
- [Low] bnge: wrong TX queue index in bnge_get_strings() with separate
  channels

--

bnge: add ethtool set_channels/get_channels support

This adds get_channels and set_channels ethtool ops to bnge. While the
interface is up, the memory for the new layout is built before the old
datapath is closed. If bringing up the new layout fails, the driver
restores the old counts. RSS table sizes follow the channel count, and a
size change is refused while the user has set a table.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> index f3bcb4c7e906d..0f70e6b125a79 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c

[ ... ]

> +/* Largest RX and TX channel counts that bnge_check_channels() accepts at the
> + * same time in separate mode. RX and TX rings each take an NQ from one shared
> + * budget, so a count that is valid on its own (the other side at 1) is not
> + * valid together with a large count on the other side. Start from one of each
> + * and give the next ring to RX, then to TX, while the pool still takes it.
> + * Every limit grows with the counts, so any RX up to *max_rx combined with any
> + * TX up to *max_tx is accepted too, and ethtool -l only shows values that
> + * ethtool -L takes.
> + */
> +void bnge_max_separate_channels(struct bnge_dev *bd, u16 *max_rx, u16 *max_tx)
> +{
> +	u16 rx = 1, tx = 1;
> +	bool grew;
> +
> +	*max_rx = 0;
> +	*max_tx = 0;
> +	if (bnge_check_channels(bd, rx, tx, false))
> +		return;
> +
> +	do {
> +		grew = false;
> +		if (!bnge_check_channels(bd, rx + 1, tx, false)) {
> +			rx++;
> +			grew = true;
> +		}
> +		if (!bnge_check_channels(bd, rx, tx + 1, false)) {
> +			tx++;
> +			grew = true;
> +		}
> +	} while (grew);

[Severity: Medium]
In separate mode, can the maximums reported here end up below the current
counts?

bnge_check_channels() accepts any separate pair with rx + tx_per_tc <=
bnge_l2_nq_limit(bd), so an unbalanced layout such as rx 5, tx 3 can be
set. This loop always produces a near-balanced pair, though.

If RoCE registers after that, bnge_aux_alloc_msix() gives RoCE every free
slot below the lowest L2 slot:

    if (bd->nq_nr_rings > BNGE_FIRST_OPEN_NQ)
        lowest = bnge_nq_irq_idx(bd, bd->nq_nr_rings - 1);

    msix = min(bnge_aux_get_dflt_msix(), lowest - BNGE_FIRST_OPEN_NQ);

and bnge_l2_nq_limit() then drops to exactly the current NQ usage.

As an example, take 13 usable vectors with RoCE enabled but not yet loaded
(aux_num_msix = BNGE_MIN_ROCE_NQS = 3):

  - the L2 NQ limit is 10, and ethtool -l reports max rx 5, max tx 5
  - ethtool -L eth0 rx 5 tx 3 gives nq_nr_rings = 8
  - the RoCE driver loads and takes 5 vectors (with 4 or more online
    CPUs), so the limit becomes 8
  - this loop now stops at (4, 4), because (5, 4) and (4, 5) both need
    9 NQs
  - bnge_get_channels() reports rx_count 5 with max_rx 4

ethnl_set_channels() starts from the current counts and checks them against
the reported maximums:

    if (channels.rx_count > channels.max_rx)
        err_attr = ETHTOOL_A_CHANNELS_RX_COUNT;
    else if (channels.tx_count > channels.max_tx)
        err_attr = ETHTOOL_A_CHANNELS_TX_COUNT;

Wouldn't ethtool -L eth0 tx 2 then fail with "requested channel count
exceeds maximum", even though bnge_check_channels(bd, 5, 2, false) accepts
it? A balanced layout such as (4, 5) has the same problem when the limit
shrinks to 9 and the loop reports (5, 4).

To get out of that state, the user would have to set both counts at once,
within the reported maximums.

> +
> +	*max_rx = rx;
> +	*max_tx = tx;
> +}

[ ... ]

> +/* Commit a checked channel layout. The datapath must be down. A table that the
> + * user set keeps its size: bnge_check_rss_resize() has refused a size change
> + * while one exists. The other tables follow the new count.
> + */
> +void bnge_set_channel_count(struct bnge_dev *bd, u16 rx, u16 tx_per_tc,
> +			    bool shared)
> +{

[ ... ]

> +	if (rx_changed || old_size != new_size) {
> +		if (!bd->netdev || !netif_is_rxfh_configured(bd->netdev))
> +			bnge_set_dflt_rss_indir_tbl(bd, NULL);
> +		bnge_refill_dflt_rss_ctxs(bd);
> +	}
> +}

[Severity: Medium]
The commit message says "Tables that the user did not set follow the new
count", and the comment above says "The other tables follow the new
count." The updated comment in bnge_refill_dflt_rss_ctxs() also says "only
default contexts are resized and refilled here". Does that hold for
additional RSS contexts when the channel count goes down?

ethtool_check_max_channel() in net/ethtool/common.c calls
ethtool_get_max_rxfh_channel(). That scans the indirection table of every
additional context through ethtool_get_max_rss_ctx_channel(), whatever the
value of indir_user_size:

	/* While we do track whether RSS context has an indirection
	 * table explicitly set by the user, no driver looks at that bit.
	 * Assume drivers won't auto-regenerate the additional tables,
	 * to be safe.
	 */
	current_max = ethtool_get_max_rss_ctx_channel(dev);

A context with a default table is filled with
ethtool_rxfh_indir_default(i, rx_nr_rings). The table has at least
rx_nr_rings entries, so its highest entry is rx_nr_rings - 1. Any request
below rx_nr_rings then hits this check:

	if (channels.combined_count + channels.rx_count <= max_rxfh_in_use) {

and returns -EINVAL before bnge_set_channels() is called.

Once any additional RSS context exists (for example after ethtool -X eth0
context new), doesn't that mean the channel count cannot be lowered until
every context is deleted? It also means the shrink path in
bnge_refill_dflt_rss_ctxs() (ethtool_rxfh_ctxs_resize() to a smaller size,
then the refill of the default contexts) can never run.

Context 0 is not affected, because the core only checks its table when
netif_is_rxfh_configured() is true.

Should the commit message and these comments describe this restriction?

[ ... ]

> @@ -337,6 +448,80 @@ void bnge_get_ring_layout(struct bnge_dev *bd, struct bnge_ring_layout *lay)
>  	lay->shared = !!(bd->flags & BNGE_EN_SHARED_CHNL);
>  }
>  
> +/* Check that the RSS tables can follow a change to @rx RX rings. Their size
> + * changes in blocks of BNGE_RSS_TABLE_ENTRIES entries. A table that the user
> + * set, the default one or that of an RSS context, is not changed behind the
> + * user's back: the user resets it first. Nothing is changed here, so a
> + * refused request leaves the device as it was.
> + */
> +int bnge_check_rss_resize(struct bnge_dev *bd, u16 rx)
> +{
> +	u32 new_size = bnge_cal_nr_rss_ctxs(rx) * BNGE_RSS_TABLE_ENTRIES;
> +	u32 old_size = bnge_get_rxfh_indir_size(bd);
> +	struct ethtool_rxfh_context *ctx;
> +	unsigned long context;
> +	bool user_ctx = false;
> +
> +	if (!bd->netdev || old_size == new_size)
> +		return 0;
> +
> +	if (netif_is_rxfh_configured(bd->netdev)) {
> +		netdev_warn(bd->netdev,
> +			    "RSS table size change required, RSS table entries must be default to proceed\n");
> +		return -EINVAL;
> +	}
> +
> +	mutex_lock(&bd->netdev->ethtool->rss_lock);
> +	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
> +		if (ctx->indir_user_size) {
> +			user_ctx = true;
> +			break;
> +		}
> +	}
> +	mutex_unlock(&bd->netdev->ethtool->rss_lock);
> +
> +	if (user_ctx) {
> +		netdev_warn(bd->netdev,
> +			    "RSS table size change required, entries of RSS context %lu must be default to proceed\n",
> +			    context);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/* Commit a checked channel layout. The datapath must be down. A table that the
> + * user set keeps its size: bnge_check_rss_resize() has refused a size change
> + * while one exists. The other tables follow the new count.
> + */
> +void bnge_set_channel_count(struct bnge_dev *bd, u16 rx, u16 tx_per_tc,
> +			    bool shared)
> +{
> +	u32 old_size = bnge_get_rxfh_indir_size(bd);
> +	bool rx_changed = rx != bd->rx_nr_rings;
> +	struct bnge_ring_layout lay;
> +	u32 new_size;
> +
> +	if (shared)
> +		bd->flags |= BNGE_EN_SHARED_CHNL;
> +	else
> +		bd->flags &= ~BNGE_EN_SHARED_CHNL;
> +
> +	bnge_calc_ring_layout(bd, rx, tx_per_tc, shared, &lay);
> +	bd->rx_nr_rings = lay.rx_nr_rings;
> +	bd->tx_nr_rings_per_tc = lay.tx_nr_rings_per_tc;
> +	bd->tx_nr_rings_xdp = lay.tx_nr_rings_xdp;
> +	bd->tx_nr_rings = lay.tx_nr_rings;
> +	bd->nq_nr_rings = lay.nq_nr_rings;
> +	new_size = bnge_get_rxfh_indir_size(bd);
> +
> +	if (rx_changed || old_size != new_size) {
> +		if (!bd->netdev || !netif_is_rxfh_configured(bd->netdev))
> +			bnge_set_dflt_rss_indir_tbl(bd, NULL);
> +		bnge_refill_dflt_rss_ctxs(bd);
> +	}
> +}
> +
>  /* Fewest usable vectors (K) that let L2 load, plus RoCE when it is enabled.
>   * With fewer than that RoCE cannot load, and with none the probe fails.
>   */

[Severity: Low]
This is not in the hunk above, but clearing BNGE_EN_SHARED_CHNL here
makes a labelling problem in bnge_get_strings() reachable for the
first time.

Before this patch nothing cleared BNGE_EN_SHARED_CHNL after probe, so
the TX rings always sat on NQs 0 to tx_nr_rings_per_tc - 1. With
separate channels, is_tx_ring() starts the TX rings at tx_base =
bd->rx_nr_rings. The TX rings are then NQs rx_nr_rings to
rx_nr_rings + tx_nr_rings_per_tc - 1.

bnge_get_strings() walks i over 0 to bd->nq_nr_rings - 1. It names
the TX entries with "txq%d_%s" using the NQ index i itself. Take
something like:

    ethtool -L eth0 combined 0 rx 4 tx 4

Wouldn't ethtool -S then show the TX queue counters as txq4_* to
txq7_* instead of txq0_* to txq3_*?

If bnge_get_ethtool_stats() walks the NQs in the same order, the
values still belong to the NQ they are listed under. So only the
names are wrong.

That still matters for tools that match the txqN names in ethtool -S
against the netdev TX queue numbers. Such a tool would look at the
wrong queue. For a txqN beyond the TX queue count, it would find no
queue at all.

Should the TX name use i - tx_base, the same offset that is_tx_ring()
applies?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212085541.500764-1-vikas.gupta%40broadcom.com
