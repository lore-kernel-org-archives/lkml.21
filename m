Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384696;
	b=VugNqxRogSlU8mwDiszRlVhknpTYdQmwZGQaf9avbObwa/OHR6IQMzEd0OgM9HKrDsO5
	 aYu8R7IoJ+bnRZxq8AIVPH+hvTvpQ2PE7F6OLQhniPi0hWSi7myVABMNsNfs7Er7puySY
	 T+ed2FZI0HIVET8DuscNxPju+fZhc9gNLpbKae47uZzuzReqSbtM+9yR5RNhmf9wphuhc
	 VOsAZhyVl/k1RYNd6t2xoQyc3MA4Bdg6or45JS1BUdE3gVNSLdLQhj5xYoZe+eSVPx1iK
	 /oiGj8bOeQSH3eKcG64L7GmtmMT8wQ+xnNBqHWImhlFkcpSTy1TSZdF0IF8aL84X7zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384696;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aJpsxJtLmJQ1t5ISZNBI/tJB5lfF4votenB/JzjkAMI=;
	b=A6lShiJxoGZ5I5wN8ZQ1OmDmX+itgGcSj5NLt+VAP1FyGEpDhvWPsyTUKrwjI2wUhSOQ
	 j9NBLpb8At20nExex1smyORLqgqxPaV/ZHYaed6/+1k9yGpXpov3TAqdrJqws8oPSAfWV
	 1EkB1c8OGXl10rFsVkCD0P8r0fjWpYS6iwE28MMLE9P2C+ijNuQ4PK5h13PppozjuMisX
	 l6EOLuWUR3uOfmts/RtQscpA57K1oWFP+5jQ3UvpFYWlsELl2I4/SLZGr/NgrQbkjeaws
	 dN55JnOiMDc5c+EYPjMFNlvSoums0/ekVn/26S+lSiOTRbSUwyEsw5BDbmEgIh0xKKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip4tdjMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ABA606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ip4tdjMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DDFE1F00897;
	Fri,  4 Dec 2026 11:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384696;
	bh=aJpsxJtLmJQ1t5ISZNBI/tJB5lfF4votenB/JzjkAMI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ip4tdjMXzZlZjTpAkiWnsNvavgxt5Hws+fOiP8AmHuntm1B9fQpiTSLvvExD2GBU/
	 Bv+YAZd3WXBX1lRcfUFI6bUA9lJaxofmoMdEs+LPyMObWTXBnsfILMexc0GAI0jfxT
	 F+enRysOSLk/vFrZlBGfPiaHPxeMQ1O4clWgAB5L5AhehpeS8Wc1d/rE811CWGsJgV
	 TuvoScuZCsVTvSwvuTyqs2y/qroM3cTpne+j60gIhCe6x1nMIFTKeA0OJuFHqPQ6N1
	 4M7cpsE/t5Qc0aqFmb4dxYWSa2sn8cXORkLpMQXLtZMS5jNdY3QMbt/w5DPUHxwOqg
	 SQc48V6Vs6AmQ==
Date: Fri, 4 Dec 2026 12:44:52 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Zenghui Yu <yuzenghui@huawei.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	maz@kernel.org, tglx@kernel.org, radu@rendec.net,
	wangzhigang17@huawei.com
Subject: Re: [PATCH] irqchip/gic-v5: Replace the dead linear IST ID cap with
 a build-time check
Message-ID: <axKntDfq9JDCtyFg@red-moon>
References: <20261204092042.1457-1-yuzenghui@huawei.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204092042.1457-1-yuzenghui@huawei.com>

On Fri, Dec 04, 2026 at 05:20:42PM +0800, Zenghui Yu wrote:
> gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
> within the kmalloc() limit. It is broken in two ways:
> 
> (a) It adds @istsz instead of subtracting it when computing the ID bits;
> 
> (b) and it only updates its local lpi_id_bits, so the caller keeps using
>     the original, uncapped value when publishing the LPI ID space
>     (gicv5_init_lpis()).

Bah. See below. Thank you for spotting it and fixing it.

> The branch is dead code, though. With the current LPI_ID_BITS_LINEAR (12),

Yep, that's a symptom of how useless the current check is, (a) and (b) are
the obvious consequences.

> a linear IST is used with at most 14 LPI ID bits. On 1-level-only HW,
> lpi_id_bits is at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS), and
> MIN_LPI_ID_BITS is at most 14 as per the specification. On 2-level-capable
> HW, a linear table is used only when lpi_id_bits fits in
> ((10-ISTSZ) + (2*L2SZ)), which is at most 14 as well. A table with 14 LPI
> ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
> with 4K pages and larger with 16K/64K pages.
> 
> Rather than fixing the dead code, remove the cap and add a build-time
> assertion: the maximum possible linear table, derived from
> GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
> KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
> page/MAX_ORDER configuration that would make the table too large.
> 
> Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> ---
>  drivers/irqchip/irq-gic-v5-irs.c   | 46 +++++++++++++++++-------------
>  include/linux/irqchip/arm-gic-v5.h |  2 ++
>  2 files changed, 28 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
> index 9d60f474aa4f..79176a9a7c2f 100644
> --- a/drivers/irqchip/irq-gic-v5-irs.c
> +++ b/drivers/irqchip/irq-gic-v5-irs.c
> @@ -7,7 +7,6 @@
>  
>  #include <linux/acpi.h>
>  #include <linux/kmemleak.h>
> -#include <linux/log2.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  
> @@ -16,11 +15,32 @@
>  
>  /*
>   * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> - * table. Systems supporting only a 1-level IST table aren't expected
> - * to require more than 2^12 LPIs. Tweak as required.
> + * table. Such systems aren't expected to require more than 2^12 LPIs.
> + * Tweak as required; raising it above 14 also raises the size bound
> + * checked below.

Nit: 14 seems to come out of thin air. Maybe we can move the two defines
below together with the single comment (very clear) that you wrote below
explaining the reasoning as a whole.

>   */
>  #define LPI_ID_BITS_LINEAR		12
>  
> +/*
> + * Upper bound of LPI ID bits used by a linear IST.
> + *
> + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
> + * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
> + * bits; MIN_LPI_ID_BITS is at most 14 as per the architecture. On
> + * hardware with 2-level IST support, it uses a linear table only when
> + * ((10-ISTSZ) + (2*L2SZ)) covers the ID space, which is at most 14 as
> + * well.
> + *
> + * LPI_ID_BITS_LINEAR may ask for more than 14; the assertion makes sure
> + * the maximum possible table fits in one kmalloc() chunk.
> + */
> +#define GICV5_IRS_LINEAR_MAX_ID_BITS	\
> +	((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)
> +
> +static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
> +		  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
> +	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");

Nit: if I really had to be picky this caters for the worst case where
MIN_LPI_ID_BITS is at its max level and so is ISTSZ, which I don't necessarily
expect but this patch makes sense to me, certainly more than current code.

Thanks,
Lorenzo
