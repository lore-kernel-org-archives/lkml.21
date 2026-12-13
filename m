Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136741;
	b=kGdyCiwIyPUmIcKtvz5NwzlXrSpM9hBEZmxZsq5LTK9m9Ox9CTXjrjl/GbaY7Tf5AMhm
	 opuH85nJanGQibD1uxafyWCQPotCCnBfW1C3OIjD7nEgJGplqKhBGx3RRi5ISAoLN0IeE
	 MXWWyx4ZUuLFbdRWMmeR/nc7xWHH2n8852jlDEIy8sHZ193C+Vdp1wzJVHjeYPdlXvvHj
	 IrPlHMs0VvT8pqAKDfLGKgN64ZWSwd0bV/indap30tUMeGo2l+ZRh7u3A6Y2ZZPYtncq3
	 LkAujvDL6bV+0UBrTwSACcouNNs17xt5I74tIlOnyB1f7wQdRmz0+GgQvu96uiaFYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136741;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yYvZpbcwYlkVD09GFjPuzp+/3BzU/KgyjGGo9Bzm6TA=;
	b=ZSOq2aNuULhpJ4gRLyXTGYD7DP5kZHKeXaNgrJhICM54TLU2x11K0AP/E22sqKno2jHa
	 5Y7RoeMQvCVimF5g8C7Yo5cdmUFVf5qJsO6mbohbZWsKFv/l0saCMTofRE1/R2mc1zaHB
	 Lk6gIRIr/BXcDZuDi+Tf4kjxcVNXAUYe6qfxdNN2o3xet4539Gm/xxk2cdTArYUJbiFWP
	 wUummd2cL9KuTRnHoOmp5+n7F28qO2N5zc8d++Pvwj4NH8yPYSSGAkWgMVTcc+bUmJb3J
	 5eIW0/zi2x0ko9OgpN6bbvmuaSA+5R7GjhOUiTyMZRTrE+CPMOzDmdgOzcKL12F6JoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUjGVR+o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8380B606A31D;
	Sun, 13 Dec 2026 04:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUjGVR+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32BD1F00936;
	Sun, 13 Dec 2026 04:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136741;
	bh=yYvZpbcwYlkVD09GFjPuzp+/3BzU/KgyjGGo9Bzm6TA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gUjGVR+oiuINBvm4Skf7JfsfRjbTzrUnfGc2VqvvOq/7lcgmv+QsuaC7FdKpztsRK
	 kDujw+wA+xl/tuIcGp56EgreizapVBMWkNgRtbQ5CHxnhge+C3xtON21slE7O1xWmW
	 I38pl3Ez5EBjEnHtHyRS/vsz1TtWUF1vuJXKMQbKDXWqPf5h1uMi7xs37ZORdn7sdG
	 Q2otF1EuxkMnDt/h0eYGwpYMHnPNPN3Agxs3CBd82k65Z86W7L72tdQ4L94evqs2b1
	 I4jyGgSQfVgM6k2VAjlGgUVWEdClAXu5DpXNmLYmBDtEX51RO3N0jlaTdojPEYoCcz
	 Ks0s5tC19TB8g==
Subject:
 Re: [PATCH net] net: dwc-xlgmac: clear skb after freeing on RX error path
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: Jose.Abreu@synopsys.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 04:39:00 +0000
Message-ID: <179713674015.3136.8711734790166353441@kernel.org>
In-Reply-To: <20261212040156.44321-1-zihengw03@163.com>
References: <20261212040156.44321-1-zihengw03@163.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new `skb &&` term in the post-loop save condition of
  xlgmac_rx_poll() (drivers/net/ethernet/synopsys/dwc-xlgmac-net.c:1268)…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but amd-xgbe's
  xgbe_rx_poll() (drivers/net/ethernet/amd/xgbe/xgbe-drv.c), from which…
- [Medium] This problem wasn't introduced by this patch, but
  xlgmac_unmap_desc_data() (dwc-xlgmac-desc.c) clears…

--

net: dwc-xlgmac: clear skb after freeing on RX error path

This commit sets skb to NULL after dev_kfree_skb() on the RX error path in
xlgmac_rx_poll(). It also adds an skb check to the post-loop condition that
saves RX state. The aim is to stop a freed skb pointer from being saved
across poll boundaries and then freed again on the next poll.

> diff --git a/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c b/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
> index 37101dc50d04c..68c1f4a7bcd4f 100644
> --- a/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
> +++ b/drivers/net/ethernet/synopsys/dwc-xlgmac-net.c
> @@ -1180,6 +1180,7 @@ static int xlgmac_rx_poll(struct xlgmac_channel *channel, int budget)
>  				netif_err(pdata, rx_err, netdev,
>  					  "error in received packet\n");
>  			dev_kfree_skb(skb);
> +			skb = NULL;
>  			goto next_packet;
>  		}

[Severity: High]
This isn't a bug introduced by this patch, but does amd-xgbe have the same
double free? This driver was derived from it.

