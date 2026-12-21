Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.180.27.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854527;
	b=oZyxOZQNSGLAmbE7wySGGvLbvnvMIC26sk1v7/A/Q7MtbCz1NYrefzNDB3rf0gSlEJZ7
	 RyqAxPYwaMRS9jdhsEHGFXq15cPEk901oEkFrSP4hlERbcS3Pr1Cw7vVOCdcAYkKb90sr
	 doAthGw3TAd7YCF5+rJZlQ1LQkH1IfjcKRCjGIIBpBYNJwrghWDseThAl7kPXu6FgT1Vo
	 cla0mMNkbGzEzXWR3pgMolTCNsH+MQ/Xq58f+dVUftxmljUYXT9ljfz8CGGTu0cJkYY+U
	 Y474wMsYSpNbY+3E3CtrWo4CDDz53donWznBt6HEbzdf4RS1hd42UXWKDWwOJ+zVi8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854527;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gmxFo0ny3NWsIVCk8cyMi8daOJmmdGCvgpFXK/Xkj7w=;
	b=u1n6OnBG0Hdrfx/wP+auNkiEjsHmUxxSzVyIcI2Jg+fAI1vnp3IzbYxzEmFuLMFeuJlT
	 Hn9o+mxxCD6qPK6xbO5wN2gd3xNWg72VXU9UYuqbGVnHeGBcUkxqNnfQC+WDIIhQOZ64w
	 8IsTx2DI83iCbUA1jOq2ndLLWCsCK5PXt3b/aP4mk9nlL+fZ5KhluxxxuF82Z7KGc5LHm
	 2nTQR16+VJHI5IaGd4OFEW7ziD/W6GMgXpYsqOrFD2KKgTH96bLBSSqlXATEfV/j55uyH
	 jp1JRbjFqdjsJWvZisP5ecwFqyG0ORPxqxNdTxRalFq1pR+zlG/Vh6XLrTjayS9BCYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sai.msu.ru;
	spf=pass smtp.mailfrom=sai.msu.ru;
	dkim=pass header.d=sai.msu.ru header.i=@sai.msu.ru header.a=rsa-sha256 header.s=mail header.b=mx0UCkEK;
	dkim=pass header.d=sai.msu.ru header.i=@sai.msu.ru header.a=rsa-sha256 header.s=mail header.b="a70NXy/K";
	arc=none smtp.remote-ip=93.180.27.60
