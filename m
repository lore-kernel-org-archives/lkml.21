Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841871;
	b=0qMtGJHnjB2tgVA4mivoyBn+PrpGZfX4Qt6aq0eqabBUyaqb146RXDLeA1qig2mCdf9D
	 jbhqo1fRX8VCRApaYOMt/sfd2NtGl7QXnYSE0sKdIOCjKNIVcMeJJIPyOo/lqJJ5VQWjE
	 yrNFeQMozFggRVLPOSrmKDyMqynaFlwneE7JM1xO3IapHW4pBZ+9fACx1lLe34EmvRCbg
	 FPXFxuCXb5dTRF2/pqKN/3M564rXr8pd86jJQpavrXBRbzz/WSZBUMZY35QOqsWjgJI/I
	 mspxF2AYGG03gXD474RQPaF1CYdTdIYX22K6/v7pOOtfthrtygOpGMdm9Dih0kD/ncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841871;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CTdmJSmV3zhRnTp+y8BAupzdkgzA0cZDBrubBbj9E7s=;
	b=1P/n9nuAUTKgvPUgfu9iHOxrkBFyiBHjXP5SiOXT4+yxQFV5ighcXK+Gwg1ombz3RYHt
	 GkR2G9Adj2c0iqv+LktGCgVK71cP2108ybBthTpjsMch5pcoZzVyVtRpnMvnD4SftMLRL
	 395YKZtwMsaCgI9yJEs7sE/yhEZxS5FC1Wv1oP3YAGWr0XTewOf0kuh/wkGllJmn/tGMT
	 Et+xuXF7UH+yNgacWj05vsSqr9Dmn8XFtPcl8m2c2DlzUr0W7JMkYpF5BxXvOlE5ZoLbJ
	 aqMuIyLnujZtVMhL7O+mSCfDJpVteUbsw+GoWYMeRxsx49LVtjjArjoG7FVtDW+ixrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ1aMv8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14498606A32A;
	Wed,  9 Dec 2026 18:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ1aMv8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC8F1F00A04;
	Wed,  9 Dec 2026 18:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841870;
	bh=CTdmJSmV3zhRnTp+y8BAupzdkgzA0cZDBrubBbj9E7s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cQ1aMv8mBQrJIJldG0/uLHE6983FANskQiVTtaw+PEolX7ZTf9XC/WqC7i0/CgQGL
	 T+pW0nrXVzTMQNtg13ZDxUd6UGbt7W4bDgTSg9oq2I3G8zmA21bMD01SC6VXijqWTI
	 NPSSX7YseTIcXrIQZwm3zVjrnkc2SBa37jgSbowGePggVoGP8doLlOqEi5oSFXp1UW
	 15BFhCXHipxYZuMZ1aN9sgVgf2VJ+HXd+L6apc+0qx5bpmBnYdl5pfnIqxq5dG6WrC
	 xvyyetG2/8H1U309/SznlzureY6TO2TT6jf05zU/FqiOP5Llvrn0MEvIM4XfNcWBSB
	 xqZ0utfbYOk7g==
Subject:
 Re: [PATCH net-next 13/13] net: ethernet: mtk_eth_soc: add RT305x support
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:29 +0000
Message-ID: <179684186902.3148.1520422388255951753@kernel.org>
In-Reply-To: <20261205172152.3142989-14-hjf3108@gmail.com>
References: <20261205172152.3142989-14-hjf3108@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message does not match the code.
- [Medium] rt3050_data leaves .pse_fq_cfg at 0, and the new 'if
  (eth->soc->pse_fq_cfg)' check in rt2880_hw_init() means RT_PSE_FQ_CFG…
- [Low] One compatible string, "ralink,rt3050-eth", and one mtk_soc_data
  entry (rt3050_data) in of_mtk_match cover RT3050, RT3052, RT3350 and…
- [Low] The in-tree descriptions of the RT305x register map now disagree.
- [Low] The kernel-doc for the new struct mtk_soc_data field reads
  '@rt_jumbo Bool indicating that the RT2880 family GDMA has a jumbo…

--

net: ethernet: mtk_eth_soc: add RT305x support

This commit adds a "ralink,rt3050-eth" compatible and rt3050_data for
RT3050, RT3052, RT3350 and RT3352. RT305x is routed to the no-op
rt5350_phylink_ops. A new rt_jumbo flag and an optional pse_fq_cfg make
RT305x skip the GDMA jumbo setup and the PSE free queue write.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index d442c33ee8d14..e71607feed920 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -997,7 +997,7 @@ static void rt5350_mac_link_up(struct phylink_config *config,
>  {
>  }
>  
> -/* MT76x8 (rt5350-eth) does not expose any MAC control registers */
> +/* RT305x and MT76x8 (rt5350-eth) do not expose any MAC control registers */
>  static const struct phylink_mac_ops rt5350_phylink_ops = {

[Severity: Low]
Does this comment conflict with the register block in mtk_eth_soc.h? That
header still says RT305x shares MDIO_CFG:

/* RT2880 family (RT2880, RT305x, RT3883) specific stuff */
#define RT_MDIO_CFG(x)		((x) ? 0x18 : 0x04)
#define RT_MDIO_FRC_EN		BIT(15)

The earlier commit in this series, "net: ethernet: mtk_eth_soc: add RT3883
support", also says the frame engine is shared with RT2880 and RT305x. It
says the GMAC link is forced through MDIO_CFG.

With this patch, mtk_add_mac() sends RT305x (MTK_SOC_RT2880 without
MTK_RGMII) to the no-op rt5350_phylink_ops. RT_MDIO_CFG is never written on
these chips.

If the header is right, RT305x never gets its link forced, and
RT_MDIO_LNK_DWN is never toggled.

If the new comment is right, should the header comment be updated too?
rt2880_hw_init() still programs other registers from that block on RT305x,
based on the same family claim.

[ ... ]

> @@ -4293,7 +4293,8 @@ static void rt2880_hw_init(struct mtk_eth *eth)
>  		FIELD_PREP(RT_US_CYC_CNT, clk_get_rate(clk) / HZ_PER_MHZ),
>  		RT_FE_GLO_CFG);
>  
> -	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
> +	if (eth->soc->pse_fq_cfg)
> +		mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);

