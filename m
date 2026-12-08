Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740227;
	b=KI2x7LDu3zJz3aOXUb3vLQRjX6ONJGFtKnWiyk3SyJWlkFMwCr8OLSHLp27Tb75uMZJt
	 4vLHMa3eTaNVZ2UzvPwj1gBEmVSvXBwhwuykDsi9PPSSJ34vO6RGjbXJDrwxGs/Xn2KRj
	 ZOiT5DIyXaFytOSOqpt7LxglWMAMva1crjLzSHl/i88uuNFebz7hwJppok7h/WJumKVyf
	 V91OaHimXXCx++XQ8oTnLIWbuZ/ALa5yI6PvQFjZGcoKInh1KJ+AAM9wQL0h3XTLGGTTM
	 ObyaWYsFGZ6ZVJug4Jkzldz8K7VJNwiOhB6+ZbVvaDGRYbflWiABk+SQiw3DnVErV4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740227;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
	b=yJRDV3aOpMc3ehdBJZEoJ8ckHunC8DfTGgvym1z9351pPrejvVoS5OMKxB3VuMx581BQ
	 n1/AKrS+AoZZIApXmPG6nDcGQpFLTUEAU02qGcpijf6Txuy0DWhMABH708WjnIRMqoXHh
	 QEecT+oN7bqOrcRLB6YMYXv0DkLo2iCCz9io05IZoDYe6+3WnLUihIH+BWhR3Rpt2kqhZ
	 toJdz+IfxcqzvMZf8VVvuPeQeHh3zonQJQcrWgpOjnHwfOpysp5S5Sq9Z0oWQqOfzV66y
	 ircUmPjuIr/F/bq5KjLCIOXdOXqHg3zVhKfiNhKlfFVQYWNOrzCvO0UqsIvgAWrrWmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g8zLL6A+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nsw2o2WB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34803606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34803606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g8zLL6A+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nsw2o2WB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796740226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
	b=g8zLL6A++j6XXcAYM4RMjNl1nPp5Fd5jf/Yj+KLhAhaer3GZ5f03hcRpqs83KSiMCkrtd7
	JHPOih9ehy/MA7ccwOjCQQcBzneOmCSfM+oKUR8GE1KlqIg0uajPAwGM++neu2tHFdcuAQ
	GEfAt3T/1d3AXi+QPasJ9V/GOTfiLtM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-49-THprqz0-NM6aMw79DeynEQ-1; Tue, 8 Dec 2026 14:30:24 +0000
X-MC-Unique: THprqz0-NM6aMw79DeynEQ-1
X-Mimecast-MFC-AGG-ID: THprqz0-NM6aMw79DeynEQ_1796740223
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4d16be33341so3445016f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:30:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796740223; cv=none;
        d=google.com; s=arc-20260327;
        b=G7yOVwBe4gQLBtLrg6uo7ZsKLTJW9RhwuRqhLGdOUmEDBa7++1PB3Fi1YjzVIjOOZL
         4hJVGRdsEwDxZLs43arUtgV10zGqW+fKuEvybdtSNIKDFl0I2qugzeOTOFShGPzNnXWy
         Gm+Gqu4CvK86NfBpywSb+ASFZOEn3Z6XzmDPuDLjJd77/ldk6VhF7+2MVAKnGSvpUU2Y
         6z0Nm/dykgS9khRP1oi4aW0yWboHICF693lfm2d85Od8vrDVOfVh7a4JCuBpAH7Ah91w
         iUi4cpTtIWCiAYqkcVonh0/f9qkts5tcqRlXN3t5jGTdhQkzi+/1W/txretiVj+CfSQV
         HhQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
        fh=5RgsdYCJxUhZ8XSK+ATaDt3weWv5PKLLBKuvSa7qjQA=;
        b=Us5DFSNOqcxGWKCsOlxRTrA9syA0oa0vU0FM4qBR3QmjiXSIqCIL2S7WWhV2yr0e01
         KytdhAYjto3wcyVSnQ3NLYbO96g2fU2PwCbpdvErh1RvlMv1yx8i76v+YJHBzjj6Ncbf
         lpgwmbkY5KwIedDAZ5+Rwj/D0BDZpBhCafzoPs+EaJgDa7ymG8vzLabBmCG144lvbpWb
         8VnnD8ZzvqvgWaX7Nw5W0S4W+yXJkntu9/gHlHDwyJw6t3H45mgEqWPvQMu5ShW+/u84
         j6vswanoJdkrjTQC/to//W2UncSBSV6vATCesLiJbXYhPteLvMjrWr0xgvC2qHrePhsz
         psMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796740223; x=1797345023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
        b=nsw2o2WBLADTcptVfMehCb/rzAwHjNqC/Lgz7OtECCntUDPRY0S3VxnZeSs8e3vf7/
         xCEhV0s9cPkZ6xGVKoD1anHusg92Nt7EE29p7a1PR4/M2iXAJlFDY8do4I9koziOSmXr
         DaxGg3CONknIEBugaoZMg2vPkp0N6b9cG9MSzr9ettE72pNG/CkMWN1VD3XkKMc22o0Q
         9xXVKGX8XCp8/mD/jJEZj4nQS2Xk0ucjcPAu66xOkCI6lgB2T/88o9mSS0FzlIphD29m
         rHDqXwKx6QSrbKe2vFOiYAKyUFk1KcXRxEv9oZN6oeach/yrywiiSNQipD3u36lwF2Ev
         6G1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740223; x=1797345023;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FudNo0w4GmNx9R3ysv3L2UWaF8anpER4DTuM13Rk/wg=;
        b=XCejA37d109Jt+brkNOpXp3QIRvYmhL+1vGYixRuVa4z5HnG6NROdaDtCRLYdDlT1S
         0mHu9v8lYSJ9zjwW3Yo0MUOQyZcRpWgOv9gk7u5UKJmNWDZScmuT3HcVcb+4wycEOHhd
         ja/9Z4Avn54fxGdpijpXCEEnlXt4EPsfVsMll1NgRoVSIKjDYo1OXlSw6tRYoS/yiGq7
         3Qk7tM2+Yegvitjk83xNYZSDkgL1LHvelwRJ2ZQ6HK+UUBTzx30VL91OpFVnb+cSvtvl
         ghlkyrdriafOQSK9IXEy8VsN5KtctWLZKSCej7Jd9Uxof+k2V1Jq0nNcqHuNEQ8Q/PJU
         a+dQ==
