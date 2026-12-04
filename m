Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413500;
	b=b3uokpZCr5RW6UZBiQU0P+wrEfsP0K35lh2x2nHFvemQmXAutbPMaD3OA+dk0IG0qGn3
	 FYm5SfCROMYOMsnKO4BJb+DLAaUywJDJdNASKMSVwjk3AbSiWTq7YpB4yIHmFpS8Fk+qa
	 7TVmWrL42XXlaQVoy1/LMFgOINrNR6GOl0AsPY02X4KASLpvlUh1Ftb4JG7QBMxg+tSMW
	 bzNx1PdnDFMYu6MpAzBFyw9Sv+4Mwem7LZWlhD45SYDgCtuersX3dBaJezf5tNwQyCYFK
	 /U/5yQ+1iSIGdl4q3tZSm7XR9NPLHuY5W+qRFr2JQLgfbG6jdVSlNJGNwWxEjXMz3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=LU2rZdmRJVuxeDSYlJRlCaErbksy4B6GCzoBAwRLxqY=;
	b=aI6wf+hFSeE7y116PFAttVmf+K5LFg0m9id+MDvA1p1MdWXXiWvdkGtHvrsxw2xUtI1r
	 7l5jjxRlx8E192imFRShTpISbXzjPzgCcbwPnLkgT7Uc5vo7annzUCcWjQy9xwNabUM2u
	 CE+KZ3mPU9HlXVAmT4vkwkuTam/bO7K0GSBgsnAUHE31TgAUHUtyprmS8Em2BLVSAYVyM
	 Ae3agQRyJx97le5ZCrXHQGUo+EAV4/3TAbzCLsxm890T6CvThhHaRVCvSoWg9gfRiLahj
	 yZHNJt5kSQJP/UcTfyoaGl+4SIxpFry7112WwuHZT+bAdGSm8pKfIHPBbox39merWdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg8Mv1TM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286B7606A32C;
	Fri,  4 Dec 2026 19:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eg8Mv1TM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B3B1F00A11;
	Fri,  4 Dec 2026 19:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413499;
	bh=LU2rZdmRJVuxeDSYlJRlCaErbksy4B6GCzoBAwRLxqY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=eg8Mv1TMbexhXvt/XC/kiL7U1BhiU+yNHwdrkgNhHyuY90cN1s0YT1oyu5YNSW0K7
	 gIrEK9nCmJcwDI5M6cYZIui0KbPL7fmK9iu1FA/Ff6ThEreTjUEzkjBAOn+aoSjpH5
	 c75E/8DwhTgxngdfZ/7hRhzaXXF4n1PGwON8tqx39DBbYLQkPlmhIPTRAG8wi62+xk
	 3twYyM7FnT4gAvu0AjfY5c4nB0ngQNhfMH7gB+kE2jhTQSaGXteQsXZ7ZuaQouFKOO
	 5vsnPS6mZYMiCfSsnafJtFwxQinnNg6+AGXkFYSmFy5Nof/MNKE8q1Q7kwjrEsqczc
	 N3wvCOS9Jt2hw==
From: Thomas Gleixner <tglx@kernel.org>
To: Nicolai Buchwitz <nb@tipi-net.de>, Radu Rendec <radu@rendec.net>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Florian Fainelli
 <florian.fainelli@broadcom.com>, Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Stanimir Varbanov
 <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Jonathan Bell
 <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, Nicolai
 Buchwitz <nb@tipi-net.de>
Subject: Re: [PATCH 2/3] irqchip/bcm2712-mip: Support multiple MSI ranges
In-Reply-To: <20261202-nb-bcm2712-mip-msi-ranges-v1-2-eb3db393f2e2@tipi-net.de>
References: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
 <20261202-nb-bcm2712-mip-msi-ranges-v1-2-eb3db393f2e2@tipi-net.de>
Date: Fri, 04 Dec 2026 20:44:56 +0100
Message-ID: <87cxrgn83r.ffs@fw13>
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

