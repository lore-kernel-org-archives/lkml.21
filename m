Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294720;
	b=B4v4hW87FTEZtkKc+VKz0U/tROdIxdYekBsnTzQZbR9I5/UV0v4ikdDu96mTvX4soW8Y
	 eBk5jXHTRHDn1I+6Ws+V3FS01MS5bJGBCjENGQX3NNHagXqHad6kDM1NPk8Jvxp1vEpgu
	 Uqn3oeh0iKL+MdcU4Dgox1DBKFJ04WASn7G7tL4FjVqvARgAXYm4j/lHySNnQUNmwhn0H
	 8M/u24GlCyCauVBVvCKs8k3Rxgd8NkgkFR/zW7DbZIKVODHtRbj0myJbbAR7SkwZMVZtf
	 v5BOca2sU35kVS3lrKtdSa+O2MUvtiK3UjaewSycKM8YGmpkFsaxtM7TDUN9SYzpeHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294720;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kWlstnevSMPWn9tish46rCW2GarVivBHLPmTaGmnH4w=;
	b=uuSAdxTqQTVPir1zn0Hbct8OaddbtPSWpPCg8gYYHupqRUT5fbgBt6oNtVcj1wLcIWmt
	 3yqsBH7xMMtacRd6Y6E5zQ8XkI2veB01Ac8Y/sHpHfV5PJdpT9dyuA4GUbsbXoP+XeQml
	 8zae037xDNQn95j0J1MdjL2YSF5tKonlkXmKXFx8QlAUL3qlslv+ZoSgDJ0/+tfKe7LaU
	 gug4+eZJRpGfY2d48vT2ChOA20zDFvz5nl8gPkis47GfdaFrrYacXvM8at9B6bh6Y7XH0
	 b6aEJmn1emgcIxER1NVOJtG6vIcJJQ6ZJulDAJh2o1nmd3cTHzB5X3APXOCsHoZaHKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1LbDbzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95A4606A337;
	Tue, 15 Dec 2026 00:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1LbDbzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D468C1F01566;
	Tue, 15 Dec 2026 00:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294719;
	bh=kWlstnevSMPWn9tish46rCW2GarVivBHLPmTaGmnH4w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U1LbDbzOESBPJG6QWjl9VbWvjlMU6qFgNU31rinbGCXqZP+MyDYhI0QOgO5TViWpp
	 D8sC8WG67EwQvvfXdg9+m5zRePH+qaCI3LEYe2jcm3//xOmkni3LiZQH9RYZfwrhWo
	 HL8jaqBW3WmRd2RrC1iHShxJwfwdheZiU33n7vx9y2+ubCDP224l7Y1QzkgR1mxjjB
	 VaUjMaYhlhUPSRzgck7KfwIXwzUTPU5ufzXXbYWaYvROZ9IuQFe9SUcZSlTfiEFxVf
	 g9wm1+RiT5reJNLGxJEZSTicMyRpiw0POLHJz+d/XgUj5G31WpjY2/S2wCUONby6ao
	 NKWdzBbc9m5NA==
Subject: Re: [PATCH net-next v2 2/5] reset: simple: add HPE GXP support
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 marcello.bauer@9elements.com, linux@armlinux.org.uk,
 tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Date: Tue, 15 Dec 2026 00:31:58 +0000
Message-ID: <179729471845.3136.9703786091899524899@kernel.org>
In-Reply-To: <20261210-umac-v2-2-a046cb62323c@9elements.com>
References: <20261210-umac-v2-2-a046cb62323c@9elements.com>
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

- [Low] The patch adds `ARCH_HPE_GXP` to the `default` line of
  `RESET_SIMPLE` in drivers/reset/Kconfig (line 300).

--

reset: simple: add HPE GXP support

This commit reuses the reset-simple driver for the HPE GXP reset
controller, which the GXP SoCs use to reset the UMAC controller. It adds
the hpe,gxp-reset compatible to reset_simple_dt_ids[] and adds
ARCH_HPE_GXP to the RESET_SIMPLE default line.

> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f3..fb20f52451fec 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -297,7 +297,7 @@ config RESET_SCMI
>  
>  config RESET_SIMPLE
>  	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
> -	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
> +	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC

[Severity: Low]
If ARCH_HPE_GXP is the only platform in the config, does this new default
have any effect with only this patch applied?

RESET_SIMPLE is inside the "if RESET_CONTROLLER" block, and
RESET_CONTROLLER only defaults on when the architecture selects
ARCH_HAS_RESET_CONTROLLER:

drivers/reset/Kconfig:
    menuconfig RESET_CONTROLLER
    	bool "Reset Controller Support"
    	default y if ARCH_HAS_RESET_CONTROLLER
    ...
    if RESET_CONTROLLER

ARCH_HPE_GXP does not select ARCH_HAS_RESET_CONTROLLER or
RESET_CONTROLLER:

arch/arm/Kconfig.platforms:
    config ARCH_HPE_GXP
    	bool "HPE GXP SoC"
    	depends on ARCH_MULTI_V7
    	select ARM_VIC
    	select GENERIC_IRQ_CHIP
    	select CLKSRC_MMIO

So on a GXP-only config, the RESET_SIMPLE default is never evaluated, and
reset-simple is not built.

The later patch in this series, "net: ethernet: add HPE GXP UMAC driver",
appears to fix this. It adds GXP_UMAC with "select RESET_CONTROLLER".
Once UMAC is enabled, the "if RESET_CONTROLLER" block becomes visible and
this default turns on. The case that is still not covered is a GXP config
without UMAC, and nothing in that config uses the reset controller.
ARCH_ASPEED on the same default line already works the same way.

Would it make sense to have ARCH_HPE_GXP select ARCH_HAS_RESET_CONTROLLER,
so this default works with this patch alone?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-umac-v2-0-a046cb62323c%409elements.com
