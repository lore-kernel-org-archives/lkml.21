Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956405;
	b=FtGJbcSAbUaFBTIy9E+kbjkwtOD/bVvLk1JAVrvp23/WrQ3jsxyUvYXdH24a/nW145ZG
	 dXC3iLNh5P9duPMPeeqk3suiHyor0Rk0pJuRL4mra3LTLnwgRxJchdDyUUPNbhhrnOEsl
	 yuhIEBNrwsMdroIKvQCKIojl2YhDpdQtUY6K+UKzzc1I7fCvTquf7V4JSNx8VXBaOx8wG
	 aewo/I3Z2YUag54e6fpikA7+T4HmIlMBWObWlrN5di3fqEsW+Csbt5CuBAHM7cMLjtVjf
	 rsclf0Wcq0KapD4t+1QgSAFrxA8ZhLjHNFcWXiMwBoxOW/dqpu1gyT4s9Cn+kTusUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956405;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5XKcMLSKHW3MvKLXk92lB1GLST91t1T1hOjuUM7UCOI=;
	b=3OC4UKijbk5XvsfnxfjalNQC3tvF0sS+ODd3x+30Aht/iWcmuHb8foUGEQ9kealZ7z12
	 EjHE18yWFq4o0vRoZ/X0Xh3gLWdXD5gvhliFXKEnY1yx1/gJcGmXGe860xpo5/+xxld5m
	 2pubtrHBKlHwdh+M/Jgb1Xdfxo2mfmnttfs5epFTj9DRAJ60T8eUnXkIg/7TQfRES3Ug2
	 RHp+m51I8hUsOSueHIDytzHLvm2VXzXqECTg9pra+6QsUbO2IavLphIiaMRdP7XheXRlD
	 Z+v3krmhKOcu2IPJnPKaAZM08Cb1rPZiy0W92TTab21gbYvyZ9mx5EMJ17l5z+uvFoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvkDR5KE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47F0606A332;
	Sun, 29 Nov 2026 12:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvkDR5KE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C411F000C1;
	Sun, 29 Nov 2026 12:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956405;
	bh=5XKcMLSKHW3MvKLXk92lB1GLST91t1T1hOjuUM7UCOI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WvkDR5KECUOl0m5l0pF5ukEh1FLaTyVO6bEgfNhoPFoNyUGrvebr+8BCNDNpiwBiM
	 V0VP8doRFtoiKvbO91csuvVusmTCoGU/fe1VIbVW7DklvDoWxG2mxz74XJg8UouWuO
	 +uqc3+1IUxGhpTAj404o5GHA5v6L2DqcxpiEvvf4/60Q3+1sJLQyNV5XHuTAMPlCen
	 gRiPXDp1AgLWnD98XpGAfJxQ6mm+7lj7uC0hJUOIO/ejWIOykmjLwVFE80o3V90Q+x
	 2E9lPnGnbqOXwfDfG8H2RrqgWeg71QD9tmUi6A52o8D4NuYxH3y1/QNkML0mPhbfOh
	 t5aSoa7bIPQ3A==
Subject: Re: [PATCH net-next v10 05/10] bnge: add ethtool support to manage
 RSS contexts
From: netdev-bot+sashiko@kernel.org
To: vikas.gupta@broadcom.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Date: Sun, 29 Nov 2026 12:46:44 +0000
Message-ID: <179595640417.3146.10253284095250218376@kernel.org>
In-Reply-To: <20261125115434.2080590-6-vikas.gupta@broadcom.com>
References: <20261125115434.2080590-6-vikas.gupta@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] bnge_refill_dflt_rss_ctxs()
  (drivers/net/ethernet/broadcom/bnge/bnge_vnic.c) calls…

--

bnge: add ethtool support to manage RSS contexts

This adds ethtool create/modify/remove callbacks for RSS contexts in the
bnge driver. Each context gets its own VNIC with its own indirection table
and hash key. When the RX ring count changes, user contexts whose tables
no longer fit are deleted, and contexts using the default table are
resized and refilled.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> index c1064e53cfbf8..18f01b41b8cc1 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c

