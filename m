Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583344;
	b=cXYdxWQMeqgRaRPa64D6+LODztbp46awGZmz2tf/sG5aZ5XFcUlChM+IbpMDUm98uX28
	 JkPDXIG6YQQKzI8UJYmZpFRvXp+tApcwqU17D3XkMswksM3dP+Cp3kESaJgn0dCJKj7C5
	 Zz0fNrwo/LBqXEqdoZkxsToFS0Sc5Owf/lQ7ig8QbeJSNn08F/sIo3f5M2NBrJZ8bppVp
	 9zHZO0fZRapadzw4U/I7mJNOYDItvQgFgPYDcAoKsK876Tnsl9tnbEdG71operp6UT9/e
	 aKxwHAzkrAf2y2pCBdINC1xZYTEj3ximZ3+KZaEXe7Ih9LaNMHrf+0wZIX4uXdyZP6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583344;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=500BgMpV8NXDmFRbi0mrAUq5f7fsNvmjmFomivtlQQc=;
	b=juIb830uqrYtLzxhaMzV3cIYj3Z+fVil9n98960fx+O2r2GkLJW8ED/eRU3F5Lw5qk9o
	 1Ct7AztHmj953xLUajYAplFry0BratLkfdTRE+qlqfYt1g6qrkvdyUORK/w9EKr9D7gJr
	 +xLQj2/iKrzpFhWXn7v09pgZFsEGlHE7zZhB//kxAKUNAEhrn9L2qHICndcr+W+Tcymp2
	 IfRopRHeY2R5c3+baKynPsGj+yE61Etx2nDtmLI/UkW/3nySf2WqM+kyihvwCKTTd6Pv1
	 otBnoSdfHtTBDarVSQVWtT/jguPPYquXgrxUL0grDjumyfPiQvWkH5cW+DLg6REN5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPF9Plvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A69D606A32D;
	Fri, 18 Dec 2026 08:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPF9Plvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AEDB1F000DE;
	Fri, 18 Dec 2026 08:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583343;
	bh=500BgMpV8NXDmFRbi0mrAUq5f7fsNvmjmFomivtlQQc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PPF9PlvmnXiWU25VaojofcvslEYInVtecK3BEYsupuo7Gxr3XguLoqG2Xtuce7nkb
	 nuhR6kYI3JnUyFt+O4455TKnC1XH5y4qRPW+0Ik6c432phq/+v0UBuID0dIqsHoMov
	 GCwU9VLf1AXMJwBXCKSzpImvdk85vlYBhaXKDAseZb/ueylPtXNi32+kWGNFy9CLRA
	 hTcmqtr0Q0vQ9CLmZz7jJ7owBwNaIXpdQ2bHC8AWtWGkWfM80//iWJvvL4bbOIWTj4
	 qsaKtBZeooCzEtDwk4IxgEXed2iNeWtnV0ddNhOZ4wIRdYWFz/J9K9utEbO2nsh48u
	 hKivDtFOlA52Q==
Subject: Re: [PATCH net 1/2] net: nixge: clear ring pointers in
 nixge_hw_dma_bd_release()
From: netdev-bot+sashiko@kernel.org
To: jbt24@mails.tsinghua.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, mdf@kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 08:42:22 +0000
Message-ID: <179758334292.3147.8301751232729765327@kernel.org>
In-Reply-To: <20261214174123.3822696-2-jbt24@mails.tsinghua.edu.cn>
References: <20261214174123.3822696-2-jbt24@mails.tsinghua.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (2) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not remove the crash in its own scenario
  (nixge_stop() followed by a reopen where nixge_hw_dma_bd_init() fails).
- [Medium] The commit message says nixge_hw_dma_bd_release() is now 'safe
  to call on partial initialization ... failures', but the partial RX-…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but it is the
  same double-free class the commit addresses, on a path the patch does…
- [High] This problem wasn't introduced by this patch, but this patch
  changes how it fails.
