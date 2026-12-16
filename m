Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417828;
	b=2AzaFJVGAUpEoi/4vJc2JMNPoBwIgRhG+iaIhy3iqsDk0KIXNpyWMuqqS6SsEk01i/ny
	 W8GAy7eVGeMa7OfSZ3EHQyabFA8KAb6ARYibFZ4ydlvZ4knX/4uogFYgQq0zJ6SIRgO0v
	 4jnGdSyrZoRIzd/tk1sIEQddS9mvRfBmVYpUocLruHntU0JgD0f0XcbZ/lZqpswIttO0x
	 D2PRk75tWp/BKrTc3j6vWRFJTza14OmkDoS4VAADd6nUaYwDGJGN6lxwlqtaAGmLFe4EW
	 SimxfNgC/OrSi586bahlCnGpRsWAuum8FJS1dlHQJTsre+sgt9ZMkB+y4pOscXfyzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417828;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pA3/RlfP5zoIn9tQkYHRu35+EMnEpnEgeZ5IffNzM4A=;
	b=F2pT3yBy017S5nGjuHBByT7097St62GZLHu1CnMTpOuEgjHudz4x1uSW+aei6UibGXbF
	 TMQO2Dx/XEay5roPdQrOYxUf7zZRyc1u4WVff2PS3927v9kAknRphqqI3BCG7q6+dRQFZ
	 Kxs/QMIh3ceY3UaRWEsM+60POXr773yhpYjVZ/qlm4+Y6q0eLsSxNnLP82hgTR23phebX
	 0nrjGuMdt/e7lpuISoUYxQ71uimksWXb/AYWmfxL/1Tr3VtQ09em4wPWNxcd95HQQTdUJ
	 eHvp/LWv7jGxkyyb9C/t5wXBpmx39upr/MHhOfD6dFfRUp4aijUuT4ABbyvCDszjSRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mK/DS7sf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68F8606A6AE;
	Wed, 16 Dec 2026 10:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mK/DS7sf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D471A1F0156F;
	Wed, 16 Dec 2026 10:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417828;
	bh=pA3/RlfP5zoIn9tQkYHRu35+EMnEpnEgeZ5IffNzM4A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mK/DS7sfOi7qRYoo6nY/henSaxFyPPMEDVZ88opEdJ2FrvsnXcL8kBQFW+DbXVkRB
	 BSwjm5XhgEgkPLoTYRbrCsS/sMzLTSMKgcfcxL/8X8cusRLntguAlWun6MWm17hkzU
	 XTzmbq8hQRvAI+7iC9BqmpJUFHFGheJ37YESHocdl38mrny/6Ce1BmqP5W8Ez31k2g
	 AWYuK42c6Nypm1UvAKJ5B4xpTkrW6eMnegxfG2bZSHvGoRJaCbp2uTt5tQ1n7Am9c/
	 SkhBQk32VBZfmjp2C88t8ZES0OO3eztDGYR+XsH6aJuEgi1buE+RvIZ3Cs0XzcT4TL
	 9P94jIG9fd9nw==
Subject: Re: [PATCH net-next 3/3] net: macb: Add automatic IEEE 802.3 pause
 frame transmission support for GEM
From: netdev-bot+sashiko@kernel.org
To: tarun.maddipatlavenkatasaikrishna@amd.com
Cc: theo.lebrun@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 conor.dooley@microchip.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
Date: Wed, 16 Dec 2026 10:43:47 +0000
Message-ID: <179741782741.3136.12991586058606986010@kernel.org>
In-Reply-To: <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this series, every GEM tells phylink and userspace that
  it supports TX pause, but only RXWMARK-capable platforms (Versal) can…
- [Medium] net: macb: macb_mii_probe() advertises TX pause on non-RXWMARK
  GEMs

--

net: macb: Add automatic IEEE 802.3 pause frame transmission support for GEM

This patch adds gem_set_tx_pause(), which programs the GEM_TXPAUSE and
GEM_RXWMARK registers from macb_mac_link_up(). Programming of the
rx_water_mark register depends on a new MACB_CAPS_GEM_HAS_RXWMARK
capability. Versal is the only platform enabled, with a pause quantum of
0x7fff and watermarks at 90% and 50%.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index f89ce9633fb40..901f12c696502 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -955,6 +955,22 @@ static void gem_shuffle_tx_rings(struct macb *bp)
>  		gem_shuffle_tx_one_ring(queue);
>  }
>  
> +static void gem_set_tx_pause(struct macb *bp, bool tx_pause)
> +{
> +	u32 pause_quantum = GEM_TXPAUSEQUANTUM_DEFAULT;
> +	u32 rx_watermark = 0;
> +
> +	if (tx_pause) {
> +		pause_quantum = bp->pause_quantum;
> +		rx_watermark = GEM_BF(RXWMARK_LOW, bp->rx_watermark_low) |
> +			GEM_BF(RXWMARK_HIGH, bp->rx_watermark_high);
> +	}
> +
> +	if (bp->caps & MACB_CAPS_GEM_HAS_RXWMARK)
> +		gem_writel(bp, RXWMARK, rx_watermark);
> +	gem_writel(bp, TXPAUSE, pause_quantum);
> +}