X-Forwarded-Encrypted: i=1; AL+hErFYwPEalKeU4acEm2p3BNIWduyX53v6ulzrn+5okUWn5dshzjSYywnlHZV5ICD7sEdES8OXV1YhZDowJbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z++xoNznbKIwzUuYAslWHSnEoY6BluZtkhPs0vjshUgYnYk1UXv
	ExZg+ESusQ2xxU2cJ6EL4BYR6QS39Q2PJfh5/h17UJO+XGDlzlRZwLEybcLmEW6TAD8rN98/Ebs
	lVnHnvUdLyg1iX3Zn2RJ/ZcsOG/AJ28lrIe9AMjZps+Vton099rIimoswySmJSGbAo3Z5UoVWUg
	4SrpE4ZvUp693ginnwp64KTLo4vJek+TPqR+tQh+La
X-Gm-Gg: AZFdTZf1Rm+pXyTEohOzAeXJX68n3X+m4KXmSIgi1uGxeud66HPyNdTW5i1nzJF/ecs
	kcnigXP7D+RnkoUnTsNdNXSKfjKYyK06ToGUJ4UfUOlfmZRWLsPfXMbN7HTXG+bNlD9B/dg+Ic6
	deV2hHdsoVQPZe2XvYCwOFOrvJ8oCWTufj5S2EFVS2NLvTjX7GTDqpsmRgL4QCPr0f5a/Tm4EBj
	MSHWz2ZGJZ8RMOyMw==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr279811795e9.5.1796740222755;
        Tue, 08 Dec 2026 06:30:22 -0800 (PST)
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id
 5b1f17b1804b1-4bbeb879de4mr279811205e9.5.1796740222384; Tue, 08 Dec 2026
 06:30:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125233020.1380594-1-vitorhg20080@gmail.com>
 <20261125233020.1380594-5-vitorhg20080@gmail.com> <874icojjtu.ffs@fw13>