- [High] This problem wasn't introduced by this patch, but it undermines
  the stop -> release -> reopen sequence the patch is hardening.

--

net: nixge: clear ring pointers in nixge_hw_dma_bd_release()

This patch sets priv->rx_bd_v, priv->tx_skb and priv->tx_bd_v to NULL
after they are freed in nixge_hw_dma_bd_release(). The goal is to avoid a
use-after-free and double free when nixge_hw_dma_bd_init() fails during a
reopen after nixge_stop().

> diff --git a/drivers/net/ethernet/ni/nixge.c b/drivers/net/ethernet/ni/nixge.c
> index d59a5ab7efcd6..255f649de214e 100644
> --- a/drivers/net/ethernet/ni/nixge.c
> +++ b/drivers/net/ethernet/ni/nixge.c
> @@ -267,16 +267,21 @@ static void nixge_hw_dma_bd_release(struct net_device *ndev)
>  				  sizeof(*priv->rx_bd_v) * RX_BD_NUM,
>  				  priv->rx_bd_v,
>  				  priv->rx_bd_p);
> +		priv->rx_bd_v = NULL;
>  	}

[Severity: Medium]
The commit message says this makes nixge_hw_dma_bd_release() "safe to call
on partial initialization or re-initialization failures". Does that cover
a partially filled RX ring?

In nixge_hw_dma_bd_init(), the RX fill loop jumps to out before the
descriptor is filled in:

	skb = __netdev_alloc_skb_ip_align(ndev,
					  NIXGE_MAX_JUMBO_FRAME_SIZE,
					  GFP_KERNEL);
	if (!skb)
		goto out;

	nixge_hw_dma_bd_set_offset(&priv->rx_bd_v[i], (uintptr_t)skb);
	phys = dma_map_single(ndev->dev.parent, skb->data, ...);

	nixge_hw_dma_bd_set_phys(&priv->rx_bd_v[i], phys);

rx_bd_v comes from dma_alloc_coherent() and is zeroed, so the remaining
descriptors still have phys == 0. The release loop unmaps every entry
without checking:

	dma_unmap_single(ndev->dev.parent, phys_addr,
			 NIXGE_MAX_JUMBO_FRAME_SIZE,
			 DMA_FROM_DEVICE);

Can this call dma_unmap_single() on DMA address 0 for up to RX_BD_NUM
descriptors that were never mapped?

The dma_map_single() result is also never checked with dma_mapping_error().
A failed mapping would be stored and then unmapped on the same path.

> -	if (priv->tx_skb)
> +	if (priv->tx_skb) {
>  		devm_kfree(ndev->dev.parent, priv->tx_skb);
> +		priv->tx_skb = NULL;
> +	}
>  
> -	if (priv->tx_bd_v)
> +	if (priv->tx_bd_v) {
>  		dma_free_coherent(ndev->dev.parent,
>  				  sizeof(*priv->tx_bd_v) * TX_BD_NUM,
>  				  priv->tx_bd_v,
>  				  priv->tx_bd_p);
> +		priv->tx_bd_v = NULL;
> +	}
>  }

[Severity: High]
Does this fully fix the stop followed by failed reopen case described in
the commit message?

nixge_device_reset() returns void and only logs the error from
nixge_hw_dma_bd_init():

	if (nixge_hw_dma_bd_init(ndev))
		netdev_err(ndev, "%s: descriptor allocation failed\n",
			   __func__);

nixge_open() calls nixge_device_reset() without checking for an error.
It then connects the PHY, enables NAPI, requests both IRQs, calls
netif_start_queue() and returns 0.

With this patch the interface is up while priv->tx_bd_v, priv->tx_skb and
priv->rx_bd_v are all NULL. The first transmit goes through
nixge_start_xmit()->nixge_check_tx_bd_space():

	cur_p = &priv->tx_bd_v[(priv->tx_bd_tail + num_frag) % TX_BD_NUM];
	if (cur_p->status & XAXIDMA_BD_STS_ALL_MASK)

