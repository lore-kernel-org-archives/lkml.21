Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427964;
	b=sB2btzsd3KmL0J7Os5ajoNz6SUEaw56qlFMpvHG/R55YDzllWXEUZtnK8P7yaLgUS5Rf
	 DcF0FOqKPB2G5s9qOteg37zeNGBHgYyCCVEl3INP+7qhXQlzD1LXmdrfLRjjxaVqh8ICK
	 y3ZiPoQcY2TR5ZjJUh+PkNPjK3K7qzzfPMua/NtzwxCt1/tUBRlp75uyBxOemqgOy/mwl
	 ZMdFYHjKFRufR8Gc0KM9uaGyPC8uG9wBD5NioiHHLaaXmxMdzx8NeHIBQo+e67dkGiJJ+
	 XLc0Tr/7x9TC9dfE4J+mRK3VhGZUcPiTezcP6enBWkORquvJBicy0kG6hc5vM4AgRmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sz5MT2s4f/XSBbsNMNtIGttAo42uhK7QLZW/2dTUthc=;
	b=SFpB7c4YTffu5v0/LjBVWKPWwJtrp8U91McRkUZ2k5HABYxz5TTGoJtoXU2elKF6XWqp
	 /wYGBb6RPFruhay0MtRUfmnSjaqFitmJezLQz1NfygzRta4r1kM/u+mT6wRS9FxWRX0sK
	 PBHxnJiWmgP4UgpWlRWIOptHkyCywHJuyO6dq6Hh5ggcz4IUiF5EvgbCptlqtNGatDjDH
	 sQesMvGdoexA5lOnXkhmyp7dcVVZBxAv3n+CoziQLOBc0aXbiSCjfVjhtARpNz760oUYt
	 jMvHybPAKsif/FT6N8QyaHnCO13Z3jw+/GwdRW984jvGNbklUs3wGNBtqmLnVJN5Y7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=FcqCo7yB;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96340606A33D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96340606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=FcqCo7yB
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862aa241d77so632705a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796427962; x=1797032762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sz5MT2s4f/XSBbsNMNtIGttAo42uhK7QLZW/2dTUthc=;
        b=FcqCo7yBFha56sNHJXiBEs39sQYAj0HIEJ5WAJDE7AMJlNE//MwE5nSU+CBst/TNNr
         YjyVk0tbwlcGh4wLv0QngbY+n33kaKodyZtKle8FHp302YnB0YOr6UrXts7ykieocsMf
         5HwTnqZws783ti6W9evVTzjRdi8ZR+DKIxMPkPQ0vUT6MrnsnC7MbQAruI2jmwaVBf4I
         /FKm4fMJ+AQN8kBzGPP+f+ofBD8/xa368ETc7oK52UPfKGdPZ8TdwqY3+XiCRNtkuHG3
         bRYhTOFdQ5NBdpF3oqDCtvbEyNUiJYYLkA+DGvGTAxy5Wt238ZLNNS7GxBJ9v5CYL43G
         RuEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427962; x=1797032762;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sz5MT2s4f/XSBbsNMNtIGttAo42uhK7QLZW/2dTUthc=;
        b=cXCYPgYBwGwqQUTcOCA6Ue+mAymVuN1yEBUnwqB146CNprHa1eweGq5XEwz9vKQeK5
         Un/GaINffkCXmPFD6msWSbZEW0ZmtBR7aT0xq8oDp8WehkSTsKFjPYvEPIXSYldmr+hu
         y4DQLh2mbjYCMnY19+heefRs5RFDZ95TdiGvJ2XWWGv2sImxMSRGhkqOh/wbkj+Zqi6Y
         ld5UxuKCC1rv0fy5CFb+E9IjBYs/A8b8cn1f3yN5ijL30MuJyEKvEykxsLE3EBiReXAQ
         ovZ6CtGCLL+3cYq3w1ZAlgA0uVOKKr6BVcOsWvXhcgBPy0E9M175X6Ne/WG7ckbxqk5w
         Cy1Q==
X-Forwarded-Encrypted: i=1; AL+hErEJUSnDhNOB23obiqIIGAlrKQiVVEDUuB9wUJUw8JegjbgJ7QQt6g8i9uCe7AxwNKTWjLOeAuHeKNYIsvo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lcnZEK2aLlNhyA9S/6RvNJRqlNLYUX5nPb0wVoh4ptGcFy5O6
	0S3Sf3+jvpX8Kjav6WD71esh833Cdb6uCtrtUkm6xlc0T0lUbm7JGguGF9VlIPGH4c4=