Received: from mail.sai.msu.ru (mail.sai.msu.ru [93.180.27.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F05B606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F05B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sai.msu.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sai.msu.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sai.msu.ru header.i=@sai.msu.ru header.a=rsa-sha256 header.s=mail header.b=mx0UCkEK;
	dkim=pass (2048-bit key) header.d=sai.msu.ru header.i=@sai.msu.ru header.a=rsa-sha256 header.s=mail header.b=a70NXy/K
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=sai.msu.ru; s=mail;
	t=1797854517; bh=9y4FyGa2lyRUaP6c4ajT+gjxcFCujbkQZtKx/LD2lTE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=mx0UCkEKJCuxZgXkhtgVVai4t28li9/abuVJIjkmvQKfzsKR4LL+Cf02yiancdMvb
	 LHQmrNHrBsV8k3t2HKWHN2cNliUvRl8wuBK06AENArxKyIVMl9n6brB33QQkM30Dvu
	 lBfS5+tJVsbOegL1ik6nioYCnWmjurkHCxPfRf0JX5CJsMhzL243V1z1wePb3yFTcR
	 fMoBj6FBPABSRbXfM90jmcsBWkXNIWLISYNgcTJelRe+qkqp6RXKV2ZtyepYtikUOe
	 H3h0lkKtW7nBlZamWVOjhX0JdVA6GA4A9haRAs2yg2gy/Jto+0tj7X2iq3+TzDoGDX
	 aYKoxRv/9Ljvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sai.msu.ru; s=mail;
	t=1797854517;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gmxFo0ny3NWsIVCk8cyMi8daOJmmdGCvgpFXK/Xkj7w=;
	b=a70NXy/KwXzvekIA79UcPksUz1Q2j5oHAkuhNK9Dog9JPH6GcpBF3nlvlDqvYibbrQlrEt
	3Ww99r8/ZxYTDLXx7id2i2OJLT0SXSJFTN5/tZgUJbpseLVUpt9Sg+cvzwoE10ky0qi13T
	pxQQ6YhHkO4Lntciz3VuO6x5Pbhm4ldj1kIlU9o/ksYnetdyzIvuSpErB9RVJZCfBJmvzA
	pSKhojWJEnUlQ7+ozzwvg80EyzBeQ5BlGcD3yCnW5d7s45rN2KCNf9Tlp0UnibvY0ruLyA
	jKWbzbFsZJJb+q7vR36LrUfOLW2thvIjCd7MPY5ClY00r94RBmGA1BILMs7LTQ==
Received: from [192.168.1.69] (unknown [95.165.9.19])
	by mail.sai.msu.ru (Postfix) with ESMTPSA id 2ECCE1602AA;
	Mon, 21 Dec 2026 12:01:57 +0000 (UTC)
Message-ID: <148c38b3-22aa-4218-863a-77861ae321c8@sai.msu.ru>
Date: Mon, 21 Dec 2026 15:01:54 +0300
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
Subject: Re: irqdomain API: how to set affinity of parent irq of chained irqs?
To: Radu Rendec <rrendec@redhat.com>, Marc Zyngier <maz@kernel.org>
Cc: =?UTF-8?Q?Marek_Beh=C3=BAn?= <kabel@kernel.org>,
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 pali@kernel.org, Brian Masney <bmasney@redhat.com>
References: <20220502102137.764606ee@thinkpad> <87mtg0i8m8.wl-maz@kernel.org>
 <20220502174559.78f5cbc0@dellmb> <87fslr7ygl.wl-maz@kernel.org>
 <d1166229fdead30fcbf3c2bd88ca1bd4ebffbce9.camel@redhat.com>
 <86lej4uk2r.wl-maz@kernel.org>
 <5d033158358b441696c72ebb87548e0ff3beba4a.camel@redhat.com>
Content-Language: en-US
From: "Matwey V. Kornilov" <matwey@sai.msu.ru>
In-Reply-To: <5d033158358b441696c72ebb87548e0ff3beba4a.camel@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Hi all,

21.04.2023 01:22, Radu Rendec пишет:
> Hi Marc,
> 
> On Fri, 2023-04-07 at 10:18 +0100, Marc Zyngier wrote:
>> On Fri, 07 Apr 2023 00:56:40 +0100, Radu Rendec <rrendec@redhat.com> wrote:
>>> Are you aware of any work being done (or having been done) in this
>>> area? Thanks in advance!
>>>
>>> My colleagues and I are looking into picking this up and implementing
>>> the new sysfs interface and the related irqbalance changes, and we are
>>> currently evaluating the level of effort. Obviously, we would like to
>>> avoid any effort duplication.
>>
>> I don't think anyone ever tried it (it's far easier to just moan about
>> it than to do anything useful). But if you want to start looking into
>> that, that'd be great.
> 
> Thanks for the feedback and sorry for the late reply. It looks like I
> already started. I have been working on a "sandbox" driver that
> implements hierarchical/muxed interrupts and would allow me to test in
> a generic environment, without requiring mux hardware or to mess with
> real interrupts.
> 
> But first, I would like to clarify something, just to make sure I'm on
> the right track. It looks to me like with the hierarchical IRQ domain
> API, there is always a 1:1 end-to-end mapping between virqs and the
> hwirqs near the CPU. IOW, there is a 1:1 mapping between a given virq
> and the corresponding hwirq in each IRQ domain along the chain, and
> there is no other virq in-between. I looked at many of the irqchip
> drivers that implement the hierarchical API, and couldn't find a single
> one that does muxed IRQs. Furthermore, the revmap in struct irq_domain
> is clearly a 1:1 map, so when an IRQ vector is entered, there is no way
> to map multiple virqs (and run the associated handlers). I tried it in
> my test driver, and if the .alloc domain op implementation allocates
> the same hwirq in the parent domain for two different (v)irqs, the
> revmap slot in the parent domain is overwritten.
> 
> If my understanding is correct, muxed IRQs are not possible with the
> hierarchical IRQ domain API. That means in this particular case you can
> never indirectly change the affinity of a different IRQ because hwirqs
> are never shared. So, this is just a matter of exposing the affinity
> through the new sysfs API for every irqchip driver that opts-in.
> 
> On the other hand, muxed IRQs *are* possible with the legacy API, and
> drivers/irqchip/irq-imx-intmux.c is a clear example of that. However,
> in this case one (or multiple) additional virq(s) exist at the mux
> level, and it is the virq handler that implements the logic to invoke
> the appropriate downstream (child) virq handler(s). Then the virq(s) at
> the mux level and all the corresponding downstream virqs share the same
> affinity setting, because they also share the same hwirq in the root
> domain (which is where affinity is really implemented). And yes, in
> this case the relationship between these virqs is not tracked anywhere
> currently. Is this what you had in mind when you mentioned below a "new
> infrastructure to track muxed interrupts"?
> 
>> One of my concern is that allowing affinity changes for chained
>> interrupt may uncover issues in existing drivers, so it would have to
>> be an explicit buy-in for any chained irqchip. That's probably not too
>> hard to achieve anyway given that you'll need some new infrastructure
>> to track the muxed interrupts.
> 
> The first thing that comes to mind for the "explicit buy-in" is a new
> function pointer in struct irq_chip to set the affinity in a mux-aware
> manner. Something like irq_set_affinity_shared or _chained. I may not
> see the whole picture yet but so far my thinking is that the existing
> irq_set_affinity must remain unchanged in order to preserve
> compatibility/behavior of the procfs interface.
> 
>> Hopefully this will result in something actually happening! ;-)
> 
> I really hope so. I am also excited to have the opportunity to work on
> this. I will likely need your guidance along the way but I think it's
> better to talk in advance than submit a huge patch series that makes no
> sense :)

How did it all end? I am running 7.3 and still want to change the parent 
IRQ affinity for chained interrupts. The reason is GPIO. I have a 
platform (Allwinner) where I have one hardware interrupt per GPIO bank. 
What I want to achieve is to pin GPIO H to CPU 1 and GPIO I to CPU 2. I 
use only one GPIO line from each bank, but I need these two lines to 
work simultaneously.

> 
> Thanks,
> Radu
> 
> 

