Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282799;
	b=l4VWcHpl+B7kep4mhSMw4nWrbCUpMIpz2tTKmTyOuiDRg8PwbwRJzBImtA+I2bSQdhGq
	 giIrSxmla0Lo07WDBtaCQdPgXl4BcP2gf0fHxvHxpeyCHiMZRVx7YM9DA3MLPfl87u8Zq
	 RU23f6dJrcT6iWs48L9bmHR3SzgFT0pWZAfohcV1x+mQ5dcepNx7N5+6zXT9tnksCUtmY
	 0yPFspruyDsorPfaIt7V0Rz5Fwv2x7+xgKe8OKD5P9Dn0bEKAD38J2L+tG2GT05FFYnZ8
	 ZP83804XZXt4jEbX3nbRUFqcc/Tf/pHWwCOSzgdv6VShBFt9F+3nX4134/MpU0dMwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282799;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:CC:Subject:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YtpdX64ycwoMhSKNFwoO32a81+/vcW699d67wrJ+Bvc=;
	b=PWDy96yo2nBhELQW0qPxbyX3TMerwCjbI5psAi/VD/yAfoXDLCqMg1cQ4NTrMun5o9c3
	 WPC+/OpxodFPusjI6HVgH5rDNH33dbx+n8fHRzM4DaKyXPcTTD0kLf0cClukVVqtpQWtg
	 f4K0rNa6gAgJWyLBCueaFO93mT2ZfsVzvS5kYtwNhfFCM/GLWtk2QDHWxA05XPsPpTBfO
	 TDc+3atACpVVWw0mSfxiqd4PgoZ1YhNwRJbIrdjNR5AKS+8+rn+xaznXElurd7F1o9Wyl
	 rR3zOhWnOcc8ndmhp0zHpB0m+AseYHcKJZsX8e2F5lkpwzderFwd5vSMcW81Fz3Iaxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PgtJpmzP;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEED606A322;
	Thu,  3 Dec 2026 07:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PgtJpmzP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=YtpdX64ycwoMhSKNFwoO32a81+/vcW699d67wrJ+Bvc=;
	b=PgtJpmzPHwPyzd0txjFOZZUVfiw9rU+K7ztlAYi3KBxmFvvoGWXdFMOpzRVseEuANi8e3L1eu
	xLlHIB0bCcWKeB0KRtd18yfRv+cThfOy08Z7Mx1bHUNBwSCHg+0TtUpJsCiOQ0tTOcgHM29JkB7
	I4qlNtxXs7v9MQQx19k80W0=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jg5lC0vy2zmV6c;
	Thu,  3 Dec 2026 15:25:59 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id CA7FA40563;
	Thu,  3 Dec 2026 15:26:27 +0800 (CST)
Received: from [10.67.121.233] (10.67.121.233) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Thu, 3 Dec 2026 15:26:26 +0800
Message-ID: <2aa791fd-ceaa-4c66-bfe3-8f240b2501df@huawei.com>
Date: Thu, 3 Dec 2026 15:26:26 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <shaojijie@huawei.com>, Simon Horman <horms@kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
	<linux@armlinux.org.uk>, Runyu Xiao <runyu.xiao@seu.edu.cn>, David Yang
	<mmyangfl@gmail.com>, Herbert Valerio Riedel <hvr@gnu.org>, Danny Kukawka
	<danny.kukawka@bisect.de>, Mugunthan V N <mugunthanvnm@ti.com>, Sebastian
 Hesselbarth <sebastian.hesselbarth@gmail.com>, open list
	<linux-kernel@vger.kernel.org>, Manuel Lauss <manuel.lauss@gmail.com>
Subject: Re: [PATCH net v5 05/10] net: au1000: serialize TX completion with
 packet submission
To: Florian Fainelli <f.fainelli@gmail.com>, <netdev@vger.kernel.org>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
 <20261202224957.3043478-6-f.fainelli@gmail.com>
From: Jijie Shao <shaojijie@huawei.com>
In-Reply-To: <20261202224957.3043478-6-f.fainelli@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemo500018.china.huawei.com (7.202.195.199)


