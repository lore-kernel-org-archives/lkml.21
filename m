Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529810;
	b=H48YdM1Dl+NVBy1pjQUvRhHWzgXv9WB8N2wQzeBbdWKuDy/6mLuBFjYf7hEZ0+QmSjTt
	 ymPylUlJbHyhavlp/bG8q5nOObb8BgtatrYE7XdY14vRqPtZLu4ebQ0Uu25HWWVKEGgit
	 LqqFQclj+DGsLiGW6BgfntsePx0k2RBgjQudAplY6GJXS8msYXzi16GNY2Oob/t52ciTP
	 3kCmogiZFjrm3BfUe25uGgNDXIlPtNdoSfEJhOdEa1xJHhB2jGbW+kEs1aL20i1GFt+ol
	 9zZk10JNeEY20Az3xPSykjXDefqC4tl3st6qRSU89GRnoRgMdheJSjGoQ4U6JatBbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529810;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HpV0akZW7/CW+i3vwsjhV4ygtSu+NPQ+PulNXuhYhOA=;
	b=ggRrMvYdTU5ZSEuR6WVGpoexzhp65ZGiF9RCHKER0AWS8TxqbcWVeRuJJYXCZMxLPQZR
	 H92tDqWCnzRGDSAjkU5eOo8FP0tg27YIayYcqjR2IStIwxwCHBsQJBnFxXj2ZTSJ1rAtn
	 zQWsE3bx+NcaoqsgzpnXt12AvPbMnGEj7LyasTO76VWnUlsESmH7uEgrIpXvqnks5AzV5
	 z0trP3/52P25pQrO20CJdswPmLn71UKMfZV3fnUMVCDiVAK30M0sFPQC8xVSZm9t1lj0g
	 eiCUEvZI9hT9t4KUlwGkTnt8wQBNjEWojFduVFXIyWuSHGzvPf1uXqnqaQVnowYRF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtsxoDJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D96B606A323;
	Thu, 17 Dec 2026 17:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtsxoDJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C39B1F000DA;
	Thu, 17 Dec 2026 17:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529810;
	bh=HpV0akZW7/CW+i3vwsjhV4ygtSu+NPQ+PulNXuhYhOA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HtsxoDJIx7zbueTVn5Xorq/162+Hq8iJfqRMy3GeW0IwcEJiGbuCG44KAMZMTaEIm
	 QtMbWSpF2RGvL2GcSUXSxJN4oDHSBYCWzzaNomF4aoOanCAUjOsgOXZPRz4C0qPhSE
	 Jl/SazhnQ7HmEHdEtc0bFT0p/hNqB3KBLIJElrC9Dxc2TX5NqnbgjIXpSPWRrQciXW
	 0P0iSJc0egtX+gO6CjtCcI5WeQq2HWQh5DwM9u4UHTCLd5NwJcxO/y/P0qjCilal8g
	 bPAiCRxveG5beIVDriATUv0ZRkM8jgTSuhft1rnDU+8Dj2A4CbkKPC0dBzxzgk8OhK
	 fCYK9Q5l0p+vg==
Subject: Re: [PATCH net-next v3] net: xilinx: axienet: Derive RX frame length
 from residue in dmaengine path
From: netdev-bot+sashiko@kernel.org
To: srinivas.neeli@amd.com
Cc: radhey.shyam.pandey@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com,
 horms@kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 git@amd.com
Date: Thu, 17 Dec 2026 17:50:08 +0000
Message-ID: <179752980892.3147.10878915059531619930@kernel.org>
In-Reply-To: <20261214144754.501532-1-srinivas.neeli@amd.com>
References: <20261214144754.501532-1-srinivas.neeli@amd.com>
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

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch has a Fixes: tag pointing at 6a91b846af85 (v6.7), so
  it will be picked for stable.
- [Low] rx_len = lp->max_frm_size - result->residue is computed in u32
  with no bounds check.
- [Low] net: xilinx: axienet: unused write-only skbuf_dma->desc field

