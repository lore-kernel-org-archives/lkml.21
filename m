Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305958;
	b=CD8v5uCNFR15UgAquqPGp8DTvPjRO+mOHPzJ7Ju5cO0UJq+1Mx8IjEgqHFKrSK+btCO2
	 2W6JW1snq0WhUTBFQ8yA/+3kTt70tQNl8yqjQd48VKUWKrJJ6WueA9a4ni74ALN91yw86
	 8IQy3Ko4LdE2RRsm5eE5gk3GkOEqM5ZFZZnztNIaxxJErJEl9fvdemwLPhIbIFUAkg+NJ
	 XAb1nlHoBVWKG7dMamxZyF9Jtd6jOgm9smlwHtkU67HcBBh6T+XZx5PYKPDbWvrzYlSYc
	 ivYTuK8vlhIVfe9QSPtvW4sLn4ajNgY6qBSg6XGhbm2QQIr426l7M8y6ifGB0g0xnbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=M5Ae/gsfN2+auE4+ovyWVBHyFWPN5KauHlzYpV5Eg2U=;
	b=armckLbdiSQhENZUSt/kMxWE4O1O6mDyX1dbubY+V54mwx57IuFgxWeHFyyU/3Q7s+nZ
	 FrwQpgukGwNZYO9ESlEUVuv1l7328vOOQMKbN3TofyNmCBzYPcHP1C5ZL18kDvZBny/kV
	 TKL6ugvsZq4h24SfVM0sC9lHEFNfmxpJobTa0NYW6FcsagZzU9137ok6MkuTHf9TsTe1I
	 FZjBk9OD0RkN77kxqJZMno2H3GCDmjl4m77u/KIf0zpA+8NAFsorb9wa7wZbBpGFp6tkL
	 3Qq4n5cucXPvqHOrmUh6FjofcEUOoK0d0SFrsJhK8QunrBUDuaLVK70oPuICLfXqENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b4WxRBy7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A349606A6AF
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A349606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b4WxRBy7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso80426825e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305956; x=1796910756; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M5Ae/gsfN2+auE4+ovyWVBHyFWPN5KauHlzYpV5Eg2U=;
        b=b4WxRBy7r5KCJfV4QY6jyqxRs8uQkaFFstL2EQ0h3y7R2p3yXcVlBnwTRh0z7ZXR7A
         k3Ig24PIg1mjz2/ffblfmOxOTYb7oFKJwyr4YDns/8Q9Jj3ekdW2GP2k6a5AIoHTVPS9
         9BiLkLiWRbXEwmzf+BMo4abrnn4zOajEr4cCSHba/HbIcfkSGO4MI9IRzgaNdirrTnwa
         q8rKta/BuPr9oxtHel3SamIwkwHgd4U7BefvxKsWuI+jQ0tLAl396wdDlgC37G5Noo60
         vYVkR0Ry+D/FjOaHSBkXCUKg8snT+WP0yUBNAiEmI6X46CRbLSS5m/IFqf68TYmmghE5
         p88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305956; x=1796910756;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M5Ae/gsfN2+auE4+ovyWVBHyFWPN5KauHlzYpV5Eg2U=;
        b=HxwdnOietjxahd06eZ6Gg7qmbfk+51b/5Uq0LCNOZFz2LtU50acl/kZ0QwKm6v83qG
         yD7IGigKF1YQ1RD4fgRiAAnbo26WVTkfNOOHuQmB5Ojus+WoRQIO3ocHXBf7H6vu1aiF
         ZTXDPZOcFqL479kQ2dxudgB15RonT/nIDoxN031t9qF+PhrhEZBtTqiy+8iP3TjlMqOa
         bT7xM8lmIjZZG77W5gkpXtM43S+cKAZXsWI4GRnPvqwqx4w244HdaTBFSU+tdGAAfRc1
         dAidPwFQJ3VWnprz+XqXZbR78zFx6PMK3qPOfMrZKr7R/CZP7ZcBiwS596aDBl87u2dL
         WbzQ==
X-Forwarded-Encrypted: i=1; AL+hErFj/b2sdeoqoKLbyC3J8fQrYoR94tE8+MpoywM4QOKqGkzmmp3xHgjVL7Zz1bLCKXJDrIzsbSAC61VQIT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z97GC+7iDE2SanpfANTg6Wk9TVjxu+nObzo+aZNHtHCyS4jpCVo
	xYdl8xb9ZKW6LYtSq+s/YYOCJcPkQOPGB8LscYFbciVmcqy+69QWJ5C9FJLLLfAYUQQ=
