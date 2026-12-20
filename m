Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727911;
	b=s2OJLEo8QhnMe03TTU4ro9T9Env/mtetFYsiKUmSGnwVLmJM/iKJBl1P3Y5ZCcJzT1La
	 fX4bkdEtlN4lKFUUqHdtFJL6903NBpKA9lIJ3sZ57hNHERx6eA6z7n5D0U9TWyl7yG4VV
	 MT/k89bivVFVHn+KalS1t7lctTXQ2XG/WAydnMbY7V7KGCqR9Th852rg+r2aoye7eB1o0
	 Bi0CLr//hIvGDlF7HiA7GUn47kVVoHEXhrNdP/t4Qmu6PKJVdIgx6eEZPTDvVsKtThOvR
	 uiekzRbsTS/ut4f9nhToICSPsZx+hp8joKHLctz8XE8E7R8j7ZS8c2I9jZ8f0iVosIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727911;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/v/Q8Tn5rP8Yhvy50msRWBjjXpCEEN+kXC5uPUlXJSE=;
	b=FmgEnKnP2iOw1FE6foqfnhZ0qjX/Vq8v9VKJcqqZLxyXrA+SQLrjyoZlpbHl799C92g+
	 7EBm6Gq9ARa8RIjlEMQvTpyXbZA2WuUctBwh0vHD52IAbJhoHVw7kekWanl59oV1xSEXm
	 NcYIo7XsFALLrXNYj6c3KgHS5wCjJGqzd3VTM4fnsdS/tSc0NY2pfLYqbBfIPNiVlUgqY
	 HZgkYKCvL9sechMAJnXxkRFkje2uGU5Xr1OOQuQjdJ6JACbwRz/T0Dch2FKaweSx47ulb
	 ccGtE3+pDirlGOugG73Y4H/IzjOVofAnrUb+gmZPgQhFqRfeP0o9/munUHSjODygO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq4LYJvM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB2F606A685;
	Sun, 20 Dec 2026 00:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq4LYJvM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852F41F000D9;
	Sun, 20 Dec 2026 00:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727911;
	bh=/v/Q8Tn5rP8Yhvy50msRWBjjXpCEEN+kXC5uPUlXJSE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Rq4LYJvMQ3rj1hJPfu8eoSfOVWZL1v7LtuRIng5mEf/JnUlY4iV3oSM6J4Sh3mdgu
	 UMgo6N97xZ8sK8tVuZrILsnvD+YOYJOonCzvjzvdjsJzdHF9Xnu46Qr8necRvbi+QG
	 mC9TinN8qVEkE5WB38fk4vXhVUPNWhHUwCdlj2m3OTDPR5itF386Sce+3hjaVdDwnA
	 QZSI4RzH31gb3j8ugC0NGijQcPSOoP8qn3EzJqQ3eRpXZ4A2qy4hXVeP1kSH1c8FSs
	 GdmuZzggcEgJuRi2rH5VS6o5wnV8H0Fi9yUJCUEI0bAwKj0LFAmEmg6zP39HoDV2XK
	 HDkTKBmtLhXsg==
Subject: Re: [PATCH net-next v10 2/2] net: ethernet: mtk_eth_soc: add 9K jumbo
From: netdev-bot+sashiko@kernel.org
To: sandeeph@loljews.com
Cc: netdev@vger.kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 daniel@makrotopia.org, mason-cw.chang@mediatek.com, frank-w@public-files.de,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:51:50 +0000
Message-ID: <179772791009.3147.5112567192125742834@kernel.org>
In-Reply-To: <patch-0192168308dc1a48f369ac6930336118@loljews.com>
References: <patch-0192168308dc1a48f369ac6930336118@loljews.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 6 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On MT7988 the patch changes the RX frame limits at the default
  MTU of 1500, with no jumbo configuration, and the commit message does…
- [Medium] For GMAC1 on MT7988, mtk_set_mcr_max_rx() writes jumbo =
  min(DIV_ROUND_UP(val, 1024), 9) into MAC_MCR bits 31:28 whenever val >…
