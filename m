Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784908;
	b=j3lwfkN3cER7Xky3Zbs9mj7A7WBwBAXtUBt9loc+4yg0t8Ygo8aRjH0PCgUhlQ85tuNi
	 yOKhOlJx64wunH9HBhfn5FkP4MnwgPAKtgSAQXeG5sl7Dlnq6hr5cpl5vxbThfh/nE8I5
	 6m4X4tGLOVYlyUTlBhUfEzw0Ra+EdSY/RaHZb+TIJi1mjo0jmLcSF6umsI4MchlHVcUiz
	 fNe+19Psnlx4GUYYdjGZriR8ddQVC8IRG7Hu6Kk9RbIYZlD9szTh+aSWnHFDXQmejq6lf
	 i7yLoqsTkZ5Wxqp5fgqMbH/kUR24heJyC6stD7dVy/SgtdLkRl8iZbJxdyLsf5Wii8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784908;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kIsItR6dJM46xZ9DzQ5gW7xOu/VW7NBurci2t9dAa3U=;
	b=C6+Y8dCtj4vUCSO39/yTyTMxaACRPCkGEneQh4xHvzIaYfOZgOd7CZUeYS0kJj9WaGee
	 GutPAHh7zyLPfc0Mmu/uwmNtxQzB9BuuLmXLRK0pFZLSW65bhWNRTPGtDxqkwym19MOzK
	 z2/iSp4Vb9HjqbfsgFEbvjckNhbkfaHjHn6uywMWeX4T7fmF2nTqDaephXQ+SZwAplXWh
	 RjENlM7dtPXhLbbtDExyXfMunEYuquYrJraQ2lI5gjct7h950q+S4rScWxNzKv7OkaXiI
	 OKqHoYR8OrgCd/CguPJqoaSdaWUZ5JG/WDkpaOZF2L2gWzf19OyH6KnZiBSfWCIxDyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="g/oMs9+o";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA43606A31D;
	Wed,  9 Dec 2026 02:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=g/oMs9+o
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 988C640E0268;
	Wed,  9 Dec 2026 02:55:05 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id LM4m2IKb0vu5; Wed,  9 Dec 2026 02:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796784902; bh=kIsItR6dJM46xZ9DzQ5gW7xOu/VW7NBurci2t9dAa3U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=g/oMs9+oVCtBJDGUMdmh9QJF/+zxsGuIAOkZbFoG2GLe7Cq2wZjQKR/bG1TCEkQpm
	 OC7S5nHkGCqxDbbtacb62041PnlnVUIZTZzUfC8AIzqWJb+KGFlEdWeYV0uKd7DCQ9
	 2gE7ClmcxUFWy5QtTHLe3PmhhXUVcXaQaJBYe5OkgndEVVsiiSlVg2BmHkzCRjky6A
	 4gCNJthZ/JS5WTmSV4AChvlQzExQFlxA5aY3hlCDdau77oRMhPT9PHKtwQJ/5uPpP+
	 hZtXS+xZ6q/c36hoiz3WpXFIRZuRS6clfKOEhz3nF+tHKy0IzwOkdyJ/fmynI9vpQA
	 nUwrnzUPCjgUp7XD4oR2HIHCXEHrLf/K0be4uTyRHYNsMlLfiksiXjhN93GH9oMp+l
	 MyDf+48/TXdUwOw6A1nyvNfbmG/cjmEEg2JUjL1FWfD0VBocjHrpu2X8EtvB3ULy+z
	 KFAgTMr8njy0D+vMxQqZlc+8MJfcKPeAO+Xv+ixCSSINOAN/kbUnYRIBUHhTyHuyTq
	 rEjMxumLX/djQ8GtO1y1J8DVHjhVjJpVvNEG6jNDUQhdXrXnMq9pXe2JkJsYIwll3A
	 dB7pUuaupSlnLFqH3dhG1kQ8naRjsbM8R0UHi0iVbvJ/CLRv7VveO2i7DPo5x3eLk+
	 I2ezqzJMTlhuuudLHbEqviAI=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 7EF0D40E020D;
	Wed,  9 Dec 2026 02:54:46 +0000 (UTC)
