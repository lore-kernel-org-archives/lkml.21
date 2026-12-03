Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296693;
	b=j2uSyTidCX6QTw6aswvwMkBEhbeU/+fGp4mLD7aqoZn5JD+1XYCIOBSD9wyHdufWpo/a
	 TJXdgABIvm5bauoH8xwM6g5TfSQyq1i7LFMhSi9WuY8jDxvbyG2ExjyNr/421dXAfU4+C
	 38H8MKmZ51JqWEb+aNkeFrQZ+kCHjtZqa+qzHafstw9NUXqOC32J1wY8Cr8ObgtYfc6pm
	 i3Lsh9yvIy+ApXghrWxOYKEexzhPaJtgFNsSyPwzSUJ68F8/8F7b0IZUYA56oLRB0dqMB
	 feepqiRcXw+pRPuew1XXoX6f0SHmtIfORqB8ph8eIOUcn8JFzx2c2qAyyuYVvwrqlfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296693;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kFF4gtA7f1QlQ635tgd3Guopr1CFwozuEg6NoS/46h0=;
	b=Lz4Fgj3IWCDjVC9iGASypBGPnVOA5IfpWRCLNHn/Dwq9hL66WxUcdHWNj/8vngYiH58k
	 pD9qu5gmWRoEuvj3BwCbLVfABeTMlT1XyMLRCkJJ1ZS5ku6at0mcAgrAVjsgsu04sKhS3
	 R1dWv/f/UvfRtGBZiTKoMnAD+9+u/7zXvDNpcTyxNQKPr8x77pkITGLRfm5u7z1GscycB
	 58CNC1sbQDz5c5h5wyKS40b18zs3E/gFPis0ymutW8tfctIOkY7iLHJHSf17ULZkdb8XL
	 WcvMZ8T0sYiCaxbNub0FDbi4IpKssQIyKhm7s74i8SZ8llUEgHi4HlIjOexLPTcng6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrdMYagE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227F2606A687
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrdMYagE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DF4A1F00896;
	Thu,  3 Dec 2026 11:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296692;
	bh=kFF4gtA7f1QlQ635tgd3Guopr1CFwozuEg6NoS/46h0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FrdMYagEtajndN2zd8AzksJRwYqd3tO7QPlu4nxOAYJksJzmxR/TIcFhsbMQgTb04
	 veTC06VgotdPQPWNt/PEqw0hYJpT8JBuLrJH4OkEUmboBMy5vhh/6B1olCJGb909Uk
	 PvVkOCc1SYChwNdPATC0EOFn/PCwabyW86vWUkZs+uo3r/2jcGJU6p3/O81z+ujcLo
	 hzoSB2dvOg/wP/8HJ0gpqP0k07EVCXNxuEn+xwWmHErc6Tm+IbYKo0asvj4GM51JZ0
	 VcUXOEdkqeb9YA7PGdgDYwOn9PvkcpBJn+zQub6E1fchAkj2PD9fnJj+t1O4XPZY+t
	 IhzxXDmA4tCqQ==
Date: Thu, 3 Dec 2026 12:18:08 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	radu@rendec.net, tglx@kernel.org, maz@kernel.org
Subject: Re: [PATCH] irqchip/gic-v5: Rename gicv5_hwirq_init() to
 gicv5_hwirq_set_priority()
Message-ID: <axFP8AEhvXVs48WB@red-moon>
References: <20261203095338.111945-1-vladimir.murzin@arm.com>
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
In-Reply-To: <20261203095338.111945-1-vladimir.murzin@arm.com>

On Thu, Dec 03, 2026 at 09:53:38AM +0000, Vladimir Murzin wrote:
> Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
> IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
> priority. Rename it to reflect its actual functionality.
> 
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> ---
>  drivers/irqchip/irq-gic-v5.c | 20 +++++++++++---------
>  1 file changed, 11 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
> index 8c0303af71e7..14ed0c384f72 100644
> --- a/drivers/irqchip/irq-gic-v5.c
> +++ b/drivers/irqchip/irq-gic-v5.c
> @@ -85,16 +85,18 @@ static void gicv5_ppi_priority_init(void)
>  	isb();
>  }
>  
> -static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
> +static void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
>  {
>  	u64 cdpri;
>  
> -	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
> -		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
> -			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
> -			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
> -		gic_insn(cdpri, CDPRI);
> -	}
> +	if (WARN_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI))
> +		return;

If we want to warn it does not make much sense to make it a runtime one given
that we always pass in constant values.

Can we make this function always inline and turn this run-time check into
a BUILD_BUG_ON() ?

Thanks,
Lorenzo

> +
> +	cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
> +		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
> +		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
> +
> +	gic_insn(cdpri, CDPRI);
>  }
>  
>  static void gicv5_ppi_irq_mask(struct irq_data *d)
> @@ -733,7 +735,7 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *domain, unsigned int vi
>  	irq_set_probe(virq);
>  	irqd_set_single_target(irqd);
>  
> -	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
> +	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
>  
>  	return 0;
>  }
> @@ -824,7 +826,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *domain, unsigned int vi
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
