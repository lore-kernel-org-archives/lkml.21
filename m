Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681145;
	b=B3sQJzeOwGFfKVPD7K/CQXKGuqf1PrFk7FXa+6B8Eks4Km7pZrOUPop1lMb2e8abuJ+b
	 ckhMK+Z9C1IrE6bWLjeLdAyRNNdGsy+oktTmYs4oIaZLous0YdiMps0CLDX66w9e6SvPc
	 toUcpXtjWfWnVfEOeHERxiAIE3j9v4YAAqjMm1KR6vnwlWw2DXFFlx0Wx8cnVtUTLeSVF
	 +IgMSl1ejcy3iAumVdGZH0pQ7cPl19zVz3ycIRZaY5PpvdjM2U0KZtO7w4/IScqlBQ+AE
	 NCo0FylFCW2R8S4X6KK8y9wWRl/uJC3/RFaMmnmq98e3vWNBYDzr+FfSspzAAmhD7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=aMkI3ksdmstNRNxkVVdMZsOOasnHICYOrFoZ4i73syw=;
	b=UgCWFsKOQfPA2/gG4PT9v3lEbOC1viDTKpAkvndyS9C2MSa/FI5edqM/4HfpWyTBbIPx
	 OP4FOMzxb8e5XZJdyIoSni8x1g6hhoRhExBndNqaUFLo1Gy6BmMVgbk76lbcjU0G5LTNz
	 zkrF22Ez5Vf2qIZJfFY3u+RrryragAbI4RDxPxs/UPkG8oCJA7Ftb2dYO+LSIoyemACq8
	 L3Mx/uNOm6jIcDS2WDlBAIgQs0Swt2zjvSzbsKq2/2y903Mkc1ulU/2xp87tdCjPW/hQ9
	 S3kTuJb0tCDTiXqTCwzRiMXVg/VHmUshlrxwypjQzKt8NEbhjULnedcOiIGi9zAWhiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDt4wQk5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC29606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDt4wQk5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43101F00936;
	Mon,  7 Dec 2026 22:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681144;
	bh=aMkI3ksdmstNRNxkVVdMZsOOasnHICYOrFoZ4i73syw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=PDt4wQk5kXgBPbYtmElvuhMxI3T2ZL5wktzs8M8GvfGLz7G1W7gTqugVuvDHXMgJm
	 WP5/zkK72KvXXYh7ecCsuRrLoaqK4/LLqdQ+8MJbYNZO1g61435oNVXcmhHWtMPBkX
	 LLdCa0uk0paQPmZvHx/obyoy6BDB0judvzZA48d5BkaawRPz1dg3xB0oSCnQkEJnj3
	 RjFgy6OUC0TVTT0YeI3xB/UcjCOlVuoqTmbuYvQypHRJ26blxtS2Ry7zkqMVNJyhRG
	 hl0am1NOA/vZUormaB84/ooN/2OqiNm6HK/5Yt0Q741gl3mJP6rfIlyGW01yWpxrac
	 t3v2FacrfBLbw==
From: Thomas Gleixner <tglx@kernel.org>
To: Ashok Raj <ashok.raj@oss.qualcomm.com>, Linux ARM Kernel
 <linux-arm-kernel@lists.infradead.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Vladimir
 Murzin <vladimir.murzin@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Jinjie
 Ruan <ruanjinjie@huawei.com>, Liaochang <liaochang1@huawei.com>, Marc
 Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>, Jonathan Cameron
 <jonathan.cameron@oss.qualcomm.com>, Ashok Raj
 <ashok.raj@oss.qualcomm.com>, Sathvika Vasireddy
 <sathvika.vasireddy@oss.qualcomm.com>
Subject: Re: [RFC PATCH v1 1/2] genirq: Add migratable NMI registration mode
In-Reply-To: <20261114234946.818072-2-ashok.raj@oss.qualcomm.com>
References: <20261114234946.818072-1-ashok.raj@oss.qualcomm.com>
 <20261114234946.818072-2-ashok.raj@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:05:41 +0100
Message-ID: <87fqw8kaq2.ffs@fw13>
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

