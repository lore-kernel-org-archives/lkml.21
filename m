Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754336;
	b=nJAGz2LJFSjtX74rKwDYIAd0TDSj6Ta09Txb/Vc4VHEpRAAtKeTSj/twU1jytsx8Et70
	 WdzawelIKaxrNRxALcus2/W3o6JAOZnm86gUanOPSa/7KGCxhwsHvYJlg/0I+kGPm6RGt
	 q0OGpa7nMYTVhvYT07UN89VCYEnHP+/OQ8HIlW5hVA2+pQwv95Slt8ChsaULFwYGS3ay3
	 jz9K7BTfEl9SBXlQtnnZN7wDMsXSvSWAgwBzoQ+x+OJSBHTeonsj2gcDHPGHroxa7sbAK
	 bIYlbkhbsSd3AG8IM2coghZV0T+1SP2O18t3foLiLbsZBrRgGaGrS1CZ1iR3Ii4lmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k5CABXuF4a2t2gLap5zTU/PAWjEeb+DX+zE7bccjB+c=;
	b=1IQy7D42ggpyX5ifr+fsv+NI6VzZaJG/Vz0MYrNy77KPHf3Btz7JUC7RhWzeVhEi90Q6
	 tTbd3eTTLIJgpx2z9yv6ObD9ZZuI8vL4FMfNebxlSfLN8tZBybkWo/8bRRNYpId/0opu3
	 +mjI5Vr0UNqvI7PtIxWAC13aTMg5SNIOuBWEmYWSmLezIcrOmb3gGbMwfsZ+b03gCVrBr
	 OyKiTH94cOLp83MBF3DM8VjtGjEy6XsnJmk332Jy8CEQRaAavj/4v7n76vZRLFB6q/Go7
	 cpBC+ZoxFyfTbMlT6Qj98U8UJvMpJujTWAPY09GT3BxRTmqD086loAljWRWKleVBBRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="y8ep2Ff/";
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F76606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F76606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=y8ep2Ff/
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862b76e3c8cso69280a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796754335; x=1797359135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5CABXuF4a2t2gLap5zTU/PAWjEeb+DX+zE7bccjB+c=;
        b=y8ep2Ff/agz0DrBk/HJe6QnrahX8qBap7g7su2m1bRuwvQtvvckpMIlqXZ2FCV9qVE
         nepDGbLkqp0wZNIQ8U28IZkR6iVKNTHJ/42OsJ6hsSqya/IDXr3oEJElmQW+4C3u+fGB
         ryWURrwxE1J0DH+egkVhd3QZk0MeFJBasIEy5kWPw2zZogLOUplnEdfZjHNSAVpw8Dmk
         UYzBiKtA8FrhNCZtYFTidcuqMalxjKPluhEhzrjlHC0xzRO4LMBU1bJIp98TFRChvjwE
         j+U7hWcVnfpCnrOBItMpn8FWh/u4TEnFj4LxiB2+OaSMeIsyeRX1/sy0YZD/4jpwpEu8
         0rFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754335; x=1797359135;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5CABXuF4a2t2gLap5zTU/PAWjEeb+DX+zE7bccjB+c=;
        b=BF856+zfpxOOEDGft2Rym9vKu2PrdHandA9nNl9Vl8+3sw/xd5AM8oCNrXqoA+4EXg
         hyeLl6S4QfTd3wF1lLFDQjAouMgRlcGVGEfHWWYrTgQYKuy0wPaOCnrhbUCMtkMn1WUX
         U/ZTBpe1oAy7T3rS+pJoRn1pnIQk2A3IC5sf45yuJk61VLSRV95TxdDNWygdQ35mb3w6
         acNUec/zwO4FNDd8l4DBlBqDArNntTEok9QJsKOqQdqBqtr1rNAWu01KxeayyJuF0kqI
         Y93db51xL211JImlBL0GcxyCHUqVC3Uf2T0jhEecw7kOpN22ERcFIIYDPAI5beH9SN3Q
         kd8g==
X-Forwarded-Encrypted: i=1; AL+hErGOMWoFRdu3I9CKLRZ8bDud2VHfIyHh+gYZqcmEd4j31EXpmXTXsIqG17J2Vln4L2jvUk504402hZVVvEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Shz8rjrJ2s7jpcCcAKQOXKcj4oqpY446YkAYpt7p/kISyxbfB
	0YUj4nmWn694bmo/q7jQ+Ajo78vF491ZqP3shwHPBuLFqa3bAAGNQGwG+gcq73ck9Ck=
