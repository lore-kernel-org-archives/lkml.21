Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368600;
	b=K4rTkYInKfeuJv5aEN9SvLKFtEENmTNmbfzuU8ZrfB+KRShWkMd5YA4cW2Hhs+eCECce
	 VTNo+1eP8GaM8dMBf05dDY+nXkiP2GpF5E72XDAcKftZwRuzxW3rhoe96CWDZvc85Ix7E
	 dkEDEgQWz4XvjU1p1zOkYj1d3vP8A/kzrgNPPOsp9zucP4MHvYVegDTPcYK9o3eaoNS5Y
	 DQbh03QhamA2bYrWyRTF1KY0uyypTildLW6E3LXDOzHnIozBHq2mseNBwqfdZ1irLurae
	 C8mCgUq5x6wMTBGf19Dvjli/6DuOfM2eyriqBlwK21uMp1CeKE7bGRELmLdcFH0Zsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=ucEeIvCmyNj5dL7S6MdoDjGPBRyl0CqvoHW8+rrkRV0=;
	b=u0gSiGACEN4V6CV2jdZop9B9qb6NL8Tp3zGLwfo8QahZ8OEn3+XRIwmdaNVkl1GXItGr
	 IXfcK6oXP+RcnwOm60BUZRZ5ry9sUqsxtZdPWxBvpjFDpTAYD/6xR7eKVhMzE5nMlY9Pb
	 JSm2SiKG5isP0IzBFaC3Xhd5gyCkolRByYfeRG1uAxDlNV2C13D/RH6OkTtQfkPMZ1Wbf
	 ILe3/z0BldWLvLQXAWuPtfQTw8OxN3q55S7FX/8zYvDjbZld8ILkiuZ8vGoHOYb9y+dOV
	 b+AjZ5C1Ps2TikpsMVh5pSWp4pARwAyPuOpGCpWt3vFAQapf4tCkCgLOwQ6aSB1ihRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4eieYvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CDA606A684
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4eieYvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AF91F01564;
	Tue, 15 Dec 2026 21:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368599;
	bh=ucEeIvCmyNj5dL7S6MdoDjGPBRyl0CqvoHW8+rrkRV0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=c4eieYvgRl8OvTfrNUCvIDADJOhuMdFD8RdJNQ+eq1gBcOaPwo9yTZIpE7eFyYOm7
	 TVWCch7ufGP+kaKIjrHEa2oi6EdwQsDplmiCoUdMrool1vdiUEgvdzMWRKmBV7EjpE
	 0IfiCYAeUzZgUUv8aGslbnUgwhBhGlVnK/VjeuesCJDazBt7oWL7/t8q0hmvWP/a9b
	 R6wbNTEAqmkTl5pTYrD5bTJTeYT1+ktYP2Hoy1mIA1hjsXyP1g5y89oCuDwHl6SwFw
	 laMYHwtANBQzTmFtFnj5hL8NA/JpynGvlQBLUAXBUVD/hFzVwaO4SZNKinUkCkwW3w
	 H8XsNk2Di7S1w==
From: Thomas Gleixner <tglx@kernel.org>
To: Vladimir Murzin <vladimir.murzin@arm.com>, Ashok Raj
 <ashok.raj@oss.qualcomm.com>, Linux ARM Kernel
 <linux-arm-kernel@lists.infradead.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Catalin
 Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark
 Rutland <mark.rutland@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Jinjie Ruan <ruanjinjie@huawei.com>, Liaochang <liaochang1@huawei.com>,
 Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>, Jonathan
 Cameron <jonathan.cameron@oss.qualcomm.com>, Sathvika Vasireddy
 <sathvika.vasireddy@oss.qualcomm.com>
Subject: Re: [RFC PATCH v1 1/2] genirq: Add migratable NMI registration mode
In-Reply-To: <47108a8e-f5db-478a-bcaa-051485db7d3e@arm.com>
References: <20261114234946.818072-1-ashok.raj@oss.qualcomm.com>
 <20261114234946.818072-2-ashok.raj@oss.qualcomm.com> <87fqw8kaq2.ffs@fw13>
 <47108a8e-f5db-478a-bcaa-051485db7d3e@arm.com>
Date: Tue, 15 Dec 2026 22:03:15 +0100
Message-ID: <87sdzydzos.ffs@fw13>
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

On Mon, Dec 14 2026 at 14:04, Vladimir Murzin wrote:
> On 12/7/26 22:05, Thomas Gleixner wrote:
>>> +#ifdef CONFIG_SMP
>>> +static bool irq_is_migratable_nmi(struct irq_desc *desc)
>>> +{
>>> +	return irq_is_nmi(desc) && desc->action &&
>>> +	       (desc->action->flags & IRQF_NMI_MIGRATABLE) &&
>>> +	       desc->irq_data.chip->irq_set_affinity;
>>> +}
>>> +#endif
>> Just distinguishing this via the existance of the set_affinity() callback is
>> as wrong as it gets. The underlying chip has to indicate that it can
>> support affinity changes of NMIs. The chip can have the SUPPORTS_NMI
>> flag set and provide a set_affinity() callback but relies on the core code
>> to prevent invoking it. You cannot assume that this just works because
>> it did not explode in your face right away.
>> 
>
> Do I understand correctly that an example would be an chip that
> defers an NMI affinity change until the next delivery, but would
> then need to run the migration code from NMI context?

The point is that we have interrupt chips which have an affinity
callback _and_ the SUPPORTS_NMI flag set.

But because NMIs are only supported as per CPU there is no way to modify
the affinity, e.g. via /proc/irq/$N/.... because per CPU interrupts are
excluded there.

So if you suddently lift the per CPU restriction for NMIs the interrupt's
affinity setter interface gets exposed.

What guarantees that the affinity setter of the IRQ chip is safe
vs. NMIs?

The delayed setting is just one (unrealistic) example, but there might
be other restrictions to that.

So blindly enabling this on any chip which advertises SUPPORT_NMI is
just asking for trouble down the road.

>> request_nmi() want's to be renamed to request_percpu_nmi() and then
>> request_nmi() can be used for these magic mushroom NMIs.
>> 
>
> request_percpu_nmi() already exists for per-CPU NMIs. AFAICS the Arm
> PMU driver appears to be the only request_nmi() caller that explicitly
> pins the NMI to a specific CPU. The other callers appear to be
> mushroom NMIs that pass IRQF_PERCPU to satisfy the request_nmi()
> check.

Indeed. What a mess....

>> That also requires to have a dedicated flow handler function. Just
>> because the GIC happens to work for you does not mean it's actually
>> bullet proof given the amount of broken GIC implementations out
>> there. Aside of that this just opens a door for other architectures to
>> provide "NMI" support that way.
>> 
>> The flow handler must provide some basic re-entrancy protection which
>> prevents that the thing is executed on two CPUs in parallel. If that's
>> detected it needs to warn and ignore the NMI. That might result in the
>> originating device becoming stale due to a non-handled NMI, but that's
>> better than dying from silent data corruption in a non-debuggable way.
>> 
>
> Do I understand correctly that flow handler would bail out as early as
> possible, without even issuing an (optional) EOI for that NMI?

It obviously has to EOI that NMI on the CPU it's running on.

That's all a massive pain in the ... and needs a lot of careful thought
how to handle all of this in a sane way.

Thanks,

        tglx