- [Medium] With DMA running, mtk_change_mtu() reprograms its own MAC
  through mtk_set_mcr_max_rx(), which does an unlocked read-modify-write…
- [Medium] mtk_pdma_set_sdl() runs on every mtk_dma_init() on netsys v3+
  (that is, every MT7988 DMA bring-up, including at default MTU and…
- [Medium] The patch justifies raising the MAC receive limits, and
  writing the reserved MCR jumbo encoding on GMAC1, by saying 'the per-…
- [Medium] net: mtk_eth_soc: missing PHY_INTERFACE_MODE_NA check in
  mtk_change_mtu()
- [Low] This MT7988 jumbo-frame feature patch also carries independent
  fixes that change behaviour on every SoC, without Fixes: tags and…
- [Low] mtk_poll_rx() counts the new software drop of a descriptor whose
  PLEN0 exceeds the posted buffer (pktlen > ring->buf_size) in…

--

net: ethernet: mtk_eth_soc: add 9K jumbo

This adds a MTK_NETSYS_RX_9K capability for MT7988. It raises max_mtu on
the XGMII MACs to 9194, sizes the shared RX rings from the largest MTU of
any MAC, and programs the per-MAC RX limits from that length: the MCR
jumbo field for GMAC1 and XMAC_RX_CFG2 for the other XGMII MACs. It also
adds a PLEN0 bound check in mtk_poll_rx(), changes the rx_errors and
skb->truesize reporting, and rejects MTU increases with -EBUSY while DMA
is running.

Link: https://github.com/frank-w/BPI-Router-Linux/commit/b4c6cb1d5532
Link: https://github.com/mediatek/mtk-openwrt-feeds

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 878e087420289..9fa8b27d36bb0 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -554,6 +555,132 @@ static int mtk_mac_prepare(struct phylink_config *config, unsigned int mode,
>  	return 0;
>  }
>  
> +/* The length a MAC may accept: what the shared ring can hold, but never
> + * more than the MTU of the netdev the MAC belongs to.  The descriptor
> + * length and the ring sizing stay with the shared length, so a frame no
> + * netdev advertises is still dropped by the MAC and counted, as before.
> + */
> +static u32 mtk_mac_max_rx(struct mtk_eth *eth, struct mtk_mac *mac)
> +{
> +	int limit = MTK_MAX_RX_LENGTH_2K;
> +
> +	if (eth->netdev[mac->id])
> +		limit = eth->netdev[mac->id]->mtu + MTK_RX_ETH_HLEN +
> +			VLAN_HLEN;
> +
> +	return min_t(u32, eth->rx_buf_len, limit);
> +}

[Severity: Medium]
The commit message says:

  "Each MAC is given the smaller of the shared length and its own
  netdev's MTU plus the Ethernet header, so a MAC keeps rejecting and
  counting frames above its MTU exactly as before"

Does the code match that? mtk_mac_max_rx() adds VLAN_HLEN on top of
MTK_RX_ETH_HLEN. At the default MTU of 1500, every MAC on MT7988
therefore gets 1522 instead of the 1518 used before.

On the MCR path that moves GMAC3 from the 1518 bucket to the 1536
bucket. GMAC1 now also ends up above the 1518 value that the
MAC_MCR_FORCE_LINK_DOWN write in mtk_mac_config() used to leave behind.

On the XGMII path the limit moves the other way. Before this patch
nothing wrote MTK_XMAC_RX_CFG2, so GMAC2 ran at the 0x800 (2048 byte)
reset value. Now the else branch of mtk_set_mcr_max_rx() writes 1522
there. It is called from mtk_mac_config(), mtk_hw_init(),
mtk_dma_init(), mtk_change_mtu() and mtk_xgdm_mac_link_up(). The call
in mtk_xgdm_mac_link_up() is not gated on MTK_NETSYS_RX_9K.

Is narrowing GMAC2 from 2048 to 1522 at the default MTU intended? The
MAC could now drop frames it used to accept, such as a double-tagged
frame with a 1500 byte payload. That depends on whether the XMAC length
includes the FCS.

> +
> +/* The MACs are fed from the shared RX rings, so the maximum frame they may
> + * accept is a property of the ring buffer length.  GMAC1 on netsys v3+ is

[ ... ]

> +static void mtk_set_mcr_max_rx(struct mtk_mac *mac, phy_interface_t interface,
> +			       u32 val)
> +{

[ ... ]

> +		if (MTK_HAS_CAPS(eth->soc->caps, MTK_NETSYS_RX_9K)) {
> +			u32 jumbo = DIV_ROUND_UP(val, MTK_MAX_RX_LENGTH_UNIT);
> +
> +			jumbo = min(jumbo, MTK_MAX_RX_LENGTH_9K /
> +					   MTK_MAX_RX_LENGTH_UNIT);
> +
> +			mcr_new &= ~MAC_MCR_MAX_RX_JUMBO_MASK;
> +
> +			if (val > 1552) {
> +				if (mac->id != MTK_GMAC1_ID)
> +					jumbo = 2;
> +				mcr_new |= MAC_MCR_MAX_RX_JUMBO(jumbo);
> +			}
> +		}

[Severity: Medium]
The comment above this block says the MT7988A reference manual defines
only 4'h2 for MCR[31:28] and marks the other encodings reserved. For
GMAC1, any val above 2048 writes a reserved value between 3 and 9 here,
for example 9 at MTU 9000.

Is it safe to write reserved encodings into a live MAC control
register?

mtk_add_mac() still advertises max_mtu = 9194 on GMAC1, because
phy-mode internal counts as XGMII:

	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_NETSYS_RX_9K) &&
		 mtk_interface_mode_is_xgmii(eth, phy_mode))
		eth->netdev[id]->max_mtu =
			MTK_MAX_RX_LENGTH_9K - MTK_RX_ETH_HLEN - VLAN_HLEN;

If the hardware ignores the reserved values, GMAC1 stays capped at the
2048 bucket. A jumbo MTU on the DSA conduit would then silently drop
frames.

If the hardware decodes them differently, the GMAC1 limit no longer
follows eth->rx_buf_len. The commit message relies on that when it says
"no MAC accepts a frame the rings cannot hold".

[ ... ]

> @@ -1231,37 +1393,51 @@ static void mtk_get_stats64(struct net_device *dev,
>  		storage->collisions = hw_stats->tx_collisions;
>  		storage->rx_length_errors = hw_stats->rx_short_errors +
>  			hw_stats->rx_long_errors;
> +		storage->rx_errors = hw_stats->rx_checksum_errors +
> +				     hw_stats->rx_fcs_errors +
> +				     storage->rx_length_errors;
>  		storage->rx_over_errors = hw_stats->rx_overflow;
>  		storage->rx_crc_errors = hw_stats->rx_fcs_errors;
> -		storage->rx_errors = hw_stats->rx_checksum_errors;
>  		storage->tx_aborted_errors = hw_stats->tx_skip;
>  	} while (u64_stats_fetch_retry(&hw_stats->syncp, start));
>  
>  	storage->tx_errors = dev->stats.tx_errors;
>  	storage->rx_dropped = dev->stats.rx_dropped;
> +	storage->rx_length_errors += dev->stats.rx_length_errors;
> +	storage->rx_errors += dev->stats.rx_length_errors;
>  	storage->tx_dropped = dev->stats.tx_dropped;
>  }

[Severity: Low]
This isn't a bug, but three changes in this patch affect every SoC,
not just MT7988:

  - this rx_errors change
  - the skb->truesize change for the build_skb() call in the
    non-page_pool path of mtk_poll_rx()
  - the new PLEN0 > buf_size drop

The truesize change fixes under-reporting on the existing HW-LRO rings
of mt2701, mt7622, mt7623 and mt7629. The rx_errors change makes the
counter follow include/uapi/linux/if_link.h.

Could these be split out into separate patches with Fixes: tags, so
they can go through net and reach stable independently of the jumbo
feature?

[ ... ]

> @@ -2286,6 +2470,16 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
>  
>  		pktlen = RX_DMA_GET_PLEN0(trxd.rxd2);
>  
> +		/* Never pass a descriptor longer than the posted buffer up
> +		 * the stack: the refill below gives build_skb() the whole
> +		 * allocation as tailroom, so such a length would expose
> +		 * uninitialised memory instead of tripping skb_over_panic().
> +		 */
> +		if (unlikely(pktlen > ring->buf_size)) {
> +			netdev->stats.rx_length_errors++;
> +			goto release_desc;
> +		}

[Severity: Low]
Is rx_length_errors the right counter for this drop?

In include/uapi/linux/if_link.h, rx_length_errors for 802.3 devices is
the sum of the MAC length counters: aInRangeLengthErrors,
aOutOfRangeLengthField and aFrameTooLongErrors. rx_over_errors has this
recommended meaning:

 *   The recommended interpretation for high speed interfaces is -
 *   number of packets dropped because they did not fit into buffers
 *   provided by the host, e.g. packets larger than MTU ...

mtk_get_stats64() merges this drop into the exported rx_length_errors.
That counter then mixes hardware 802.3 length errors with host buffer
drops, and rx_over_errors misses them.

[Severity: Medium]
The commit message relies on this bound: "the per-descriptor PLEN0
bound protects the rings either way". PLEN0 keeps one DMA transfer
inside one buffer, but does it also guarantee that each descriptor
holds a complete frame?

On receive, mtk_poll_rx() never tests RX_DMA_LSO, the last-segment bit.
The bit is only ever written, and only for MT7628.

Suppose a MAC passes a frame larger than ring->buf_size. That could
happen if GMAC1 decodes the reserved jumbo encoding differently, or if
the switch CPU port limit stays above a conduit MTU that was lowered
while DMA was down. If the PDMA then chains the frame across
descriptors, the first segment has pktlen == buf_size and passes this
check.

Would the tail segment then go through eth_type_trans() and
napi_gro_receive() as a separate frame? Its headers would come from the
middle of the remote sender's payload.

Before this patch every MAC limit stayed at or below 2048, which is
under buf_size, so this was only latent.

[ ... ]

> @@ -3278,6 +3490,75 @@ static int mtk_dma_busy_wait(struct mtk_eth *eth)

[ ... ]

> +static void mtk_pdma_set_sdl(struct mtk_eth *eth)
> +{
> +	const struct mtk_reg_map *reg_map = eth->soc->reg_map;
> +	u32 val;
> +
> +	if (!mtk_is_netsys_v3_or_greater(eth))
> +		return;
> +
> +	val = mtk_r32(eth, reg_map->pdma.rx_cfg);
> +	val &= ~MTK_RX_CFG_SDL_MASK;
> +	val |= FIELD_PREP(MTK_RX_CFG_SDL_MASK,
> +			  MTK_PDMA_LRO_SDL + eth->rx_buf_len);
> +	mtk_w32(eth, val, reg_map->pdma.rx_cfg);
> +}

[Severity: Medium]
This runs from mtk_dma_init() on every DMA bring-up on netsys v3,
including at the default MTU and without HWLRO.

It writes MTK_PDMA_LRO_SDL + eth->rx_buf_len into ADMA_RX_CFG[31:16].
That is 14336 for 2K rings and 21504 for 9K rings. The posted buffers
(ring->buf_size) are about 2110 and 9278 bytes.

Before this patch nothing upstream wrote this register.
MTK_PDMA_LRO_SDL and MTK_RX_CFG_SDL_OFFSET were defined but unused.

The comment describes the field as the buffer size for the LRO engine,
which MT7988 does not use. If the ADMA does use this field for the
normal ring, could it DMA past the posted buffers into skb_shared_info
or adjacent memory?

Apart from parity with the downstream driver, is there anything showing
that the field is ignored without LRO? If the write isn't needed, could
it be dropped?

[ ... ]

> @@ -4379,17 +4665,70 @@ static int mtk_change_mtu(struct net_device *dev, int new_mtu)

[ ... ]

>  	WRITE_ONCE(dev->mtu, new_mtu);
>  
> +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_NETSYS_RX_9K)) {
> +		/* With DMA up only this MAC is reprogrammed: its own
> +		 * phylink worker cannot be running it at the same time
> +		 * (RTNL), while another MAC's MCR could be in the middle
> +		 * of a read-modify-write there.  A MAC left at its
> +		 * previous bound still covers its own MTU and never
> +		 * exceeds the ring, and the next open re-derives it.
> +		 */
> +		if (running)
> +			mtk_set_mcr_max_rx(mac, mac->interface,
> +					   mtk_mac_max_rx(eth, mac));
> +		else
> +			mtk_set_all_macs_max_rx(eth);

[Severity: Medium]
On the running branch, mtk_set_mcr_max_rx() is called with
mac->interface but without the PHY_INTERFACE_MODE_NA check that both
mtk_set_all_macs_max_rx() and mtk_hw_init() carry. The comments in
those two callers explain why the check is there:
mtk_interface_mode_is_xgmii() returns false for PHY_INTERFACE_MODE_NA.
An XGMII MAC is then routed to the MTK_MAC_MCR(id) branch instead of
MTK_XMAC_RX_CFG2(id).

Can this be reached here? On MT7988, if GMAC1 is up, eth->dma_refcnt
is non-zero and running is true. Now change the MTU of GMAC2 while it
has never been opened, to a value that still fits eth->rx_buf_len. That
does a read-modify-write of the bucket and jumbo fields in
MTK_MAC_MCR(1), on a MAC whose limit actually lives in XMAC_RX_CFG2.

The same applies after an mtk_mac_config() that bailed out through
init_err before it updated mac->interface. The link-up paths are
covered because they take the interface from phylink, which is why the
patch passes it in. mtk_change_mtu() only has the stale mac->interface,
so it writes the MCR. The XMAC_RX_CFG2 limit stays at whatever
mtk_xgdm_mac_link_up() last programmed. After an MTU increase, the MAC
would keep dropping frames between the old and new MTU until the next
link-up. After a decrease, it keeps accepting frames above the new MTU.

Should the running branch skip the write when mac->interface is
PHY_INTERFACE_MODE_NA, as the other two callers do? The next
mtk_mac_config() programs the limit anyway.

For the failed mac_config() case, would it be better to record the
interface that mtk_gdm_mac_link_up() or mtk_xgdm_mac_link_up() actually
used? mtk_change_mtu() would then write the register the MAC is really
running on.

[Severity: Medium]
Is the RTNL claim in this comment accurate?

phylink_resolve() runs from a workqueue. It takes pl->phydev_mutex,
phy->lock and pl->state_mutex, but not RTNL.

>From there, phylink_major_config() calls mtk_mac_config(), and
phylink_link_up() calls mtk_gdm_mac_link_up() or mtk_xgdm_mac_link_up().
All of these now do an unlocked read-modify-write of MTK_MAC_MCR(id) or
MTK_XMAC_RX_CFG2(id).

Could the two interleave like this on a GDM MAC?

mtk_change_mtu()                  phylink_resolve()
  mtk_set_mcr_max_rx()
    mcr_cur = mtk_r32(MCR)
                                    mtk_gdm_mac_link_up()
                                      mcr |= MAC_MCR_TX_EN |
                                             MAC_MCR_RX_EN |
                                             MAC_MCR_FORCE_LINK;
                                      mtk_w32(mcr)
    mtk_w32(mcr_new)

That writes back the stale value and clears the enable bits, so the MAC
would stay disabled while phylink reports the link up.

On the XGMII MACs, the worker can compute mtk_mac_max_rx() from the old
dev->mtu, then write RX_CFG2 after mtk_change_mtu() has written the new
limit. After an MTU increase, the MAC would keep dropping frames between
the old and new MTU until the next link-up.

mtk_mac_max_rx() also reads netdev->mtu from the worker with a plain
load, while mtk_change_mtu() writes it with WRITE_ONCE().

The MCR-only form of this race was already possible with the old
mtk_set_mcr_max_rx() call here. The XMAC_RX_CFG2 rewrites and the extra
rewrites in the link-up paths are new in this patch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/patch-c389a2c7359fa031d97b153db89af4c8%40loljews.com
