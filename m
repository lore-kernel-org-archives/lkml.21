Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841863;
	b=ICe5QqjUafx2MgQIO9hZAlXoRtXLWWJ40xYsWW+uAayF0ANYokVeTyIVOT8fbONlPbq+
	 nC+S93GnCrKhgwdt+NLcLr8vweZ/AmTMg0xynh+5T8dcp5H+TVIKJcwc1H+GLVdexRqbe
	 3/y9tGOmb4RRQ6QpkhoZpeXT38RDiaVlx/YOCJdwb6vfcxMPeKq1CfPO+eXNu/b+txVnV
	 e4IOE+WKMEnigsEXao7Bhn0kDXv9oxq4aVXtjRS4STF9Q04Rtgn38a9otP0G0sdN17NpY
	 XIiSuh1rEtEYRDHnTJ/fldF0YBYgEHrpZT5M8Y326JB+SR8hc1g9UtuAwzFo660GcBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841863;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FjsFJvBNgBIKmHVNdBRZPhSKH2UG9kwRQQ50ujX1Ypo=;
	b=MBDz/rPDAYt+bOKPh+74oBi6sjEw+IaiaNaWoK0GuOv0Ta+KEX6u5FebJeYDZrqNIv46
	 g0IMCkRPQXLO21tZF40nKyUbNwChO3Gz4rtsaaU2/NCgqRhyrl85DJd7vYtwi1Bi6W+LF
	 vMJCH+2ohp3UGD1URyYQxs0yT6xW1DIUYNHcNnYz4ZpJDdaThKxmr7vsVzJxNE0SWTAsh
	 ulSa8+V3h1PmSSzWgLwtWaYoKseKosPLbSUlj0h8BM2NIFtOyyLsO/kkGtQ+L2UrQsbOt
	 cJuB0MZPsXuAGhDIe3sCeTBPBMe36eG+AyvocJQqvy7ph31nFwNB1tui8OM959GGuQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LS92thfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD66260A2609;
	Wed,  9 Dec 2026 18:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LS92thfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6BB1F00A13;
	Wed,  9 Dec 2026 18:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841863;
	bh=FjsFJvBNgBIKmHVNdBRZPhSKH2UG9kwRQQ50ujX1Ypo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LS92thfFggNVIyt4yUWK7GCqhI/mPXoObdTHo4MGylisKzZ8NDBF8oD5FeBRzc5cD
	 VRXWTns5GNG6iwEV3xKsrPIQouG6m1JGUjZ97P2X2Z+FRbx0UwQkzbzpJo0aOqPuz9
	 d6iKZ+ucfnPKHilQrBA5VuHRMVI8K5vUIQamWoaGf0pBXvptn+INqXo7nGFVCFDZSO
	 FOrtkDtimUE5dw3BhBGJ9JZTIuCx61B3vj5EwgCGlVpK9tOAJOgVKxQBDJpn592lQt
	 MwyaMl+FbITYZtRE7/XQHWipdIQ5/SgaYc8eVjRcQnmz0EACqHJI+8wSQq2EwZYCHU
	 tQ48Y5NFn5bnw==
Subject:
 Re: [PATCH net-next 08/13] net: ethernet: mtk_eth_soc: add RT3883 support
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:22 +0000
Message-ID: <179684186201.3148.1096611838253731639@kernel.org>
In-Reply-To: <20261205172152.3142989-9-hjf3108@gmail.com>
References: <20261205172152.3142989-9-hjf3108@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: mtk_eth_soc: mtk_napi_rx() aliases MTK_INT_STATUS2 with
  RT_FE_GLO_CFG
- [Low] The RT2880-family phylink ops do not program the GMAC interface
  mode, and the RGMII clock skew is hard-coded regardless of phy-mode.
- [Low] RT3883 RX descriptors go through the netsys-v1 branch of
  `mtk_poll_rx()`, which decodes rxd4 using the MT7621 PPE layout.

--

net: ethernet: mtk_eth_soc: add RT3883 support

This adds RT3883 frame engine support to mtk_eth_soc as a new RT2880
family, PDMA only variant, handled the same way as MT7628. It adds an
RT2880 register map, phylink ops that force the link through MDIO_CFG,
GDMA port handling in txd4/rxd4, and RT2880 specific hardware init.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 83a829bfa0ac6..33750f6b5456b 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -983,6 +1004,59 @@ static const struct phylink_mac_ops rt5350_phylink_ops = {
>  	.mac_link_up = rt5350_mac_link_up,
>  };
>  

[ ... ]

> +static void rt2880_mac_link_up(struct phylink_config *config,
> +			       struct phy_device *phy,
> +			       unsigned int mode, phy_interface_t interface,
> +			       int speed, int duplex, bool tx_pause, bool rx_pause)
> +{
> +	struct mtk_mac *mac = container_of(config, struct mtk_mac,
> +					   phylink_config);
> +	u32 val;
> +
> +	/* 200 ps RGMII clock skew, as set by the OpenWrt driver */
> +	val = RT_MDIO_FRC_EN | FIELD_PREP(RT_MDIO_RX_SKEW, 1) |
> +	      FIELD_PREP(RT_MDIO_TX_SKEW, 1);

[ ... ]

> +/* RT2880 family GMACs force the link through MDIO_CFG */
> +static const struct phylink_mac_ops rt2880_phylink_ops = {
> +	.mac_config = rt5350_mac_config,
> +	.mac_link_down = rt2880_mac_link_down,
> +	.mac_link_up = rt2880_mac_link_up,
> +};

[Severity: Low]
Should the MAC side skew depend on the interface argument here?

On every link up, rt2880_mac_link_up() writes a fixed RX/TX skew of 1
into RT_MDIO_CFG(mac->id), whatever phy-mode is in use.

For rgmii-id, rgmii-rxid or rgmii-txid this adds MAC skew on top of the
PHY or switch internal delay. For MII or RvMII links the RGMII skew bits
are written as well.

rt2880_phylink_ops also reuses the empty rt5350_mac_config(). Nothing
sets the GMAC interface mode from phy-mode, so the hardware keeps
whatever mode the bootloader set.

mtk_add_mac() still advertises MII, GMII and all RGMII variants for
RT3883, through the !disable_pll_modes path and MTK_RGMII in
RT3883_CAPS:

    if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_RGMII))
        phy_interface_set_rgmii(mac->phylink_config.supported_interfaces);