on 2026/12/3 6:49, Florian Fainelli wrote:
> TX completion runs in hard IRQ context while ndo_start_xmit updates the
> same descriptors and ring state without locking. An interrupt between
> netif_stop_queue() and setting tx_full can miss the wakeup and leave the
> queue stopped until the watchdog runs. Use the existing IRQ-safe device
> lock in both paths to serialize reclamation and queue state changes.
> Keep the packet copy and padding outside this lock so uncached DMA
> buffer writes do not extend the IRQ-disabled critical section.
>
> When submission reclaims a completed descriptor at tx_head, advance
> tx_tail and clear TX_T_DONE before dropping the lock so the interrupt
> handler cannot reclaim it twice. The TX queue lock reserves the idle
> descriptor while its buffer is filled; completion stops at a descriptor
> without TX_T_DONE and never accesses its payload. Reacquire the device
> lock to publish the length, DMA ownership and tx_head together. Consume
> the copied skb after releasing the lock with dev_consume_skb_any(),
> which also handles netpoll entry with hardware interrupts disabled.
>
> Sashiko AI review identified the IRQ-off copy window; OpenAI Codex
> assisted the lock-scope change and validation. An extracted-function
> harness exercised 432 ring, copy, padding, IRQ-state and completion
> interleavings under ASan/UBSan, plus busy and oversized-packet paths.
> The baseline failed the unlocked-copy assertion, and omitting the
> TX_T_DONE clear reproduced double reclamation in the harness.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Reviewed-by: Simon Horman <horms@kernel.org>
> ---
>   drivers/net/ethernet/amd/au1000_eth.c | 22 ++++++++++++++++++----
>   1 file changed, 18 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
> index 1935b1d4b173..60631f0dce18 100644
> --- a/drivers/net/ethernet/amd/au1000_eth.c
> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> @@ -872,7 +872,9 @@ static void au1000_tx_ack(struct net_device *dev)
>   {
>   	struct au1000_private *aup = netdev_priv(dev);
>   	struct tx_dma *ptxd;
> +	unsigned long flags;
>   
> +	spin_lock_irqsave(&aup->lock, flags);
>   	ptxd = aup->tx_dma_ring[aup->tx_tail];
>   
>   	while (ptxd->buff_stat & TX_T_DONE) {
> @@ -889,6 +891,8 @@ static void au1000_tx_ack(struct net_device *dev)
>   			netif_wake_queue(dev);
>   		}
>   	}
> +
> +	spin_unlock_irqrestore(&aup->lock, flags);
>   }
>   
>   /*
> @@ -972,21 +976,27 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
>   	u32 buff_stat;
>   	struct db_dest *pDB;
>   	int i;
> +	unsigned long flags;
>   
>   	netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head %d\n",
>   				(unsigned)aup, skb->len,
>   				skb->data, aup->tx_head);
>   
> +	spin_lock_irqsave(&aup->lock, flags);
>   	ptxd = aup->tx_dma_ring[aup->tx_head];
>   	buff_stat = ptxd->buff_stat;
>   	if (buff_stat & TX_DMA_ENABLE) {
>   		/* We've wrapped around and the transmitter is still busy */
>   		netif_stop_queue(dev);
>   		aup->tx_full = 1;
> +		spin_unlock_irqrestore(&aup->lock, flags);
>   		return NETDEV_TX_BUSY;
>   	} else if (buff_stat & TX_T_DONE) {
>   		au1000_update_tx_stats(dev, ptxd->status);
> +		ptxd->buff_stat = buff_stat & ~TX_T_DONE;
>   		ptxd->len = 0;
> +		wmb(); /* drain writebuffer */
> +		aup->tx_tail = (aup->tx_tail + 1) & (NUM_TX_DMA - 1);
>   	}
>   
>   	if (aup->tx_full) {
> @@ -995,22 +1005,26 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
>   	}
>   
>   	pDB = aup->tx_db_inuse[aup->tx_head];
> +	/* The TX queue lock reserves this idle descriptor until submission. */
> +	spin_unlock_irqrestore(&aup->lock, flags);
> +
>   	skb_copy_from_linear_data(skb, (void *)pDB->vaddr, skb->len);
>   	if (skb->len < ETH_ZLEN) {
>   		for (i = skb->len; i < ETH_ZLEN; i++)
>   			((char *)pDB->vaddr)[i] = 0;
> +	}
>   
> -		ptxd->len = ETH_ZLEN;
> -	} else
> -		ptxd->len = skb->len;
> +	spin_lock_irqsave(&aup->lock, flags);
> +	ptxd->len = max_t(unsigned int, skb->len, ETH_ZLEN);
>   
>   	ps->tx_packets++;
>   	ps->tx_bytes += ptxd->len;
>   
>   	ptxd->buff_stat = lower_32_bits(pDB->dma_addr) | TX_DMA_ENABLE;
>   	wmb(); /* drain writebuffer */
> -	dev_kfree_skb(skb);
>   	aup->tx_head = (aup->tx_head + 1) & (NUM_TX_DMA - 1);
> +	spin_unlock_irqrestore(&aup->lock, flags);
> +	dev_consume_skb_any(skb);
>   	return NETDEV_TX_OK;
>   }

Hi Florian,

The lock is correct for the current code — it closes the missed-wakeup
window. One structural point, not a blocker.

au1000_tx() is both producer and consumer: the `else if (buff_stat &
TX_T_DONE)` branch reclaims a descriptor and, with this patch, advances
tx_tail. au1000_tx_ack() also reclaims from tx_tail. So tx_tail now has
two writers and both paths RMW the same descriptor fields — that is why
the lock has to span submission and completion. Before this series
tx_tail was written only by au1000_tx_ack().

A cleaner split keeps au1000_tx() as pure producer and au1000_tx_ack()
as the only consumer:

   - tx_head written only by au1000_tx()
   - tx_tail written only by au1000_tx_ack()

A head descriptor that is not free is either still DMA-owned
(TX_DMA_ENABLE) or completed but not yet reclaimed (TX_T_DONE); both mean
"no room", so the inline branch can go away entirely:

	if (buff_stat & (TX_DMA_ENABLE | TX_T_DONE)) {
		netif_stop_queue(dev);
		aup->tx_full = 1;
		return NETDEV_TX_BUSY;
	}

au1000_tx_ack() already wakes the queue on tx_full, so the reclaimed
descriptor is what unblocks the producer. This does change wrap-around
behavior (wait for the completion IRQ instead of reusing an unacked
descriptor), so it belongs in net-next, not this fixes series.

With single-writer indices the stop/wake side could later use
netif_txq_maybe_stop()/__netif_txq_completed_wake() instead of the lock.

None of this blocks the series.

Thanks,
Jijie


>   
