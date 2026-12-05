Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481979;
	b=kkExPWo4KsfHnrRA5kFBllAm4Db8wNG0cDP23fvTA6qTj7sqnkmWsA4ChrkePklkPs6z
	 sWoC1nRZDLz3MhJn0f1cS8zgGprnIx/urCrR/RNEr2O7nBZSuEULTR0PPS6z2jrMp23YW
	 Kps4FfwgWSDMS1IXpYekduORoAaLwE6VYbXpEfhwun2elp5O3pAoB74lAfM6B36e6XMNx
	 RMowidzH+6/dfSMzyugN3maA+zCEUZpR7FwwySf0yMBzhR1FksEkajC0jFpHJaHvd/kBN
	 pLuLF1Z8baY3OK7g6DIvmIVkqM5g/lzcJmTD87rrtBhmV+dPd4tR1UrH9R9cSFRfdgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481979;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4hSzxz9LIURxrOR3pq4S3TTdDEfWO/ZPfSS0/9wsec8=;
	b=DTdQi/pyKB/pY/2f95hM3mD9Xu3HIe6lf95gfHoYC0iS8RZ2dBomBdakKDmSj0eODSl8
	 TCLG67XUnQpsVnAHfaowHQYx9zRSjXqB09erUQWyS6VlsYjClNbAuOnSFqX/3WziDC/7d
	 fmEtHdLBV3I72dtVH8i5TBgNWYvZJHJduRrYMIV/wxjz/ykIo5k3WnEmNg0v+JT1titBb
	 rev0xT/IgdoIk4n3C+lig9jk1jUsESYDGDNZPcxCbdj5iRMz/D0t+mfy8L6LjfYn/ppec
	 kD/R2kc/5ZWg3RV37cz35cTTc8ud44cdDVSV7XdXbAfzpC67IM0tmXXwy9SjtxX6/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0C9kN1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B42E606A696;
	Sat,  5 Dec 2026 14:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0C9kN1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1CD1F00A13;
	Sat,  5 Dec 2026 14:46:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796481978;
	bh=4hSzxz9LIURxrOR3pq4S3TTdDEfWO/ZPfSS0/9wsec8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I0C9kN1PWhLfIwo6zvqsng6/mqo+ehnTUWMtXst7/ZY3RhpZ0iyjkwGbRwIrvyLUT
	 QdkvSq3W/74yPHx1yMVXILjh/8v+jL3UXc0WAxy8PR6rwQ/ook4k+iL18tBbu2zlPn
	 D3tILliHwPld3m5tDJlSlNCvJrblCoSQ/+tdUvji+z4w1llxlBdQ/lh/gvC/WvHKzn
	 p4uLd0Odgl+WcZ5K3bexGa2C4G1FULBlUwKfaGYwZzFmhIsOy2pIKsol/pi8nFD3pS
	 ErzFeFv6siYCYgVxmb+Tw16NsFwV7NfOib3kAn+RHX92uuQA8VSPhvGlPNP1FngSBF
	 Sc8+ndEIuA1sQ==
Subject: Re: [PATCH net-next v12 05/10] bnge: add ethtool support to manage
 RSS contexts
From: netdev-bot+sashiko@kernel.org
To: vikas.gupta@broadcom.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Date: Sat, 05 Dec 2026 14:46:17 +0000
Message-ID: <179648197746.3146.17151739096735720714@kernel.org>
In-Reply-To: <20261201132011.2705569-6-vikas.gupta@broadcom.com>
References: <20261201132011.2705569-6-vikas.gupta@broadcom.com>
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

- [Medium] In bnge_refill_dflt_rss_ctxs()
  (drivers/net/ethernet/broadcom/bnge/bnge_vnic.c), the driver calls…

--

bnge: add ethtool support to manage RSS contexts

This patch adds create, modify and remove ethtool callbacks for additional
RSS contexts. Each context is backed by its own VNIC with its own
indirection table and hash key. When the RX ring count changes at open,
contexts with user tables that no longer fit are deleted, and contexts that
use the default table are resized and refilled.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> index a44971a7c74d3..7d587290c33ab 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_vnic.c

[ ... ]

> +void bnge_refill_dflt_rss_ctxs(struct bnge_dev *bd)
> +{

[ ... ]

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
Will user space get a stale indirection table in the RSS notification
here?

ethtool_rxfh_ctxs_resize() sends ETHTOOL_MSG_RSS_NTF for every context
before it returns. At that point each table has only been resized in
place:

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

rss_prepare_ctx() copies ethtool_rxfh_context_indir(ctx) into the message
when it is built. So listeners receive the table as spread over the old
ring count.

The loop after the resize then rewrites the default-table contexts with
ethtool_rxfh_indir_default(i, bd->rx_nr_rings) and sends no further
notification. bnge_hwrm_realloc_rss_ctx_vnic() programs the hardware from
the refilled table, so the last RSS_NTF matches neither the context state
nor the device.

For example, if RX rings drop from 100 to 60, the table shrinks from 128 to
64 entries. The notified table holds entries 0..63 of the i % 100 spread,
and entries 60..63 name RX queues that no longer exist.

bnge_reserve_rings() already follows the opposite order for context 0:

	/* Notify only now, so the notification reports the new ring count
	 * and the reset indirection table.
	 */
	if (indir_lost)
		ethtool_rxfh_indir_lost(bd->netdev);

A related case: when the ring count changes but the table size does not,
no resize happens. The default contexts are then rewritten without any
notification.

Would it work to refill the default contexts under rss_lock before calling
ethtool_rxfh_ctxs_resize()? The other option is to send a fresh RSS_NTF
after the refill.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201132011.2705569-1-vikas.gupta%40broadcom.com
