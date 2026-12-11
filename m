Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014478;
	b=iW/UCXX3UeqD33B09XKOB3jSkORcP/J9ferHkC3GGjxWSzixVN8vTdR+TroHgUXbdssr
	 lnVcz1BvxwG5XbHWpW2Of0aEXWc9w1JW3utjISdjYAYWlquHDMr0zGBSqaSGMCDxGo66V
	 rJZheAMzdEI+iu9Elrq9qhw9KPB4bCDA76BV0Sh1AkLTldfND9tQnmQpp09OLeBjy8QOI
	 WWAYZpQhlMeEmdcGP9hk83lWZVbN9LYAbMMnBgS1z6SYzhgaXZ6IAjeiNAl8419R8zPwj
	 pgM2K1ZqPSOpSAYbhzQnVDowzL6sOhJb7zjxnTYaI6rm6T0vkFDBXdpYCk+qiIu/MKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
	b=uUoYoMnmnPDg9hUpiuPS2cU8QyN0OEeInv0RR0r7xRnShKxa3l75RczgSPLE5M+2fo6r
	 g/bqp/K5TbojuNHRcsdwCKBMKD+V1iVX3l9wIoXKDwTFEjHoJN3ha43Sq+NKReHATflhK
	 PrMhVhHDNdw3DjNX4ssggDIoxonc1cEsiP3QiW1A4yQKRDdNzTnFD6hpHdybCTkw6T78R
	 y4DL7Ak1Tob5NCzr/vFFzbLDY32na8sobgZXFSljZGmxLDdb4od9/Yj1PYForucXJK8Js
	 pwMSgunVqiKVz4ljQ0Bj4o5bCby3i+BQmMF4UQhmuu8p0vJacJp1wO4RTR7tW88T86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iPCLC1CK;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2C1606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F2C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iPCLC1CK
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862a5b64755so733985a34.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014476; x=1797619276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
        b=iPCLC1CK2uxq/WWiw02Y+i3Zoz+xz78nLyBqjstyqTuTanLqvJ5KQaaYe+HNIZYGhu
         YSSYBjr5+vGAZfWd2Qrk+Vn1XWES0RvgNCHuvBk12W0Aenhhlnpx/Vz42jKCooAWd46U
         MDTapwOhu2KGemq7c1HbDBE2nPFaX1vnmF5XZKB9FAZKaQQ80Feh2LyZs2MEzgMG2hLf
         Azrfj1I33ug14Xg0whh1fJRqkSHb7EGzsZ6AAvv68wcMZdaXOeNvedrSbOyax0EFZO2s
         QYs6l3kBPMDh+EcGOnLaiK7cKa2QMfqz4vrDhUANcp/6itS9FE8qa7BNtF70PM5wdtxq
         DtPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014476; x=1797619276;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
        b=NZLt2uDn6uZWVC94QBqb813rw8zbYhNjgacvfMCOcrvo2S/Z0AXhsKkPOm+G+9KPqm
         YfJcckopnKCRvJkR0b/6mzueQfw2OOZn7nT9OYRco4oMKSzCVkor9QJq/AUdTDoJtyJK
         e4VRGuIXZmSPj5NTu36hDcSv3hgKxMTY685HnUY2eWBR333nKe3efZEw0VDF5mUlZDeI
         ASwsj59C8OdDyDtn9C88Tq5uIV62A5g0cVSN2wZojDVTNBKaXl4D0OqMTZOhhFCLTzl/
         v/DRdZG4IYSW7sfcHvVK2DJ28nsliHIe+U2uAD9Z0ejlQnHPO1S/iECj1Urs+8O/uKkG
         PaXg==
X-Forwarded-Encrypted: i=1; AL+hErFLeN+48MtIQugFWqI/vSMNuzIVoMz9/LHcvVN1PZYI85cd5znEAKWZ9OzrS9IJCDvZX/Ni22j1X6W5PZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/F+Vh9n6bBhmOMz9ROuFl8DCK+Y9+D8nO9xyTjnE/NMq1bOoG5
	2Tphe4+joE7esx/TsywP0gkgAIw0YHFevf2rMP7LlEbGaGrZH9afds4pl9p74PLpf+Y=
X-Gm-Gg: AZFdTZcnGOkjuRNQWXpBgug0QVO+EBfOiu6xUv3HgzbWZbZKzDZcOcy9NDBjkl0puc3
	+GMb7b5nXwulh2367AwY29X+4g4MKa/rzEkl72DvUn4I7P/nTh/GL3pr6RRrSoTxPZkCDmlNwYC
	+4Mb0K1CpvdKbkX2xdm45U+r0SYAgEIFGd9JdSuvToXQSF15g1pW1Vws12HmdAHGw5Z/bo9eQOc
	M+GFvTbTQ7dWokVUnA22wr31EmHhmf/lg6sFWxqIp241IKV0gAEqvlBzila6GEx5G/CtRXagikv
	QREt1HYuK79dVSBtBQtWM9H2eCvdpT/ltEe/Qq33D7wBoU1621NraiSKFkot0MzwLp8aZ42X26G
	xnVlgbliwGhBT+dnl5hfU51jJ4LFyedBrPiQbcKXqBGfO43valu17H3r5mANu/LNv1VWwrtjfc/
	NkztO0JOY6WF+oUDOEM/eNDiL4rcNIc9s9YnrDUMsyvCVFBuMvOQ4M4k5FWBAFNta1ziEilo8dP
	qUdhQHsdbsnjW9M31YXXztgnc3M6xLNTXL6hX4PxPYBNRE8iBNCaf3FdefJjRjyme5IlA1+kp2a
	rNzwlildshtoVmEIZLmYpZsU/CaPguJl