In-Reply-To: <874icojjtu.ffs@fw13>
From: Jesse Taube <jtaubepe@redhat.com>
Date: Tue, 8 Dec 2026 09:30:09 -0500
X-Gm-Features: Aa3M54qS__LqYpuQ080vflZemKkevoHtemAOiHTTRdSZTyBOHD6FuQyVMxNl5xU
Message-ID: <CADRr4bfg4gx8RvhAzXwKf1bnO7cz=2Rh2gRsghFSc5-V+SvUHw@mail.gmail.com>
Subject: Re: [PATCH RFC 04/19] irqchip: Add Espressif ESP32-P4 CLIC support
To: Thomas Gleixner <tglx@kernel.org>
Cc: =?UTF-8?Q?V=C3=ADtor_Hugo_Silva?= <vitorhg20080@gmail.com>, 
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:31=E2=80=AFAM Thomas Gleixner <tglx@kernel.org> wr=
ote:
>
> On Wed, Nov 25 2026 at 23:30, V=C3=ADtor Hugo Silva wrote:
> > Register a hierarchical IRQ domain for the ESP32-P4 CLIC. Handle
> > per-CPU software and timer interrupts and support active-high level
> > triggering on the 32 external interrupt inputs.
>
> This tells _what_ the patch is doing, which can be seen from the
> code. It should tell something about the chip and potential oddities to
> look for.
>
> > Tested on the Waveshare ESP32-P4-Module-DEV-KIT hardware.
> > Verified that the CLIC handled local timer interrupts from the
> > CLINT and external interrupts routed through the interrupt matrix.
>
> We assume that this tested when you submit new code. Nobody cares which
> board you used and what you verified.
>
> Also this is mumbling about an interrupt matrix, but I can't find even
> the word matrix anywhere in the code.
>
> > AI assisted with driver development, validation and testing.
>
> Put that below the '---' seperator
>
> > --- /dev/null
> > +++ b/drivers/irqchip/irq-esp32p4-clic.c
> > @@ -0,0 +1,178 @@
> > +// SPDX-License-Identifier: GPL-2.0-only
> > +/*
> > + * Espressif ESP32-P4 Core-Local Interrupt Controller
> > + *
> > + * Author: V=C3=ADtor Hugo Silva <vitorhg20080@gmail.com>
> > + * ESP32-P4 Technical Reference Manual, section 2.9.2 (CLIC)
> > + * https://documentation.espressif.com/esp32-p4_technical_reference_ma=
nual_en.pdf

As far as I can tell the ESP32-P4 CLIC is the same as the RISC-V CLIC
it would be better to add this as a platform agnostic driver.
The RISC-V CLIC is here https://github.com/riscv/riscv-fast-interrupt
By using the CSRs instead of the CLINT and adding a generic RISC-V CLIC
the only platform-specific driver needed would be the UART.
The rest could easily be tested individually with QEMU.

Thanks,
Jesse Taube

>
> This link is stale by the time the patches hit mainline.
>
> > +static struct irq_domain *esp32p4_clic_domain __ro_after_init;
>
> What's this pointer for? It's assigned in probe() and nothing uses it.
>
> > +static int esp32p4_clic_domain_alloc(struct irq_domain *domain,
> > +                                  unsigned int virq, unsigned int nr_i=
rqs,
> > +                                  void *arg)
>
> You have 100 characters. Get rid of the line breaks as far as possible.
>
> > +static void esp32p4_clic_handle_irq(struct pt_regs *regs)
> > +{
> > +     unsigned long hwirq =3D regs->cause & ~CAUSE_IRQ_FLAG;
> > +
> > +     if (generic_handle_domain_irq(esp32p4_clic_domain, hwirq))
> > +             pr_warn_ratelimited("ESP32-P4 CLIC: unhandled IRQ %lu\n",=
 hwirq);
>
> The interrupt is not handled because it is not mapped. So the pr_warn()
> is fine, but shouldn't you mask it as it might come back forever if unmas=
ked.
>
> > +static int __init esp32p4_clic_init(struct device_node *node,
> > +                                 struct device_node *parent)
> > +{
> > +     struct irq_domain *domain;
> > +     void __iomem *base;
> > +     unsigned int hwirq;
> > +     int ret;
> > +
> > +     base =3D of_iomap(node, 0);
> > +     if (!base)
> > +             return -ENOMEM;
> > +
> > +     domain =3D irq_domain_create_hierarchy(NULL, 0, CLIC_NR_IRQS,
> > +                                          of_fwnode_handle(node),
> > +                                          &esp32p4_clic_domain_ops, ba=
se);
> > +     if (!domain) {
> > +             ret =3D -ENOMEM;
> > +             goto err_unmap;
> > +     }
> > +
> > +     ret =3D set_handle_irq(esp32p4_clic_handle_irq);
> > +     if (ret)
> > +             goto err_remove_domain;
> > +
> > +     esp32p4_clic_init_irq(base, IRQ_M_SOFT);
> > +     esp32p4_clic_init_irq(base, IRQ_M_TIMER);
> > +     for (hwirq =3D CLIC_FIRST_EXT_IRQ; hwirq < CLIC_NR_IRQS; hwirq++)
>
>   for (unsigned int hwirq ....)
>
> > +             esp32p4_clic_init_irq(base, hwirq);
> > +
>
> Thanks,
>
>         tglx
>
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
>
