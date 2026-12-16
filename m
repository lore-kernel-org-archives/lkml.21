Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417826;
	b=NqVFW/z57cokGhw/4nB3MVcG1KNKqlVzqgli9D/K9QlRk4hwibkVMmB8ujnnH0yfBHuE
	 BL081TO4o+zEnFY2lcbX9UEA/rKh0zaOlMLRWGJjDayaeAK+UDrHRNhukHQTRU3smGU6S
	 tjqFwlD+zgjsK8DP5q4g7/wlpBSzUXOGO9JbCiOEPyMV7ZLaT/PMaT+n+GomdmQhxAjNZ
	 PDZI7NWW8KWmFd9O6oFyp6E8QSD0lN1oPbyYozgR0fbUJLds2e7xiSCXdYm5UP+8W8gCL
	 OVxMX/3Nzf3dKKEMjVbAZ85AU60m3oy7BbHYLrGlcQscvysgSrzKtYzThwlIWqGbagA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417826;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pALVQjo9O4hIjpLJtMY+OwKN2sLWq5peqTSMjvbzYy8=;
	b=ee+xrVGCR2NpPrp0oqcHDJ6YemQrVLmPMpXt+9sYL6YeZxRJZB9fs1bZjcLJqF/qJKf6
	 QCDa65JGwafmz5tYwgbJG0595GBP7nWEIrR85Ix0reGYgZVeyx/HJIUwl6Td8dtPr5BCl
	 /657Za9T/K7gmdBPTiSEUB1PGwJgN3CN6PZFHq9CuvAAPhzWTkAvHaNhTNmN12qRm6r5G
	 XrW4gIbQdTgqT0cY01tN/RU3ZSEVgsvwBnsleFRGYeP/d6BtcomHiGCOh8VJrgdQ2yp0/
	 2fIYbpq+dbYicLugofHUu1HgA+QNUillUZevBJOelCDJ53LUZoZOize4eIBfBGusWiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nurQneka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D4B606A327;
	Wed, 16 Dec 2026 10:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nurQneka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 137F01F00936;
	Wed, 16 Dec 2026 10:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417825;
	bh=pALVQjo9O4hIjpLJtMY+OwKN2sLWq5peqTSMjvbzYy8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nurQnekadbqYin48dySzKaiAeghbXrWl3PeIRlGWOs2TB4yT2iFWv1O6vNL4b6Ex8
	 wonRGN6dPiA9M6JcbCoDZ9DaXVtNCGPce8qfmGdGLeYRQXM5q4/thx/IKmzX1A3Eih
	 IA80h6uNdeh+Ghhz0aJHvX1NSGZBFVU4UvsgLs13Unybe3rve4btxYQW8fPfqguOcM
	 cXhNjY/e9SE+8PouB5TNV0EveaVwF8yhmI7dBShMHodi0vILVnnec4oQGjToxw8MdT
	 P8aAPq8QyexjtCugAOJCWic6efritsw/K2QtTuaJdkfUW4uh2bn347rbopVRLRds+n
	 7LJglpt4QMobQ==
Subject: Re: [PATCH net-next 1/3] net: macb: Add ethtool pause parameter
 support via phylink
From: netdev-bot+sashiko@kernel.org
To: tarun.maddipatlavenkatasaikrishna@amd.com
Cc: theo.lebrun@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 conor.dooley@microchip.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
Date: Wed, 16 Dec 2026 10:43:44 +0000
Message-ID: <179741782459.3136.17318251091379490647@kernel.org>
In-Reply-To: <20261215103115.3694808-2-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-2-tarun.maddipatlavenkatasaikrishna@amd.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch sets MAC_SYM_PAUSE for every GEM (`if
  (macb_is_gem(&bp->info)) ... |= MAC_SYM_PAUSE` in macb_mii_probe())…
- [Medium] On the 10GBASE-R path (macb_phylink_usx_pcs_ops, MLO_AN_INBAND
  with no PHY, e.g. SFP+ fibre or `managed = "in-band-status"`),…
- [Medium] net: macb: macb_usx_pcs_get_state() latches stale NCFGR.PAE
  pause state
- [Low] Adding MAC_SYM_PAUSE changes the default flow-control behaviour
  of every GEM-based device, with no user action, and the commit message…

--

net: macb: Add ethtool pause parameter support via phylink