X-Gm-Gg: AZFdTZfB/rZG/Dv45LiJSYj29rrMDeZlwd/n8WPqd4jtNlQ8YThHFmPwGvNMUjT0/3U
	eNeteXapwDoauAuAR4FpaTjFCr6rAmSSO2EhbuaaxyyMRZ/45gw2cwl18NPiSQV28jJIVsNuZzG
	4mn6Q52smCwjVh+nErhumbtl6E9TcSPJcxvQuddSacRlMfRpGRNwV6Q9C9hJzDgNwjz8k/DGaet
	u9tZCnyX4yJxTABuNe4TQigTs8wMJMzFRV0gQyLWWjHUmoCev6sHXtOxlDP9g8M/YLOo2GZn8FC
	ft1wf5ecK902jVqWotE89DOjW+kM5XE43idCRnjXNBFR0J4gfkm1f+tZbUHyo4PNEWRsjx0cE4e
	+OaN/cK3CdJordtOL/QumB4G+eqnYQZCMe9ZChXtMqvqCtnzmQVxVM5U856FKk0UOIlBs0cKXPY
	udaD3sdCpvZdZj8DqQHeYVTMTbKS/SnitkXMJcgCjI/CaZD5Iya8exrREtHlkz4ZrafNu+vjQa/
	473qHocbRNW/8kQLlTyqtZzb/XT/9SV18YNc+mBMHb0YnKQIay+x75SUk1dw53hcc0YdTp/8k8M
	DjSbxGZ4MSYXscD+b8ZRrTzGYvOko30=
X-Received: by 2002:a05:6830:4125:b0:862:a0ce:f55b with SMTP id 46e09a7af769-8643c3f5cf7mr121644a34.20.1796754334674;
        Tue, 08 Dec 2026 10:25:34 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14989033a34.13.2026.12.08.10.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 10:25:33 -0800 (PST)
Message-ID: <171e4865-4907-4472-a048-f07c700474ac@riscstar.com>
Date: Tue, 8 Dec 2026 12:25:32 -0600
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
To: Thomas Gleixner <tglx@kernel.org>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261012190245.3988619-1-elder@riscstar.com>
 <20261012190245.3988619-3-elder@riscstar.com> <871p8vvx8x.ffs@fw13>
 <6c3c21e0-e499-4b6b-83b9-b4f63e6c9b7e@riscstar.com>
 <e6d494d7-e557-484e-8b0c-848539e28239@riscstar.com> <87tskrlebl.ffs@fw13>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <87tskrlebl.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 1:25 PM, Thomas Gleixner wrote:
> On Fri, Dec 04 2026 at 17:46, Alex Elder wrote:
>> On 11/9/26 4:37 PM, Alex Elder wrote:
>>>> You want to use generic_handle_demux_domain_irq(), which allows you to
>>>> actually implement affinity settings for individual interrupts.
>>>
>>> That sounds better, thanks for pointing it out.
>>
>> Implementing affinity for individual interrupts would be great.
>> We have a bunch TX and RX queues with independent DMA channels
>> so it might be beneficial.
>>
>> However I don't think it will work, and if what I'm saying
>> is correct, maybe you can guide me toward a way we can still
>> use something like this.
>>
>> I'm going to reproduce the core of the function, with
>> line numbers, so it's less split up and easier to refer to.
>>
>>    1  chained_irq_enter(chip, desc);
> 
> Missed to point out that you should use
> 
>         guard_chained_irq(chip, desc);
> 
> instead.

OK, I see that available in linux-next.

>>    3  status = irq_reg_readl(gc, INT_STS_OFFSET);
>>    4  for_each_set_bit(hwirq, &status, HWIRQ_COUNT)
>>    5      generic_handle_domain_irq(irq_domain, hwirq);
>>    6
>>    7  /*
>>    8   * Clear the MSI flag. Most interrupts within TC9564 are
>>    9   * leveh-high type. If any interrupts are still asserted
> 
> Most? Better all of them are or you are in trouble with handling those
> which are edge type via handle_level_irq() independent of redirect.

Each interrupt/event that "feeds" the MSIGEN unit is a level
interrupt.  I'm not sure why it was worded that way.

> 
>> 10   * then clearing this flag will cause the (edge-triggered)
>> 11   * MSI to be regenerated.
>> 12   */
>> 13  irq_reg_writel(gc, MSI_MASK_VALUE, MSI_MASK_CLR_OFFSET);
>> 14
>> 15  chained_irq_exit(chip, desc);
>>
>> The key parts are the loop on lines 4 and 5, and the write
>> on line 13.
>>
>> Your suggestion is to replace generic_handle_domain_irq()
>> on line 5 with generic_handle_demux_domain_irq().
>>
>> The two functions differ in that the "demux" one calls
>> demux_redirect_remote(), which is able to ship handling
>> of sn IRQ over to another CPU, via a call to
>> irq_work_queue_on().  If that happens, the redirected
>> handler completes asynchronously (right?).
> 
> Correct.

