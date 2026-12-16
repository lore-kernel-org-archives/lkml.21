Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417827;
	b=RzC7YmXlQBdZWVgn3BPpmaMojKGJM53Lvz4kwJAncj3OYl1J0YKBEJt6qLmyQkk0M7PQ
	 bmeXGYAyYG63CoBgt5zfFZasp83OB5smwnVKiyoHCTWT11x/DBLDcmsJJ4cAUJskvIgk4
	 scuobIDX1DJvD3/N27GR1VOyj79L+ZyOAl1Ub03fE6hh/peiSOKGzsG2MXrV289nw0a61
	 cYPeVtx4kyDQNpWkklm+P/mJwIFl8PbXvxVUUsXa8kvk+fBt3uXU5oSifNaZhZYTLSYC6
	 hmU6TzAgrPp9GudVTegXMHzDC8dc8yelhytXjMTOAqv8bLWrTKpDkNNZIOQdPeRuKZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417827;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rWKSKAL3ixWL/MoNfsPtEHY3dDUwcDyPnLSj4jhbnQQ=;
	b=SV3hupTI2cSy6cBc8O5voHDLdbSX7ynaPNFbY47yXQ4E4ZRzViCL5JYxPe6AwFl8Gt7F
	 KPnlAV4PuOlUGTAb+V076EsVf6dZDDIQiGHdiDEvp9gI99qMUC/5h6SjxzI0DB8jKykjR
	 ULwRYHGArAU4Gyv66JC4R1q7NWj39PkeFbgd44uNR48G+BJYIuAfWiqymQPuG0zLaUpsU
	 1nb+lKRzAmq0VUBA5obkgB8ze6c9zJqI/XNF8XWdIuyt4Wr1BotyTVbQJcS8TW7F08tYC
	 YhoMTYwxvG19Y0c7Jh8sehcoRajJR67kfQwiHnv2voNBW0cHB1CV/f3J2/yGRpZvffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nnb71i/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88A2606A6A0;
	Wed, 16 Dec 2026 10:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnb71i/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78EB01F01566;
	Wed, 16 Dec 2026 10:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417827;
	bh=rWKSKAL3ixWL/MoNfsPtEHY3dDUwcDyPnLSj4jhbnQQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nnb71i/KDDb7lRoR/JMPyRVdGDO+0AuecQ5YWbVNdxUk7QCJeAIVtv//gl3DERLW/
	 WQya/48EZ7X7Efefd4tVrOkfDdqu0CBE4oV+wT6QU0LBUW039oY/WXAUQ6k7KvJYKj
	 rCwXMcIdsKFuPFyCLaDx98M+XNMGINNHnINlfLuwikILhCZUhPj/LP+olE7C4SCs8j
	 qDjQacJNHGv1r8WCwasiq5VpADasEkIntbsjfXK34/iZ/5yhpt0jm07coQdw1lsH9v
	 aZFjhMsLZKOSwf11ytYVK2XTYmoe9tAsQFNU54xTk2VsfH1UYf7+XQOqXbUuNA9IHj
	 ZOXLvzLXhRIFA==
Subject: Re: [PATCH net-next 2/3] net: macb: Disable copying received pause
 frames to memory
From: netdev-bot+sashiko@kernel.org
To: tarun.maddipatlavenkatasaikrishna@amd.com
Cc: theo.lebrun@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 conor.dooley@microchip.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
Date: Wed, 16 Dec 2026 10:43:46 +0000
Message-ID: <179741782601.3136.689532138512586486@kernel.org>
In-Reply-To: <20261215103115.3694808-3-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-3-tarun.maddipatlavenkatasaikrishna@amd.com>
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