[Severity: Medium]
On GEMs without MACB_CAPS_GEM_HAS_RXWMARK, can tx_pause ever take
effect?

gem_set_tx_pause() only arms automatic pause generation through the
RXWMARK write, and that write is skipped unless the cap is set. Only
versal_config sets it. That leaves Zynq, ZynqMP, SAMA5D2, SAMA7G5,
SAM9X7, FU540, MPFS, EyeQ5, RP1, the default/PCI GEM and the rest
without it.

On those parts, a link-up with tx_pause resolved true only writes
GEM_TXPAUSEQUANTUM_DEFAULT to TXPAUSE. The quantum register does not
send anything by itself, and MACB_NCR_TPF is never used. These MACs
therefore never transmit a pause frame.

macb_mii_probe(), from earlier in this series, still adds
MAC_SYM_PAUSE for every GEM on top of the unconditional
MAC_ASYM_PAUSE. macb_set_pauseparam() also passes straight through to
phylink_ethtool_set_pauseparam().

The MAC_SYM_PAUSE comment in include/linux/phylink.h says not to set
it unless the device can do tx_pause and rx_pause at the same time.
These GEMs cannot.

Dropping MAC_SYM_PAUSE on these parts is not enough on its own. With
MAC_ASYM_PAUSE alone, phylink can still resolve a TX-only result
against a partner that advertises Pause and Asym_Pause. It will also
still accept ethtool -A ethX tx on. In both cases ethtool -a reports
TX pause as on while nothing is ever sent.

Could the pause capabilities in macb_mii_probe() be derived from
MACB_CAPS_GEM_HAS_RXWMARK? The non-RXWMARK GEMs can only honour
received pause frames, and phylink has no capability combination for
an RX-only MAC under autoneg. How do you want to advertise those
parts?

Should GEMs running in MACB_CAPS_FIFO_MODE be excluded as well? They
have no RX packet buffer for the watermark to act on.

[Severity: Medium]
On GEMs without MACB_CAPS_GEM_HAS_RXWMARK, does tx_pause have any effect?

Only the RXWMARK write makes the MAC generate pause frames, and that write
is gated on the cap. Every macb_config except Versal leaves
txpause_quantum at 0. That includes ZynqMP, SAMA5D2, SiFive, MPFS and
EyeQ5. For those, macb_probe() falls back to the default:

	bp->pause_quantum = macb_config->txpause_quantum;
	if (!bp->pause_quantum)
		bp->pause_quantum = GEM_TXPAUSEQUANTUM_DEFAULT;

So gem_set_tx_pause(bp, true) writes TXPAUSE = 0xFFFF and never touches
RXWMARK. That is exactly what gem_set_tx_pause(bp, false) does. The driver
has no other TX pause trigger either: MACB_NCR_TPF is defined but not
used.

The earlier patch in this series, "net: macb: Add ethtool pause parameter
support via phylink", advertises symmetric pause for every GEM in
macb_mii_probe():

	if (macb_is_gem(&bp->info))
		bp->phylink_config.mac_capabilities |= MAC_SYM_PAUSE;

It also wires macb_set_pauseparam() to phylink_ethtool_set_pauseparam().
Its commit message says "GEM supports both transmission and reception of
IEEE 802.3 pause frames".

On a non-Versal GEM, this leads to the following:

- ethtool -A ethX tx on succeeds.
- ethtool -a reports TX pause as on.
- Autoneg tells the link partner that we do symmetric pause.

In all three cases the MAC never sends a pause frame.

Should MAC_SYM_PAUSE, and TX pause support in set_pauseparam, be limited to
platforms with MACB_CAPS_GEM_HAS_RXWMARK? Before this series the driver
advertised only MAC_ASYM_PAUSE.

> +
>  static void macb_mac_link_up(struct phylink_config *config,
>  			     struct phy_device *phydev,
>  			     unsigned int mode, phy_interface_t interface,
> @@ -991,6 +1007,8 @@ static void macb_mac_link_up(struct phylink_config *config,
>  			if (speed == SPEED_1000)
>  				ctrl |= GEM_BIT(GBE);
>  
> +			gem_set_tx_pause(bp, tx_pause);
> +
>  			ctrl |= GEM_BIT(DCPF);
>  		}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna%40amd.com
