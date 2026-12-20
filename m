Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782845;
	b=iJva37z4gI9tzYS/rlyHOW1diQBqYT024PWqb8h2U7bfsVJ8+NQCpHs34XEOX2/69SRK
	 TJ8I/SkUTGXabJhksFi9luXMQOLYW7MLDsxeM3uWJzP40S4GNSDg6q+vxWQfa0+I6pSY0
	 aqrbNMQnEveZOgSBcQJr9PKgly+7daklpI2VRfji97VlJRGpjAaVbX5cDSmRtj6nhKO8d
	 hCcEM7BAyqLOK8kDhxOThswv+8mvZ19qgbKLN5rURbayf5wQagXvMjZX6t70aos+bz1gy
	 HzS9nJAQvRDxvDwGlneI1EwpWgb+L/FoDVS2ldjkekPNzWtdiCYVywJ8/NIpAv9lU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782845;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z5w5XokQBMkuxSkaJB0Q2hPOL49uJtKXCycVasVMjHo=;
	b=AQwR+IuKaNZ+upUNVAuYGMyIluy9cK3BvBsiJ3MUQ22fF6EWdlY6j55Mh0jm0suAAgR9
	 qjh9x6vY54+dvRYWP5v6AXQciezmhQzhpBYOztBWwtEINHHuami4qZSMfERhrVGO/lz2d
	 wFI8Vib4KX4IEFE5fEJcyvjUQyNAXHVlI/XEa+nRTdeKEKA4wsLdivvm8XEUR9B7gFXNs
	 09jQTty33GjYJ+LeNKYYY+ND0zhlWB9T9XoQ+mzO8peOVNBDizZgxbo6NU5ILPjuW+x5P
	 q/G4ZCkdyymsbPBt7zniDf6jycrPBKG8bHtikRa9b8zg5QTTFVgY9DJkMKd1FRBBm/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CQ0swxP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD075606A31A;
	Sun, 20 Dec 2026 16:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ0swxP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802C71F000D9;
	Sun, 20 Dec 2026 16:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782845;
	bh=Z5w5XokQBMkuxSkaJB0Q2hPOL49uJtKXCycVasVMjHo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CQ0swxP/IQGuWvBPHqlzyg9Uj1w6bM2OKBElQFbZmIH8JlvZL2pMwWu1B7cV0dnPB
	 EE/KGJL3MhVh3p5niXKOr7Xg5nj/lmEfP5/kHQlYlOmFbfA3TJZUSZerAT7LfvecyN
	 +fYuKkZZ/+f9t+iZeZBfg9axGSFqo0mH5EUtutfvheJHkQ6EktQ4LDLWFrFHnDcSmG
	 p5p7njB3QpX6RbuuztLuXw1p7vVzHGd/RbvcvAa3o4I8WGeKA7g6WSHRPoSSe9IZ0c
	 iCio/UH1MnjJByDE7z9DTcnC/S2DUsQx1r+hR5ZtaGNZF9/iREBHrPys3yfFO0RVgF
	 A2QMRuR4PLofA==
Subject: Re: [PATCH net-next] bnge: preserve additional RSS context tables
From: netdev-bot+sashiko@kernel.org
To: vikas.gupta@broadcom.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Date: Sun, 20 Dec 2026 16:07:24 +0000
Message-ID: <179778284403.3147.8181084084171599433@kernel.org>
In-Reply-To: <20261220034942.1530928-1-vikas.gupta@broadcom.com>
References: <20261220034942.1530928-1-vikas.gupta@broadcom.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch makes ndo_open fail with -ENOSPC on any RX ring
  reduction while at least one additional RSS context exists.

--

bnge: preserve additional RSS context tables

This commit replaces bnge_check_rss_ctxs_lost() and
bnge_refill_dflt_rss_ctxs() with a new bnge_check_rss_ctxs_rings(). The new
function checks the table size and queue indices of every additional RSS
context against the new RX ring count. If any context does not fit,
bnge_reserve_rings() returns -ENOSPC before the driver ring counts are
updated, instead of resizing, regenerating or deleting contexts.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> index 1fe2242df7388..e6d5096f4b238 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> @@ -401,11 +401,17 @@ int bnge_reserve_rings(struct bnge_dev *bd)
>  	if (!bnge_rings_ok(&hwr))
>  		return -ENOMEM;
>  
> +	rx_changed = rx_rings != bd->rx_nr_rings;
> +	if (rx_changed) {
> +		rc = bnge_check_rss_ctxs_rings(bd, rx_rings);
> +		if (rc)
> +			return rc;
> +	}
> +
>  	bd->tx_nr_rings = hwr.tx;
>  	if (!bd->num_tc)
>  		bd->tx_nr_rings_per_tc = bd->tx_nr_rings;