Wouldn't that just replace the old use-after-free with a NULL pointer
dereference? nixge_start_xmit_done(), nixge_recv() and
nixge_dma_err_handler() also index these rings without a NULL check.

Should nixge_device_reset() return the error so that nixge_open() fails
when the ring allocation fails?

[Severity: High]
This isn't a bug introduced by this patch, but the teardown order in
nixge_stop() looks unsafe with respect to the DMA error tasklet:

	tasklet_kill(&priv->dma_err_tasklet);

	free_irq(priv->tx_irq, ndev);
	free_irq(priv->rx_irq, ndev);

	nixge_hw_dma_bd_release(ndev);

nixge_stop() only clears XAXIDMA_CR_RUNSTOP_MASK and leaves
XAXIDMA_IRQ_ALL_MASK enabled. The IRQs can therefore still fire between
tasklet_kill() and free_irq().

On an error interrupt, both nixge_tx_irq() and nixge_rx_irq() call
tasklet_schedule(&priv->dma_err_tasklet). free_irq() does not wait for
the tasklet.

Can nixge_dma_err_handler() then run during or after
nixge_hw_dma_bd_release()? It does:

	cur_p = &lp->tx_bd_v[i];
	tx_skb = &lp->tx_skb[i];
	nixge_tx_skb_unmap(lp, tx_skb);

It then sets RUNSTOP with CDESC pointing at the freed rx_bd_p/tx_bd_p.
With this patch that becomes a NULL dereference in softirq context. If
the handler runs concurrently with the release, it is a use-after-free.

The error path in nixge_open() already calls free_irq() before
tasklet_kill(). Would the same order work in nixge_stop()?

[Severity: Critical]
This is a pre-existing issue, but it is the same kind of double free this
patch is fixing. In nixge_recv(), the skb is passed to the stack before
the replacement skb is allocated:

	napi_gro_receive(&priv->napi, skb);
	...
	new_skb = netdev_alloc_skb_ip_align(ndev,
					    NIXGE_MAX_JUMBO_FRAME_SIZE);
	if (!new_skb)
		return packets;

After this early return, the descriptor is left as it was:

- cur_p->status still has XAXIDMA_BD_STS_COMPLETE_MASK set
- sw_id_offset still points at the skb already passed to the stack
- phys still holds the address that was just unmapped
- rx_bd_ci is not advanced

Will the next NAPI poll handle the same descriptor again? It would unmap
phys a second time and call skb_put(), eth_type_trans() and
napi_gro_receive() on an skb the stack may already have freed.

If no further poll happens, nixge_stop()->nixge_hw_dma_bd_release() would
also unmap the stale phys and call dev_kfree_skb() on the stale skb
pointer.

[Severity: High]
This isn't a bug introduced by this patch, but nixge_stop() frees the
rings without waiting for the DMA engine to halt:

	cr = nixge_dma_read_reg(priv, XAXIDMA_RX_CR_OFFSET);
	nixge_dma_write_reg(priv, XAXIDMA_RX_CR_OFFSET,
			    cr & (~XAXIDMA_CR_RUNSTOP_MASK));
	...
	nixge_hw_dma_bd_release(ndev);

axienet_dma_stop() in drivers/net/ethernet/xilinx/xilinx_axienet_main.c
drives the same AXI DMA IP. After clearing RS it polls
XAXIDMA_SR_HALT_MASK ("Give DMAs a chance to halt gracefully") and then
resets the engine.

Can the S2MM channel still write a frame into an RX skb that
nixge_hw_dma_bd_release() has just unmapped and freed? Can it write
descriptor status into rx_bd_v after dma_free_coherent()?

CDESC and TDESC also keep pointing at the freed rx_bd_p/tx_bd_p until the
next open resets the engine.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214174123.3822696-1-jbt24%40mails.tsinghua.edu.cn
