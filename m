Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274753;
	b=RjtZ1aj3s4g8In7K6dwMCoJyaKvqgCHDNoenUs2FXYmkP7owmeXqy8jRN5MlqCInZFFi
	 AmuLOWXgeKRN/BnUneZSK8qRpcV3NlJXDNxLkqwA7Rr2+xCal7xmQd5IC7wNKUh+kDz63
	 o1fF6zcKJRtpTBTFibDTH88v6i4uKIvp0wKOWx8SEURvyd4g7ZDGtoNiE8RtOrsdfMHrY
	 exqt81KHJk5aCLx+z2VQ9mi65VxmD2hlEH+VuIBABB5tO5d8cy9C1FWTzCbvZRIRp1NW5
	 o7x2bOJjEXp3qTbkPbHM49yPL185pjQcxmjofToPx1ZTN/Oti7XAyQLNYXiJvt39HDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274753;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Zmail-LocalSMTP:X-ZMAIL-USEORIGINALEMLTOOUTBOUND:
	 X-Zmail-RealSender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:Content-Type:
	 Content-Transfer-Encoding:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=w2IMa1LKsNIM9BBGH8DAvHqhvr2pARYnHsH6ISdMGe0=;
	b=VkyoV5+VHHa04w/GBqAMr/XRicLZ6IWFxanGfoxxSWpsRL+QtYFFfgkm8KmsZhPTSGIX
	 TGimLx+z4K0zvBqgxvVW4EogDv5RBeolLsKHTy+SYYvwkbQHHG7Se2MJv8y9pfOoJHhXo
	 17tWGDh2noN7uCmr9WRavSPZOH8Xa/21NgLj63KqbPQ2ixlvBJ7+ZTTBQexbO0hgpdx/L
	 uEDTv20qNj5OnIEmqOW1xzwBFbHl3qFB5gRc4vnLnr5EinCdu7yaZaALMynm2/5Xlnyz0
	 YG3AuHGL9v9b3H+9aN2yYqHMlkY2+4IAmlk+xoVEkriCzDxBb7CWsL7L7Nze8bpDjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bzvJAPa4;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4D0606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bzvJAPa4
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jxGQc5CMRz5B0qh
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:45:44 +0800 (CST)
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jxGQK5x7qz5B1J6;
	Sat, 26 Dec 2026 16:45:29 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798274729;
	bh=fJy8bsKS9VM0Xrx+N0ijRcS+C84wpgShHC3sbxhBiFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bzvJAPa4hKZCr/qenzdWRtpnxyokQx7QI6r/EaMcVcQKn6/fBjhT4eEbpmVy5D3gM
	 OYiDHwxJbBbDmOQp7GNYZiz3jJF3YepNf/x0xdhP3YjjljKq8sjlT6F33Y7g50t9fR
	 2+DH4sNVRmrRkc1fzFh793AoM0KH1vRIcBoYTh7DVe+oKZEhWvYLnz7XwEuew0UTWf
	 WYzLTghcVlxfoRhjwvwqCLqjx75GAgvIrDoL3ucXr5jst/PMw/+icaRGz0lYyGAfbH
	 psFXgVIuc4bfxBnQJRAYlnvw0ID73l2BzN/0in+W97KQGt30++wHrnsopRRM+Krqjz
	 a0XC1MdnWMcuQ==