[ ... ]

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> index a18a2be118cde..3e81c9e4d7558 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c

[ ... ]

> @@ -245,86 +245,40 @@ void bnge_hwrm_realloc_rss_ctx_vnic(struct bnge_net *bn)
>  	mutex_unlock(&bn->netdev->ethtool->rss_lock);
>  }
>  
> -void bnge_check_rss_ctxs_lost(struct bnge_dev *bd, u16 new_rx_rings)
> +int bnge_check_rss_ctxs_rings(struct bnge_dev *bd, u16 new_rx_rings)
>  {

[ ... ]

> -		if (!ctx->indir_user_size)
> -			continue;
> -

[ ... ]

> +		/* Hardware programming uses the table size of the active rings. */
>  		if (ctx->indir_size != tbl_size) {
> -			resize = true;
> -			break;
> +			rc = -ENOSPC;
> +			goto out;
>  		}

[ ... ]

> +		for (i = 0; i < ctx->indir_size; i++) {
> +			if (indir[i] >= new_rx_rings) {
> +				rc = -ENOSPC;
> +				goto out;
> +			}
>  		}

[Severity: High]
The "if (!ctx->indir_user_size) continue;" check is gone. Does this loop now
reject every additional context on any RX ring reduction, including contexts
that were created without a table?

bnge_create_rxfh_context() always fills a new context with the default
spread:

	/* Populate defaults in the context */
	bnge_set_dflt_rss_indir_tbl(bn->bd, ctx);

That writes i % rx_nr_rings into a table with at least rx_nr_rings entries,
so the table always contains rx_nr_rings - 1. Suppose firmware grants even
one ring fewer, for example 7 instead of 8, where the table size stays the
same. Then indir[i] >= new_rx_rings is true and this returns -ENOSPC.

That error comes back through bnge_reserve_rings() into bnge_open_core():

	rc = bnge_reserve_rings(bd);
	if (rc) {
		netdev_err(bn->netdev, "bnge_reserve_rings err: %d\n", rc);
		goto err_if_change;
	}

So the interface fails to open. bd->rx_nr_rings keeps the old value while
hw_resc already holds the reduced reservation. Won't
bnge_need_reserve_rings() then re-reserve on every later open and fail the
same way while the firmware shortfall lasts?

Creating contexts also raises the VNIC/RSS demand through
bnge_get_total_vnics() (vnics += bn->num_rss_ctx). The next open therefore
re-reserves, and that is when a reduced RX grant can appear.

Recovery looks hard as well. bnge_modify_rxfh_context() calls
bnge_rxfh_context_check(), which refuses changes while the interface is
down:

	if (!netif_running(bn->netdev)) {
		NL_SET_ERR_MSG_MOD(extack, "Unable to set RSS contexts when interface is down");
		return -EAGAIN;
	}

bnge also has no set_channels op. The only way back seems to be deleting the
ntuple filters that reference the contexts, and then the contexts
themselves. Isn't that the loss of contexts and filters that the commit
message says the patch avoids?

The ethtool core treats a context with indir_user_size == 0 as not
user-configured and always resizable. ethtool_rxfh_can_resize() in
net/ethtool/common.c has:

	if (!user_size)
		return true;

The indir_size != tbl_size check also rejects user tables that the core
helpers could fold. Before this patch, the default-spread contexts were
regenerated and the interface came up.

Context 0 is handled differently in the same bnge_reserve_rings(). It is
regenerated, or reset with ethtool_rxfh_indir_lost(), and the open
continues.

Could contexts with indir_user_size == 0 be regenerated instead, with the
notification sent after hardware programming, rather than failing the open?

The commit message says:

    Reject an incompatible resource allocation with -ENOSPC, keeping the
    contexts and their filters intact

It does not mention that ndo_open then fails and keeps failing. Could the
commit message say so?

> +out:
> +	if (rc)
> +		dev_warn(bd->dev, "RSS context %lu does not fit %u RX rings\n",
> +			 context, new_rx_rings);
>  	mutex_unlock(&bd->netdev->ethtool->rss_lock);
> +	return rc;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220034942.1530928-1-vikas.gupta%40broadcom.com
