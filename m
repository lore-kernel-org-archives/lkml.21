Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841867;
	b=eGaadU4sWV6omGh7nUsQDspHchUawwEMCiRbV8sMHt+xKbbPV+AKQQ1bHmZ7yqKH0MIt
	 FWLNdQEK99oDIDoNRO6/pxlBoBS/C+8TSkYf2NKiqQN7FzdqGgfgmLWiPU4xvEBpH2ueo
	 FZqEutuFgh4I+rKMo3/GQq1F860ONVCFRbCMtdNGBb2uhmQ6XbIZxlnGqyPYGyeeSH6Zj
	 FG7RWowG83bhjDoZHb6Hmzg1ASNGNVJdPjMELwI62E5NLdocLyuRynhO8XBr2eET/mf/V
	 6qnoZ091X3ncwk7Zbirb1OWkhmehBwPvHcdnkuvI4XS4VlD4LJZR0Kljs5y6UWxo0bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841867;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=J+9msiryF86LLLHbaSJGDgvWig9q05/H/ItShivPCkw=;
	b=WWBNa4pm9QD5zK7nH1JfTXH19ozRXB3v/PXWkn1yIemvXCP1KHFcSW/wRVPTXlqhaIUC
	 DQC7e9weUtoSZrP2OvHC9D5KcZ90WsnoapSIn6BGIDec4376QOskvRI45UDQjs2aMFioU
	 XcqsT0PoVmxyieKUPg9gSOpRm/CzPyki5v5ertDUXNs1/GR9IHLZEr/dagrUxB9bVgrZc
	 ltLzew5cD+v/E2VGt/e10HExrBhpv5anq34p+Ohbw5FDgcak1+ZSTIokYVlESh7AWOt51
	 kHlpTs366rvU3EZ26vPRxR5J0vDa9ZWrFEIMg0A6IOp56q6wH7Sbmsc4nXkF0m4WPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EE2w8NbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE69606A68C;
	Wed,  9 Dec 2026 18:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EE2w8NbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09AA51F00A11;
	Wed,  9 Dec 2026 18:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841867;
	bh=J+9msiryF86LLLHbaSJGDgvWig9q05/H/ItShivPCkw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EE2w8NbI3stQQHBEetUh5vrPrKGbAUUPJ7NCmcM0aHzXEcTbJc0Akbkw1XByT9WRb
	 z5suBfxq7I005vXzuikucvsZudbH7BWnBO853NCmbTNrrLJToJVHcDdjAIxK6Pj9yT
	 aaNSRIrcuqqHY35uIPlkt/6VQdIcWhlRLBYXYL4KOcVptCzVqSGGQlkEdiLcMQajPv
	 5nR9ubWrX8LysINNquJp4iNkVEerOjuZolGa7Z1adbsQMOZTo3iwVPKcXaydwuKH4S
	 qpZ1imjt8QDpWl6VVINICrA8RVBadiLUb4fscJVmF3tPBxk7lJ80DresEYVUyRQvGP
	 /uanc7hiD1kYQ==
Subject:
 Re: [PATCH net-next 11/13] net: ethernet: mtk_eth_soc: add RT2880 support
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:25 +0000
Message-ID: <179684186559.3148.1866419497044735335@kernel.org>
In-Reply-To: <20261205172152.3142989-12-hjf3108@gmail.com>
References: <20261205172152.3142989-12-hjf3108@gmail.com>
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

- [Low] On RT2880, rt2880_hw_init() in
  drivers/net/ethernet/mediatek/mtk_eth_soc.c only writes…

--

net: ethernet: mtk_eth_soc: add RT2880 support

This adds RT2880 support to mtk_eth_soc. It reuses the RT3883 frame
engine setup with a single RGMII GMAC. Checksum offload is left off on
RT2880, so the GDMA RX checksum checks and the CDMA TX checksum
generator setup now depend on the advertised hw_features.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 33750f6b5456b..d442c33ee8d14 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -4292,8 +4295,9 @@ static void rt2880_hw_init(struct mtk_eth *eth)
>  
>  	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
>  
> -	mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
> -		RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);
> +	if (eth->soc->hw_features & NETIF_F_IP_CSUM)
> +		mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
> +			RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);

[Severity: Low]
Should there be an else branch here that clears these bits?

MTK_HW_FEATURES_RT2880 is only NETIF_F_SG, so rt2880_hw_init() never
writes RT_CDMA_CSG_CFG on RT2880. That leaves RT_CSG_ICS_GEN_EN,
RT_CSG_UCS_GEN_EN and RT_CSG_TCS_GEN_EN at whatever value the FE reset
sets.

This patch handles the RX side in mtk_gdm_config() differently. There
the bits are cleared on purpose because they are on by default:

	if (eth->soc->hw_features & NETIF_F_RXCSUM)
		val |= MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN;
	else
		val &= ~(MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN);

The OpenWrt ralink driver is where the "checksum offload doesn't work"
result comes from. Its fe_csum_config() also writes CSG_CFG both ways.
It sets the bits when IP_CSUM is enabled and clears them otherwise.

If these enables reset to 1, the checksum generator that the commit
message says does not work stays enabled for the whole engine.

The per-descriptor TX_DMA_CHKSUM bits in txd4 probably still keep it
idle in practice. Those bits are only set when txd_info.csum is true,
and that can't happen without NETIF_F_IP_CSUM.

Would something like this make the register match the advertised
features?

	else
		mtk_m32(eth, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
			RT_CSG_TCS_GEN_EN, 0, RT_CDMA_CSG_CFG);

>  
>  	mtk_w32(eth, RT_PSE_RESET, RT_FE_RST_GL);
>  	mtk_w32(eth, 0, RT_FE_RST_GL);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com
