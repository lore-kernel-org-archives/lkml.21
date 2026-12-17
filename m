Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534328;
	b=FX91Nu6I7agl/GS0zslIMXIxSeXvgGoOVDNnft2ImpTU48iXVTZ1zWKCBxUd9SoHQQ+V
	 xmuEXtj6OC9EPuVMr1ikx+iTHbbFE6p+aHwu2o7rzpHbg6MFr/C2+ytU67xqnPQYnuoTq
	 Mdci83SeN3ZiFFQ5LG1dQbctYtHMSxpJLKmqjss027N0jrdP0EJMCB3g00Op997imbz4R
	 yPEsGQWKYUW+CobtLnuOpzzJKxvihpUeb+SYN3vQpRkYWEr3j4+2yn98jTWm8BjArFl1q
	 0QlbTOKm4fK9063vreCwujiKqtV/nd7gQeR9tBWGvB5wJt3Ilz1Cjnfw45lK+urzLpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534328;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ON3/JorfFRdYxvlUEfIS9Mb/s0RdpXsZh8qxwWExUOc=;
	b=E6kdDp1uZc/VEDJBLidPsDlZJyxBysf5XpVIDtvbQuOKdtb2JGjthZN2m3YrCFoOWuKw
	 lE1ISnjthQwcCLqNelNNdbtt3iVegLRUUkCTEHP2sg5LO+nCgNwh+b9HybvjSHrdtclGM
	 v1g4PVFSemf/lB85qnCNdQ8tbdJkxcHDuP8xtZcXgbQFKMRa53yzgOhLupTVym+0TwM2z
	 GnXIgpIgvRWbFQN5PrafvFk+LJf6zpVY/TU2lpEUPoz5bcxOLS2l/ddpVtsiLFQf4VGqS
	 Y+pnqmpPMGA1qHfXX3eZy3w68x0H/rZ8LixDaHWlBE85HGXp2BkQXa9uct1cXg0OaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPyrawbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8CF606A31D;
	Thu, 17 Dec 2026 19:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPyrawbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20EB61F000DA;
	Thu, 17 Dec 2026 19:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534328;
	bh=ON3/JorfFRdYxvlUEfIS9Mb/s0RdpXsZh8qxwWExUOc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HPyrawbvXrhrx5/4M6tlBKpLlu5ICB0tiYKVRKgqIpumAwXkpt0bGXTECOVbH2ec7
	 rAuZO6x8c8ERUsdA+iDBy7a0AnOtHZDbCDRqPRsylixamSTpBo4trH3Ie8VL+n7wfa
	 EhvrdZ3kT39M9HuCTzzaK9mq9gZr9UoZ6hr3zZEHieODkhGgFlPF9ylFlQ1zvioFLg
	 cFwC7afZmfpWLMl7dk/H3f9wZLQDA/lFAAxQTXaheg0/s8hyJwh2yHx1DKvCqtxWU5
	 Nh6itjto0z/CL+dU7Quy20SH5ugYMy3xNm4x2ayv6uRpaXaTYmJ8/bQTgf0U3RRtVq
	 0SNaShgUiMKwA==
Subject: Re: [PATCH net v7 07/10] net: au1000: restore RX buffer addresses
 when restarting the MAC
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Thu, 17 Dec 2026 19:05:26 +0000
Message-ID: <179753432662.3147.14304058932245766213@kernel.org>
In-Reply-To: <20261215040455.33732-8-f.fainelli@gmail.com>
References: <20261215040455.33732-8-f.fainelli@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In au1000_init() (drivers/net/ethernet/amd/au1000_eth.c), the new
  RX reload writes rx_dma_ring[i]->buff_stat with writel().

--

net: au1000: restore RX buffer addresses when restarting the MAC

The MAC DMA engine advances each RX descriptor's buffer address as it
transfers data, and the reset path only clears the control bits. This
patch makes au1000_init() reload every RX descriptor with the starting
address from rx_db_inuse before setting RX_DMA_ENABLE.

> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
> index ea2766343d518..ec28ed33bf698 100644
> --- a/drivers/net/ethernet/amd/au1000_eth.c
> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> @@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
>  
>  
>  	for (i = 0; i < NUM_RX_DMA; i++)
> -		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
> +		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
> +		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);

[Severity: Low]
This isn't a bug, but should this use the same accessor as the
completion path? The commit message says the descriptor is reloaded "as
the receive completion path already does". However, au1000_rx() writes
the same word with a plain store:

drivers/net/ethernet/amd/au1000_eth.c:au1000_rx() {
    ...
	prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
    ...
}

Other buff_stat accesses use plain dereferences too, for example in
au1000_reset_mac_unlocked():

	aup->rx_dma_ring[i]->buff_stat &= ~0xf;

The probe-time setup and the reads in au1000_init() and au1000_rx() are
plain dereferences as well.

Also, struct rx_dma in au1000_eth.h declares buff_stat as a plain u32,
and rx_dma_ring[] is not marked __iomem:

struct rx_dma {
	u32 status;
	u32 buff_stat;
	u32 pad[2];
};

That means this call passes a u32 * to writel(), which expects a
volatile void __iomem *. Will sparse report an address-space mismatch
here? The driver already does the same thing with
writel(0, &aup->mac->control), so this adds one more instance rather
than a new kind of warning.

On MIPS_ALCHEMY, SWAP_IO_SPACE is not selected, so writel() does not
byte-swap. The value written matches au1000_rx(), so the result is
correct either way.

Could this use the same plain store as au1000_rx(), or could all
buff_stat accesses move to readl()/writel() with __iomem on the ring
pointers, so that one accessor family is used for this word?

>  
>  	wmb(); /* drain writebuffer */
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215040455.33732-1-f.fainelli%40gmail.com