On Sat, Nov 14 2026 at 15:49, Ashok Raj wrote:
> diff --git a/include/linux/interrupt.h b/include/linux/interrupt.h
> index ee2dd5349697..58c917ce7655 100644
> --- a/include/linux/interrupt.h
> +++ b/include/linux/interrupt.h
> @@ -46,6 +46,7 @@
>   * IRQF_TIMER - Flag to mark this interrupt as timer interrupt
>   * IRQF_PERCPU - Interrupt is per cpu
>   * IRQF_NOBALANCING - Flag to exclude this interrupt from irq balancing
> + * IRQF_NMI_MIGRATABLE - NMI source can be migrated during CPU hotplug

What has this to do with CPU hotplug. If affinity can be set for an NMI,
then obviously hotplug can migrate it. So restricting this to hotplug
migration makes no sense at all. All of this is a big misnomer.

>   * IRQF_IRQPOLL - Interrupt is used for polling (only the interrupt that is
>   *                registered first in a shared interrupt is considered for
>   *                performance reasons)
> @@ -86,6 +87,7 @@
>  #define IRQF_NO_AUTOEN		0x00080000
>  #define IRQF_NO_DEBUG		0x00100000
>  #define IRQF_COND_ONESHOT	0x00200000
> +#define IRQF_NMI_MIGRATABLE	0x00400000
>  
>  #define IRQF_TIMER		(__IRQF_TIMER | IRQF_NO_SUSPEND | IRQF_NO_THREAD)
>  
> diff --git a/kernel/irq/irq_test.c b/kernel/irq/irq_test.c

Please don't mix functional code changes and tests. They need to be seperate.

> +#ifdef CONFIG_SMP
> +static bool irq_is_migratable_nmi(struct irq_desc *desc)
> +{
> +	return irq_is_nmi(desc) && desc->action &&
> +	       (desc->action->flags & IRQF_NMI_MIGRATABLE) &&
> +	       desc->irq_data.chip->irq_set_affinity;
> +}
> +#endif

Just distinguishing this via the existance of the set_affinity() callback is
as wrong as it gets. The underlying chip has to indicate that it can
support affinity changes of NMIs. The chip can have the SUPPORTS_NMI
flag set and provide a set_affinity() callback but relies on the core code
to prevent invoking it. You cannot assume that this just works because
it did not explode in your face right away.

> @@ -2299,7 +2312,9 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
>  	if (irqflags & (IRQF_SHARED | IRQF_COND_SUSPEND | IRQF_IRQPOLL))
>  		return -EINVAL;
>  
> -	if (!(irqflags & IRQF_PERCPU))
> +	/* Exactly one NMI topology must be specified. */
> +	if (!!(irqflags & IRQF_PERCPU) ==
> +	    !!(irqflags & IRQF_NMI_MIGRATABLE))
>  		return -EINVAL;
>  	if (!handler)
> @@ -2311,7 +2326,11 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
>  	    !(irqflags & IRQF_NO_AUTOEN)) ||
>  	    !irq_settings_can_request(desc) ||
>  	    WARN_ON(irq_settings_is_per_cpu_devid(desc)) ||
> -	    !irq_supports_nmi(desc))
> +	    !irq_supports_nmi(desc) ||
> +	    ((irqflags & IRQF_NMI_MIGRATABLE) &&
> +	     (irqd_is_per_cpu(&desc->irq_data) ||
> +	      irq_settings_is_per_cpu(desc) ||
> +	      !desc->irq_data.chip->irq_set_affinity)))
>  		return -EINVAL;

Bah. This really needs to be seperated so that it's entirely clear what
this is about.

request_nmi() want's to be renamed to request_percpu_nmi() and then
request_nmi() can be used for these magic mushroom NMIs.

That also requires to have a dedicated flow handler function. Just
because the GIC happens to work for you does not mean it's actually
bullet proof given the amount of broken GIC implementations out
there. Aside of that this just opens a door for other architectures to
provide "NMI" support that way.

The flow handler must provide some basic re-entrancy protection which
prevents that the thing is executed on two CPUs in parallel. If that's
detected it needs to warn and ignore the NMI. That might result in the
originating device becoming stale due to a non-handled NMI, but that's
better than dying from silent data corruption in a non-debuggable way.

Thanks,

        tglx
