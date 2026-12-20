Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753031;
	b=vuwilGLdl34GawbgeXwOO/nFFWDO5Qu4l6rag+lB67wQjEiJMPoFeUNRhAitEB8SZXDr
	 QpL4sGhe2j9qrtGTT7R3Ve81/fdL2bK00b2opkoUGUZ7z9rlXnt59zIY4A5QxYS4jNZ/v
	 ZXs0ZMDeeCDk+Tpmr2vC/uJ6xKTYn/+J953+IQKAjG5k+1wx+2mx7SZkAGfYiVuqeav9c
	 rFWLE+2M4bNsKzr6Gvis4VvMmHgLgBjAnDLNZnaNQdcLACKwhGPwe1WE/rX2sTCzVKC6X
	 Jq/jiCD3E6FFMlPgIvPSYKQ7q0chpc8+4UH3t+8CWsp7ix63Xpacg9rpnE3oUx1gLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753031;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jl5R8+dywJy5AKppMzmISlQ7qqGU7AJfv403paTq4j4=;
	b=v97U03q1RPPSEZMN3iuAvQZzAXvFxgbc1CpVgO9oPlNB5llPHEez7Qh7wmlcaXiIDkZr
	 6kAuZDwA0RPRbXuOrKKXScI9t3dSzbWm7vWLzVeMPDJoGrjQg1mWN2UBc9kKe/IfvIV10
	 GKF8zOewYmDuI6J4NYZgORhsoORUm0nXNWcVrQAng1readxXHHQqfKmrxtmb2BFXNl/2G
	 BE2pb4h9hUqwSq18IT3KSzVlNywfAapOVblnn0MBkBDnFuDRg+Euwui77B0BKs1lXcbxZ
	 aJ29RRkIVmNn61C+/1PLKmHfBG1VrOt7VUf7+cR1ILBadBjVY/QizhVqzKQwyPP2JjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TifeJxeC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF513606A681;
	Sun, 20 Dec 2026 07:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TifeJxeC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4BE1F000DA;
	Sun, 20 Dec 2026 07:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753031;
	bh=jl5R8+dywJy5AKppMzmISlQ7qqGU7AJfv403paTq4j4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TifeJxeCRCyR40LOMmwDUpG41FCoz4IQvb4spyK6LaszLhQ1fjND+AxEAuTDkCtVg
	 rtYDm5MPteGMTCSViUCjmBxMO+t//7Yy2kXUPOIEZZrAsxFqFGUnfVmnxEj5IoVpsB
	 kdxx3U8q9m75lGJbInKE12uXqDzY3dPb8LRrKxtu8LrhotMobqU+9EvUVCqprQnFRg
	 h3ogClnqTlw9MHmGWwc8Fqob+Su6ZgsKTGV6U6jmlQEzp3vcZd3M+a64TaAkqgu59Y
	 yVEY92mrFwlpUSelFmOyWNW8DJx73IB7nhF0EO5kp77JldXAn3AlKa5Y01CQU5tC+n
	 ZggIAT2eLH9gA==
Subject: Re: [PATCH net-next v8 5/7] net: dsa: mt7530: mmio: Impl
 AIROHA_GE_SOC_PHY for Airoha SoC
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, joey@tinyisr.com, naseefkm@gmail.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Sun, 20 Dec 2026 07:50:29 +0000
Message-ID: <179775302969.3147.7121287826662374537@kernel.org>
In-Reply-To: <20261216065812.1788737-6-ansuelsmth@gmail.com>
References: <20261216065812.1788737-6-ansuelsmth@gmail.com>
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

- [Low] The series is not bisectable: one intermediate commit drops the
  Airoha PHY driver from Airoha configs.

--

net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC

This commit adds "imply AIROHA_GE_SOC_PHY" to NET_DSA_MT7530_MMIO. The
GE SoC PHY code is now split into separate Mediatek and Airoha configs,
and the right one is picked from the PHY driver's depends rule.

> diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
> index 5af8bc1a4dce3..0bfc521b7dd8b 100644
> --- a/drivers/net/dsa/Kconfig
> +++ b/drivers/net/dsa/Kconfig
> @@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
>  	depends on NET_DSA_MT7530
>  	depends on HAS_IOMEM
>  	imply MEDIATEK_GE_SOC_PHY
> +	imply AIROHA_GE_SOC_PHY

[Severity: Low]
Should this imply be folded into the earlier commit "net: phy: mediatek:
split Airoha code to dedicated source"? Without it, that commit is a
bisection regression for Airoha and EcoNet configs.

That earlier commit adds a new symbol in drivers/net/phy/mediatek/Kconfig:

config AIROHA_GE_SOC_PHY
	tristate "Airoha SoC Gigabit Ethernet PHYs"
	depends on ARM64 || ECONET || COMPILE_TEST
	depends on ARCH_AIROHA || ECONET || COMPILE_TEST

It has no default, and at that commit nothing selects or implies it. The
same commit also restricts MEDIATEK_GE_SOC_PHY to
"(ARCH_MEDIATEK && NVMEM_MTK_EFUSE) || COMPILE_TEST".

Before the split, "imply MEDIATEK_GE_SOC_PHY" here turned on the Airoha
PHY support automatically. NET_DSA_MT7530_MMIO is the driver that binds
"airoha,en7581-switch", "airoha,an7583-switch" and
"econet,en7528-switch".

At the split commit, defconfig or olddefconfig on an ARCH_AIROHA or
ECONET config leaves AIROHA_GE_SOC_PHY=n, so airoha-ge-soc.o is not
built. The internal PHYs of the EN7581/AN7583/EN7528 switch then fall
back to the Generic PHY driver.

This commit fixes that, and the final state of the series is correct.
Only builds of that one intermediate commit are affected.

>  	help
>  	  This enables support for the built-in Ethernet switch found
>  	  in the MediaTek MT7988 SoC.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216065812.1788737-1-ansuelsmth%40gmail.com