X-Gm-Gg: AZFdTZdzkK90sjx13TpKtmmhmZQV9J8yFxOQUU4mhI24mojWb5Pf6w+yt0sqjttEr2j
	69opCcHzXTJObTQAVfoOvg2mvErSCaKDdkUCxsFncWa227ZVFYHF4Q5/iw4s3++EC/deR7duVkd
	gjbYtGOC1hOxDQMzaCCzSrrMohYY9raoV8zLfa9lhgldDwoDzpK+llIpZExYHUP+5uaXzdRXiwB
	9uPcsb62nNJv20vq5paZvAkpfXqeSQI5PETfkT7SyUywocG6YKna7gZAlxcoZI0L505Mrp8BGjI
	B99dmCohcKTxPhmVMKLrqvntwYOTd0ypdx+USiaKU8WAYzZa/xh7hC+0N0syA9nIepgMBUMGd7i
	szbBUYD2TD9k/I1PaV8Ew0Lssz0bZNInBpLGWGvFtl+WuYKPnGbQcZCuhBBsYej0GgzlB5ewHvq
	4IPozSYAZKK3R79URQbLtU9NX05PP//SPAy5976edVHQceyNTo31QJyYhb87kB1HDLgaJeduNUB
	aHYTfMfnDT7LW8iTWCn5R+mkN1o7IMNG/zm75jfFA+o91ZTvrEc36yORR6rzYQAvjCklsothvcj
	uFxfDbcCPcVAPAZAicRKY5OgjqbZ1YA=
X-Received: by 2002:a05:6830:268b:b0:85c:4897:f2fa with SMTP id 46e09a7af769-863f8a18970mr4447027a34.28.1796427962362;
        Fri, 04 Dec 2026 15:46:02 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm3672422a34.13.2026.12.04.15.46.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:46:01 -0800 (PST)
Message-ID: <e6d494d7-e557-484e-8b0c-848539e28239@riscstar.com>
Date: Fri, 4 Dec 2026 17:46:00 -0600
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
Subject: Re: [PATCH 2/2] irqchip: introduce TC9564 SoC MSIGEN support
From: Alex Elder <elder@riscstar.com>
To: Thomas Gleixner <tglx@kernel.org>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261012190245.3988619-1-elder@riscstar.com>
 <20261012190245.3988619-3-elder@riscstar.com> <871p8vvx8x.ffs@fw13>
 <6c3c21e0-e499-4b6b-83b9-b4f63e6c9b7e@riscstar.com>
Content-Language: en-US
In-Reply-To: <6c3c21e0-e499-4b6b-83b9-b4f63e6c9b7e@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/9/26 4:37 PM, Alex Elder wrote:
> On 11/8/26 3:17 PM, Thomas Gleixner wrote:
>> On Mon, Oct 12 2026 at 14:02, Alex Elder wrote:
>>> +config TC9564_MSIGEN
>>> +    tristate "Toshiba TC9564 MSI distributor"
>>> +    depends on TC9564_PCI
>>> +    depends on GENERIC_IRQ_CHIP
>>
>>    s/depends/select/
>>
>> Otherwise this relies on some other driver to select GENERIC_IRQ_CHIP...
> 
> The reason this uses "depends on" rather than "select" is
> to avoid a recursive dependency.
> 
>      error: recursive dependency detected!
>          symbol GENERIC_IRQ_CHIP is selected by TC9564_MSIGEN
>          symbol TC9564_MSIGEN depends on TC9564_PCI
>          symbol TC9564_PCI depends on PCI_DYNAMIC_OF_NODES
>          symbol PCI_DYNAMIC_OF_NODES depends on OF_IRQ
>          symbol OF_IRQ depends on IRQ_DOMAIN
>          symbol IRQ_DOMAIN is selected by GENERIC_IRQ_CHIP
>      For a resolution refer to Documentation/kbuild/kconfig-language.rst
> 
> We already depend on TC9564_PCI (and use it as the default value).
> 
> GENERIC_IRQ_CHIP gets selected by IRQ_DOMAIN, which we get from
> OF_IRQ, from PCI_DYNAMIC_OF_NODES, from TC9564_PCI.

I'm finally returning to this patch series.  I've got
everything addressed in the code that either you
(Thomas) or Sashiko commented on.

I have one issue though, which I discuss below.

