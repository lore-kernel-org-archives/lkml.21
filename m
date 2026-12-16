Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402484;
	b=kvU0qdMk7MuYyGKskmwv5Oao7LBsmCr3tAFYz3rxRxYlfFG3x3EuWlujO3iO72mkOitZ
	 PsDLoXOK216eS7Xb/mPehhbKp9mnRGc9Km644c/CUD/V9KopfHhtwKIhSKTEcnbQ64nEM
	 idkTDeFqQHRsqHEbsjYRN/68oRrhbzrdUqtAhnY0iYs2oFmr4ABM8taAyqUkJPuqIdQcy
	 KpmjsqXbycVGfgbxLxcI9zUQ95UkZ01EEB30kTYK83L38vQurM9PH9HVD3FeH1LBxFfvz
	 xXfnEb7ma0HYWniAjUqddEVvMy33DicjIMlf8EJ8Q3YryknGOicCC0Nb64Hy04ljHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402484;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=11K6CkvsuMxXUnk3RKNXPJ7JUZSnt6t+UCEwEdM5+78=;
	b=eKik2bF/Ep2amfCOZeIP3TbuDpT9BIMsx1pSQG1dAwcwWsD2TJ/YZotdtNULpdvdgysl
	 JfMivtD40aKueQOADkvt0/fFxG58fEXvllXa+kKpCsIquYN3IYatDFyHnuBIHcJxm88kO
	 Tr+PcGUzXCHkvlt3rMqOiP+pWQhRCZWICXRcT73u1tAdrThgxiWghTFylXbuVqh3gqVUx
	 s8+F2E3P58fcWC8OzZS4TFavY8wJU5lsx0r46pyrFCXkScahp6FlkJRsVzMcoSc0cS48X
	 5WuJEUDDqMfmxbDUP8AuQdukrop+v/0wPPp5LPXSL2JOeEy8X4/1FlIZn6yDfKTxaGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U45yxyRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAF1606A68A;
	Wed, 16 Dec 2026 06:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U45yxyRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8711F00936;
	Wed, 16 Dec 2026 06:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402484;
	bh=11K6CkvsuMxXUnk3RKNXPJ7JUZSnt6t+UCEwEdM5+78=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U45yxyRhWkVniB20HL1NcDwUNhdzXnWQ4aXBoUdEcVLq9i79i2cKbRj5XV+ys5Php
	 sZKvTLMtWoB+3h9EjWUkKclcVyn6eVMdFgOEpNGS3e5bGor2N6Fb/VFvbF/JvjXR8A
	 AE+orNPFKrhAS4dZZqWf+tLmeyGabM1wQ8axDsyk9EWFUYAZHWygsWmxAfCAgoSO3+
	 4Hq6+HPFNAyagdLUDD+r329wJYNR5u8vaFa11W+AmiVH5XBcdUOs4WLO1valKlLzq4
	 4IgeVZxVuMISdBOswR1aDJ1TXATctLrjAFtllw/OvQBVQbwW2SRqii03gSFoWaaMkJ
	 Eyt61vrlrcYTw==
Subject:
 Re: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: enable the PPE MIB cache
From: netdev-bot+sashiko@kernel.org
To: coderbri@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Wed, 16 Dec 2026 06:28:02 +0000
Message-ID: <179740248271.3136.3932309798674942786@kernel.org>
In-Reply-To: <20261211-mtk-ppe-mib-counting-v1-1-ed2b00f6ffc3@gmail.com>
References: <20261211-mtk-ppe-mib-counting-v1-1-ed2b00f6ffc3@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Starting with this patch, mtk_ppe_start() really turns on the
  PPE MIB counter cache (MTK_PPE_MIB_CACHE_CTL_EN) on MT7622, MT7629,…
- [Low] net: mtk_eth_soc: commit message misstates MT7629 flow accounting

--

net: ethernet: mtk_eth_soc: enable the PPE MIB cache

This fixes mtk_ppe_start() so it sets MTK_PPE_MIB_CACHE_CTL_EN in
MIB_CACHE_CTL. Before, it wrote MTK_PPE_MIB_CFG_RD_CLR under the enable
mask, so the PPE MIB counter cache was never actually turned on. The
commit message says this cuts per-packet forwarding latency by about
150 ns on MT7986.

> diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
> index 244522cb93d19..962d8ab2b216c 100644
> --- a/drivers/net/ethernet/mediatek/mtk_ppe.c
> +++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
> @@ -1098,7 +1098,7 @@ void mtk_ppe_start(struct mtk_ppe *ppe)
>  		ppe_m32(ppe, MTK_PPE_MIB_CFG, MTK_PPE_MIB_CFG_RD_CLR,
>  			MTK_PPE_MIB_CFG_RD_CLR);
>  		ppe_m32(ppe, MTK_PPE_MIB_CACHE_CTL, MTK_PPE_MIB_CACHE_CTL_EN,
> -			MTK_PPE_MIB_CFG_RD_CLR);
> +			MTK_PPE_MIB_CACHE_CTL_EN);

[Severity: Low]
This one is about the commit message, not the code. The message says
MT7629 is a SoC "where this driver counts flows and MediaTek's does
not, so on MT7629 this enables a cache the vendor driver has not been
seen to use". Is that accurate?

mt7629_data in mtk_eth_soc.c sets .has_accounting = true, but it
leaves .offload_version and .ppe_num at 0. In mtk_probe(), the
mtk_ppe_init() loop only runs when eth->soc->offload_version is set,
and it iterates up to eth->soc->ppe_num. So eth->ppe[] stays NULL on
MT7629.

mtk_ppe_start() then returns on the !ppe check before it reaches the
MIB setup. Separately, mtk_eth_setup_tc_block() returns -EOPNOTSUPP
because offload_version is 0.

As far as I can tell, this driver does not offload or count flows on
MT7629 at all. The has_accounting flag has no effect there, and this
patch never touches MTK_PPE_MIB_CACHE_CTL on that SoC.

Could the MT7629 paragraph be dropped or reworded? As written, it
suggests this patch turns on an untested cache there. Stable and
backport reviewers are likely to give that sentence weight when they
judge the risk of the fix.

[Severity: Medium]
With this change the MIB cache really runs on MT7622, MT7629, MT7981,
MT7986 and MT7988. Should there also be a matching flush and disable
somewhere?

The FOE cache gets cleared before it is enabled, and it is cleared and
disabled again on stop:

drivers/net/ethernet/mediatek/mtk_ppe.c:mtk_ppe_cache_enable() {
	mtk_ppe_cache_clear(ppe);

	ppe_m32(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_EN,
		enable * MTK_PPE_CACHE_CTL_EN);
}

mtk_ppe_stop() calls mtk_ppe_cache_enable(ppe, false), but it never
writes MTK_PPE_MIB_CACHE_CTL, MTK_PPE_MIB_CFG or MTK_PPE_MIB_TB_BASE.
MTK_PPE_MIB_CACHE_CTL_FLUSH is defined in mtk_ppe_regs.h, but nothing in
drivers/net/ethernet/mediatek/ uses it. The read-modify-write above is the
only access to MIB_CACHE_CTL in the driver.

On a stop/start cycle, this read-modify-write runs again without a flush
first. It also writes back bit 1, which the commit message says the
hardware sets while the cache runs.

On unbind, the sequence is:

mtk_remove()
  mtk_stop()
    mtk_ppe_stop()
  mtk_hw_deinit()
devres frees the MIB table allocated in mtk_ppe_init():

	mib = dmam_alloc_coherent(ppe->dev, MTK_PPE_ENTRIES * sizeof(*mib),
				  &ppe->mib_phys, GFP_KERNEL);

At that point MIB_CFG_EN is still set, the write-back cache is still on,
and MIB_TB_BASE still points at the freed buffer.

Could the PPE write dirty MIB cache lines back after that, for example
when the clocks come back or around the PPE reset on re-probe? If it can,
the write would land in freed DMA memory.

This depends on undocumented hardware behavior. A few things argue
against it: mtk_ppe_stop() clears MTK_PPE_GLO_CFG_EN, mtk_hw_deinit()
gates the clocks before the free, and mtk_hw_init() resets the PPEs on
re-probe. The commit message only covers toggling bit 0 at run time.
Stop/start, unbind and reset with the cache on do not appear to have
been tested.

Would it make sense to flush with MTK_PPE_MIB_CACHE_CTL_FLUSH and clear
MTK_PPE_MIB_CACHE_CTL_EN in mtk_ppe_stop(), the same way the FOE cache is
handled? At least, the cache could be flushed or cleared before it is
re-enabled in mtk_ppe_start().

The later commit in this series, "net: ethernet: mtk_eth_soc: set MIB
counting before a PPE entry binds", only reorders the ib1 write in
__mtk_foe_entry_commit() and does not change this path.

>  	}
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3%40gmail.com
