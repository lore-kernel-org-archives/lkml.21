Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995590;
	b=AEdPex9LksI7PIltxogCsg6C8Dp4qnP4hu1krhUl7sWLd0+xO+0II+B4TpMjhGsNuI5O
	 F6whp0kkQwQGtsJynHyelQhB0vYtztRLrVH4vPq2NOLvmYPTv1y1ZJ0T7xR9fqllXIMxT
	 +Cme1pfOOkZ2MnWT9g2V9ipfBc6Cd1oTVSiUkD4tMr8l95HcY7nVo0T72TDp9ObbXymUz
	 OzhiybqWEVAQJJ0M9RRHVCVzL1zH0+RbzPnN2vx+MbTvuv5kGFj7g8ki0AfUw+R5uZO9K
	 Ir4w7BxY3PeRvUCBrm3oM8mxcrPELKDEv1XNxgRQCn6AaHeIYoazFfARLR9ce9yaYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qQCRMr0de8wJI8/N/l9HHH0MeLTsmAL897yc8kuG080=;
	b=M6ICefspo1IrR6PxNiU1VgrVxwqlRCzTC2PWck0LE1uV9H5wlhT8Ve3MZHILrUOjnMsl
	 XQRuXSNGaO8Vn+JRd6F5iGc/U8Gm6P+KcKwnPiXAGRv0ac7kNdB/MLl2ViolvlpefogQ6
	 5udEaahGJLBSMyQx3GYnf5I7N5wxF0hBKOFXZ71zMSLZ0Qmv5v8m8m+nB/eRzc25V69WS
	 yu5oYlKp1Pqmct4WQj5TZP8Focpc0jdp3SoJ03JnsURq+YkAN4mK2vJH+QPU5EsPIs+4M
	 efiXG37tP2zCl8fwyosSr0TOwfXr6yQAKIK3PNWbmvXAlIBQD1WZHWvtKGTtmHccoOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=U3CBhk8L;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA77606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=U3CBhk8L
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862aca1ed4dso372089a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796995588; x=1797600388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQCRMr0de8wJI8/N/l9HHH0MeLTsmAL897yc8kuG080=;
        b=U3CBhk8LM33zUKD1fVg78hV/NI3XTvTs1Vp6uTUB0hwemUfGcecBWkjo9xWpHN04Ox
         waGbsPbsFqSmKr8zOkujsfcUsu8GPCQcglHcZBFz1Pr6cP+Vqk3FoEEZFwdlDVfpROPj
         53DG0ib6nHYuUKTTCjXABII9EKl/VkpXz0PY+OrHCiLzC6/D1TePqH0QkAjUBGhTWTz4
         7R8aU6Yj+R24VS7EdsfXpK57X1g07HmmBeN1lvwgXiTpxLt0iEkJUPUiWG8HokEWdHmZ
         i9LnHYAOnsPdyKx30dBY7avvuBwxSe0qar+B1tOuV87nx34Get6ZgCEZS2J5hroJ7Fqj
         CkHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995588; x=1797600388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQCRMr0de8wJI8/N/l9HHH0MeLTsmAL897yc8kuG080=;
        b=Rw9gWjakcYSJt2qPIFv6wYaFRHp+q4qUTCABCznSOV5aca+pQVfVnRxvLHFCtjxk/7
         7VnoMjZNjxAJ1QzmCMKy+JWdeLwQb+c1VnQRzJwMnAGbUfc4L1VQoZ/J2gV1ZOY5s3Jo
         L5eYuEpxPLwcEjw805J5W6/pvVWtcVq1Dr8YmEJHvP0tgyDwbMwbbkWPPAPKPoBF52XV
         hdMvqqMjRqjb6wtX5P+ONlNCpmPPCJmhJEy2yHiMm4hM+trzBXMgPcKaYYx6o+MzTYKY
         isfisPdzGN13gAPy7GDKYt0MJp98WrSk3Ah4W8wyF7L189c2vHh71KAFxW6C9NIz1Bfu
         Wt0w==
X-Forwarded-Encrypted: i=1; AL+hErHebiCd1JdW3gc2QbvqDWYGBI3GxJFAJ451iSp5CZq2V8JD6licwh3QD+/m+Mh7ANMgJZvKfUr24Sp4IzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PwoNSCiSmITgFnAajGB8phV981hcx4Awnc3bdXduYXMlgaqYu
	90F0mpg4otzpmMeFwbrQxE52781xlgf8lQ+f8lp9DDZSdBVNTOkWE5HyTQRi3Sm2ttYiDMPXBqc
	kS/Vpjbk=
