Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304862;
	b=tbMfstZ5E6MhUTw8gDAEjMMHOlcFk5c7u8Jay7FQLZFaTlkCwcwjNEehZ0OG2ajo93NK
	 +z5wAGzWar6g/Ml4PGp2hM46CZmiTtzNvfHQEt0+YrpfYQbEI6aavmE/JrAwaDurEzxa1
	 p/YEaCehQ3N4zpgY2D4HFhS07De4wm19ia9ijJ+RyE9W7UmLnTg8MVQlQq+HUsIHmX7fF
	 nap2sUnhH7HJAe/fbfQq8uIZXtGE4kGfnIX+jpkFU7t3p+oOQYqwzHx1kds+ucDmrucZ2
	 6CBgsU2rPSxsBGkBMBtSLFDZ05kvQaRy1msnT4yVWmuy1Z/b5oQx4kI858UXGBIsD1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=;
	b=dWN3JR0iVTpVktvn+JjiPiyusC4lXw2BIYUeic4NZ/ebmIsQcGzEp99XEBTm3GilRVwl
	 0lj0KPLCELR4/1U5tDrGm6dh+OBhuWZlj+65u74AxF+RDfX/KcToTC6Gu7eyfaeeHzHTj
	 Rgtz/HQwENlf4R1xyfs5VId+mQ+IGfNzbkyRAHoXFC1WPdagUdvs4vpp1yRPu7IVgMRxs
	 3jHnFc1oNJwbUvTyAUcJ+DdufPkdD9IsY+CrfpjRDCh6fi1UIB7REJDAt84/4uwsOwCp2
	 rUYxQo05p5XjubiUJe3n8ytxLlZoCaNZmp19r9CEfMdbhCneXh2kjlxE9bfpdr/bx9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W7sxv4VQ;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F65606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F65606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W7sxv4VQ
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so36008785a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797304860; x=1797909660; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=;
        b=W7sxv4VQ9VQ5xsQlMcPItyuYu/I00elyrq5KIlSqVJ6ruyD7A0f9J6pvf/TRs2JN/Z
         pJ6D9/ISGaQNM2sS69wyJkRcjNEMk5iaYFkMCj5u0MDd+d/OUdHD2IjBR+jHE3FVBkUz
         Tiaz+VaeNn3u141LhDOzors1EjXfkawlrQSftIQRdGOLSRmDy7AT7JfGaLp91LI8o1PI
         mQtpRfTAYXfOYlJZJc/OfzwurNK/Nd9qbLGacx+MBkbzgPv3nJfJIR7gvl9ikvY/TGyl
         Xk19vROoUPVU+/M1cWxQEElDB0Nn05aiMZI45bZmbu/BIjD8gFvUja0R+smqBYBJuPfm
         /Zmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304860; x=1797909660;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=;
        b=sJ0Y8pFLM+lLAoAd1jWgEj8QD5YDydahah31He95UeTYZUuA1e0lgJHKnRdZQBtj0m
         Oe2qDthnL+OEspJoWvwWwmB24o2Hk/T6gB6UzDPtTlJbpu8SS+lXuGPu8pCfOPyt6pev
         Jq/JsofixFl6sITwJp5nprxGG49ZZaBoirZ1KaW6tJEtfNjx22NmD/6FujFYo6fyM84u
         lnkjj60ZGlkZR1ESpNf1vmSA8la/zxPhkCNGtxTvCeHu5ocFgcbd+p5bsoAf1v0txkyi
         QcAVT/OtePNYzgd57kECkAu1Z1VUdYIpFhQHba4Z6UOgUI6CsJgUb5elcZ/kpl/SAcwk
         GWHw==
X-Forwarded-Encrypted: i=1; AL+hErHXRSmpPUyFnKAD0s8qJlczmGUfO5kxWZhRk8OmGWDAPrh80eXCz5JYF66vBCClM/JmjyL2TitH0Nqu8FI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nya3Z7F6BnU8FAuGs1xl36h1zvTvoWBHLR8FGvS4sNj8WO6Oe
	zV9H1ALQ5X2mp91QXlyGrniLSYfn8PLRP40MT8dXcU9zGhnbG2Ai0zRNkAs5DBl3o6TNL1mRpbE
	iVsSc2U/bvg==