Date: Tue, 8 Dec 2026 18:54:42 -0800
From: Borislav Petkov <bp@alien8.de>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Tony Luck <tony.luck@intel.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-edac@vger.kernel.org,
	devicetree@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v9 2/3] EDAC/cadence: Add Cadence DDR EDAC driver
Message-ID: <20261209025442.GDaxjC8rnUxiNah-KY@fat_crate.local>
References: <20261120-paul-v7-3-rc1-edac-v9-0-470f2e6928cd@bootlin.com>
 <20261120-paul-v7-3-rc1-edac-v9-2-470f2e6928cd@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261120-paul-v7-3-rc1-edac-v9-2-470f2e6928cd@bootlin.com>

On Fri, Nov 20, 2026 at 05:08:35PM +0100, Paul Louvel wrote:
> diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
> index 63f263c4263d..84a3c2ce6fe2 100644
> --- a/drivers/edac/Kconfig
> +++ b/drivers/edac/Kconfig
> @@ -515,6 +515,16 @@ config EDAC_QCOM
>  	  For debugging issues having to do with stability and overall system
>  	  health, you should probably say 'Y' here.
>  
> +config EDAC_CADENCE
> +	tristate "Cadence EDAC Controller"

s/EDAC/Memory/

These are all EDAC.

> +	depends on HAS_IOMEM && OF
> +	depends on ARCH_RZN1 || COMPILE_TEST
> +	help
> +	  Support for error detection and correction on RZN1x SoCs. ECC must be
> +	  configured by the bootloader.
> +	  The controller supports single bit error correction, double bit error
> +	  detection.
> +
>  config EDAC_ASPEED
>  	tristate "Aspeed AST BMC SoC"
>  	depends on ARCH_ASPEED
> diff --git a/drivers/edac/Makefile b/drivers/edac/Makefile
> index 4020ea60738a..f8f02fb442e1 100644
> --- a/drivers/edac/Makefile
> +++ b/drivers/edac/Makefile
> @@ -94,3 +94,4 @@ obj-$(CONFIG_EDAC_LOONGSON)		+= loongson_edac.o
>  obj-$(CONFIG_EDAC_VERSALNET)		+= versalnet_edac.o
>  obj-$(CONFIG_EDAC_CORTEX_A72)		+= a72_edac.o
>  obj-$(CONFIG_EDAC_DUMMY)		+= dummy_edac.o
> +obj-$(CONFIG_EDAC_CADENCE)		+= cadence_edac.o
> diff --git a/drivers/edac/cadence_edac.c b/drivers/edac/cadence_edac.c
> new file mode 100644
> index 000000000000..306d5422768c
> --- /dev/null
> +++ b/drivers/edac/cadence_edac.c
> @@ -0,0 +1,388 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright 2015 Renesas Electronics Europe Ltd.
> + * Copyright 2026 Bootlin
> + *
> + * Based on highbank EDAC driver:
> + *
> + * Copyright 2011-2012 Calxeda, Inc.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/edac.h>
> +#include <linux/interrupt.h>
> +#include <linux/mm.h>

Last time you said this one is not needed...

> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/of_address.h>
> +#include <linux/platform_device.h>
> +#include <linux/spinlock.h>
> +#include <linux/string.h>

... and this one too.

What happened?

> +static irqreturn_t cdns_mc_err_handler(int irq, void *dev_id)

Last time I said:

"For all privately used struct names and static functions, drop the "cdns_"
namespace prefix - it is not necessary."

What happened?

I'm going to stop reviewing now until you go over all my review comments from last
time:

https://lore.kernel.org/r/20261007021142.GAasWqXsuPpjYUIYIv@fat_crate.local

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