> Should I just drop "depends on GENERIC_IRQ_CHIP"?
> 
>>
>>> +/**
>>> + * struct tc9564_msigen - Context for MSIGEN IRQ domain
>>> + * @ioaddr:    Pointer to mapped MSIGEN memory
>>> + * @irq:    IRQ number for MSIGEN
>>> + */
>>> +struct tc9564_msigen {
>>> +    void __iomem *ioaddr;
>>> +    unsigned int irq;
>>
>> https://docs.kernel.org/process/maintainer-tip.html#struct- 
>> declarations-and-initializers
> 
> I'll fix the alignment for these.
> 
>>> +};
>>> +
>>> +#define HWIRQ_COUNT            25
>>> +
>>> +#define MSI_OUT_EN_OFFSET        0x0000
>>> +#define MSI_MASK_CLR_OFFSET        0x000c
>>> +#define MSI_MASK_VALUE            BIT(0)
>>> +#define MSI_INT_STS_OFFSET        0x0010
>>> +
>>> +static void tc9564_msigen_irq_handler(struct irq_desc *desc)
>>> +{
>>> +    struct irq_domain *irq_domain = irq_desc_get_handler_data(desc);
>>> +    struct irq_chip *chip = irq_desc_get_chip(desc);
>>> +    struct irq_chip_generic *gc;
>>> +    unsigned long status;
>>> +    unsigned long hwirq;
>>> +
>>> +    gc = irq_get_domain_generic_chip(irq_domain, 0);
>>> +
>>> +    chained_irq_enter(chip, desc);
>>> +
>>> +    status = irq_reg_readl(gc, MSI_INT_STS_OFFSET);
>>> +    for_each_set_bit(hwirq, &status, HWIRQ_COUNT)
>>> +        generic_handle_domain_irq(irq_domain, hwirq);
>>
>> You want to use generic_handle_demux_domain_irq(), which allows you to
>> actually implement affinity settings for individual interrupts.
> 
> That sounds better, thanks for pointing it out.

Implementing affinity for individual interrupts would be great.
We have a bunch TX and RX queues with independent DMA channels
so it might be beneficial.

However I don't think it will work, and if what I'm saying
is correct, maybe you can guide me toward a way we can still
use something like this.

I'm going to reproduce the core of the function, with
line numbers, so it's less split up and easier to refer to.

  1  chained_irq_enter(chip, desc);
  2
  3  status = irq_reg_readl(gc, INT_STS_OFFSET);
  4  for_each_set_bit(hwirq, &status, HWIRQ_COUNT)
  5      generic_handle_domain_irq(irq_domain, hwirq);
  6
  7  /*
  8   * Clear the MSI flag. Most interrupts within TC9564 are
  9   * leveh-high type. If any interrupts are still asserted
10   * then clearing this flag will cause the (edge-triggered)
11   * MSI to be regenerated.
12   */
13  irq_reg_writel(gc, MSI_MASK_VALUE, MSI_MASK_CLR_OFFSET);
14
15  chained_irq_exit(chip, desc);

The key parts are the loop on lines 4 and 5, and the write
on line 13.

Your suggestion is to replace generic_handle_domain_irq()
on line 5 with generic_handle_demux_domain_irq().

The two functions differ in that the "demux" one calls
demux_redirect_remote(), which is able to ship handling
of sn IRQ over to another CPU, via a call to
irq_work_queue_on().  If that happens, the redirected
handler completes asynchronously (right?).

The bits in the INT_STS_OFFSET register represent 17
possible interrupt conditions--8 RX + 8 TX DMA interrupts
plus a general MAC interrupt.  I suspect it won't be
unusual to have more than one condition pending when
a single MSI interrupt fires.

The problem I see is that the final irq_reg_writel()
call is telling the MSIGEN hardware that we have
finished handling *this* MSI interrupt, which implies
we have handled some number of underlying conditions.

But if demux_redirect_remote() queued an interrupt
condition to be handled on a different CPU, its
handler might not have completed yet.  And in that
case, we should not issue that irq_reg_writel().

Does that make sense?

Is there any simple way to know when redirected
handling for an interrupt is complete?

Thanks.

					-Alex
> 
>>> +    /*
>>> +     * Clear the MSI flag. Most interrupts within TC9564 are level-high
>>> +     * type. If any interrupts are still asserted then clearing this 
>>> flag
>>> +     * will cause the (edge-triggered) MSI to be regenerated.
>>> +     */
>>> +    irq_reg_writel(gc, MSI_MASK_VALUE, MSI_MASK_CLR_OFFSET);
>>> +
>>> +    chained_irq_exit(chip, desc);
>>> +}
>>> +static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
>>> +{
>>> +    struct tc9564_msigen *msigen = irq_domain->host_data;
>>> +
>>> +    irq_set_chained_handler_and_data(msigen->irq, 
>>> tc9564_msigen_irq_handler,
>>> +                     irq_domain);
>>
>> No line break required. You have 100 characters. All over the place.
> 
> OK.  I normally stick with 80 columns but since you prefer 100
> I'll adjust the formatting throughout this file to use that.
> 
>>> +/* Find the PCI device we're associated with (not necessarily the 
>>> parent) */
>>
>> What does that mean and why is this platform device driver dealing with
>> a PCI device in the first place?
> 
> We have modeled this chip using PCI endpoint bus, which allows
> a PCI endpoint to present a child bus that implements multiple
> device functions via each of its BARs (or a single bus can
> represent multiple BARs).  Device nodes within a pci-ep-bus
> sub-node use a platform device that is matched by compatible
> string.
> 
> This MSIGEN block collects interrupts from multiple sources
> within the chip and translates them into MSIs delivered to
> the host.  We know that this block is subordinate to a PCI
> device.  If this were a direct child of the PCI device, we
> would just look at the parent.  But because the pci-ep-bus
> is in there, we need to go to the grandparent.  The code loops
> as it travels up rather than assuming it's parent->parent.
> 
> (Daniel might have more to say on this--if so he'll chime in.)
>> This really wants proper comments explaining this in the source _and_
>> the change log of this patch. And no, your sloppy cover letter
>> explanation does not cut it at all.
> 
> There are several distinct but interrelated drivers and it's
> been a bit repetitive to explain some of these things.  I'll
> incorporate better big-picture descriptions both in the code
> and in the patch headers in the next version.
> 
>>> +static struct pci_dev *tc9564_msigen_find_pci_dev(struct device *dev)
>>
>>> +static int tc9564_msigen_probe(struct platform_device *pdev)
>>> +{
>>> +    struct irq_domain_chip_generic_info dgc_info;
>>
>> Struct is uninitialized.
> 
> You're right, these should have been zeroed.
>>
>>> +    struct device *dev = &pdev->dev;
>>> +    struct irq_domain *irq_domain;
>>> +    struct tc9564_msigen *msigen;
>>> +    struct irq_domain_info info;
>>
>> Ditto. Look at other drivers how this is done correctly.
>>
>>> +    struct reset_control *reset;
>>> +    struct pci_dev *pci_dev;
>>> +    struct clk *clk;
>>> +    int ret;
>>> +
>>> +    pci_dev = tc9564_msigen_find_pci_dev(dev);
>>> +    if (IS_ERR(pci_dev))
>>> +        return dev_err_probe(dev, PTR_ERR(pci_dev),
>>> +                     "failed to find PCI device\n");
>>
>> See bracket rules in the documentation I linked to or simply get rid of
>> that line break. Same all over the place.
> 
> So you want brackets around the muti-line body of the if statement.
> 
> Switching to 100 column line widths might make this become moot.
> In any case, understood.
>>> +    dgc_info.name = "tc9564-msigen";
>>> +    dgc_info.handler = handle_level_irq;
>>> +    dgc_info.irqs_per_chip = HWIRQ_COUNT;
>>> +    dgc_info.num_ct = 1;
>>> +    dgc_info.init = tc9564_msigen_irq_chip_init;
>>> +    dgc_info.exit = tc9564_msigen_irq_chip_exit;
>>> +
>>> +    info.fwnode = of_fwnode_handle(dev->of_node);
>>> +    info.domain_flags = IRQ_DOMAIN_FLAG_DESTROY_GC;
>>> +    info.size = HWIRQ_COUNT;
>>> +    info.hwirq_max = HWIRQ_COUNT;
>>> +    info.ops = &irq_generic_chip_ops;
>>> +    info.host_data = msigen;
>>> +    info.dgc_info = &dgc_info;
>>> +    info.init = tc9564_msigen_irq_domain_init;
>>> +    info.exit = tc9564_msigen_irq_domain_exit;
>>
>> Both initializations (except for info.host_data) can be done at the
>> declaration with a static initialization, which avoids that parts of the
>> structs contain random stack content. No?
> 
> Yes.
> 
> I personally don't prefer initializing structs and unions
> where they are defined as stack variable.  But you're right,
> they need to get zeroed in that case.
> 
> Anyway, I'll do what you suggest.
> 
>> Please look through the sashiko comments as well.
> 
> Yes I think I responded to all issues in both of them,
> indicating how (and whether) I intend to address each.
> 
> Thank you for your review.
> 
>                      -Alex
> 
>>
>> Thanks,
>>
>>          tglx
> 