Received: from szxlzmapp02.zte.com.cn ([10.5.231.79])
	by mse-fl2.zte.com.cn with SMTP id 6BQ8jQme096674;
	Sat, 26 Dec 2026 16:45:26 +0800 (+08)
	(envelope-from tan.hu@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
	by smtp (Zmail) with SMTP;
	Sat, 26 Dec 2026 16:45:28 +0800
X-Zmail-TransId: 3e816b2f7ea603c-73b28
X-Zmail-LocalSMTP: 1
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
X-Zmail-RealSender: tan.hu@zte.com.cn
From: tan.hu@zte.com.cn
To: guoren@kernel.org
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com,
        dai.hualiang@zte.com.cn, david.laight.linux@gmail.com,
        he.yilin@zte.com.cn, iommu@lists.linux.dev, jia.yunxiang@zte.com.cn,
        jin.qi@zte.com.cn, joro@8bytes.org, li.hao305@sanechips.com.cn,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        liu.qingtao2@zte.com.cn, liu.wenhong35@zte.com.cn,
        lv.yating@zte.com.cn, palmer@dabbelt.com, pjw@kernel.org,
        robin.murphy@arm.com, song.yuna@zte.com.cn, tan.hu@zte.com.cn,
        tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org,
        wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn,
        yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn,
        zhangzhanpeng.jasper@bytedance.com, zhu.chaomin@sanechips.com.cn,
        zong.li@sifive.com
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
Date: Sat, 26 Dec 2026 16:37:21 +0800
Message-ID: <20261226083806.1182153-1-tan.hu@zte.com.cn>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-MAIL:mse-fl2.zte.com.cn 6BQ8jQme096674
X-TLS: YES
X-ENVELOPE-SENDER: tan.hu@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Sat, 26 Dec 2026 16:45:44 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2F7EB8.000/4jxGQc5CMRz5B0qh

> On Fri, Dec 25, 2026 at 11:26 AM <zhang.cheng35@zte.com.cn> wrote:
> >
> > Dear Zhanpeng Zhang
> >
> > Hi，
> >
> > Why does the patch remove 64-bit access ? We suggest that adding two 32-bit
> > accesses support as an optional workaround while preserving the existing 64-bit
> > access, rather than removing them.
> >
> > 1. In issue [1] ,Ved Shanbhogue pointed out that "Software may access a 64-bit
> > register using either a 64-bit access or two 32-bit accesses. This choice is available
> > to software; it is not an implementation option for hardware. Hardware must support
> > a naturally aligned 64-bit access to a 64-bit register." However, this patch removes
> > all 64-bit access , which is inappropriate.
> >
> > 2. The original RISC-V IOMMU driver uses 64-bit access functions by default.The
> > two 32-bit accesses should be a KCONFIG option or vendor specific switch. ARM
> > added a workaround for two 32-bit accesses rather than removing native 64-bit
> > access [2] .
> >
> > Above all，we suggest that adding two 32-bit accesses support as an optional
> > workaround while preserving the existing 64-bit access, rather than removing
> > them.
> 
> 1. There is no guarantee of single-copy atomicity for 8-byte accesses
> in spec. Quite the contrary: the spec explicitly and unconditionally
> states that "Whether an 8-byte access to an IOMMU register is
> single-copy atomic is UNSPECIFIED" — with no qualifications, and no
> exceptions attached.
> 
> 2. The phrase "may be accessed" in that sentence does not imply any
> requirement that hardware must support 64-bit MMIO access — it is
> permissive language, not mandatory.
> Notably, the very next sentence regarding 32-bit MMIO access states:
> "Registers that are 32-bit wide must only be accessed using a 32-bit
> access." The contrast is telling: when the spec intends to impose a
> strict requirement, it uses unambiguous normative terms such as "must
> only", which is conspicuously absent in the 64-bit case.
> 
>    MAY   This word, or the adjective "OPTIONAL", mean that an item is
>    truly optional.  One vendor may choose to include the item because a
>    particular marketplace requires it or because the vendor feels that
>    it enhances the product while another vendor may omit the same item.
>    An implementation which does not include a particular option MUST be
>    prepared to interoperate with another implementation which does
>    include the option, though perhaps with reduced functionality. In the
>    same vein an implementation which does include a particular option
>    MUST be prepared to interoperate with another implementation which
>    does not include the option (except, of course, for the feature the
>    option provides.)
> 
> Ref: https://www.rfc-editor.org/rfc/rfc2119.html
> 
> -- 
> Best Regards
>  GUO Ren

Thanks for your reply.  I have the following questions.

1. "A 4 byte access to an IOMMU register must be single-copy atomic."

The atomicity of a single 4-byte access does not automatically make two independent 
4-byte accesses equivalent to a single-copy atomic 8-byte access. Therefore, although 
4-byte atomic access is mandatory, it does not follow that an 8-byte access can necessarily 
be split into two 4-byte accesses by software as the side-effects.

2. "The 8-byte IOMMU registers are defined in such a way that software can perform 
two individual 4-byte accesses, or hardware can perform two independent 4-byte 
transactions resulting from an 8-byte access, to the high and low halves of the register, 
in that order, as long as the register semantics, with regard to side-effects, are respected 
between the two software accesses, or two hardware transactions, respectively."

The specification permits software to operate on a 64-bit register using two 4-byte 
accesses, provided that the software can ensure that the register's side-effect semantics 
are respected between the two accesses. However, from the software perspective, I do not 
think a generic driver can ensure that all hardware implementations necessarily behave 
this way. According to the specification, this access pattern is merely one way for hardware 
to implement an 8-byte access, It does NOT mean that hardware MUST ensure the 
correctness of two 4-byte accesses, especially in cases where the hardware has already 
implemented atomic 8-byte accesses.

3. "Whether an 8-byte access to an IOMMU register is single-copy atomic is UNSPECIFIED" 

I think the atomicity here is with respect to hardware, and software does not care about it; 
what software needs to care about is only whether the register semantics can be satisfied. 
Regardless of whether the hardware supports atomic 8-byte accesses, 8-byte accesses in 
software should be compliant behavior. This can be substantiated by the wording of the 
specification itself and the reply "Any hardware implementation that does not support a 
aligned 64b access to a 64b register is not compliant" from Ved Shanbhogue at link [1].

If the hardware supports 8-byte atomic access, an 8-byte access by software is undoubtedly 
fine; if the hardware does not support 8-byte atomic access, as in point 2 above, it can be 
implemented as two 4-byte accesses provided correctness is guaranteed. In either case, 
software using 8-byte accesses is compatible.

4. "Registers that are 64-bit wide may be accessed using either a 32-bit or a 64-bit access."

According to the specification, 4-byte atomic access is mandatory for hardware, but hardware 
is not required to support accessing an 8-byte register through two 4-byte accesses which would
require additional design to ensure correct semantics. Although software may choose to use either 
4-byte or 8-byte accesses，but a 64-bit access by software is not subject to any additional 
conditions (as in point 3 above), whereas a 4-byte access by software is subject to 
preconditions (as in point 2 above). 

Therefore, from a compatibility perspective, I think that on a 64-bit hart, the driver should 
access registers using 8-byte accesses by default to avoid relying on the correctness of the 
hardware’s semantics for two 4-byte accesses.

[1] https://github.com/riscv-non-isa/riscv-iommu/issues/765#issuecomment-4803284829.

Best Regards.
Tan Hu
