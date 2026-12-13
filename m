Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155248;
	b=pbvziMxOge9hWIkuqV+Qgdu0VovNrO96tyLSBnc/Ft6uTCnJ6b+HxFGb/9Flg6RNWZLp
	 GnEDLiGzJyVgEwvpLLcd8mq9cVkPxo9a6wx+pB+AQxQMOjQiLSTYNTy1W+tmu9gImVXyP
	 7gFd4gSfm5ejO7Xr1CVgTMB5Z2SNtj2/fY/5LHQIIuvpeOTtNYkCfNthLRYBVEookKKjr
	 wbGDJMa7ramstkXSTryvb/U3Y9scTLt0bnYnHOkP/S+EIfppV245kJNDw/4lmSNJ4qND+
	 HuI/kwmhnwmxZZ2MvmpwqfHRb2K0VKb2AL31+JyHxnCfhnm4Eri6nC7Av+Loi5NdYHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155248;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=318Rxr8Pr72KvnGIy0w7F4pAYqemYmTCoh03cmPBdRU=;
	b=OSW3dzjg/a0GgHntPwaLakt9cCyaXKY0wnk1UX56fbiX5dJuuQ3cxYh4q1nD20S3iNcG
	 962DdTF2qkQ5qDPsBAAZMMnOLGQJg2YWwZiYPopKYIxnGjc3nfHTLD34zz5BI1QANPusB
	 EJ2UFD991SmAlVjBYy2hMQjDNdc0YAxXGl/Cn4lOJfnjXxJD8FUEXhKXATRYJzfI816NC
	 koajcRm9+/b8rCwJrDkcflRznoKMaI4yjnd1tBuFKgvHMjw1lj7dqmWSOlMRfUpZqfs1j
	 Zgy3LvYa20+9bK/THuLFQX6YupNjPL8mgKZ1ZGySrDSfMDWkOmYvVqExJvdQw9p7WLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvP8Hg5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD734606A32F;
	Sun, 13 Dec 2026 09:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvP8Hg5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D131F01562;
	Sun, 13 Dec 2026 09:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155248;
	bh=318Rxr8Pr72KvnGIy0w7F4pAYqemYmTCoh03cmPBdRU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VvP8Hg5FO4Yde97bDy3xd4wb+j0j5eO8zB/ZSXkk7e+oGTtXX/vi73zRMJ4Hvkcv1
	 TUO4kHJWjRJ+McVNt6PI+95lffb/zLQoDl2YzBrQt9ro1+8NLJgOUmeDukJLOWFEw+
	 ZQm3APoZpjPRA7IMWKLArvd1DjFiHoAaZdWz45Vb225x0SDV++QvseALyCZWrVIDYH
	 r7cA0zBvjsBM6uMBFKTY2q1tDQefsMmv4ZIVJ27MYLxGjglUnEqGwGJJ+sOSn3LJFk
	 5Vlb0nAVDKD5lco3cWEyBhDIPNZh0YFNRGNvwD6bagRTmScscxGjik22biaB3eu3tf
	 3csrGMax7SzJA==
Subject: Re: [PATCH net-next 2/5] bnge: remove resource reservation from open
From: netdev-bot+sashiko@kernel.org
To: vikas.gupta@broadcom.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Date: Sun, 13 Dec 2026 09:47:27 +0000
Message-ID: <179715524712.3136.7598630538948071570@kernel.org>
In-Reply-To: <20261212085541.500764-3-vikas.gupta@broadcom.com>
References: <20261212085541.500764-3-vikas.gupta@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In bnge_resc.c, bnge_reserve_resources() calls
  bnge_l2_min_ok(), which fails the probe with -ENOMEM unless the…
- [Medium] bnge_build_max_res() and bnge_reserve_resources() send one
  HWRM_FUNC_CFG at probe that asks for the function's full…
- [Low] The patch replaces BNGE_MIN_ROCE_CP_RINGS (2) with
  BNGE_MIN_ROCE_NQS = 3, and the commit message says "RoCE needs three…
- [Low] The comments and code that account for XDP rings in bnge_resc.c
  contradict each other: - bnge_build_max_res() (line 200) says "XDP TX…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but this patch
  reworks the same failure path and leaves it unsafe.

--

bnge: remove resource reservation from open

This commit moves the firmware ring reservation from open to probe. At
probe it reserves the function's maximum rings, VNICs, RSS contexts and
MSI-X vectors once, into bd->l2_res_pool. The default rings are carved
from that pool, RoCE's share is held back from L2, and XDP resources are
reserved before XDP support exists.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
> index d1cc2e8b6e9bf..f7b70389b35d1 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.c

[ ... ]

> @@ -197,7 +208,13 @@ void bnge_rdma_aux_device_add(struct bnge_dev *bd)
>  	if (rc) {
>  		dev_warn(bd->dev, "Failed to add auxiliary device for ROCE\n");
>  		auxiliary_device_uninit(aux_dev);
> -		bd->flags &= ~BNGE_EN_ROCE;
> +		/* The netdev is already registered: the resource paths run
> +		 * under its ops lock and read the RoCE share, so change it
> +		 * under the same lock.
> +		 */
> +		netdev_lock_ops(bd->netdev);
> +		bnge_disable_roce(bd);
> +		netdev_unlock_ops(bd->netdev);
>  		return;
>  	}

