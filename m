Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139801;
	b=ao6UKirv+Fd246teRdKISdrpxEzG9qygw8HemZe3fiH4NW/7DJ0t74qTu2LQ0dHYDK87
	 w9USEIStIvSplAo7fJgB3gZ4DD6tqxfjVdWsNbMpJ6b2/0m4eUcWy3nOKoBfzxRAl+nrI
	 C7s7OwSsQ7NZ91iK9Dx5xeEOzwt7mI754v89E+LVfpMtD0JOEZgcc2/3SGj4tjPbzYq8g
	 Nrrlw0Nc/gnRHZaQgVmWvUPqUk+VAf8xHsrBawnX02yx5BNKkwRZJukmXkViNqppLtzVf
	 TkT5EPhu6x2xs0lFLtvC972ekb0ta662/fivgON5TTZsXqEY6z9y2OodiNeyd1aT1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=RAmkK53T6utPpBXTP1pR2L7DkoOT8sjFtmnp406NURs=;
	b=jPzsY84Fbb2pRLNfO6JcLNv+e+0sHNtMV+88Nxn8kKzklllbV/KxXSSmMM1G+V2oAyAu
	 q4rBiwQ3gZXZk7VXmTZvo6epjc2/ICgEYNWSfYfukMdFkcLYwlTEO6sBD5HkO5uWk6m3X
	 6WN/C5oj5ZDrAMXAJDzV0+w8NuuFV/iLGH0NRQg0/inwe01K5a3IGeQDmJ/tZA60ibBYu
	 ZWGft0/I15n576DyFF5Dt3t8RJA55fVWrSfE9K/iWLD4aqwDg9RdL+3l9HmU3KtVHioTh
	 34IaeZanT7dLf+5iKIj1CgWqYMAaxpM7NqAQP2gULSeYUue+QyV1WcPkDfwM58rnE9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCFslBoi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C71606A31A;
	Tue,  1 Dec 2026 15:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCFslBoi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33A221F000C1;
	Tue,  1 Dec 2026 15:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139801;
	bh=RAmkK53T6utPpBXTP1pR2L7DkoOT8sjFtmnp406NURs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=MCFslBoiJm4LuOXrwGRyhtTtCiWZvyVZ00LfKpEzNK4LBKx+Z7NLCexHTmZWhrvg0
	 4eLZesEUO494i7ECbZu9zD4Nn8ZEId+b5K1HUe450aJnTw/jNgWdsp0ruuriYx5VMi
	 x6HhoDJKd+WtaMHy4yKTdaD/4ni/3lLXO2z820y+yJQUFgQMDd8h1x2NqL/BvwTECN
	 33S+NbmSWhhbYJGWBqwmS9pmX2C5nguIdE6yezXDG802XLNZO17+PR75WRaSmSXpND
	 oXbEkA0CUYq/Pv/JJHVmyyDklfBjr0IulRNVg9rewOnnW5Jjt75xVCX63Ymlf6r53E
	 iWvnYz1M6lZuQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu
 Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Alexandre Mergnat <amergnat@baylibre.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
In-Reply-To: <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com>
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com>
Date: Tue, 01 Dec 2026 16:43:18 +0100
Message-ID: <87pkvlovl5.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Nov 17 2026 at 17:31, Alexandre Mergnat wrote:
> @@ -866,4 +866,15 @@ config IRQCHIP_XILINX_SMMU_CSR
>  	  ZynqMP-class platforms where a vendor CSR block mediates SMMU
>  	  interrupts.
>  
> +config MTK_SMMU_WP
> +	bool "MediaTek SMMU wrapper interrupt controller"
> +	depends on (ARCH_MEDIATEK && ARM64) || COMPILE_TEST
> +	default ARCH_MEDIATEK && ARM64
> +	select IRQ_DOMAIN
> +	help
> +	  Support for the wrapper block that MediaTek integrates
> +	  with the multimedia SMMUv3 of MT8196.
> +	  The interrupts of that SMMU do not work without this
> +	  driver.

Please put this next to the existing MTK entry.

> +static void mtk_smmu_wp_ack_source(struct mtk_smmu_wp *wp, unsigned int src)
> +{
> +	writel_relaxed(BIT(src), wp->base + MTK_SMMU_WP_IRQ_ACK);
> +	/* Flush the posted ACK before the SMMU is read */
> +	readl(wp->base + MTK_SMMU_WP_IRQ_STA);
> +}
> +
> +static void mtk_smmu_wp_irq_ack(struct irq_data *d)
> +{
> +	mtk_smmu_wp_ack_source(irq_data_get_irq_chip_data(d), d->hwirq);
> +}
> +
> +static const struct irq_chip mtk_smmu_wp_chip = {
> +	.name		= "mtk-smmu-wp",
> +	.irq_ack	= mtk_smmu_wp_irq_ack,
> +};

How are interrupts in this domain masked?

> +static void mtk_smmu_wp_handler(struct irq_desc *desc)
> +{
> +	struct mtk_smmu_wp *wp = irq_desc_get_handler_data(desc);
> +	struct irq_chip *chip = irq_desc_get_chip(desc);
> +	unsigned long pending;
> +	unsigned int src;
> +
> +	chained_irq_enter(chip, desc);

	guard_chained_irq()

> +	pending = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_STA);
> +	for_each_set_bit(src, &pending, MTK_SMMU_WP_NR_IRQS) {
> +		if (generic_handle_domain_irq(wp->domain, src)) {
> +			/* Release an unused source, which would hold the line */
> +			mtk_smmu_wp_ack_source(wp, src);
> +			dev_warn_ratelimited(wp->dev, "unexpected source %u\n", src);
> +		}
> +	}
> +
> +	chained_irq_exit(chip, desc);
> +}

Thanks,

        tglx