[Severity: Medium]
Is it intended that RT_PSE_FQ_CFG is never written on any RT305x part?
rt3050_data does not set .pse_fq_cfg, so this check skips the write. The
PSE free queue size and flow control thresholds then stay at the silicon
reset value.

The other members of the family get per-SoC values here:

#define RT3883_PSE_FQ_256Q	0xff908000
#define RT2880_PSE_FQ_128Q	0x80504000

>From memory, and not verified here, the OpenWrt ramips driver writes
0x80504000 on RT3050, RT3052 and RT3350. It skips the write only on RT3352.
With one soc_data for all four chips, wouldn't the RT3352 behaviour now
apply to the other three as well?

If their reset value is not 0x80504000, could the PSE assert back-pressure
or drop frames under load at different thresholds than the vendor init?

Is there a datasheet reference or a test showing that the reset value is
correct?

[ ... ]

> @@ -5869,6 +5874,30 @@ static const struct mtk_soc_data rt2880_data = {
>  	},
>  };
>  
> +static const struct mtk_soc_data rt3050_data = {
> +	.reg_map = &rt2880_reg_map,
> +	.caps = RT305X_CAPS,
> +	.hw_features = MTK_HW_FEATURES_RT3883,
> +	.required_clks = RT3883_CLKS_BITMAP,
> +	.required_pctl = false,
> +	.version = 1,

[Severity: Medium]
Does the commit message match this entry? It says:

  RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
  single GMAC, which is wired to port 6 of the embedded switch. It has no
  MDIO_CFG to force the link with, so use the MAC operations of MT7628.

The only difference it explains is the missing MDIO_CFG. rt3050_data also
differs from rt3883_data in two other ways.

First, .rt_jumbo is left false. mtk_gdm_config() no longer sets
RT_GDMA_JMB_EN and RT_GDMA_JMB_LEN, and a new branch in mtk_add_mac() caps
the MTU:

	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880) &&
		 !eth->soc->rt_jumbo)
		eth->netdev[id]->max_mtu = ETH_DATA_LEN;

RT2880 and RT3883 get MTK_MAX_RX_LENGTH_2K - MTK_RX_ETH_HLEN instead, so
users will see a 1500 byte limit on RT305x.

Second, .pse_fq_cfg is left 0. rt2880_hw_init() therefore skips the
RT_PSE_FQ_CFG write, where RT3883 writes RT3883_PSE_FQ_256Q.

The patch is build tested only. Could the commit message explain where
these per-SoC choices come from?

[ ... ]

> @@ -5928,6 +5958,7 @@ const struct of_device_id of_mtk_match[] = {
>  	{ .compatible = "mediatek,mt7986-eth", .data = &mt7986_data },
>  	{ .compatible = "mediatek,mt7988-eth", .data = &mt7988_data },
>  	{ .compatible = "ralink,rt2880-eth", .data = &rt2880_data },
> +	{ .compatible = "ralink,rt3050-eth", .data = &rt3050_data },

[Severity: Low]
This isn't a bug, but should RT3352 have its own compatible?

This one entry becomes the DT ABI for RT3050, RT3052, RT3350 and RT3352.
The companion binding patch, "dt-bindings: net: mediatek,net: add
ralink,rt3050-eth", adds only this one value.

The tree already treats RT3352 as a separate SoC.
drivers/clk/ralink/clk-mtmips.c matches "ralink,rt3352-sysc" to
rt3352_clk_data. That data uses rt3352_clks_base, rt3352_fixed_clocks and
the RT5350 peripheral clock table, not the tables used for
rt3050/rt3052-sysc.

If the RT3352 frame engine later needs different init, a new compatible
and fallback handling would have to be added after DTs are already
deployed. One possible example is the RT_US_CYC_CNT write that
rt2880_hw_init() always does. From memory of the OpenWrt driver, RT3352
may need that handled differently, but this was not checked.

[ ... ]

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
> index fbcdcbd849c50..716dac1536c8f 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h

[ ... ]

> @@ -1257,7 +1259,10 @@ struct mtk_reg_map {
>   * @foe_entry_size		Foe table entry size.
>   * @has_accounting		Bool indicating support for accounting of
>   *				offloaded flows.
> - * @pse_fq_cfg			PSE free queue config of the RT2880 family.
> + * @pse_fq_cfg			PSE free queue config of the RT2880 family,
> + *				0 keeps the reset value.
> + * @rt_jumbo			Bool indicating that the RT2880 family GDMA
> + *				has a jumbo frame limit.

[Severity: Low]
This isn't a bug, but this description reads the opposite way from how the
flag is used. Setting rt_jumbo to true is what turns on jumbo frames in
mtk_gdm_config():

	if (eth->soc->rt_jumbo) {
		val &= ~RT_GDMA_JMB_LEN;
		val |= RT_GDMA_JMB_EN | FIELD_PREP(RT_GDMA_JMB_LEN, 2);
	}

The flag also selects max_mtu in mtk_add_mac(). When rt_jumbo is false,
max_mtu is capped at ETH_DATA_LEN.

"has a jumbo frame limit" can be read as "is limited to non-jumbo frames",
which is the !rt_jumbo case. Could the doc say that the flag enables 2 KB
jumbo frames in the GDMA, and mention the max_mtu effect?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com