[ ... ]

> @@ -403,7 +422,8 @@ int bnge_reserve_rings(struct bnge_dev *bd)
>  	if (old_rx_rings != bd->hw_resc.resv_rx_rings || rx_changed) {
>  		if (!bd->netdev || indir_lost ||
>  		    !netif_is_rxfh_configured(bd->netdev))
> -			bnge_set_dflt_rss_indir_tbl(bd);
> +			bnge_set_dflt_rss_indir_tbl(bd, NULL);
> +		bnge_refill_dflt_rss_ctxs(bd);
>  	}
>  
>  	/* Notify only now, so the notification reports the new ring count

[ ... ]

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> index a44971a7c74d3..7d587290c33ab 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c

[ ... ]

> +void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
> +{
> +	struct ethtool_rxfh_context *ctx;
> +	unsigned long context;
> +	bool resize = false;
> +	u32 tbl_size;
> +
> +	if (!bd->netdev)
> +		return;
> +
> +	tbl_size = bnge_get_rxfh_indir_size(bd);
> +	mutex_lock(&bd->netdev->ethtool->rss_lock);
> +	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
> +		if (ctx->indir_size != tbl_size) {
> +			resize = true;
> +			break;
> +		}
> +	}
> +	mutex_unlock(&bd->netdev->ethtool->rss_lock);
> +
> +	/* bnge_check_rss_ctxs_lost() already dropped every context with a
> +	 * user table when the table size changed, even if the table could
> +	 * have been folded. Only the default contexts are resized here.
> +	 */
> +	if (resize) {
> +		if (ethtool_rxfh_ctxs_can_resize(bd->netdev, tbl_size)) {
> +			dev_warn(bd->dev,
> +				 "RSS contexts cannot be resized to %u entries\n",
> +				 tbl_size);
> +			return;
> +		}
> +		ethtool_rxfh_ctxs_resize(bd->netdev, tbl_size);
> +	}
> +
> +	mutex_lock(&bd->netdev->ethtool->rss_lock);
> +	xa_for_each(&bd->netdev->ethtool->rss_ctx, context, ctx) {
> +		if (!ctx->indir_user_size)
> +			bnge_set_dflt_rss_indir_tbl(bd, ctx);
> +	}
> +	mutex_unlock(&bd->netdev->ethtool->rss_lock);
>  }

[Severity: Medium]

Can netlink RSS listeners be left with a stale view of these contexts
after the ring count changes?

ethtool_rxfh_ctxs_resize() sends ETHTOOL_MSG_RSS_NTF for every context
as soon as it updates ctx->indir_size:

net/ethtool/common.c:ethtool_rxfh_ctxs_resize() {
    ...
	xa_for_each(&dev->ethtool->rss_ctx, context, ctx) {
		ethtool_rxfh_resize(ethtool_rxfh_context_indir(ctx),
				    ctx->indir_size, new_indir_size);
		ctx->indir_size = new_indir_size;
	}
	mutex_unlock(&dev->ethtool->rss_lock);

	xa_for_each(&dev->ethtool->rss_ctx, context, ctx)
		ethtool_rss_notify(dev, ETHTOOL_MSG_RSS_NTF, context);
}

The message is built right away from the context's current table. A
shrink does not touch the data, so the notification still carries the old
i % old_rx_rings spread. That spread can name RX rings that no longer
exist.

The loop that follows then rewrites the default-table contexts with
i % bd->rx_nr_rings. No notification is sent for that final state.

The ring count can also change without crossing a table size boundary
(for example 8 -> 4 rings). In that case resize stays false, and these
contexts are rewritten with no notification at all.

bnge_reserve_rings() sends ethtool_rxfh_indir_lost() for context 0 only
after the table has been reset. Should the notifications for these
contexts also report the refilled tables?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125115434.2080590-1-vikas.gupta%40broadcom.com
