Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365595;
	b=sEGGkigbj2Ff19B5MJoAQCvmpeWXIrp48PceCYwRhuR4U7HWrKuLKNO3AzLQLuljeeYb
	 1QDghu0wLqyACMAsZs+43rXFyqa4sREOzMB6ObjWrxTJNyYFBahOvTFWj/ZV/9xRPFTCV
	 BTPBSNs4k9Sgx0jf3+9FM9gSxRmnYqh5L8Q7mG8B/rqHFMoDHgk6smbMHj+wuawWxQMFi
	 zs4R8liaCnEXS2/JF5PzB2lVEZGcK6zPj749qPHfC43RqGXNfqwwGZXFdnpKiOoAYNIv7
	 xEOTK4Oi9UFfMazvwH5vD9z1aAhex8+7bnz6BKAzqVJf/8I2R+QnbT8D0ZmPjCokpOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365595;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kx/ToZSmQmzkZTwbvPEyjKRt8LFaHPJ/LLkHUyGo2CM=;
	b=O1/GrehBxqM3vnlNg/7iDLQ2VEMNqXsH4F1DzoLWR2Lw2Y7WT8X2g1yD6PyhwOCS+5b4
	 Tmq49ottn+qCrykpVEHOtOH9U8HRRJD/XULW2IuGMt0E93Q2r63w7J6ZqjEfBznxprRqw
	 MpYoTFjtDdf4BVu/78i74WLZ/z3kB5YmjZJc9xm4n+IIFEM5nxdUkP24S7bhpCFu0UdRf
	 D+9gSA0ktjHuijRyxf8I1uIjVJ+NuPAk1rs1ipaA4otXOUeNP/oexrvfOKuQaxt0pN+mp
	 ZnjQwggBCMd1TI2ofjTVehi+RVKTqbsp7b/I4os0xG/nbhFnf8S1cjIWRqwjTjNRYnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNzFdyg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26DD606A32D;
	Tue, 15 Dec 2026 20:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNzFdyg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8CA1F01564;
	Tue, 15 Dec 2026 20:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365594;
	bh=kx/ToZSmQmzkZTwbvPEyjKRt8LFaHPJ/LLkHUyGo2CM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oNzFdyg81OtERilVMkhUSdXXvGXRUXnQIJeE5GXErd/O+nOGVEgqh5RRkdhkY9muP
	 7lA6VmJBeC1HuPhxamMUM69IL6sCuXmQcKJugdRUQ5T4ZNOCfeZCurg54n9cX33XWP
	 CI33fdY/nX8rBXKSvo69zblUqBKBpqbWmsZ54xEGX/BiavqibEjUs4tXiCcRxUw2RX
	 WFmu3LumnCT8wVAAAUxM06ZKATlT6JXoPETt5ixGgyWX9pGjLRbatXRFy4biymemOc
	 0dX3OefAPqpgWP2fpsYxPAjbOno/m79CBBCoWzCGUn/6nuYEQI/dv4lcxB+SMzeLI0
	 EqBGQU+v0H7/Q==
Subject: Re: [PATCH net-next v10 4/7] net: macb: trigger transmit at link-up
From: netdev-bot+sashiko@kernel.org
To: theo.lebrun@bootlin.com
Cc: conor.dooley@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, horms@kernel.org, haokexin@gmail.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, nb@tipi-net.de, pvalerio@redhat.com,
 vladimir.kondratiev@mobileye.com, gregory.clement@bootlin.com,
 benoit.monin@bootlin.com, tawfik.bayouk@mobileye.com,
 thomas.petazzoni@bootlin.com, vineeth.karumanchi@amd.com
Date: Tue, 15 Dec 2026 20:13:13 +0000
Message-ID: <179736559304.3136.6369169687077269222@kernel.org>
In-Reply-To: <20261211-macb-set-channels-v10-4-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-4-c64d63c6c722@bootlin.com>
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

- [Medium] The patch adds a TSTART kick to NCR in macb_mac_link_up()
  (drivers/net/ethernet/cadence/macb_main.c, line 1147) without holding…

--

net: macb: trigger transmit at link-up

This commit makes macb_mac_link_up() set TSTART in NCR right after it sets
RE and TE, on all non-EMAC variants. This restarts transmission of frames
still pending in a ring that is restored at link-up.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index e0fd1bfa532f5..bea0e59da3d39 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -1140,7 +1140,11 @@ static void macb_mac_link_up(struct phylink_config *config,
>  	if (gem_has_ptp(&bp->info))
>  		ctrl |= MACB_BIT(PTPUNI);
>  
> -	macb_writel(bp, NCR, ctrl | MACB_BIT(RE) | MACB_BIT(TE));
> +	ctrl |= MACB_BIT(RE) | MACB_BIT(TE);
> +	macb_writel(bp, NCR, ctrl);
> +
> +	if (!(bp->caps & MACB_CAPS_MACB_IS_EMAC))
> +		macb_writel(bp, NCR, ctrl | MACB_BIT(TSTART));

[Severity: Medium]
Should this TSTART write be done under bp->lock?

At this point macb_mac_link_up() holds only mac_cfg_lock. It released
bp->lock before calling macb_apply_enst_config().

Every other TSTART writer takes bp->lock and re-reads NCR. For example,
macb_start_xmit():

	spin_lock(&bp->lock);
	macb_tx_lpi_wake(bp);
	macb_writel(bp, NCR, macb_readl(bp, NCR) | MACB_BIT(TSTART));
	spin_unlock(&bp->lock);

macb_tx_restart() and macb_tx_error_task() do the same. So does the
ethtool set_channels path added later in this series, which repeats the
same RE/TE then TSTART sequence inside spin_lock_irqsave(&bp->lock).

Can this race with macb_tx_error_task()? That work holds tx_ptr_lock and
bp->lock while it does the following, in order:

  - halts TX with macb_halt_tx() ("macb/gem must be halted to write TBQP
    register")
  - unmaps and frees the tx_skb buffers
  - rewrites TBQP
  - issues TSTART at the very end

Nothing seems to serialise this work with mac_link_up:

  - the work does not take mac_cfg_lock
  - macb_mac_link_down() does not cancel queue->tx_error_task
  - macb_mac_link_up() unmasks MACB_TX_INT_FLAGS through IER before this
    write

A TX error in that window makes macb_interrupt_misc() call:

	schedule_work(&queue->tx_error_task);

Suppose the unlocked TSTART lands while the error task has TX halted.
Could the DMA then restart on a ring whose buffers are being unmapped and
freed? Would TBQP then be rewritten while TX is active?

A second concern is that ctrl was read from NCR earlier, outside bp->lock.
It is now written back twice.

Could this lose a concurrent locked NCR update? One example is the
OSSMODE/SRTSM change that gem_set_hwtst() in macb_ptp.c makes from the
hwtstamp ioctl, which is not serialised by mac_cfg_lock:

	spin_lock_irqsave(&bp->lock, flags);
	regval = macb_readl(bp, NCR);
	regval = (regval & ~ncr_mask) | ncr_bits;
	macb_writel(bp, NCR, regval);

The unlocked RE/TE read-modify-write existed before this patch. The extra
stale write makes the window a little longer.

This code is unchanged at the end of the series. Would it work to do the
final NCR writes in macb_mac_link_up() under spin_lock_irqsave(&bp->lock)?
They could use macb_readl(bp, NCR) | MACB_BIT(TSTART), as the other TSTART
writers do.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-macb-set-channels-v10-0-c64d63c6c722%40bootlin.com