Thanks for confirming.

>> The bits in the INT_STS_OFFSET register represent 17
>> possible interrupt conditions--8 RX + 8 TX DMA interrupts
>> plus a general MAC interrupt.  I suspect it won't be
>> unusual to have more than one condition pending when
>> a single MSI interrupt fires.
>>
>> The problem I see is that the final irq_reg_writel()
>> call is telling the MSIGEN hardware that we have
>> finished handling *this* MSI interrupt, which implies
>> we have handled some number of underlying conditions.
>>
>> But if demux_redirect_remote() queued an interrupt
>> condition to be handled on a different CPU, its
>> handler might not have completed yet.  And in that
>> case, we should not issue that irq_reg_writel().
> 
> As your input interrupts to the MSIGEN IP are level type according to
> the generic chip initializer in your patch, the obvious solution here is
> to implement the irq_chip::irq_pre_redirect() callback, which is invoked
> _before_ the redirect.

Yes, I see that's called by demux_redirect_remote(), which
allows us to do something before checking the CPU affinity
and (possibly) forwarding the handling to another CPU.

> static void tc_irq_pre_redirect(struct irq_data *data)
> {
>          struct irq_chip_generic *gc = irq_data_get_irq_chip_data(data);

Looks like you don't use gc.

> 
> 	irq_gc_mask_set_bit(data);

On this chip, each IRQ is masked (disabled) using
irq_gc_mask_clr_bit() (that's what chip->irq_mask
is assigned to).  So we'd do that instead here.

> }

I'm going to restate what you said to make sure I've got it.

> That's unfortunately a redundant operation as handle_level_irq() masks
> anyway, but that's harmless. This can be optimized and probably replaced
> by a generic implementation. We'll do that once we have a couple of
> users and can see their requirements. So far they are straight forward
> and very much the same. Let's see.

I think this is the key point:

The reason we want to mask it (redundantly) *before* a
possible redirect is to ensure there is no window in which
the individual level interrupt is not yet masked (before
we unmask the MSI interrupt).


handle_level_irq() masks and acks the specific level
interrupt.  But if that interrupt gets redirected to
another CPU, masking it could happen *after* the "unmask
MSI" write performed on the original (looping) CPU.  In
that case we will have neither acknowledged nor handled
(nor masked) the redirected IRQ type, so another MSI
would be generated.

> So if the interrupt is not yet handled, the input line is still active,
> but the masking excludes it from the re-trigger condition of the MSI
> output block.
> 
> After handle_level_irq() completes (either local or remote) the
> interrupt is unmasked again (if appropriate) and everything works as
> before. If the interrupt input line is still or again active, then the
> retrigger logic will send another MSI message.

Masking is not a (reference) counted operation, so the
existing unmask does the job even with the redundant
mask operation.

> That's not different from how temporarily disabled level or threaded
> level type interrupts are handled.
> 
> Hint: You could have looked at the two in tree users of this mechanism :)

I see irq_pre_redirect assigned in *four* places in linux-next
(including the two in "pcie-designware-host.c").

In any case, your explanation was *way* better and more concise
than me concluding these things from reading that code, and was
extremely helpful.


A few last comments/questions:
- In both "pcie-designware-host.c" and "irq-al-fic.c", a no-op
   function is assigned to irq_chip->irq_ack.  They both use
   the irq_ack callback for non-SMP builds.  We don't, so I think
   I can simply leave the irq_ack pointer NULL.  Correct?
- Is it *necessary* to define an irq_set_affinity callback?
   If so, is irq_chip_redirect_set_affinity() fine to use?
- Despite what those other two do, it doesn't seem necessary
   to surround this code in #ifdef SMP (but I guess I will).


This is not an involved change (it's all about understanding
and testing) so I hope to turn it around with a new version
in the next day or two.

Thank you very much.

					-Alex
> 
> Thanks,
> 
>          tglx