X-Received: from qkf15.prod.google.com ([2002:a05:620a:a20f:b0:94a:efd:c4d7])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2984:b0:94c:b1d0:3be9
 with SMTP id af79cd13be357-94cb1d03e36mr67151785a.32.1797304859926; Mon, 14
 Dec 2026 19:20:59 -0800 (PST)
Date: Mon, 14 Dec 2026 22:20:59 -0500
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
Message-ID: <willemb.16d57a3650fc6@google.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="utf-8"

Christian Marangi wrote:
> This small series adds calibration support for Airoha AN7581 and
> AN7583 integrated PHYs.
> 
> The calibration logic is quite big so I decided to split
> the driver from the mediatek one to keep things organized.
> 
> Minor change were needed and just additional symbol to use what
> is common between mediatek and airoha PHYs.
> 
> I followed the naming pattern of mtk by calling the new source
> airoha-ge-soc and related config.
> 
> The calibration use lots of static table and software calibration
> at runtime instead of using efuse to calibrate.
> 
> There is one pecularity where some register and calibration needs
> to be done on port0 first and then with the related port.
> 
> This is O.K. as port0 presence is mandatory for the functionality
> of the integrated switch and it's assumed to be always present
> on the MDIO bus.
> 
> MAINTAINERS is updated to reflect the changed code.
> 
> (this was tested from a long time and also verified by Airoha for
> correct order of calibration)
> 
> Changes v7:
> - Readd missing patch for __mtk_tr_write
> - Better handle EEE
> - Better handle master-slave config
> - Better handle locking on trasformer selection
> 
> Changes v6:
> - Fix deadlock with phy_package
> - Lock the bus when using the MMD package OPs
> - Better clear and handle cross PHY register
> - Fix non negative offset in calib table
> - Add imply for Airoha SoC DSA driver
> - Fix wrong documentation description for function
> 
> Changes v5:
> - Add review tag
> - Add additional helper for phy package
> - Use __phy_package helper instead of phydev_p0
> - Better use lock and unlock for phy package
> - Configure base address for the phy package
> 
> Changes v4:
> - Fix typo in Kconfig
> - Prevent out-of-bounds for zcal_ctrl
> - Protect concurrent rext_sw_calib_done
> - Validate port 0 presence for calibration
> - Correctly set shared local variable
> - Use phy_package_init_once for shared tables
> - Better handle early exit restore
> - Better handle phy_select_page
> 
> Changes v3:
> - Address comments from sashiko bot
> - Apply review and suggested changes from Airoha
> - Rebase on top of net-next
> 
> Changes v2:
> - Split header register patch from cal_cycle part
> - Fix missing EXPORT_SYMBOL_GPL
> 
> Christian Marangi (7):
>   net: phy: mediatek: export __mtk_tr_write
>   net: phy: mediatek: move MTK GE SoC registers define to dedicated
>     header
>   net: phy: add additional helper for PHY package
>   net: phy: mediatek: split Airoha code to dedicated source
>   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
>   net: phy: mediatek: add calibration logic for AN7581
>   net: phy: mediatek: add calibration logic for AN7583
> 
>  MAINTAINERS                              |    9 +
>  drivers/net/dsa/Kconfig                  |    1 +
>  drivers/net/phy/mediatek/Kconfig         |   23 +-
>  drivers/net/phy/mediatek/Makefile        |    1 +
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
>  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
>  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
>  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
>  drivers/net/phy/mediatek/mtk.h           |   16 +
>  drivers/net/phy/phy_package.c            |   59 +
>  drivers/net/phy/phylib.h                 |   78 +
>  11 files changed, 2686 insertions(+), 531 deletions(-)
>  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
>  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> 
> -- 
> 2.55.0
> 

Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
drivers/net/phy/phy_package.c (missing return value descriptions), which
failed the kdoc and contest gate checks, and repost as v8.

Also, you have 22 outstanding patches on net-next, above the limit of 15.

pw-bot: cr