xgbe_rx_poll() in drivers/net/ethernet/amd/xgbe/xgbe-drv.c has the same
error path:

		if (error || packet->errors) {
			dev_kfree_skb(skb);
			goto next_packet;
		}

It also has the same post-loop save:

	if (received && (!last || context_next)) {
		rdata = XGBE_GET_DESC_DATA(ring, ring->cur);
		rdata->state_saved = 1;
		rdata->state.skb = skb;

On the last descriptor, xgbe_dev_read() sets CONTEXT_NEXT from RDES3.CDA
and sets packet->errors from ES, and it checks the two bits independently.
That looks like the same ES + CDA + budget exhaustion combination described
in this commit message.

On the next poll the freed skb is restored. packet is not memset, so
packet->errors is still set. The context descriptor then goes through the
error path, and dev_kfree_skb() is called on the freed skb a second time.

Should xgbe_rx_poll() get the same skb = NULL fix?

> @@ -1264,7 +1265,7 @@ static int xlgmac_rx_poll(struct xlgmac_channel *channel, int budget)
>  	}
>  
>  	/* Check if we need to save state before leaving */
> -	if (received && (incomplete || context_next)) {
> +	if (received && skb && (incomplete || context_next)) {

[Severity: High]
Does the new skb check also throw away the saved len and error whenever
skb is NULL?

A frame can legitimately be in the middle of reception with skb == NULL
and error == 1. This happens when xlgmac_create_skb() fails on the first
descriptor of a frame that spans several descriptors:

			if (dma_desc_len && !skb) {
				skb = xlgmac_create_skb(pdata, napi, desc_data,
							dma_desc_len);
				if (!skb)
					error = 1;

The code then does goto read_again. If the next descriptor is still owned
by hardware, hw_ops->dev_read() returns 1 and the loop breaks with
incomplete set.

Before this patch, {skb = NULL, error = 1, len} was saved. The next poll
then drained the rest of the frame here:

		if ((incomplete || context_next) && error)
			goto read_again;

With this change nothing is saved. error = 1 only ever occurs with
skb == NULL, so state.error can no longer be saved as non-zero, and the
drain-across-polls logic becomes unreachable.

The next poll then takes the fresh-packet branch (pkt_info memset,
len = 0, error = 0) on a descriptor in the middle of a frame. Since rx.len
is cumulative:

			dma_desc_len = desc_data->rx.len - len;

dma_desc_len becomes the full accumulated length, and xlgmac_create_skb()
is called with that value. rx.hdr_len is 0 on a non-first descriptor, so
stale header buffer contents are copied. After that, xlgmac_create_skb()
does:

		skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags,
				desc_data->rx.buf.pa.pages,
				desc_data->rx.buf.pa.pages_offset,
				len, desc_data->rx.buf.dma_len);

with len much larger than rx.buf.dma_len, which is at most PAGE_SIZE.

Can this fragment cover neighbouring descriptors' buffers, or run past the
end of the page allocation? The resulting skb would then pass the MTU
check and go up the stack via napi_gro_receive().

Is the skb check needed at all? With only the first hunk, the original
condition saves a NULL skb. On restore, pkt_info is not memset, so the
stale pkt_info->errors sends the context descriptor back through the error
path, where dev_kfree_skb(NULL) is a no-op.

The commit message presents the check as part of the use-after-free fix:

    Clear skb to NULL after dev_kfree_skb(skb) on the error path and check
    skb before saving RX state across poll boundaries.

It doesn't mention that the check also stops the drain state from being
saved.

>  		desc_data = XLGMAC_GET_DESC_DATA(ring, ring->cur);
>  		desc_data->state_saved = 1;
>  		desc_data->state.skb = skb;

[Severity: Medium]
This is a pre-existing issue, but is the parked skb leaked on teardown?

When xlgmac_rx_poll() leaves in the middle of a frame, the saved
state.skb is the only owner of a partly assembled skb.

Two paths call xlgmac_unmap_desc_data() on every descriptor:

- xlgmac_free_ring(), on close.
- xlgmac_free_rx_data(), via xlgmac_restart_dev() for an MTU change or
  the restart work.

xlgmac_unmap_desc_data() only does:

	if (desc_data->state_saved) {
		desc_data->state_saved = 0;
		desc_data->state.skb = NULL;
		desc_data->state.len = 0;
		desc_data->state.error = 0;
	}

So the skb and its page fragments are dropped without being freed. For
comparison, stmmac calls dev_kfree_skb_any() on its saved state.skb during
teardown.

Just freeing state.skb in xlgmac_unmap_desc_data() may not be safe,
though. xlgmac_rx_poll() never clears state_saved or state.skb after
restoring them. Descriptors that were consumed but not yet refreshed can
still point to skbs already passed to GRO, and freeing those would be a
double free.

Would the fix need to clear the saved state on restore, or free only the
live entry at ring->cur?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212040156.44321-1-zihengw03%40163.com