- [Low] In macb_mac_link_up() (drivers/net/ethernet/cadence/macb_main.c),
  the new `ctrl |= GEM_BIT(DCPF);` sits inside the `if…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it now also
  covers the new DCPF bit.

--

net: macb: Disable copying received pause frames to memory

This commit sets the GEM_DCPF bit in NCFGR from macb_mac_link_up() on GEM
devices. With that bit set, valid received pause frames are no longer
copied into system memory. The commit message says pause frame processing
and statistics remain handled by the hardware flow-control engine.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index d6615cda4117a..f89ce9633fb40 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -990,6 +990,8 @@ static void macb_mac_link_up(struct phylink_config *config,
>  
>  			if (speed == SPEED_1000)
>  				ctrl |= GEM_BIT(GBE);
> +
> +			ctrl |= GEM_BIT(DCPF);
>  		}
>  
>  		if (rx_pause)

[Severity: Low]
Should DCPF depend on rx_pause here?

macb_mac_link_up() sets DCPF on every GEM link-up. PAE is cleared earlier
and only set again when rx_pause is true:

	ctrl &= ~MACB_BIT(PAE);
	...
	if (rx_pause)
		ctrl |= MACB_BIT(PAE);

With RX flow control off (ethtool -A <dev> rx off, or autoneg resolving
to no RX pause), NCFGR ends up with PAE=0 and DCPF=1. The flow-control
engine ignores the received pause frames and they are not copied to
memory either. They are dropped, and only the hardware statistics count
them.

The commit message says:

    Received pause frames are handled by the GEM hardware flow-control
    engine and are not required by the Linux network stack in
    normal operation.

and:

    Pause frame processing and pause frame statistics
    remain handled by the hardware.

Is that accurate when rx_pause is false?

No other code in the driver touches DCPF. That leaves no runtime way, for
example through NETIF_F_RXALL, to get pause frames delivered to
AF_PACKET/tcpdump again. The later commit "net: macb: Add automatic IEEE
802.3 pause frame transmission support for GEM" in this series also
leaves DCPF unconditional.

Would it fit the stated rationale better to set DCPF only when
rx_pause/PAE is set, or to tie it to RXALL?

[Severity: High]
This isn't a bug introduced by this patch, but the new DCPF bit is now
exposed to an existing race on NCFGR. Three paths read-modify-write this
register, and they share no lock.

macb_mac_link_up() holds bp->mac_cfg_lock and bp->lock. It runs from the
phylink_resolve() work, which holds phy->lock and pl->state_mutex but not
RTNL.

macb_set_rx_mode() (ndo_set_rx_mode) takes no driver lock:

	cfg = macb_readl(bp, NCFGR);
	...
	macb_writel(bp, NCFGR, cfg);

macb_set_rxcsum_feature() runs from macb_set_features() under RTNL and
also takes no driver lock:

	val = gem_readl(bp, NCFGR);
	...
	gem_writel(bp, NCFGR, val);

Can this interleaving lose the link-up configuration?

CPU1                              CPU2
macb_set_rx_mode()
  cfg = macb_readl(bp, NCFGR);
                                  macb_mac_link_up()
                                    ctrl |= ... GEM_BIT(DCPF);
                                    macb_or_gem_writel(bp, NCFGR, ctrl);
  macb_writel(bp, NCFGR, cfg);

The stale write-back would clear DCPF, so pause frames would be copied to
memory again. It would also put SPD/FD/GBE back to the values
macb_init_hw() left (10 Mbit/s, half duplex). A 1G RGMII link could then
keep carrier but pass no traffic until the next link transition.

This overlap looks reachable on fixed-link setups. __dev_open() calls
macb_open()->phylink_start(), which only queues the resolve work, and then
calls dev_set_rx_mode(). The NETDEV_UP multicast joins (IPv6 ff02::1) also
call __dev_set_rx_mode() while the resolve work may be running
macb_mac_link_up() on another CPU.

Would taking bp->lock with spin_lock_irqsave() around the NCFGR
read-modify-write in macb_set_rx_mode() and macb_set_rxcsum_feature()
close this window?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna%40amd.com
