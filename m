Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050148;
	b=vRF+Kze/qbGd70Yu4SUNY0rB9JkLE0P47XWBD4w5ewznaWbNi5u6kdkpS3AJ2SOw1y5B
	 3mCEIrivBmeG3/BXyjLYtMAKJtL/j3udN40uYAj65jReZ+X1PX3F4NDnxTLqYdRdhK8Db
	 N1B8kgvcami9wj/iMO3Qz7zjxspCnuELvv8BZ38sWIfKdvB/cyZ33QON5DSKNms9qP07y
	 NF3opxooNOWnCB2gOfUWp6Ym3kE/a3z4Ygtc73ZuIAxduSQk9wnqWiNP1yHjPALLjKFJI
	 PO6/Bw4GeAgh2tPtQXuTqJDsJOU4BEFtnIhDBtsPfWNvptmAMSo5mr4BLZEl7g84M1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050148;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fmf220KOgZG7usMkbiIJrjjS64hknB5koqp2NfHQ9Hc=;
	b=awQgF5t3dINwygu+RcGInWzlouVX4/sIBnr53zZtYngqocL6d8AU7MFRgBwogFmu8F4P
	 nuWy9Xj0xQ2a2YQHgx6Y0z4MGR5O1tgXHQmyBraiwOUGeo+r9UPL406a0r1JcuUtnQooa
	 D0va6DlNCbsW+3UXF8cLwYEIrQTyFZFdQTTxDqhhiML5zQfeePplIlnN0oTKn/lgThvrA
	 x0jeKShvk1sefI2t/69SNmXuLZlhDbVNAoE4gQwnTBvZh3No69YFLUbSgBGbBiGg+RCIA
	 /9UvWcVe6Zm8GCbSghetNJU7epE53cHzqZNvEDLbX80Y/FIjkzV9t3zc0WDU/KArlpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xho9v9Fy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782D160A260D;
	Sat, 12 Dec 2026 04:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xho9v9Fy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71DCD1F01564;
	Sat, 12 Dec 2026 04:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050148;
	bh=fmf220KOgZG7usMkbiIJrjjS64hknB5koqp2NfHQ9Hc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xho9v9Fydb2GTjvA3q0q2xdhwesLMCCsE7KVdKoS0UfLAZDTZbrZt+hcaX+IFzJWB
	 94cmd3v6v8Cqw0JXvdBBmGKmperxTRP1Qb0PCXInjbnH6FHUP68ywJGMD6LRrf1n/M
	 M4XNkx7bADs/HsVZ4DUzk3fz+RHnRxgYAEZouiktxiuypxIRpl92pnIzSDf75QHH0t
	 I7F6fFtH0LnFvD7zG4wzC8SUUEh7Y34Wee/OMIyi6ekW8VElMmBzTFfEfCJ/DTwYka
	 MB3iOOQWYHPn37JLTu3yLi1Iv+WOSXjc9TPcDT/VRChRfj204F4czkxk0J1CAtJrWt
	 Kxvd2dKm4bTWA==
Subject:
 Re: [PATCH RESEND net-next v7 7/7] net: ftgmac100: Allow building on ARM64
From: netdev-bot+sashiko@kernel.org
To: jacky_chou@aspeedtech.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ratbert@faraday-tech.com, edumazet@kernel.org, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, conor.dooley@microchip.com
Date: Sat, 12 Dec 2026 04:35:47 +0000
Message-ID: <179705014700.3148.2201611683244978103@kernel.org>
In-Reply-To: <20261208-support_ast2700-v7-7-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-7-02c08cf464e5@aspeedtech.com>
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

- [Low] The patch rewrites the MDIO_ASPEED help text in
  drivers/net/mdio/Kconfig, and the new text has three problems.

--

net: ftgmac100: Allow building on ARM64

This lets the Faraday vendor menu and the FTGMAC100 driver be selected
on ARM64 for AST2700, and drops the BROKEN dependency for 64-bit
builds. It also changes the MDIO_ASPEED select to depend on
ARCH_ASPEED instead of MACH_ASPEED_G6, and rewrites the MDIO_ASPEED
help text.

> diff --git a/drivers/net/ethernet/faraday/Kconfig b/drivers/net/ethernet/faraday/Kconfig
> index 474073c7f94d7..9acc2d260c1f9 100644
> --- a/drivers/net/ethernet/faraday/Kconfig
> +++ b/drivers/net/ethernet/faraday/Kconfig

[ ... ]

> @@ -28,11 +28,10 @@ config FTMAC100
>  
>  config FTGMAC100
>  	tristate "Faraday FTGMAC100 Gigabit Ethernet support"
> -	depends on ARM || COMPILE_TEST
> -	depends on !64BIT || BROKEN
> +	depends on ARM || ARM64 || COMPILE_TEST
>  	select PHYLIB
>  	select FIXED_PHY
> -	select MDIO_ASPEED if MACH_ASPEED_G6
> +	select MDIO_ASPEED if ARCH_ASPEED
>  	select CRC32
>  	help
>  	  This driver supports the FTGMAC100 Gigabit Ethernet controller
> diff --git a/drivers/net/mdio/Kconfig b/drivers/net/mdio/Kconfig
> index 6f272fae4bb55..ec1794cc64b09 100644
> --- a/drivers/net/mdio/Kconfig
> +++ b/drivers/net/mdio/Kconfig
> @@ -50,12 +50,16 @@ config MDIO_ASPEED
>  	depends on OF_MDIO && HAS_IOMEM
>  	help
>  	  This module provides a driver for the independent MDIO bus
> -	  controllers found in the ASPEED AST2600 SoC. This is a driver for the
> -	  third revision of the ASPEED MDIO register interface - the first two
> -	  revisions are the "old" and "new" interfaces found in the AST2400 and
> -	  AST2500, embedded in the MAC. For legacy reasons, FTGMAC100 driver
> -	  continues to drive the embedded MDIO controller for the AST2400 and
> -	  AST2500 SoCs, so say N if AST2600 support is not required.
> +	  controllers found in the ASPEED AST2600 and AST2700 SoCs. This is a
> +	  driver for the third revision of the ASPEED MDIO register interface -
> +	  the first two revisions are the "old" and "new" interfaces found in
> +	  the AST2400 and AST2500, embedded in the MAC. For legacy reasons,
> +	  FTGMAC100 driver continues to drive the embedded MDIO controller for
> +	  the AST2400 and AST2500 SoCs. AST2700 has no dedicated MACH_ASPEED_G7
> +	  symbol and is only gated by ARCH_ASPEED, so FTGMAC100 now
> +	  unconditionally selects this driver on every ARCH_ASPEED platform,
> +	  including the older AST2400/AST2500 SoCs where it has no MDIO node to
> +	  bind to.

[Severity: Low]
This isn't a bug, but I have a few comments on the new help text.

The sentence about MACH_ASPEED_G7 and FTGMAC100 "now" selecting this
driver reads like a changelog entry. The commit message already explains
it. Could the help text describe the option as it is now, and leave the
history to the commit message?

Also, is "unconditionally" accurate? The select in FTGMAC100 is:

	select MDIO_ASPEED if ARCH_ASPEED

So MDIO_ASPEED is only forced on when FTGMAC100 is y or m and
ARCH_ASPEED is set.

The old "say N if AST2600 support is not required" advice was dropped
and nothing replaces it. When FTGMAC100 is disabled, MDIO_ASPEED is
still a visible tristate prompt, so the user still has to answer it.
Would it help to keep some guidance, for example saying Y for AST2600
and AST2700?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-support_ast2700-v7-0-02c08cf464e5%40aspeedtech.com