X-Gm-Gg: AZFdTZelLuAl3gc+zV8eiNfEPuoiYFsu/oYhIsYxmClLq3yNPoOwiJcFTVNmUG72c6H
	AW7R7FGsJDOWbaaeZmm2E6PrsjwZZAEmeyQ0M9NJI+V56aF7KT6nXQauhX82C7BNaQH2DNwYgzT
	t87IDVvDT+h9EbhrF8yETXfU1/XqvssBhI0NV2zfpThLSLI9G2NjkPVMJGkrrU7cbedMkvy3PaB
	iPJnmLn8MDufNww95mqoN6eYh1trzvWVWHtGKxuliHY2eir0/bLYopO99Ob90qLD7klCvRaX0kL
	1ju2kyQu1e4nH32nKnB526+EfqYzee21uXLdHauTfBpmDbDR6dDe6AYbzNzHwlxTTwxCHHeNreX
	/RLovEhF4s1fVVgR/ZdF+nFY1grHMq/EfKmkE+LNVliOiH10uMQE1VYoraCtCat3QM36lBPhJtr
	3xMoHbBTAPrPOsqmpdrM0ULGGfWIvDm+2pY7KkDE6q9bA3qNwERDYoWEKQBhJeHUKwudUT55fUM
	eq50caoXhidjM9e+iLN5a3O2eedR3NEfbX6vYwO3WgPrxWEa/MfNIwMAHbmRRx/o2TGobKJjxJB
	Fd30RQEtdrzOYZToqdqTlQL6cD+PudiU
X-Received: by 2002:a05:6830:640f:b0:861:69b7:9a2e with SMTP id 46e09a7af769-8645bf973edmr3018819a34.10.1796995588294;
        Fri, 11 Dec 2026 05:26:28 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d48378sm1503130a34.15.2026.12.11.05.26.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:26:27 -0800 (PST)
