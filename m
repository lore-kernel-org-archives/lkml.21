Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140276;
	b=4Y+t2y7A6AwFgtfR56xru9E+3Va93aYpwgiLAas7PW+b7V6elah52gJY/vDEw/M3I5S2
	 HdcUOeCvL686+V05NvHRGU8T4dQKEPH1mwxYU7QZbGEiPdYYMIZK8rY7c3Xfb27Q/rEn0
	 PypQadze6irc9Z5qvDLzTVzULGf6fHf3m9p39jhtVE/YliVCcyzB5eXFF+pqY3SfwsOGO
	 PtnMHmb1AMVQ9+u8O5Ni8gjQ6k/jdpkTnJqgSYMEKq3k1bpfE3SnrYXcHnn5U5MA3C624
	 vC2WmgcVA9twNHOw1/343iauTJPY2yx7b6poCsHtphYZ13gG8mwJkjJDlt4IU0OxVOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=mizxMracGmStkxn78hFoH2Qo0ftl9rikJRv5qqulYks=;
	b=ewfVUKYnBKdO7rBntubXX5432m4lrzYEzdmS2AQzrhX3F6ZN3OdCJsgJgtIoPoFYwq7Q
	 GkFOo8LvnUgcZ2UatPvZkFsJisC53FRYaLD7LFtnTs8L/6/0TFCM+dkTVaKoxaPXvXRXF
	 tjDMMIRCFTQPN2mJX5ijFQsP/v9rmAdxlXZcis5i88CSLyNgzF3OLnTNsIzIE10qN8ZZ2
	 So9uVncG5W0MnLB2LId3Wplgeq8Gc27Txk0mULLaP1MR5yAnFs0uYIcBDN6Jjkv6ieLbr
	 +aZDX/yNsBM0Il/ExnDLSe9v1PNafV7vss69yOWaPkbv6i0mV0DXMeN52S4nVDAwQew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ac+ApwsN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE57606A31A;
	Tue,  1 Dec 2026 15:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ac+ApwsN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285181F00893;
	Tue,  1 Dec 2026 15:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796140276;
	bh=mizxMracGmStkxn78hFoH2Qo0ftl9rikJRv5qqulYks=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ac+ApwsNwTHPpLrHUPFs3gtYku/fsTVgEQMQFP2KxBgt3+FB2dX8xyTqFHHsOM+/x
	 VgABSH1sPYNTp48jL56YrjLRkeCPri6OeU+dN7GuA9CNbYqw9L+/zn+X0+IXpp93uJ
	 5oXhvWJG7k9We1/dHJGfYovstZ5P+zVovqFfxhzrbIZfRNqp18Gg6Jxp/MJue+jdLh
	 maVwjUklmUV/sBhIhO+1NQAAuGxsRgandjh0w791nfxG2ix5nSnINSEwdAJiiGl4mM
	 Vny4sYPXfDIgefyY4O+S4Jcl6GwU7fJuN8InyFiumCXvYrb65M1e72AHpQddJzBgOR
	 4vVUstGCevhGg==
From: Thomas Gleixner <tglx@kernel.org>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>,
 Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Fil Dunsky <filipp.dunsky@gmail.com>
Subject: Re: [PATCH v4 2/2] irqchip: Add Cortina Systems CS75xx peripheral
 interrupt controller
In-Reply-To: <20261117-cs75xx-intc-v4-2-0a678f35e5f3@gmail.com>
References: <20261117-cs75xx-intc-v4-0-0a678f35e5f3@gmail.com>
 <20261117-cs75xx-intc-v4-2-0a678f35e5f3@gmail.com>
Date: Tue, 01 Dec 2026 16:51:12 +0100
Message-ID: <87mrqpov7z.ffs@fw13>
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

On Tue, Nov 17 2026 at 23:29, Fil Dunsky via wrote:
> +static void cs75xx_intc_handler(struct irq_desc *desc)
> +{
> +	struct irq_domain *domain = irq_desc_get_handler_data(desc);
> +	struct irq_chip *chip = irq_desc_get_chip(desc);
> +	struct irq_chip_generic *gc;
> +	unsigned long pending;
> +	unsigned int hwirq;
> +
> +	gc = irq_get_domain_generic_chip(domain, 0);
> +	chained_irq_enter(chip, desc);

        guard_chained_irq()

> +	pending = readl(gc->reg_base + CS75XX_INTC_STATUS) & gc->mask_cache;
> +	for_each_set_bit(hwirq, &pending, CS75XX_INTC_NR_IRQS)
> +		generic_handle_domain_irq(domain, hwirq);
> +
> +	chained_irq_exit(chip, desc);
> +}
> +
> +static int __init cs75xx_intc_init(struct device_node *np, struct device_node *parent)
> +{
> +	struct irq_chip_generic *gc;
> +	struct irq_domain *domain;
> +	void __iomem *base;
> +	int parent_irq;
> +	int ret;

        int ret, parent_irq;

> +	base = of_io_request_and_map(np, 0, of_node_full_name(np));
> +	if (IS_ERR(base)) {
> +		pr_err("%pOF: unable to map registers\n", np);
> +		return PTR_ERR(base);
> +	}
> +
> +	/* Mask everything before the chained handler is installed */
> +	writel(0, base + CS75XX_INTC_ENABLE);
> +
> +	parent_irq = irq_of_parse_and_map(np, 0);
> +	if (!parent_irq) {
> +		pr_err("%pOF: unable to map parent interrupt\n", np);
> +		ret = -EINVAL;
> +		goto err_unmap;
> +	}
> +
> +	domain = irq_domain_create_linear(of_fwnode_handle(np), CS75XX_INTC_NR_IRQS,
> +					  &irq_generic_chip_ops, NULL);
> +	if (!domain) {
> +		ret = -ENOMEM;
> +		goto err_dispose;
> +	}
> +
> +	ret = irq_alloc_domain_generic_chips(domain, CS75XX_INTC_NR_IRQS, 1, "cs75xx-intc",
> +					     handle_level_irq, IRQ_NOREQUEST | IRQ_NOPROBE, 0,
> +					     IRQ_GC_INIT_MASK_CACHE);
> +	if (ret)
> +		goto err_domain;
> +
> +	gc = irq_get_domain_generic_chip(domain, 0);
> +	gc->reg_base = base;
> +	gc->chip_types[0].regs.mask = CS75XX_INTC_ENABLE;
> +	gc->chip_types[0].chip.irq_mask = irq_gc_mask_clr_bit;
> +	gc->chip_types[0].chip.irq_unmask = irq_gc_mask_set_bit;

This sequence is racy because the interrupt domain becomes visible
_before_ the chip has been allocated and initialized.

See lan966x_oic_probe() how this can be avoided.

Thanks,

        tglx
