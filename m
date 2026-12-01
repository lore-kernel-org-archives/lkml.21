Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107182;
	b=FAoADPWkcJ6bZTEHc4hipyAiQYXnMtmAw4kdjfgziNKBxFglEg7pJZzH4Z9XcC/HU+Ea
	 3RMb1RcJhK/BEdOosa/6EEsaEqXHv8VRTVjwtWKBNoU+PE/KiODz0hLQQMpfVO7uvaX3Y
	 WsMzdQygQc6Z4D8a5yKPsydjc/RWX8WSro3bCVxdTqx71bZukUbHI2XjO2oe9r2SW5AZZ
	 BRrtDAEpdJjInu34X9c6R4G58/RRBhMhUUpr7LBDaqROb7w2NcDsIUf6MkIkZTXesYgmZ
	 PeXPR3nwXE7VWyPdH97D/WZY/kzkkh4SnLN3BJgyHt6bxqjXxRyXYd08a6buImQFN/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107182;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hdyo3Z5UVqSuk5bBO0yAGJf+HLyq+vKhRrIMB915/SM=;
	b=a8OAq3nUGhp3HnWkko0uW8alXEoHFI0gjvmRGRuCvmONgfHDuPA0SRlIxK/clnMSd1mB
	 RCjE4bTRHGFYOpAktIQxFjbtC/1+3ORJHiBnGW2VAHibd+euEYxj6+8sSzuAnLWMZNCtT
	 qRW4lieQ4i85jhB9PuEWyWHicPsH4Zm6hfwGCmhCT5chuD64jEx/kT9iDEFDZN9fDSrIp
	 llIF8ZAw+pK/LVFJpJxTcl+YOzPZXO9H05kI/PJYIFWR5CuSc9QoD/HlE8VO6dIxaDXLo
	 gHYuTHKo7pINnEz3CCJ4bKPHzWNITF0KogrKjI50abneypu/OpovSYW0oNpiJNOuFiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbZmk+4j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0C6606A6A5;
	Tue,  1 Dec 2026 06:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbZmk+4j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64EC41F000C1;
	Tue,  1 Dec 2026 06:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796107182;
	bh=Hdyo3Z5UVqSuk5bBO0yAGJf+HLyq+vKhRrIMB915/SM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FbZmk+4jRWX2T+np6TFPp0+to793XsvW2Qya3C54wQsU2lHF8poAivWWdKbmrWT+Y
	 cGxvxyr+cfStWUGKtRKhfp0vTJOv6yI0C5Vbz1k8/fJGVvCyE15ZILa7Z9z4npeDzQ
	 9Iz2Xf+gVztqZ/iv9G3aMi4a1vT0aMWV6nI9Ctf8N6j1319Ya4yO8yrepu4DY9kejo
	 5b6bQCUmh/O3zy1gWZhHcelwF6VlPUU8PLPZ6yBpw2f8mjEk+hMvXU+V6ojJ/zDpUO
	 Vb9HWMzRBFiCx1mVs0RsDEvRpuzAJjHgOYrOjynV93CULHnKX0ijEcDiSvgAS5wlQw
	 eJpTAqiIysGuQ==
Subject: Re: [PATCH net-next v11 05/10] bnge: add ethtool support to manage
 RSS contexts
From: netdev-bot+sashiko@kernel.org
To: vikas.gupta@broadcom.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Date: Tue, 01 Dec 2026 06:39:40 +0000
Message-ID: <179610718092.3146.10172007538898640839@kernel.org>
In-Reply-To: <20261130055736.2306367-6-vikas.gupta@broadcom.com>
References: <20261130055736.2306367-6-vikas.gupta@broadcom.com>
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

- [Medium] In drivers/net/ethernet/broadcom/bnge/bnge_vnic.c,
  bnge_refill_dflt_rss_ctxs() sends RSS notifications with the wrong…

--

bnge: add ethtool support to manage RSS contexts

This patch adds ethtool callbacks to create, modify and remove RSS
contexts. Each context gets its own VNIC with its own indirection table
and hash key. When the RX ring count changes, contexts whose user tables
no longer fit are deleted. Contexts that use the default table are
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
Does this send RSS notifications that carry the wrong indirection table
for contexts using the default table?

ethtool_rxfh_ctxs_resize() in net/ethtool/common.c replicates the old
entries into the new size and then notifies each context:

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

The ETHTOOL_MSG_RSS_NTF payload is built right away from
ethtool_rxfh_context_indir(ctx), so it contains the old ring layout
stretched to the new size.

Only after that does bnge_refill_dflt_rss_ctxs() overwrite the table
with i % bd->rx_nr_rings for the new ring count.
bnge_fill_hw_rss_tbl() later programs that rewritten table into the
VNIC. No second notification is sent.

For example, going from 64 to 128 entries, the notified entry 64 is the
old tbl[0] == 0. The stored and programmed value is 64 % M, where M is
the new ring count.

When the ring count changes but bnge_get_rxfh_indir_size() stays the
same, there is no resize at all. The default context tables are
rewritten and no notification goes out.

In both cases, a listener such as ethtool --monitor ends up with a table
that matches neither the kernel state nor the hardware. Could the
default contexts be refilled first, with the notifications sent after
the final table is written?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130055736.2306367-1-vikas.gupta%40broadcom.com