[Severity: High]
This is a pre-existing issue, not one this patch introduced, but the
patch is adding locking to this exact path.

auxiliary_device_uninit(aux_dev) still runs before netdev_lock_ops(). Its
put_device() drops the last reference, so bnge_aux_dev_release() runs
right here with no lock held:

bnge_aux_dev_release():
	if (auxr_dev) {
		kfree(auxr_dev->auxr_info);
		kfree(auxr_dev);
	}
	bd->auxr_dev = NULL;

bnge_netdev_alloc() has already called register_netdev(), so an open can
run at the same time:

bnge_open()
  ...
    bnge_hwrm_vnic_cfg()
      bnge_aux_registered()
        struct bnge_auxr_dev *ba_dev = bd->auxr_dev;
        if (ba_dev && ba_dev->auxr_info->msix_requested)

Can bnge_aux_registered() read auxr_dev->auxr_info after it has been
freed? The new comment says the resource paths run under the ops lock,
but only bnge_disable_roce() was moved under it.

Should the uninit, or at least clearing bd->auxr_dev, also happen under
the lock?

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
> index 13cb9289f5b89..e67cac2f80a32 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_auxr.h
> @@ -6,7 +6,7 @@
>  
>  #include <linux/auxiliary_bus.h>
>  
> -#define BNGE_MIN_ROCE_CP_RINGS	2
> +#define BNGE_MIN_ROCE_NQS	3
>  #define BNGE_MIN_ROCE_STAT_CTXS	1

[Severity: Low]
The commit message says "RoCE needs three NQs". Where does the third NQ
come from?

bng_re still uses BNG_RE_MIN_MSIX = 2, with one CREQ vector and one NQ,
and it prints "RoCE requires minimum 2 MSI-X vectors". bng_re has no MPC
code either, so the MPC channel does not account for a third NQ.

With this value, bnge_min_vectors(), bnge_roce_min_ok(),
bnge_aux_alloc_msix() and bnge_aux_get_dflt_msix() all require 3. When
only the L2 minimum plus 2 vectors or NQs are available, RoCE is dropped
with "Not enough MSI-X vectors for RoCE" or "Insufficient reserved
resources for RoCE", even though bng_re could run. On a single-CPU system,
RoCE now also holds 3 vectors back from L2 instead of 2.

Could the reason for raising the minimum be documented, or could the two
drivers be made to agree?

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> index 1fe2242df7388..48863fad0662a 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c

[ ... ]