X-Received: by 2002:a05:6830:441f:b0:863:f069:4b91 with SMTP id 46e09a7af769-8645bf03f0cmr3907287a34.11.1797014476107;
        Fri, 11 Dec 2026 10:41:16 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:15 -0800 (PST)
Message-ID: <c7875df7-7dfb-44d0-aa2d-dd04d13d7a72@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:14 -0600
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
Subject: Re: [patch 1/5] genirq: Prevent chained handler installation on
 redirect interrupts
To: Thomas Gleixner <tglx@kernel.org>, LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Mark Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>, Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261211162752.390735087@kernel.org>
 <20261211163655.790324886@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.790324886@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Demultiplexed interrupts with affinity (redirect) support are executed
> asynchronously and therefore can run into a situation where the first event
> executes the handler on CPU A and in case of a new event (edge allows that)
> a second instance is redirected to CPU B due to an affinity change. That
> causes concurrent execution because chained handler lack re-entrancy
> protection.
> 
> Regular interrupts do not have that issue because the flow handlers are
> re-entrancy protected.

You don't say what the patch is actually doing, but what I see is:
- You define a new function irq_setup_valid() to encapsulate checks
   done for __irq_do_set_handler().  It ensures a chained handler has
   a chip and does *not* allow an irq_pre_redirect callback.
- For non-chained handlers, the new function ensures the handler or
   (if there's hierarchical support) an ancestor has a chip defined.
- You change the type to bool of the is_chained argument
   to __irq_do_set_handler()

I have one more comment below.  This change looks OK to me,
but I'll leave it to others to provide a proper Reviewed-by
tag.

					-Alex
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
>   kernel/irq/chip.c |   74 +++++++++++++++++++++++++++++-------------------------
>   1 file changed, 41 insertions(+), 33 deletions(-)
> 
> --- a/kernel/irq/chip.c
> +++ b/kernel/irq/chip.c
> @@ -943,39 +943,47 @@ void handle_percpu_devid_irq(struct irq_
>   		chip->irq_eoi(&desc->irq_data);
>   }
>   
> -static void
> -__irq_do_set_handler(struct irq_desc *desc, irq_flow_handler_t handle,
> -		     int is_chained, const char *name)
> +/*
> + * Validate that there is a valid interrupt chip installed.
> + *
> + * Chained handlers require that the outermost chip is set up when the handler
> + * is installed because the interrupt is immediately started up.
> + *
> + * This is critical for hierarchical domains because the outermost chip is the
> + * last to be installed. This catches the case where a domain in the inner
> + * hierarchy tries to install a chained handler.
> + *
> + * It also ensures that the outermost chip is not supporting interrupt
> + * redirection for affinity management when a chained handler is installed,
> + * because chained handlers lack re-entrancy protection.
> + */
> +static bool irq_setup_valid(struct irq_data *irqd, bool is_chained)
>   {
> -	if (!handle) {
> -		handle = handle_bad_irq;
> -	} else {
> -		struct irq_data *irq_data = &desc->irq_data;
> -#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
> -		/*
> -		 * With hierarchical domains we might run into a
> -		 * situation where the outermost chip is not yet set
> -		 * up, but the inner chips are there.  Instead of
> -		 * bailing we install the handler, but obviously we
> -		 * cannot enable/startup the interrupt at this point.
> -		 */
> -		while (irq_data) {
> -			if (irq_data->chip != &no_irq_chip)
> -				break;
> -			/*
> -			 * Bail out if the outer chip is not set up
> -			 * and the interrupt supposed to be started
> -			 * right away.
> -			 */
> -			if (WARN_ON(is_chained))
> -				return;
> -			/* Try the parent */
> -			irq_data = irq_data->parent_data;
> -		}
> -#endif
> -		if (WARN_ON(!irq_data || irq_data->chip == &no_irq_chip))
> -			return;
> +	struct irq_chip *chip = irqd->chip;
> +
> +	/*
> +	 * Chained handlers require the outermost chip to be there and not
> +	 * redirect enabled
> +	 */
> +	if (is_chained)
> +		return chip && chip != &no_irq_chip && !chip->irq_pre_redirect;
> +
> +	/* At least one valid chip must be available independent of @is_chained. */

s/ independent of @is_chained//

Nice that there's no need for the #ifdef.

> +	for (; irqd; irqd = irqd_get_parent_data(irqd)) {
> +		chip = irqd->chip;
> +		if (chip && chip != &no_irq_chip)
> +			return true;
>   	}
> +	return false;
> +}
> +
> +static void __irq_do_set_handler(struct irq_desc *desc, irq_flow_handler_t handle,
> +				bool is_chained, const char *name)
> +{
> +	if (!handle)
> +		handle = handle_bad_irq;
> +	else if (WARN_ON(!irq_setup_valid(&desc->irq_data, is_chained)))
> +		return;
>   
>   	/* Uninstall? */
>   	if (handle == handle_bad_irq) {
> @@ -1021,7 +1029,7 @@ void __irq_set_handler(unsigned int irq,
>   		       const char *name)
>   {
>   	scoped_irqdesc_get_and_buslock(irq, 0)
> -		__irq_do_set_handler(scoped_irqdesc, handle, is_chained, name);
> +		__irq_do_set_handler(scoped_irqdesc, handle, !!is_chained, name);
>   }
>   EXPORT_SYMBOL_GPL(__irq_set_handler);
>   
> @@ -1032,7 +1040,7 @@ void irq_set_chained_handler_and_data(un
>   		struct irq_desc *desc = scoped_irqdesc;
>   
>   		desc->irq_common_data.handler_data = data;
> -		__irq_do_set_handler(desc, handle, 1, NULL);
> +		__irq_do_set_handler(desc, handle, true, NULL);
>   	}
>   }
>   EXPORT_SYMBOL_GPL(irq_set_chained_handler_and_data);