This commit adds get_pauseparam and set_pauseparam ethtool callbacks for
GEM. Both callbacks pass the request on to phylink. It also adds
MAC_SYM_PAUSE to the phylink MAC capabilities for all GEM devices, on the
grounds that GEM can both send and receive IEEE 802.3 pause frames.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index 9f6111661b40d..d6615cda4117a 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -1124,6 +1124,8 @@ static int macb_mii_probe(struct net_device *netdev)
>  
>  	bp->phylink_config.mac_capabilities = MAC_ASYM_PAUSE |
>  		MAC_10 | MAC_100;
> +	if (macb_is_gem(&bp->info))
> +		bp->phylink_config.mac_capabilities |= MAC_SYM_PAUSE;

[Severity: Medium]
Can GEM actually send pause frames at this point in the series? The commit
message says "GEM supports both transmission and reception of IEEE 802.3
pause frames". However, macb_mac_link_up() never reads its tx_pause
argument. Its only pause handling is:

	if (!(bp->caps & MACB_CAPS_MACB_IS_EMAC)) {
		ctrl &= ~MACB_BIT(PAE);
		...
		if (rx_pause)
			ctrl |= MACB_BIT(PAE);

NCFGR.PAE only makes the MAC obey PAUSE frames it receives. Nothing
programs NCR.TPF/TZQ, the pause quantum or the RX watermark.

include/linux/phylink.h says:

	 * ... don't set
	 * MAC_SYM_PAUSE unless your device can support tx_pause and rx_pause
	 * at the same time.

With this patch, "ethtool -A ethX tx on" succeeds. Autoneg against a
partner that advertises Pause also resolves to tx_pause=1/rx_pause=1, with
no user action needed.

In both cases ethtool -a and the "Link is Up ... flow control rx/tx"
message show TX pause as active, but the GEM never sends XOFF. Under RX
congestion, would frames then be dropped instead of the partner being
paused?

The later commit "net: macb: Add automatic IEEE 802.3 pause frame
transmission support for GEM" only partly fixes this. Its gem_set_tx_pause()
programs RXWMARK only when MACB_CAPS_GEM_HAS_RXWMARK is set, and only
versal_config sets that cap:

	if (bp->caps & MACB_CAPS_GEM_HAS_RXWMARK)
		gem_writel(bp, RXWMARK, rx_watermark);
	gem_writel(bp, TXPAUSE, pause_quantum);

On the other GEM platforms (Zynq/ZynqMP, SAMA5D2/SAMA7G5, SiFive,
PolarFire, RP1, EyeQ5, ...), even at the end of the series, only the
TXPAUSE quantum is written. Without a trigger, that register does nothing.

Should MAC_SYM_PAUSE be limited to GEM variants that can actually generate
pause frames?

[Severity: Low]
This isn't a bug, but adding MAC_SYM_PAUSE also changes the default flow
control behaviour of every GEM device. The commit message doesn't mention
this.

Before this patch, the local advertisement was Asym_Pause only. On an
autonegotiated link, linkmode_resolve_pause() could never resolve rx_pause
to true, so macb_mac_link_up() always cleared PAE.

After this patch, phylink's default MLO_PAUSE_AN also advertises Pause.
Against a partner that advertises Pause (most switches), tx_pause and
rx_pause both resolve to true. macb_mac_link_up() then sets PAE, so after a
kernel upgrade the GEM starts obeying incoming PAUSE frames by default.

Could the commit message describe this change in runtime behaviour?

>  
>  	__set_bit(PHY_INTERFACE_MODE_MII,
>  		  bp->phylink_config.supported_interfaces);
> @@ -4182,6 +4184,20 @@ static int macb_set_ringparam(struct net_device *netdev,
>  	return 0;
>  }
>  
> +static void macb_get_pauseparam(struct net_device *netdev, struct ethtool_pauseparam *pause)
> +{
> +	struct macb *bp = netdev_priv(netdev);
> +
> +	phylink_ethtool_get_pauseparam(bp->phylink, pause);
> +}
> +
> +static int macb_set_pauseparam(struct net_device *netdev, struct ethtool_pauseparam *pause)
> +{
> +	struct macb *bp = netdev_priv(netdev);
> +
> +	return phylink_ethtool_set_pauseparam(bp->phylink, pause);
> +}

[Severity: Medium]
Can the pause setting get stuck on the 10GBASE-R path?
macb_usx_pcs_get_state() takes the pause state from the MAC's own config
register:

	val = gem_readl(bp, NCFGR);
	if (val & GEM_BIT(PAE))
		state->pause = MLO_PAUSE_RX;

This applies to 10GBASE-R in-band mode with no PHY, for example SFP+ fibre
or managed = "in-band-status". There, pcs_neg_mode is PHYLINK_PCS_NEG_NONE
and phylink seeds state->pause from link_config.pause.

Once PAE has been set, every later resolve reports MLO_PAUSE_RX. With pause
autoneg on, phylink_apply_manual_flow() doesn't override that. So
macb_mac_link_up() gets rx_pause=true and sets PAE again, based only on its
own previous value:

ethtool -A ethX rx on autoneg on
  link up -> macb_mac_link_up(rx_pause=true) sets PAE
ethtool -A ethX rx off autoneg on
  link flap -> phylink_resolve()
    phylink_mac_pcs_get_state()
      macb_usx_pcs_get_state() returns MLO_PAUSE_RX
    phylink_apply_manual_flow() keeps it (MLO_PAUSE_AN set)
    phylink_link_up()
      macb_mac_link_up(rx_pause=true) sets PAE again

After this, "rx off" has no effect until the interface is closed and
reopened, because macb_init_hw() rewrites NCFGR without PAE.

The override also drops MLO_PAUSE_TX and MLO_PAUSE_AN. After a link flap,
tx_pause is passed as false even if the user set "tx on". At the end of the
series, that means gem_set_tx_pause(bp, false) clears RXWMARK on
RXWMARK-capable GEMs running 10GBASE-R.

Meanwhile, ethtool -a reads link_config.pause, so it shows the requested
setting rather than what the hardware is doing.

macb_usx_pcs_get_state() predates this patch. Before it, though,
link_config.pause was always MLO_PAUSE_AN and PAE stayed clear after
macb_init_hw(), so this loop could not start. The new set_pauseparam
callback makes it reachable.

Should macb_usx_pcs_get_state() leave state->pause as phylink seeded it,
rather than reading NCFGR.PAE?

> +
>  #ifdef CONFIG_MACB_USE_HWSTAMP
>  static unsigned int gem_get_tsu_rate(struct macb *bp)
>  {

[ ... ]

> @@ -4625,6 +4641,8 @@ static const struct ethtool_ops gem_ethtool_ops = {
>  	.nway_reset			= phy_ethtool_nway_reset,
>  	.get_eee		= macb_get_eee,
>  	.set_eee		= macb_set_eee,
> +	.get_pauseparam		= macb_get_pauseparam,
> +	.set_pauseparam		= macb_set_pauseparam,
>  };
>  
>  static int macb_ioctl(struct net_device *netdev, struct ifreq *rq, int cmd)

[Severity: Medium]
Can a stale NCFGR.PAE bit feed back into phylink on PHY-less
10GBASE-R links? macb_usx_pcs_get_state() derives the pause state from
the MAC's own configuration register:

	val = gem_readl(bp, NCFGR);
	if (val & GEM_BIT(PAE))
		state->pause = MLO_PAUSE_RX;

For 10GBASE-R, phylink_get_inband_type() returns INBAND_NONE. In
MLO_AN_INBAND mode with no PHY, pcs_neg_mode is therefore
PHYLINK_PCS_NEG_NONE. phylink_mac_pcs_get_state() seeds state->pause
from pl->link_config.pause and then calls this pcs_get_state. That call
overwrites the seeded value with whatever PAE currently holds.

Now that set_pauseparam is registered, the following sequence looks
reachable:

ethtool -A ethX autoneg off rx on tx off
  macb_mac_link_up(rx_pause=true) sets PAE in NCFGR
ethtool -A ethX autoneg on rx off tx off
  link_config.pause = MLO_PAUSE_AN, phylink forces link down/up
  macb_mac_link_down() clears RE/TE in NCR, PAE stays set
  phylink_resolve()
    macb_usx_pcs_get_state() sees PAE, returns MLO_PAUSE_RX
    phylink_apply_manual_flow() keeps it (MLO_PAUSE_AN is set)
    macb_mac_link_up(rx_pause=true) sets PAE again

>From then on, PAE stays latched on, based only on its own previous
value. That lasts until macb_init_hw() rewrites NCFGR on the next open.
Meanwhile ethtool -a reports link_config.pause, so it shows rx off
while the MAC is still obeying incoming PAUSE frames.

The plain assignment also throws away the other bits phylink seeded.
Suppose link_config.pause is MLO_PAUSE_AN | MLO_PAUSE_TX and PAE is
set. The MLO_PAUSE_TX bit is lost, so macb_mac_link_up() gets
tx_pause=false even though the user asked for tx on.

macb_usx_pcs_get_state() predates this patch. Before it, though,
link_config.pause was always MLO_PAUSE_AN and nothing could set PAE on
this path, so the loop could not start. The new set_pauseparam
callback makes it reachable, and the later patches in the series don't
appear to change this.

PAE is MAC configuration, not a result resolved from the link partner.
Should macb_usx_pcs_get_state() leave state->pause as phylink seeded
it, rather than reading NCFGR.PAE back?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna%40amd.com