That means phylink accepts modes that the MAC never configures.

The skew value is only justified by "as set by the OpenWrt driver", and
it was tested on one board. The DT cannot change it, because
rx-internal-delay-ps and tx-internal-delay-ps are not parsed.

Could the skew follow the interface (and the *-internal-delay-ps
properties)? Alternatively, could supported_interfaces be limited to
the modes that are actually set up? This code is unchanged at the end
of the series.

[ ... ]

> @@ -2249,6 +2354,8 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
>  			default:
>  				break;
>  			}
> +		} else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880)) {
> +			mac = (int)FIELD_GET(RT_RX_DMA_SPORT, trxd.rxd4) - 1;
>  		} else if (!MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628) &&
>  			   !(trxd.rxd4 & RX_DMA_SPECIAL_TAG)) {
>  			mac = RX_DMA_GET_SPORT(trxd.rxd4) - 1;

[Severity: Low]
This moves the RT2880 family source port to rxd4 bits 26:24, which
suggests the rxd4 layout is different from MT7621. Later in
mtk_poll_rx(), RT3883 (version 1) still uses the MT7621 decode of the
same word:

    reason = FIELD_GET(MTK_RXD4_PPE_CPU_REASON, trxd.rxd4);
    hash = trxd.rxd4 & MTK_RXD4_FOE_ENTRY;
    if (hash != MTK_RXD4_FOE_ENTRY)
        skb_set_hash(skb, jhash_1word(hash, 0),
                     PKT_HASH_TYPE_L4);

Do bits 13:0 of rxd4 always read 0x3fff on RT3883 when no PPE is in
use? Here offload_version is 0 and eth->ppe[] is all NULL.

If the hardware puts some other constant there, every received packet
would get the same L4 hash. Flow hashing qdiscs such as fq_codel would
then put all forwarded flows into one bucket.

The CPU reason also comes from bits 18:14. If it ever matches
MTK_PPE_CPU_REASON_HIT_UNBIND_RATE_REACHED, the result is only harmless
because mtk_ppe_check_skb() returns early when ppe is NULL.

Should the hash and reason decode be skipped for MTK_SOC_RT2880? This
is unchanged at the end of the series, and it would also affect the
rt2880 and rt3050 data added later in the series.

[ ... ]

> @@ -3349,7 +3472,13 @@ static void mtk_dma_free(struct mtk_eth *eth)
>  
>  static bool mtk_hw_reset_check(struct mtk_eth *eth)
>  {
> -	u32 val = mtk_r32(eth, MTK_INT_STATUS2);
> +	u32 val;
> +
> +	/* no INT_STATUS2 and no reset recovery on the RT2880 family */
> +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880))
> +		return false;
> +
> +	val = mtk_r32(eth, MTK_INT_STATUS2);
>  
>  	return (val & MTK_FE_INT_FQ_EMPTY) || (val & MTK_FE_INT_RFIFO_UF) ||
>  	       (val & MTK_FE_INT_RFIFO_OV) || (val & MTK_FE_INT_TSO_FAIL) ||

[Severity: Medium]
mtk_hw_reset_check() now knows that the RT2880 family has no
INT_STATUS2. mtk_napi_rx(), however, still calls
mtk_handle_status_irq() unconditionally on every poll. That reads
MTK_INT_STATUS2 at offset 0x08, and this patch puts RT_FE_GLO_CFG at
the same offset.

mtk_napi_tx() only calls mtk_handle_status_irq() when MTK_QDMA is
set. On RT3883, though, every RX NAPI poll does an uncached MMIO read
of the frame engine global config register for nothing.

If bit 28 or 29 of RT_FE_GLO_CFG reads as set, mtk_handle_status_irq()
takes it for MTK_GDM1_AF or MTK_GDM2_AF and calls mtk_stats_update().
It then does a plain mtk_w32() of MTK_GDM1_AF | MTK_GDM2_AF to
offset 0x08.

That is not a read-modify-write, so it clears RT_US_CYC_CNT and
every other bit in that register. rt2880_hw_init() programmed
RT_US_CYC_CNT from the FE clock rate. The write also leaves bits 28
and 29 set, so the next poll sees them again and repeats the stats
read and the overwrite.

rt2880_hw_init() only touches bits 15:8 through mtk_m32(), so the
upper bits keep whatever the reset value or the bootloader left
there. What do bits 31:16 of FE_GLO_CFG hold on RT3883?

Should mtk_napi_rx() use the same MTK_QDMA guard as mtk_napi_tx()?
Alternatively, should mtk_handle_status_irq() return early for
MTK_SOC_RT2880, the way mtk_hw_reset_check() now does?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com
