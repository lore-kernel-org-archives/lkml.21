Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918803;
	b=FYOWFRHSpmQwCKqNbP3XG853qTu9Qgzhz2L5QmOyoa2KVWhsIRoLuERy4gvR91ZVu55M
	 dodcn5g4cWsEp6MEJj9rXgien66OxBqD7P7nMLa9RknS+N8/5Td1lQbVC+JMhJuTPvoVL
	 7U/shKUi7jsqV5sw4mM+Qo6qlKgMGj3CTzcRdWBzu9RGxuJ0LHxKmQxJexM+vN+NSGHrg
	 c/ZxT8IQxNbglyq+ZCxUXPJn1txH0ST2RL8WjbxGlUxIsJPy/NUJkGxcBSL7H6FZet0Jp
	 lOkpF2HGHlGRME0rgBaVDR78kBPRVlC+83+3UAkcRmOTck6QPfYFfW7foDJ0JFmOdyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918803;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pCkuwMcbNbLoaIN40IA6q+sEbr6PRl3w1fuemWN7ETw=;
	b=BrFEayv3a+W6MF8R3qWZuLheQ+ArhQHjdNH2JQ2qrqZ5yuhe1dDhRz6D1YUZLbyzpHbD
	 OxZxxup+BchWU/IjV2gCoIk2RhZ3D3o12jQ81V7wgU8wAplgsRg0RheA8PZK664Zv4u79
	 rWHHqKejDENWfSetn71ymq9RPujGRt3s3nai+XKQVRV/Kvu3C99Zv7Vu/JswXkvaLTl7f
	 JruJKbEyQ3JMJRyLMF9t0TLhnTA61c9cfV0bnBwjW89/C4m0+oc3zs6rjTVf76UIFdETS
	 w0agzVsT5Ms1WHEI8gNrguOxORdzRJx+TbyO/3OzuqnaZQxcRqKbOi0ku27Hc8PmVHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTfb7hnu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D46606A31A;
	Thu, 10 Dec 2026 16:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTfb7hnu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ACAB1F00936;
	Thu, 10 Dec 2026 16:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918803;
	bh=pCkuwMcbNbLoaIN40IA6q+sEbr6PRl3w1fuemWN7ETw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nTfb7hnuuB+j51QRR+FkihXQ/ALTRZTKNE+LBLUTPGg0Btf2aJD6P/JlNQbNwHtN0
	 iw0wQfhh5C7OmJyba6N1CQP7Ee8o9lKq49oDjrjobAcpFYMfffCii7naYUHcBcscxX
	 3irwlD04MMJ2ZdwA7CYwNVr+ER9nWpKWuxgOl5hrQF6e4t7ws7PiWiFQNeZ5JoUYgr
	 0e/64Pd+krte3hGVN2GAJx1uaJ4MmEjB1CnM5JwpyYe9qcnM6JSoyt0jG9Pk8+FGGw
	 TQZWBilExhdHRYUSzNHamFFdC83qmTxu4AB0xx4MmabIia3mhEVYo2hC50HBwm07hH
	 ss8YVmLukZkBA==
Subject: Re: [PATCH net v6 07/10] net: au1000: restore RX buffer addresses
 when restarting the MAC
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Thu, 10 Dec 2026 16:06:41 +0000
Message-ID: <179691880169.3148.9312202079797695739@kernel.org>
In-Reply-To: <20261208010448.2916600-8-f.fainelli@gmail.com>
References: <20261208010448.2916600-8-f.fainelli@gmail.com>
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

- [Low] In au1000_init() (drivers/net/ethernet/amd/au1000_eth.c, lines
  726-728), the new RX descriptor reload passes…

--

net: au1000: restore RX buffer addresses when restarting the MAC

This commit changes au1000_init() to reload each RX descriptor's buffer
address from rx_db_inuse before setting RX_DMA_ENABLE. Without it, the
address left behind by the MAC DMA engine is reused after a close and
reopen. That can make a receive start partway through its buffer and
overwrite memory past the allocation.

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
This isn't a bug, but should this be a plain store rather than writel()?

The rx_dma_ring[] pointers are declared without __iomem in
au1000_eth.h:

    struct rx_dma *rx_dma_ring[NUM_RX_DMA];

au1000_setup_hw_rings() also casts the __iomem away from the ioremap()ed
macdma base when it fills them in:

    aup->rx_dma_ring[i] = (struct rx_dma *)
        (tx_base + 0x100 + sizeof(struct rx_dma) * i);

So &aup->rx_dma_ring[i]->buff_stat is a plain u32 *. The MIPS writel()
takes a volatile void __iomem *, which means make C=1 will report a new
"different address spaces" warning on this line.

Every other access to the RX buff_stat register uses a plain dereference.
That includes the rx_head read a few lines above in au1000_init(), the
&= ~0xf in au1000_reset_mac_unlocked(), and the initial load in
au1000_probe(). It also includes the au1000_rx() reload that the commit
message says this change matches:

    prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;

The rest of the series keeps this writel(), so at the end of the series it
is still the only accessor-based access to rx_dma_ring.

On Alchemy, writel() works out to a native 32-bit store plus a barrier.
The value written is correct on both endiannesses, so there is no runtime
effect.

Would it be more consistent to write this the same way as au1000_rx()?

    aup->rx_dma_ring[i]->buff_stat =
        lower_32_bits(aup->rx_db_inuse[i]->dma_addr) | RX_DMA_ENABLE;

The other option would be to mark the ring pointers __iomem and use
readl()/writel() for every access.

>  
>  	wmb(); /* drain writebuffer */
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208010448.2916600-1-f.fainelli%40gmail.com
