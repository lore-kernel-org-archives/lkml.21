Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188118;
	b=AQzcQrAyIkSQOe0TC++ihpJ6XcHsVCkEVnMx70WpVOQNdqJuwLzp3AAWhqEdIgHMty/m
	 er2raQf1OYArh6dQsnjl5p+ygirqs3gtHmKXdF/3gCqUAFJQn6yXTQ1i7tyvYkOlDofbD
	 t+JsT4GdiI7S8XIQLcrceiOhncBCVL+qi28Jav6RawAhOHU25TV18gQ7LVmPHBtoYEkQI
	 6JeKHkej+LqNmA+xALtS4H3JPm1745usOg1eGqv+vgHE2ib4WcLd0Abc/FTV8wn8Rzf+p
	 ySR376s55MlL0M7WeZOVxzY87pIh39wxUm7+nLIGmTDZZ6jYZc6Qx8/3oJFFSC/9o4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188118;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=boQjguHBTB5MMVPK2RbVoldDeDiMNazddTjCs8Ah+Hs=;
	b=GQr2yM6apg5uYuCKQednBuusRwtQddDbQJqpSyh2I8o77jLfPaBlmmIHNJRzy0UQQrHJ
	 L4NRzUNxgOlJ66MUQhNQkh+Uu/tGPyH2HYHiZgQGdqCNJDPJbGfGO55UFEb8nt1vv+jr6
	 eX5mjxnXKHBf4ZHMBikAWrawr6ZnVpsDCj4gWrXdY1gJVDnDgjcoTkHvjxYmQhhfZX7BF
	 j0NrfnYHKZXhB1Cno97yprStipkyGxvqWOdc/IJULdx43lywpizSSUQD9rnPlXgFyceQN
	 0i8EiSl2+s0Yfo7HHywefE4q34gtJ4msqabWbSjqzNgDY5dCeenLPgaWYK34Ny0OZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrIrppg2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C9E606A33F;
	Fri, 25 Dec 2026 08:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrIrppg2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297CB1F000D9;
	Fri, 25 Dec 2026 08:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188118;
	bh=boQjguHBTB5MMVPK2RbVoldDeDiMNazddTjCs8Ah+Hs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DrIrppg2uNmkqG+1IJCIXV13if2qz4eMgz+e+VyiIfLKTRBWX84hXgWY2MDs8D7l3
	 ph5RlfG3ojbNUrNOHym0ncOilcZjseGX1B2UbEAGDxfknu872fzoK1RbfijRYdULaD
	 sJLkny3sVpcEVZniiF8WJIlgu8zRpRu/99TOQg9klIpnni9b0gk2M8cz90S03HZRIM
	 nTbQFIx5PkNnn0ogIn6nDyf8R+w7MA4npdRrVz8CrxSGp1cuWS1ZJU9mw0PHUp1C3r
	 45dEX1ep3AnXC05Rj/Fgo2hiDoXHtymIdVKkboEWD4pM1Wp8TqePHuBmItzvuEK5oS
	 nqLDLVd3JEW5w==
Subject: Re: [PATCH net v8 07/12] net: au1000: restore RX buffer addresses
 when restarting the MAC
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Fri, 25 Dec 2026 08:41:56 +0000
Message-ID: <179818811675.179043.8717262079110886578@kernel.org>
In-Reply-To: <20261222174133.2885567-8-f.fainelli@gmail.com>
References: <20261222174133.2885567-8-f.fainelli@gmail.com>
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

- [Low] In drivers/net/ethernet/amd/au1000_eth.c, the patch makes
  au1000_init() reload each RX DMA buff_stat register with writel():…

--

net: au1000: restore RX buffer addresses when restarting the MAC

The MAC DMA engine advances each RX descriptor's address as it transfers
data. Before this patch, au1000_init() only set RX_DMA_ENABLE on whatever
address was left in the descriptor. The patch reloads each RX descriptor
from rx_db_inuse before enabling it.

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
This isn't a functional bug, but should this use the same accessor as the
other writes to buff_stat?

The commit message says the descriptor is reloaded "as the receive
completion path already does". However, au1000_rx() reloads it with a
plain store:

au1000_rx() {
    ...
	prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
    ...
}

au1000_reset_mac_unlocked() and au1000_probe() also use plain accesses on
the same field:

	aup->rx_dma_ring[i]->buff_stat &= ~0xf;
	aup->rx_dma_ring[i]->buff_stat = lower_32_bits(pDB->dma_addr);

After this patch, this register is written two different ways.

The pointer passed to writel() is also not __iomem. au1000_setup_hw_rings()
drops the annotation when it casts the DMA base:

	aup->rx_dma_ring[i] = (struct rx_dma *)
		(tx_base + 0x100 + sizeof(struct rx_dma) * i);

As a result, sparse will report one more address-space mismatch here.

On the configs that can build this driver today, the stored bytes are the
same either way. This mismatch is still present at the end of the series:
"net: au1000: keep the MAC stopped until the PHY link is ready" and the
later patches keep the writel() in au1000_init() and the plain store in
au1000_rx().

Would it be simpler to use the plain store that au1000_rx() uses? The other
option is readl()/writel() everywhere, with rx_dma_ring and tx_dma_ring
annotated as __iomem.

>  
>  	wmb(); /* drain writebuffer */
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222174133.2885567-1-f.fainelli%40gmail.com