On Wed, Dec 02 2026 at 11:12, Nicolai Buchwitz wrote:
>  /**
>   * struct mip_priv - MSI-X interrupt controller data
>   * @lock:	Used to protect bitmap alloc/free
>   * @base:	Base address of MMIO area
>   * @msg_addr:	PCIe MSI-X address
> - * @msi_base:	MSI base
> + * @parent_irqs:	GIC SPI numbers indexed by MIP message data

Please realign these entries so they are all tabular.

>   * @num_msis:	Count of MSIs
>   * @msi_offset:	MSI offset
>   * @bitmap:	A bitmap for hwirqs

> @@ -96,7 +97,7 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
>  {
>  	struct mip_priv *mip = domain->host_data;
>  	struct irq_fwspec fwspec = {0};
> -	unsigned int hwirq, i;
> +	unsigned int hwirq, i, allocated = 0;

Reverse fir tree order. See

  https://docs.kernel.org/process/maintainer-tip.html

>  	struct irq_data *irqd;
>  	int irq, ret;
>  
> @@ -104,21 +105,24 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
>  	if (irq < 0)
>  		return irq;
>  
> -	hwirq = irq + mip->msi_offset;
> +	hwirq = irq;
>  
>  	fwspec.fwnode = domain->parent->fwnode;
>  	fwspec.param_count = 3;
>  	fwspec.param[0] = 0;
> -	fwspec.param[1] = hwirq + mip->msi_base;
>  	fwspec.param[2] = IRQ_TYPE_EDGE_RISING;
>  
> -	ret = irq_domain_alloc_irqs_parent(domain, virq, nr_irqs, &fwspec);
> -	if (ret)
> -		goto err_free_hwirq;
> -
>  	for (i = 0; i < nr_irqs; i++) {
> +		fwspec.param[1] = mip->parent_irqs[hwirq + i];
> +		ret = irq_domain_alloc_irqs_parent(domain, virq + i, 1, &fwspec);
> +		if (ret)
> +			goto err_free;
> +		allocated++;
> +
>  		irqd = irq_domain_get_irq_data(domain->parent, virq + i);
> -		irqd->chip->irq_set_type(irqd, IRQ_TYPE_EDGE_RISING);
> +		ret = irqd->chip->irq_set_type(irqd, IRQ_TYPE_EDGE_RISING);
> +		if (ret)
> +			goto err_free;
>  
>  		ret = irq_domain_set_hwirq_and_chip(domain, virq + i, hwirq + i,
>  						    &mip_middle_irq_chip, mip);
> @@ -133,8 +137,8 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
>  	return 0;
>  
>  err_free:
> -	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
> -err_free_hwirq:
> +	if (allocated)
> +		irq_domain_free_irqs_parent(domain, virq, allocated);
>  	mip_free_hwirq(mip, irq, nr_irqs);
>  	return ret;
>  }
> @@ -152,7 +156,7 @@ static void mip_middle_domain_free(struct irq_domain *domain, unsigned int virq,
>  	mip = irq_data_get_irq_chip_data(irqd);
>  	hwirq = irqd_to_hwirq(irqd);
>  	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
> -	mip_free_hwirq(mip, hwirq - mip->msi_offset, nr_irqs);
> +	mip_free_hwirq(mip, hwirq, nr_irqs);
>  }
>  
>  static const struct irq_domain_ops mip_middle_domain_ops = {
> @@ -185,7 +189,7 @@ static int mip_init_domains(struct mip_priv *mip, struct device_node *np)
>  		.fwnode		= of_fwnode_handle(np),
>  		.ops		= &mip_middle_domain_ops,
>  		.host_data	= mip,
> -		.size		= mip->num_msis,
> +		.size		= MIP_NUM_IRQS,
>  		.parent		= mip->parent,
>  		.dev		= mip->dev,
>  	};
> @@ -209,32 +213,59 @@ static int mip_init_domains(struct mip_priv *mip, struct device_node *np)
>  static int mip_parse_dt(struct mip_priv *mip, struct device_node *np)
>  {
>  	struct of_phandle_args args;
> +	struct irq_domain *parent;
> +	u32 first, span, i, cells;
>  	u64 size;
> -	int ret;
> +	int ret, count, range;

Please declare the variables which are only used in the for() loop in
that scope and not here.
  
>  	ret = of_property_read_u32(np, "brcm,msi-offset", &mip->msi_offset);
>  	if (ret)
>  		mip->msi_offset = 0;
> -
> -	ret = of_parse_phandle_with_args(np, "msi-ranges", "#interrupt-cells",
> -					 0, &args);
> -	if (ret)
> -		return ret;
> -
> -	ret = of_property_read_u32_index(np, "msi-ranges", args.args_count + 1,
> -					 &mip->num_msis);
> -	if (ret)
> -		goto err_put;
> +	if (mip->msi_offset >= MIP_NUM_IRQS)
> +		return -EINVAL;
>  
>  	ret = of_property_read_reg(np, 1, &mip->msg_addr, &size);
>  	if (ret)
> -		goto err_put;
> +		return ret;
>  
> -	mip->msi_base = args.args[1];
> +	/* <&gic type spi flags span> per range */
> +	count = of_property_count_u32_elems(np, "msi-ranges");
> +	if (count <= 0 || count % 5)
> +		return -EINVAL;
> +	if (count > 5 && of_property_present(np, "brcm,msi-offset"))
> +		return -EINVAL;
> +
> +	first = mip->msi_offset;
> +	for (range = 0; range < count / 5; range++) {

  for (int range = 0; ....

> +		ret = of_parse_phandle_with_fixed_args(np, "msi-ranges", 4,
> +						       range, &args);
> +		if (ret)
> +			return ret;
>  
> -	mip->parent = irq_find_host(args.np);
> -	if (!mip->parent)
> +		ret = of_property_read_u32(args.np, "#interrupt-cells", &cells);
> +		if (ret)
> +			goto err_put;
>  		ret = -EINVAL;
> +		span = args.args[3];
> +		if (cells != 3 || args.args[0] != 0 ||
> +		    args.args[2] != IRQ_TYPE_EDGE_RISING ||
> +		    !span || span > MIP_NUM_IRQS - first)
> +			goto err_put;
> +

You have 100 characters. Please make it use of them


> +		parent = irq_find_host(args.np);
> +		if (!parent || (mip->parent && parent != mip->parent))
> +			goto err_put;
> +		mip->parent = parent;
> +
> +		/* The legacy offset shifts the SPI as well as the message data */
> +		for (i = 0; i < span; i++)
> +			mip->parent_irqs[first + i] = args.args[1] +
> +						    mip->msi_offset + i;

See bracket rules in documentation.

> +		first += span;
> +		of_node_put(args.np);
> +	}
> +	mip->num_msis = first - mip->msi_offset;
> +	return 0;
>  
>  err_put:
>  	of_node_put(args.np);
> @@ -264,18 +295,20 @@ static int mip_msi_probe(struct platform_device *pdev, struct device_node *paren
>  		goto err_priv;
>  	}
>  
> -	mip->bitmap = bitmap_zalloc(mip->num_msis, GFP_KERNEL);
> +	mip->bitmap = bitmap_alloc(MIP_NUM_IRQS, GFP_KERNEL);
>  	if (!mip->bitmap) {
>  		ret = -ENOMEM;
>  		goto err_base;
>  	}
> +	bitmap_fill(mip->bitmap, MIP_NUM_IRQS);
> +	bitmap_clear(mip->bitmap, mip->msi_offset, mip->num_msis);

That want's a comment.