> @@ -265,405 +120,283 @@ static void bnge_copy_reserved_rings(struct bnge_dev *bd,

[ ... ]

> +static bool bnge_l2_min_ok(const struct bnge_hw_rings *res)
> +{
> +	return res->nq >= BNGE_MIN_L2_NQS && res->tx >= BNGE_MIN_L2_TX_RINGS &&
> +	       res->cmpl >= BNGE_MIN_L2_CMPL_RINGS &&
> +	       res->rx >= BNGE_POOL_RX_PER_CHAN &&
> +	       res->stat >= BNGE_MIN_L2_STAT_CTXS &&
> +	       res->vnic >= BNGE_MIN_L2_VNICS &&
> +	       res->rss_ctx >= BNGE_MIN_L2_RSS_CTXS;
> +}

[Severity: Medium]
Is 16 RSS contexts really what one L2 channel needs?

bnge_setup_vnic() allocates bnge_cal_nr_rss_ctxs(rx_nr_rings) contexts per
VNIC, and that is 1 for up to 64 rings. So one channel with the default
and NTUPLE VNICs needs 2. That is also what the removed bnge_rings_ok()
checked:

	hwr->rss_ctx >= bnge_cal_nr_rss_ctxs(hwr->grp) * BNGE_BASE_VNICS;

bnge_pool_channels() and bnge_rss_ctx_capable() already reduce the
channel count to fit a smaller grant. The value 16 looks like
BNGE_RSS_TABLE_MAX_TBL * BNGE_BASE_VNICS, which is a full table for both
VNICs rather than a one-channel minimum.

If a function's max_rsscos_ctxs is between 2 and 15, does
bnge_reserve_resources() now return -ENOMEM and fail a probe that used to
succeed?

The "16 RSS contexts" in the commit message and the comment in
bnge_resc.h would need to match whatever minimum is used. The floor is
still 16 at the end of the series, in "bnge: add ethtool
set_channels/get_channels support".

> +static bool bnge_roce_min_ok(const struct bnge_dev *bd,
> +			     const struct bnge_hw_rings *res)

[ ... ]

> +static void bnge_build_max_res(struct bnge_dev *bd, struct bnge_hw_rings *res)
> +{
> +	u8 max_tc = clamp_t(u8, bd->max_tc, 1, BNGE_MAX_QUEUE);
> +	struct bnge_hw_resc *hw = &bd->hw_resc;
> +	u16 rx_per = BNGE_POOL_RX_PER_CHAN;
> +	unsigned int tx, l2_tx, cmpl;
> +	u16 rx;
> +
> +	res->nq = bd->irqs_acquired;
> +	rx = min_t(u16, hw->max_rx_rings / rx_per, res->nq);
> +	rx = min_t(u16, rx, BNGE_MAX_RSS_TABLE_ENTRIES);
> +	res->rx = rx * rx_per;
> +	/* XDP TX rings run on the RX channels' NQs and need no NQ of their own. */
> +	l2_tx = res->nq * max_tc + rx * BNGE_XDP_TX_PER_NAPI;
> +	/* Leave TX rings and CQs for the MPC channels. */
> +	tx = l2_tx + bnge_mpc_total_rings(bd);
> +	res->tx = min_t(unsigned int, hw->max_tx_rings, tx);
> +	cmpl = rx + l2_tx + bnge_mpc_total_rings(bd);
> +	res->cmpl = min_t(unsigned int, hw->max_cp_rings, cmpl);
> +	res->stat = min_t(unsigned int, res->nq, hw->max_stat_ctxs);
> +	res->vnic = hw->max_vnics;
> +	res->rss_ctx = hw->max_rsscos_ctxs;
> +}

[Severity: Medium]
This requests the function's full FUNC_RESOURCE_QCAPS maximum:

  - all VNICs and RSS contexts
  - TX rings and CQs for max_tc on every NQ
  - two XDP TX rings and CQs per RX channel
  - the MPC rings
  - every vector

bnge_reserve_resources() keeps this grant until remove, and nothing
shrinks it later. FUNC_RESOURCE_QCAPS_RESP_FLAGS_MIN_GUARANTEED is never
checked.

If firmware takes these maximums from a pool shared with other functions
(multi-host or NPAR PFs, or VFs later on), can the first function to probe
hold all of it? A sibling function would then fail bnge_l2_min_ok() and
its probe with -ENOMEM.

Also, bd->xdp_prog is added by this patch but is never assigned anywhere
in the series. Its only users are rcu_access_pointer() reads in
bnge_pool_channels(), and later in bnge_check_channels() and
bnge_calc_ring_layout().

That means the XDP TX rings and CQs are reserved from firmware but can
never be used. The XDP branches (tx_nr_rings_xdp, nq_per = 1 + !!xdp, and
the xdp divisors) are dead code in this series.

Could the XDP reservation be added together with XDP support instead?

> +
> +int bnge_reserve_resources(struct bnge_dev *bd)
> +{

[ ... ]

> +static u16 bnge_pool_channels(struct bnge_dev *bd, bool shared, bool agg)
> +{
> +	const struct bnge_hw_rings *pool = &bd->l2_res_pool;
> +	u16 rx_per = agg ? BNGE_POOL_RX_PER_CHAN : 1;
> +	u16 tcs = max_t(u8, bd->num_tc, 1);
> +	u16 xdp, nq_per, ch;
> +
> +	/* Each channel also owns its XDP TX rings and their CQs. */
> +	xdp = rcu_access_pointer(bd->xdp_prog) ? BNGE_XDP_TX_PER_NAPI : 0;
> +	/* The NAPI of a channel with XDP cannot also serve its regular TX
> +	 * rings, so XDP takes a second NQ per channel.
> +	 */
> +	nq_per = shared ? 1 + !!xdp : 2;
> +	ch = bnge_l2_nq_limit(bd) / nq_per;
> +
> +	ch = min_t(u16, ch, pool->rx / rx_per);
> +	ch = min_t(u16, ch, pool->tx / (tcs + xdp));
> +	ch = min_t(u16, ch, pool->cmpl / (tcs + 1 + xdp));

[Severity: Low]
Which NQ model is intended for XDP? The comments in this file disagree
with each other.

bnge_build_max_res() says "XDP TX rings run on the RX channels' NQs and
need no NQ of their own". Here, XDP takes a second NQ per channel.

bnge_net_init_dflt_rings() says the XDP rings run on the channels' own
NQs, but then doubles the NQ count:

	/* XDP TX rings run on the channels' own NQs, so XDP needs shared
	 * channels.
	 */
	bd->tx_nr_rings_xdp = shared && rcu_access_pointer(bd->xdp_prog) ?
			      channels * BNGE_XDP_TX_PER_NAPI : 0;
	...
	bd->nq_nr_rings = shared ? channels * (1 + !!bd->tx_nr_rings_xdp) :
				   channels * 2;

The tx and cmpl divisors above also charge XDP rings when !shared, while
bnge_net_init_dflt_rings() only creates XDP rings when shared.

None of this has an effect yet, because xdp_prog is never set. However,
the same contradictions are still there at the end of the series in "bnge:
add ethtool set_channels/get_channels support", and the follow-up XDP
series is meant to build on these rules.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212085541.500764-1-vikas.gupta%40broadcom.com
