Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382799;
	b=tiqLJiZSWu8x/y787qXTEGmTRVmNa3G0iva+cMqhusIOX60nB4m3R7F8684hXUxHRHTd
	 u90GU4M48oVAZAy9M3F8XMlDWUvVdBwRcVMruyFkHMJ4E28waTTc7GErxfWj3+CIBasKL
	 2wG3/eQfEg5KZ4p7cCsNK5biPDQBY8A3oTp6JJUtH8NnPtD1kIc4lDrIGejmiV8Z+hiNd
	 3HqJRkFVYAIVXeAMW7PAnF18BQF7+s4WcwnydPHGxxwWjkXchjohGXCVifYSzwsIppWjC
	 Jk5UZ1csm+h1F4X6Fply2onQ3/9jNNxPrVKMVDOQFqtzKWWhTAMNZQOPYhY1WiEXS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382799;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hRNI5TY4rLFTSlTGKv6WdII9IBkcEEq8v7PoGRZ2sWU=;
	b=AGcwDTZtUqcdpKA/GRvvsKMxhsvz4N0OUzmZq6Up9eyiHzmpzNbolRnOKIzkqvPtLYeU
	 FBnickVMgwIZwFL5xO7qUcLV/MyIzIgJAf10IHfT2uz0JQr0r+eb5uT5RxNJAn4OaQ4JT
	 4T8RJXvOwOnkYtydElTWPLLOxd1LAeIkZOKMXt0DLaXm4hHF3bTFh8SGP9SlMUCjxQZ0e
	 eeEfiThJgUqUfXwJOqDtLQida6u+9rntXofsOMoHMma5JpI8lR5Oz4SHCMz4igRMGgEkv
	 YHomeNYKkkrw+1IWxRgX5V02pzovi7sFLY1OZkBCpWImpaMNBe7auFnXPDf5ikYPbsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3FChAMP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD9D606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3FChAMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C071F0092C;
	Fri,  4 Dec 2026 11:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382798;
	bh=hRNI5TY4rLFTSlTGKv6WdII9IBkcEEq8v7PoGRZ2sWU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T3FChAMPk4npbVSWmg8sro/UsUgCuvgy8ddI/HdEEvKhXFC4aL2xa9VW2U64K/alW
	 QclPrjRPITX2zhLprKQbpYqUzmpjIOSHm38pzSSJtfL07mheUwb3krgZ7tOZDH95Nb
	 2KgoYhoVNE90ztftF4eDC/QEM/Xe0TekIUOOxrLR7V/chCX5g3TDIE6/BAdoPAg76l
	 o+qzrELorV/3uxVXFzmESWLET+e6Dnu6zira1fgtMkgJ8XoFyCa4s5AfNBDBiJmOO3
	 Nnde33rt5DgWRfeHPO3/xRp4lvfqBA7ILe1AB3XtMxDvaJHK3R+Hhq3KdtwrUXk7pJ
	 2sZZ3acOxjwBQ==
Date: Fri, 4 Dec 2026 12:13:14 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	radu@rendec.net, tglx@kernel.org, maz@kernel.org
Subject: Re: [PATCH v2] irqchip/gic-v5: Rename gicv5_hwirq_init() to
 gicv5_hwirq_set_priority()
Message-ID: <axKgSgoXJzUYvn7_@red-moon>
References: <20261203134319.126071-1-vladimir.murzin@arm.com>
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
In-Reply-To: <20261203134319.126071-1-vladimir.murzin@arm.com>

On Thu, Dec 03, 2026 at 01:43:19PM +0000, Vladimir Murzin wrote:
> Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
> IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
> priority. Rename it to reflect its actual functionality.
> 
> Once here add compile time check to prevent accidental misuse.
> 
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> Acked-by: Marc Zyngier <maz@kernel.org>

Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

> ---
> 
> Changelog:
> 
>  v1 -> v2
>     - Turned runtime check into compile time check (Lorenzo)
>     - Added tags, yet please shout if I should have not done that (Marc)
>     - Updated commit message about added check.
> 
>  drivers/irqchip/irq-gic-v5.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
> index 8c0303af71e7..f51e94f041ae 100644
> --- a/drivers/irqchip/irq-gic-v5.c
> +++ b/drivers/irqchip/irq-gic-v5.c
> @@ -85,16 +85,17 @@ static void gicv5_ppi_priority_init(void)
>  	isb();
>  }
>  
> -static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
> +static __always_inline void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
>  {
>  	u64 cdpri;
>  
> -	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
> -		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
> -			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
> -			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
> -		gic_insn(cdpri, CDPRI);
> -	}
> +	BUILD_BUG_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI);
> +
> +	cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
> +		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
> +		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
> +
> +	gic_insn(cdpri, CDPRI);
>  }
>  
>  static void gicv5_ppi_irq_mask(struct irq_data *d)
> @@ -733,7 +734,7 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *domain, unsigned int vi
>  	irq_set_probe(virq);
>  	irqd_set_single_target(irqd);
>  
> -	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
> +	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
>  
>  	return 0;
>  }
> @@ -824,7 +825,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *domain, unsigned int vi
>  				    NULL, handle_fasteoi_irq, NULL, NULL);
>  		irqd_set_single_target(irqd);
>  
> -		gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
> +		gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
>  		gicv5_lpi_config_reset(irqd);
>  	}
>  
> -- 
> 2.34.1
> 
