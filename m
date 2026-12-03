Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293752;
	b=HkP/8gLWcKbYhixUYQaAl/2UoUTMGv3TwiXd7i7qTlKFhvGUNxapEkjEFEAn4xiBuSHu
	 7owM2RP00bOR+omOScBVHMJXKnyC8VipyzVCJf63eL8S30VG2XG+/mbvftXXU3G7Ll12i
	 UJGghuaDGiy+OT5jNZWkBVmeOqmSsXtveOHxTd5ToVhY5w22SeSPRkUHs4UaSdRnwHkdn
	 Sf2qfkrHRmoTcUcRgkAjgVybC6eqA7B+TOAdb2LptR2aXrY/Yn25RaYU7Bl8PUjO0uhMb
	 Z4x87qncPvb//MUj3hRRMqxs95iGfTQ5n5thfUMjM0Z34QQ+PVuIbmNyll85s9InK5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:Subject:To:Cc:References:From:Content-Language:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TlscxpZeKkP0vfI5wM7mVHiwmzhKNyJkedQiF2ABKJ8=;
	b=sPW9wNkCkktMqCjsuXQhxQcAukhkpRxox4H2r1oJsoVC6/uRBR6OY1i68ZyCCEylZlZ6
	 R6ZnclDJm+cY/aP/FGWBZqeCQ9cH2kx2uPtM45OjN4MEBpE3cjcx58hpPlAKsS314D/+e
	 fpVaPHTlQwvazpFRFKbVe6z6DMYSeDYre6Dv18KRhZDhbB0FGVd+FSDVBGGPHzrw6sZ4Q
	 685ae+D5/+ibCpIcCJlFzXKKs9w742XFcev9tIG3nHCpNLXJQ+SLY9Qy6BxuFy8NeICSS
	 pY40soDh06ZfKxfA1mSIzG0fDeN4CprDmAO2SSMQQzkXEqmyaxH3tZd9jhDG9q9+Lug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=S6mqng62;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1252606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1252606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=S6mqng62
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 7193824010A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:29:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1796293743;
	bh=TlscxpZeKkP0vfI5wM7mVHiwmzhKNyJkedQiF2ABKJ8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Content-Type:
	 Content-Transfer-Encoding:From;
	b=S6mqng62BzN5ol+NZwb4+gYomUeb0T3o59QPcbguoVyqyJuJKO5eFbljvW9bKyvSK
	 3EVGftayUd2V2VdhYLxF5dgGd7DO6X2nTqxf5I6aXF3x6A3NWMzuQyb/LufcPZA2RG
	 B9P0BqumSnH8/If++K2DbuSiPYmmRGX2n3QTfU9yOIHx6JMclwOOM9AIOHcsOo2GDn
	 f1QmM8KHEi7MsCwiLl7qs+9SyYb9Eab0ty8fJkk2q6ivSt7XSIVufn4uiXVRARD2QB
	 b2R6rt7PlI2gpca+Dt1WbM0ArlDQS4MiCrNQXuMRZV42JOP26fwPTbRQJOq/sXxXXU
	 ZkDCHgkR8xRZA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jg9pN4L4cz9rxW;
	Thu,  3 Dec 2026 11:29:00 +0100 (CET)
Message-ID: <cebd31b1-a246-4c58-8a97-f784a0c612dd@posteo.net>
Date: Thu, 03 Dec 2026 10:29:02 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 07/13] reset: add Synaptics SL2610 reset controller
 support
To: Jisheng Zhang <jszhang@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261130170352.12853-1-jszhang@kernel.org>
 <20261130170352.12853-8-jszhang@kernel.org>
From: Richard GENOUD <richard.genoud@posteo.net>
Content-Language: en-US, fr
In-Reply-To: <20261130170352.12853-8-jszhang@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Jisheng,

Le 30/11/2026 à 18:03, Jisheng Zhang a écrit :
> Support the SoC and MCU reset controls exposed by the SL2610 system
> controllers. Match the MFD-created platform devices, use the parent
> syscon regmap and register each reset provider against the parent DT node.
> 
> Handle both pulse resets and sticky resets with assert/deassert controls.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>   drivers/reset/Kconfig        |  13 ++
>   drivers/reset/Makefile       |   1 +
>   drivers/reset/reset-sl2610.c | 224 +++++++++++++++++++++++++++++++++++
>   3 files changed, 238 insertions(+)
>   create mode 100644 drivers/reset/reset-sl2610.c
> 
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f..981d3ec29595 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -358,6 +358,19 @@ config RESET_SUNXI
>   	help
>   	  This enables the reset driver for Allwinner SoCs.
>   
> +config RESET_SL2610
> +	tristate "Synaptics SL2610 Reset Driver"
> +	depends on ARCH_BERLIN || COMPILE_TEST
> +	depends on OF && HAS_IOMEM
> +	depends on MFD_SL2610_SYSCON
> +	help
> +	  Support the reset controllers in the SoC and MCU system control
> +	  blocks of Synaptics SL2610 SoCs. Both pulse and sticky reset lines
> +	  are supported.
> +
> +	  To compile this driver as a module, choose M here. The module will
> +	  be called reset-sl2610.
> +
>   config RESET_TENSTORRENT_ATLANTIS
>   	tristate "Tenstorrent atlantis reset driver"
>   	depends on ARCH_TENSTORRENT || COMPILE_TEST
> diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
> index 489fafd6bbe3..d28276a4f2ea 100644
> --- a/drivers/reset/Makefile
> +++ b/drivers/reset/Makefile
> @@ -42,6 +42,7 @@ obj-$(CONFIG_RESET_SCMI) += reset-scmi.o
>   obj-$(CONFIG_RESET_SIMPLE) += reset-simple.o
>   obj-$(CONFIG_RESET_SKY1) += reset-sky1.o
>   obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
> +obj-$(CONFIG_RESET_SL2610) += reset-sl2610.o
>   obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
>   obj-$(CONFIG_RESET_SUNPLUS) += reset-sunplus.o
>   obj-$(CONFIG_RESET_SUNXI) += reset-sunxi.o
> diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> new file mode 100644
> index 000000000000..dc55a05d29d8
> --- /dev/null
> +++ b/drivers/reset/reset-sl2610.c
> @@ -0,0 +1,224 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2026 Synaptics Incorporated
> + *
> + * Synaptics SL2610 reset driver
> + *
> + * Author: Jisheng Zhang <jszhang@kernel.org>
> + */
> +

[...]

> +
> +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> +			       unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> +
> +	if (!cfg->sticky)
> +		return -ENOTSUPP;

Prefer EOPNOTSUPP over ENOTSUPP

> +
> +	return regmap_clear_bits(priv->regmap, cfg->reg, cfg->bit);
> +}
> +
> +static int sl2610_reset_deassert(struct reset_controller_dev *rcdev,
> +				 unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> +
> +	if (!cfg->sticky)
> +		return 0;
> +
> +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> +}
> +
> +static int sl2610_reset_reset(struct reset_controller_dev *rcdev,
> +			      unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> +
> +	if (cfg->sticky)
> +		return -ENOTSUPP;
ditto