Message-ID: <a9f13c42-2d4f-4e24-a3ef-20c1cb0f9bc6@riscstar.com>
Date: Fri, 11 Dec 2026 07:26:26 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] irqchip: introduce TC9564 SoC MSIGEN support
To: Thomas Gleixner <tglx@kernel.org>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-3-elder@riscstar.com> <87bj6ti456.ffs@fw13>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <87bj6ti456.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 8:47 AM, Thomas Gleixner wrote:
> On Wed, Dec 09 2026 at 14:23, Alex Elder wrote:
> 
>> +static void tc9564_msigen_irq_handler(struct irq_desc *desc)
>> +{
>> +	struct irq_domain *irq_domain = irq_desc_get_handler_data(desc);
>> +	struct irq_chip *chip = irq_desc_get_chip(desc);
>> +	struct irq_chip_generic *gc;
>> +	unsigned long status;
>> +	unsigned long hwirq;
>> +
>> +	gc = irq_get_domain_generic_chip(irq_domain, 0);
>> +
>> +	guard_chained_irq(chip, desc);
>> +
>> +	status = irq_reg_readl(gc, MSIGEN_INT_STS_OFFSET);
>> +	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
>> +		generic_handle_demux_domain_irq(irq_domain, hwirq);
>> +
>> +	/*
>> +	 * Unmask the MSI vector.  If any interrupts are still asserted
>> +	 * then this will cause the MSI to be regenerated.
>> +	 */
>> +	irq_reg_writel(gc, MSI_MASK_VALUE, MSIGEN_MSI_MASK_CLR_OFFSET);
> 
> This unmask comment is confusing vs. actual mask()/unmask(). That's more
> an EOI to the MSIGEN hardware, no?
The name of the register is MSI_MASK_CLR.  I think the
hardware people view it as the MSI vector being masked
when it sends an MSI to the host, and it stays that way
until the host unmasks the MSI by writing it.

But yes, this write is signaling that we are done handling
the current MSIGEN interrupt, so is basically EOI.

>> +static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
>> +{
>> +	struct tc9564_msigen *msigen = irq_domain->host_data;
>> +	unsigned int irq = msigen->irq;
>> +
>> +	irq_set_chained_handler_and_data(irq, NULL, NULL);
>> +	synchronize_irq(irq);
> 
> This synchronize_irq() is a NOOP and therefore wishful thinking.

Interesting.  I added this in response to a suggestion from
Sashiko.  Yet it seems to have triggered a "whole thing" in
your mind about chained handlers...

I read your description of the things that can happen.  But
for now I'm going to skip over that, because I think the main
point is that the chained handler infrastructure actually
gets in the way of correct behavior in (at least) our case.

. . .

> Sure we could make that chained thing more "robust", but then the
> "Faster" advantage will be even more diminished while many of the other
> down sides still persist.
> 
> So something like the incomplete and uncompiled below should just work
> and cure all of the above.
> 
> I hacked this up just to see how that works because after thinking about
> this I need to actually look at the other existing instances of modular
> drivers using chained handlers.

It looks like the main thing you're doing is using a "hard",
non-threaded IRQ handler rather than a chained IRQ handler.
It appears to have identical functionality, but is simpler
and avoids anything in the "chained" layer.

Your handler loop explicitly checks for a zero status to make
the point that we might not need to write the MSIGEN EOI.
I've looked at the documentation but so far haven't found
anything indicating whether we need to do that in that case.
If I can force the "0 set bits" condition somehow I can find
out emperically.

A few other things:
- The domain and generic chip are instantiated the same way,
   but we hang onto the domain pointer because we need it (in
   addition to the mapped registers address) in the interrupt
   handler.
- Because we need two fields saved in the msigen structure,
   the msigen pointer is passed to request_irq().  (Previously
   we passed to irq_set_chained_handler_and_data() just the
   irq_domain pointer.)
- The IRQ is set up in the irq_domain_info->init callback
   It is torn doen down in its ->exit callback.
- For that to to work, we stash the pci_dev pointer so it
   can be used in the domain init and exit functions to
   allocate/request and free the IRQ and vectors.
- Within the handler readl()/writel() are used rather than
   irq_reg_readl()/irq_reg_writel().  This is more direct
   (and doesn't need the generic chip structure).


I had to make a few small adjustments, but you're right, your
suggested approach "just works".  Yes, the irq_domain pointer
needs to be set before requesting the IRQ, so it's available
immediately for the handler to use if necessary.

I've been working on understanding more deeply what you said
about chained handlers, but I think I'm going to post the next
version of this code after I review it this morning, using
your suggested approach.

Thank you very much Thomas.

					-Alex

> Thanks,
> 
>          tglx
> ---
>   drivers/irqchip/irq-tc9564-msigen.c |   79 +++++++++++++++++-------------------
>   1 file changed, 38 insertions(+), 41 deletions(-)
> 
> --- a/drivers/irqchip/irq-tc9564-msigen.c
> +++ b/drivers/irqchip/irq-tc9564-msigen.c
> @@ -45,8 +45,10 @@
>    * @irq:	IRQ number for MSIGEN
>    */
>   struct tc9564_msigen {
> -	void __iomem	*ioaddr;
> -	unsigned int	irq;
> +	void __iomem		*ioaddr;
> +	struct irq_domain	*irq_domain;
> +	struct pci_dev		*pci_dev;
> +	unsigned int		irq;
>   };
>   
>   #ifdef CONFIG_SMP
> @@ -79,44 +81,53 @@ static void tc9564_msigen_irq_chip_exit(
>   	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
>   }
>   
> -static void tc9564_msigen_irq_handler(struct irq_desc *desc)
> +static irqreturn_t tc9564_msigen_irq_handler(int irq, void *data)
>   {
> -	struct irq_domain *irq_domain = irq_desc_get_handler_data(desc);
> -	struct irq_chip *chip = irq_desc_get_chip(desc);
> -	struct irq_chip_generic *gc;
> +	struct tc9564_msigen *msigen = data;
> +	irqreturn_t ret = IRQ_NONE;
>   	unsigned long status;
> -	unsigned long hwirq;
>   
> -	gc = irq_get_domain_generic_chip(irq_domain, 0);
> -
> -	guard_chained_irq(chip, desc);
> -
> -	status = irq_reg_readl(gc, MSIGEN_INT_STS_OFFSET);
> -	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
> -		generic_handle_demux_domain_irq(irq_domain, hwirq);
> +	status = readl(msigen->ioaddr + MSIGEN_INT_STS_OFFSET);
> +	// CHECKME: Does !status even need the EOI below?
> +	if (status) {
> +		struct irq_domain *irq_domain = msigen->irq_domain;
> +		unsigned long hwirq;
> +
> +		for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
> +			generic_handle_demux_domain_irq(irq_domain, hwirq);
> +		ret = IRQ_HANDLED;
> +	}
>   
>   	/*
> -	 * Unmask the MSI vector.  If any interrupts are still asserted
> -	 * then this will cause the MSI to be regenerated.
> +	 * EOI the MSIGEN chip. If any interrupts are still asserted then this
> +	 * will cause the MSI to be regenerated.
>   	 */
> -	irq_reg_writel(gc, MSI_MASK_VALUE, MSIGEN_MSI_MASK_CLR_OFFSET);
> +	writel(MSI_MASK_VALUE, msigen->ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);
> +	return ret;
>   }
>   
>   static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
>   {
>   	struct tc9564_msigen *msigen = irq_domain->host_data;
> +	int ret;
>   
> -	irq_set_chained_handler_and_data(msigen->irq, tc9564_msigen_irq_handler, irq_domain);
> -	return 0;
> +	ret = pci_alloc_irq_vectors(msigen->pci_dev, 1, 1, PCI_IRQ_MSI);
> +	if (ret < 0)
> +		return ret;
> +
> +	msigen->irq = pci_irq_vector(pci_dev, 0);
> +	ret = request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD, msigen);
> +	if (ret < 0)
> +		pci_free_irq_vectors(msigen->pci_dev);
> +	return ret;
>   }
>   
>   static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
>   {
>   	struct tc9564_msigen *msigen = irq_domain->host_data;
> -	unsigned int irq = msigen->irq;
>   
> -	irq_set_chained_handler_and_data(irq, NULL, NULL);
> -	synchronize_irq(irq);
> +	free_irq(msigen->irq);
> +	pci_free_irq_vectors(msigen->pci_dev);
>   }
>   
>   /*
> @@ -142,11 +153,6 @@ static struct pci_dev *tc9564_msigen_fin
>   	return ERR_PTR(-ENXIO);
>   }
>   
> -static void tc9564_msigen_free_irq_vectors(void *pci_dev)
> -{
> -	pci_free_irq_vectors(pci_dev);
> -}
> -
>   static int tc9564_msigen_probe(struct platform_device *pdev)
>   {
>   	struct irq_domain_chip_generic_info dgc_info = {
> @@ -173,7 +179,6 @@ static int tc9564_msigen_probe(struct pl
>   	struct reset_control *reset;
>   	struct pci_dev *pci_dev;
>   	struct clk *clk;
> -	int ret;
>   
>   	pci_dev = tc9564_msigen_find_pci_dev(dev);
>   	if (IS_ERR(pci_dev))
> @@ -195,21 +200,13 @@ static int tc9564_msigen_probe(struct pl
>   	if (IS_ERR(reset))
>   		return dev_err_probe(dev, PTR_ERR(reset), "failed to get/deassert reset\n");
>   
> -	ret = pci_alloc_irq_vectors(pci_dev, 1, 1, PCI_IRQ_MSI);
> -	if (ret < 0)
> -		return dev_err_probe(dev, ret, "failed to alloc irq vector\n");
> -
> -	ret = devm_add_action_or_reset(dev, tc9564_msigen_free_irq_vectors, pci_dev);
> -	if (ret)
> -		return ret;
> -
> -	msigen->irq = pci_irq_vector(pci_dev, 0);
> +	msigen->pci_dev = pci_dev;
> +	msigen->dev = dev;
>   	info.host_data = msigen;
>   
> -	irq_domain = devm_irq_domain_instantiate(dev, &info);
> -	if (IS_ERR(irq_domain))
> -		return dev_err_probe(dev, PTR_ERR(irq_domain),
> -				     "failed to instantiate IRQ domain\n");
> +	msigen->irq_domain = devm_irq_domain_instantiate(dev, &info);
> +	if (IS_ERR(msigen->irq_domain))
> +		return dev_err_probe(dev, PTR_ERR(irq_domain), "failed to instantiate IRQ domain\n");
>   
>   	return 0;
>   }