X-Gm-Gg: AZFdTZdL//HI8Uzb4J+SpOYcunxVFmoZCuxrDAvYc2Bx8DFb2uk0JfgYcQX/iYR+adY
	NH+mlud5p8p1Q5wMy2ylBoTXCTpimJUOF/6eA/QrsrFn7FvGmFFiu+iT/lVyTHKLqbV1KgRRQrW
	qgaWmQIfyVB6pRnCqQKtPsJsJExfRF76LTxJiPSIjZOCtrq89sjdwNgpjrCyA1exUu0rzoznthr
	PmJpJyaM/wq4dH+Zfdtvwq31Yjadi0rJtc2KUF3QEEraBs27erTbpPrMkA2ka9xZMS0+WGf8TJB
	BSnBeMBpqEus2JJP1H3cqave7ycFZZV2cX2/U29pIo5LPBNUeUbxpLRcJZptxos+49fkjsFMmrT
	3vRryyvM8PIYa6hrwHqi44AMxzUj3hV9WmHQTdk13E6fBJd9tEpVd0F7wtS2HTU/KU+trSazjnE
	Y6mY19aja51Yxr1nckxph6T3INZl+I6LFZNZivTAAm8LNqUwgPafqHlXJrUf45U9G8vpOAnvHe5
	hXL2ZjWnBbBS/RvYITcCnjb/vGq0ysyCPRU2n3Te4DeuRbIDNmYoU1LYxfRsdat04dfRvQLHCMy
	iqQ62uaAF13gdW+G5YMe46rOO9t7lT7fLZqDYDvj/9HsMr6i
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr820490935e9.9.1796305955694;
        Thu, 03 Dec 2026 05:52:35 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm82330095e9.6.2026.12.03.05.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
 alexandre.torgue@foss.st.com, marex@nabladev.com, 
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261201160810.2422466-3-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
Date: Thu, 03 Dec 2026 14:52:29 +0100
Message-Id: <179630594987.3767986.3213089189763552642.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7756; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=Gu9wIce2k64Zp96AwXvTeLoHOEMU57PENjQuTa7+uLk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCJfJnV617urhcsNdovbXc7a8R9yd9Zs+tTdG+IOz6k
 OWShqpTRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbCs5SRYdthBpY5++yTTsss
 S/JjuXTyOu/egBQe5p18wWwHONbzrWFkWOG81qh02/FFUTbWLMnJK8T+qQU3xoY7fZpjePaB6uM
 +fgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> Define a new platform driver that manages clocks implemented by the
> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
> and disabled, but currently only the clocks that are (or will soon be)
> used are defined to be controllable.  The I2C and PCIE clocks marked
> as CRITICAL to prevent their state from ever changing.
> 
> Two registers in an MMIO region manage the state of the clocks.  The
> region is provided via a BAR on one of the PCI functions embedded in
> the TC9564 SoC.
> 
> This driver creates an auxiliary device responsible for managing the
> reset controller implemented within the SoC.  Some common definitions
> are added to <linux/soc/qcom/tc9563.h> to define the interface between
> the clock and the reset driver.
> 
> The clock driver should normally be present whenever the TC9564 PCI
> driver is enabled, so have TC9564_PCI *imply* the clock driver's config
> option, COMMON_CLK_TC9564.
> 
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v4: - The clocks are now separated by type.  A clk_hw pointer is maintained
>       for the PLL; a hw_onecell_data array holds the clk_hw pointers for
>       the fixed rate clocks; and a separate hw_onecell_data array holds
>       clk_hw pointers for the gate clocks.
>     - The reset controller code has been removed from the clock driver
>       and placed in a new source file (found in the next patch).
>     - This clock driver now creates a reset controller auxiliary
>       device, to bind with the separate reset driver.
>     - The clock driver and reset device name are now defined in an
>       existing header file, <linux/soc/qcom/tc9563.h>.  This header
>       is now included by both the clock and reset drivers.  A data
>       structure that describes what is passed from the clock driver
>       to the reset driver via platform data is defined there as well.
>     - The function that creates each clock's name is now called
>       clock_name_alloc() to make it obvious the caller must free
>       the returned pointer.
>     - Calls to clock_name_alloc() now all assign the result to a
>       local variable declared with __free(kfree), so that the
>       returned pointer gets automatically freed.
>     - COMMON_CLK_TC9564 no longer depends on TC9564_PCI, and does
>       not assign a default value.  Instead, TC9564_PCI now *implies*
>       COMMON_CLK_TC9564, meaning no default value is required.
>     - The driver's probe_type is no set to prefer asynchronous probing.
> 
>  MAINTAINERS                     |   1 +
>  drivers/clk/Kconfig             |   8 +
>  drivers/clk/Makefile            |   1 +
>  drivers/clk/clk-tc9564.c        | 401 ++++++++++++++++++++++++++++++++
>  drivers/misc/Kconfig            |   1 +
>  include/linux/soc/qcom/tc9563.h |   9 +
>  6 files changed, 421 insertions(+)
>  create mode 100644 drivers/clk/clk-tc9564.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ed55ac25ac4c..ecede53dd28b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -28338,6 +28338,7 @@ M:	Alex Elder <elder@kernel.org>
>  M:	Daniel Thompson <danielt@kernel.org>
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> +F:	drivers/clk/clk-tc9564.c
>  F:	include/dt-bindings/clock/toshiba,tc9564.h
>  
>  TOSHIBA TC9564 PCI DRIVER
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 37a8e35d4178..457199682b7d 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -185,6 +185,14 @@ config COMMON_CLK_CDCE706
>  	help
>  	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>  
> +config COMMON_CLK_TC9564
> +	tristate "Toshiba TC9564 clock support"
> +	help
> +	  This enables support for the clock controller embedded in the
> +	  Toshiba TC9564 SoC.  It is also required to support the embedded
> +	  reset device, which is represented as an auxiliary device created
> +	  by the clock controller driver.
> +
>  config COMMON_CLK_TPS68470
>  	tristate "Clock Driver for TI TPS68470 PMIC"
>  	depends on I2C
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 52d138d4ffc8..a11a8326d79c 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -111,6 +111,7 @@ obj-$(CONFIG_COMMON_CLK_SI570)		+= clk-si570.o
>  obj-$(CONFIG_COMMON_CLK_SP7021)		+= clk-sp7021.o
>  obj-$(CONFIG_COMMON_CLK_STM32F)		+= clk-stm32f4.o
>  obj-$(CONFIG_COMMON_CLK_STM32H7)	+= clk-stm32h7.o
> +obj-$(CONFIG_COMMON_CLK_TC9564)		+= clk-tc9564.o
>  obj-$(CONFIG_COMMON_CLK_TPS68470)      += clk-tps68470.o
>  obj-$(CONFIG_CLK_TWL6040)		+= clk-twl6040.o
>  obj-$(CONFIG_CLK_TWL)			+= clk-twl.o
> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
> new file mode 100644
> index 000000000000..ec72a0207fd8
> --- /dev/null
> +++ b/drivers/clk/clk-tc9564.c
> @@ -0,0 +1,401 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
> + */
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/bits.h>
> +#include <linux/clk-provider.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/reset-controller.h>
> +#include <linux/slab.h>
> +#include <linux/soc/qcom/tc9563.h>
> +
> +#include <dt-bindings/clock/toshiba,tc9564.h>
> +
> +/*
> + * Two registers implement the bits that control whether our clocks are
> + * enabled.  These offsets are relative to the address space defined in
> + * devicetree.
> + */
> +#define CLOCK0_OFFSET	0x0
> +#define CLOCK1_OFFSET	0x8
> +
> +/* This struct just allows two structures to be allocated/freed together */
> +struct reset_aux {
> +	struct auxiliary_device adev;
> +	struct tc9564_aux_data aux_data;
> +};
> +
> +/*
> + * A PLL driven by a 25 MHz input oscillator provides a clock source to
> + * the chip.  A set of fixed rate clocks is derived from the PLL, and a
> + * set of gate clocks are children of the fixed rate clocks.
> + */
> +struct tc9564_clock {
> +	void __iomem *ioaddr;	/* Mapped clock/reset registers */
> +	spinlock_t lock;	/* Protects reset register updates */

Leftover from v3: the lock is never initialised nor used, and the reset
registers are handled by the reset driver, which has its own lock.
Please remove it.

> +	struct clk_hw *pll_hw;
> +	struct clk_hw_onecell_data *fixed_data;
> +	struct clk_hw_onecell_data *gate_data;
> +};
> +
> +/* Indexes into the fixed_init[] array */
> +enum fixed_clock {
> +	TC9564_CLK_62_5M,
> +	TC9564_CLK_125M,
> +	TC9564_CLK_250M,
> +	TC9564_CLK_312_5M,
> +};
> +
> +struct fixed_init {
> +	const char *name;
> +	unsigned int div;	/* Rate is PLL rate divided by this */
> +};
> +
> +struct gate_init {
> +	const char *name;
> +	enum fixed_clock parent;
> +	u8 offset;		/* Control register offset (0x0 or 0x8) */
> +	u8 bit;			/* Bit in the control register (0-31) */
> +	bool critical;
> +};
> +
> +static const struct fixed_init fixed_init[] = {
> +	[TC9564_CLK_312_5M] = {
> +		.name = "312.5MHz",
> +		.div = 4,
> +	},
> +	[TC9564_CLK_250M] = {
> +		.name = "250MHz",
> +		.div = 5,
> +	},
> +	[TC9564_CLK_125M] = {
> +		.name = "125MHz",
> +		.div = 10,
> +	},
> +	[TC9564_CLK_62_5M] = {
> +		.name = "62.5MHz",
> +		.div = 20,

I've already commented on way to make a onecell here
If you need to iterate per type, keep those table
just add
		.id = <TC9564_WHATEVER_IT_IS_DT_BINDINGS>

and fill the right index of the provider table with it

-- 
Jerome