Pre-existing issues:
- [Medium] The legacy (non-dmaengine) RX path, axienet_rx_poll(), still
  takes the frame length from the APP4 status word (`length =…

--

net: xilinx: axienet: Derive RX frame length from residue in dmaengine path

This patch changes axienet_dma_rx_cb() to compute the RX frame length as
the posted buffer length minus the dmaengine residue. It no longer reads
the APP4 metadata word. Failed transfers are now detected through
result->result, and the unused LEN_APP macro is removed.

> diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> index 7e83c4b5f1931..5b4998e2ca148 100644
> --- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> +++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c

[ ... ]

> @@ -1219,30 +1218,27 @@ axienet_start_xmit(struct sk_buff *skb, struct net_device *ndev)
>  static void axienet_dma_rx_cb(void *data, const struct dmaengine_result *result)
>  {

[ ... ]

> -	/* TODO: Derive app word index programmatically */
> -	rx_len = (app_metadata[LEN_APP] & 0xFFFF);
> +	/* Actual length = posted buffer length - residue. */
> +	rx_len = lp->max_frm_size - result->residue;

[Severity: Medium]
In direct (non-SG) mode, does this change rely on commit 5c9142a8063f71
("dmaengine: xilinx_dma: Add support for residue on direct AXIDMA S2MM")
to be correct?

The Fixes: tag points at 6a91b846af85, so this patch will probably be
picked up for stable. 5c9142a8063f71 has no Fixes: or stable tag. Without
that commit, xilinx_dma_complete_descriptor() takes the fallback branch
for AXI DMA S2MM without SG:

drivers/dma/xilinx/xilinx_dma.c:xilinx_dma_complete_descriptor() {
    ...
	else
		desc->residue = 0;
    ...
}

On such a tree, axienet_dma_rx_cb() would set rx_len to lp->max_frm_size
for every frame. skb_put() would then pass up the bytes of the
netdev_alloc_skb() buffer that the DMA never wrote, and rx_bytes would
be too high.

The commit message says:

    The AXI DMA engine already reports how many bytes it wrote into the
    buffer through the standard dmaengine residue mechanism.

For direct mode, that is only true once 5c9142a8063f71 is applied.

Could the dependency be noted, for example with a stable dependency line
that names 5c9142a8063f71, or a sentence in the commit message?

>  	skb_put(skb, rx_len);

[Severity: Low]
This isn't a bug, but the subtraction that feeds skb_put() has no bounds
check. If result->residue were ever larger than lp->max_frm_size, the
u32 subtraction would wrap and skb_put() would end in skb_over_panic().
Runt or zero-length frames are also passed up without being dropped.

xilinx_dma_get_residue() computes residue as the programmed length minus
the bytes transferred. So this can only happen if the hardware
misbehaves.

Would it be worth checking residue and rx_len before calling skb_put()?

>  	skb->protocol = eth_type_trans(skb, lp->ndev);
>  	skb->ip_summed = CHECKSUM_NONE;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch. Does
the legacy (non-dmaengine) RX path depend on the status/control
interface in the same way?

axienet_rx_poll() still reads the frame length from APP4:

drivers/net/ethernet/xilinx/xilinx_axienet_main.c:axienet_rx_poll() {
    ...
		if (likely(skb)) {
			length = cur_p->app4 & 0x0000FFFF;
    ...
			skb_put(skb, length);
    ...
}

The commit message says APP4 is only filled in when the optional
AXI4-Stream status/control interface is present. On a legacy-mode design
without that interface, would the RX length be wrong here as well?

The legacy path also uses the APP words for RX checksum. So the status
stream may already be required in practice for legacy mode.

If not, could the transferred-length field of the BD status word
(XAXIDMA_BD_STS_ACTUAL_LEN_MASK) be used here? It does not depend on the
status stream.

[ ... ]

> @@ -1219,30 +1218,27 @@ axienet_start_xmit(struct sk_buff *skb, struct net_device *ndev)
>  static void axienet_dma_rx_cb(void *data, const struct dmaengine_result *result)
>  {
>  	struct skbuf_dma_descriptor *skbuf_dma;
> -	size_t meta_len, meta_max_len, rx_len;
>  	struct axienet_local *lp = data;
>  	struct sk_buff *skb;
> -	u32 *app_metadata;
> +	size_t rx_len;
>  	int i;
>  
>  	skbuf_dma = axienet_get_rx_desc(lp, lp->rx_ring_tail++);
>  	skb = skbuf_dma->skb;
> -	app_metadata = dmaengine_desc_get_metadata_ptr(skbuf_dma->desc, &meta_len,
> -						       &meta_max_len);
>  	dma_unmap_single(lp->dev, skbuf_dma->dma_address, lp->max_frm_size,
>  			 DMA_FROM_DEVICE);
>  	skbuf_dma->skb = NULL;
>  
> -	if (IS_ERR(app_metadata)) {
> +	if (result->result != DMA_TRANS_NOERROR) {
>  		if (net_ratelimit())
> -			netdev_err(lp->ndev, "Failed to get RX metadata pointer\n");
> +			netdev_err(lp->ndev, "RX DMA transfer failed\n");
>  		dev_kfree_skb_any(skb);
>  		lp->ndev->stats.rx_dropped++;
>  		goto rx_submit;
>  	}
>  
> -	/* TODO: Derive app word index programmatically */
> -	rx_len = (app_metadata[LEN_APP] & 0xFFFF);
> +	/* Actual length = posted buffer length - residue. */
> +	rx_len = lp->max_frm_size - result->residue;
>  	skb_put(skb, rx_len);
>  	skb->protocol = eth_type_trans(skb, lp->ndev);
>  	skb->ip_summed = CHECKSUM_NONE;

[Severity: Low]
This isn't a bug, but now that the dmaengine_desc_get_metadata_ptr()
call is gone, does anything still read skbuf_dma->desc?

As far as I can tell, the only remaining reference to the field in the
driver is the store in axienet_rx_submit_desc():

	skbuf_dma->desc = dma_rx_desc;

The dmaengine TX path in axienet_start_dmaengine_xmit() never sets it,
and axienet_dma_rx_cb() no longer reads it. That leaves the desc member
of struct skbuf_dma_descriptor in xilinx_axienet.h as a write-only
field in every TX and RX ring entry.

On RX, the field also keeps pointing at the dma_async_tx_descriptor
after xilinx_dma_chan_desc_cleanup() has freed it via
xilinx_dma_free_tx_descriptor(). Nothing dereferences it today, but a
future reader would be looking at freed memory.

The patch already drops LEN_APP because it is unused. Could the desc
member, its @desc kernel-doc line, and the assignment in
axienet_rx_submit_desc() be removed as well? Or does a follow-up in the
MCDMA series expect to read it again?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214144754.501532-1-srinivas.neeli%40amd.com
