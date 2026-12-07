Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642867;
	b=xXifgrfrkGqj5/EZRQX9k6d3qg+V0FKr7whMu+XXdY4wFrv0JJYObkMzM01MphDurQE3
	 fFa4n3T4bee7Qau4YGdGwWkKUn1i2/W8bjEDmqGm+5YLgVP5+cT+nLV91y28Zd25V00Od
	 Z+o9eWjXQvPRWvC+JUE+HHA9sPo/v26Zr7iAGNAWAxSAv9CLoLOXAXf+JXX0q7rnrkHDZ
	 hSJnxMux9RBPjCdNRWmWYJt+WP1Tx9GOcwgLNVMZa8UYwkzBrO6L4/Emi6y9VEvIt1DOM
	 Kzrvi2spZJHYMljOdrzTNM4X/cD1tzRakE6pKXJPYuc7exoqCiphwgnp1BjrnTqiOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642867;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=DM4fkQzmJhVQfzK9S5ABKx2lQArFT1wlmMEd0YSJFAU=;
	b=g0+X4FRqe0GbPKPNw6ZUxW1sbbY6VsaYaM7wsTfQp0aFfjW7hJbuJrkJEzgqjlp8Pi2u
	 mPWSpa4C28V00g33PG3wfcg8XUNrxuZOpTu908qfdEQLego6iEev/dF8220KFGLQoaTUq
	 c5rSq3dPKYAmiYzo1wIyOyp3ALhNXnnnSsxhdhIIHVvun5fX8xuHKyKUwXdE/Cr2Tjdee
	 nOMIP0t8f4jjWzs0LWKk5judfYfrScwyuSmI7nHXWm5242EbQ2An071ri6GB3upZs/XJC
	 MfnAuYm1Aq7mWGeDkzo+xDe/SAkgYENky0ClfWqR1tpi9eNtjBGvMjMMYVVsQwu5Eyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hLmWSGoA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SpNngoyv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AA8606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AA8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hLmWSGoA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SpNngoyv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796642865;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=DM4fkQzmJhVQfzK9S5ABKx2lQArFT1wlmMEd0YSJFAU=;
	b=hLmWSGoAZfli/WRbDr0aFhclSZGH8in2geRdgCj3mfZgRgPNkgbpy7XECVxNSHXMDFOlk8
	aA7tTYNeb9eIfEj+Dg7ygzqwf+P1kizKUxEyHFBFC4TDgB91yqGKhnU2izu5X9iWEV6bKp
	qgT0aie0e9fmcV2ZauNMrC9fzZM2yCA=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-465-IecoiatDP223mTxJD3XDCg-1; Mon, 7 Dec 2026 11:27:43 +0000
X-MC-Unique: IecoiatDP223mTxJD3XDCg-1
X-Mimecast-MFC-AGG-ID: IecoiatDP223mTxJD3XDCg_1796642862
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a68703d177so1894640f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796642862; x=1797247662; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DM4fkQzmJhVQfzK9S5ABKx2lQArFT1wlmMEd0YSJFAU=;
        b=SpNngoyvrKQpoXpOpCcA9dw6gI4uVfq6CaLOf6SXbbzp54ztTfRbNGlG7Q8bKdcGHg
         3lb38xzkbeIS6IABWEsmc/EdyyjSMHIA0Hnuf64hx0V+RBDqcURt5zxYJ46gd7iXJpjL
         0yOAyGpNt0NNvYvd2EpA0zXMM/1nI1yG2CZMM4ukfOcdniAhgGgvMG29VFyjVRIvHhGa
         usmOOp/WHxy+y5NZK+MsoRNF4yQrm8pROAhZ0+vrzDsPU3L0eLbhK4zNz1ttOfnP0fek
         1fVqrS7JumAeUP+B/rJfsDUFdHIN4l4VRTeFFWVwIFWlGRpo9KGT4mroOe2bXJ3cGY4K
         sXcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642862; x=1797247662;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DM4fkQzmJhVQfzK9S5ABKx2lQArFT1wlmMEd0YSJFAU=;
        b=dFLLVHsyiu4lQmJPxzR9Iv0DMlvTlaCiE0y8ILIejaSkSel7CnvjxWrB/OtC5yncDS
         SfGlJ2K1sVmps4g2mdt7kchoxGfv0gkYoqznC6ICO6hmG0/NSadlWyHTstGDLiPSiQtt
         jip5fighA3VOQLkczQOeW2hnlDk76h2T1QIS0rq9nuH5lrU5wc24cq1jAFQJoSJt8/Q4
         M1Pr3tcY/ypUwq4wLXuOd9QtLD72YSxafhShozAr3Xj+etlGp3F0G/VKQrEPalKeM4W+
         fMLMz2/jnCjbsYjlXjNA/ZVB+DmyXhjtvZAefN15TCCoJmFE3mFEwsghPYhnbU7GhbyL
         g10w==
X-Forwarded-Encrypted: i=1; AL+hErGVFIWZXj7Q3MBUWqJPd8sXhqp1/8aiC2Nkw6Z/IS/NBdsD9GzUL3JGopIkhlmypTHK8jydR+Rsc2AqELI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHR1vSmWz8Zn0IAxwyqPF7IozITpR/McRQatnF+2BV7ENS4e2b
	YhQmXqUfTcrohgtuGZLEo/QFLPVrf16pPRpCe9me2cRWDND4B9eTnYnTrKV2IIT+Ck3TPsnDmfX
	e9cHRoAIdVEC7A0LsBtX3IMnEtQUEFZYKXElPTIxYXMWHaDebXG2XQjEZRt1WZ+nI5w==
X-Gm-Gg: AZFdTZep5L1cgHQIrIFCV/1grk/dyJ9Ca/cXVs8q3finmBdLQDCwQwC7kxGb89t4d5+
	YZJp5yYGUHmG54OMiLxbPePvYLy20IrvbJBVGVrNWB9QV/RvjG4XjfIK7lhtIyQaYj+xLiBpjDn
	GX06OkzJSLtb3bmd95fy2Teltxql+NapYVJL9439Ak8oVy2TI1LfiS46rrHHml4B9cNtE3Ynr8g
	i6oryAMY72DUCRY/TA2vBp5MbnXWIbD/woEn/s99wfjg06lBwpK6oMaG8RnDk3mJHTuqmj4c29J
	+O33FQQMZiQb69lUnjlqqOACh/qcwytyl6BiULBBX/AFHmcAgevq8qkgrwEn/Grl+E0AjVO5JnN
	GLh8NCdkvmJCAji2KZwpgBcMzmj+Hu+IzWk6kV1w+ygH7cGCN9PtqcgzsYX2OkhCJ55cTtoDtz5
	CR2Q==
X-Received: by 2002:adf:e011:0:10b0:4b7:6d41:f12d with SMTP id ffacd0b85a97d-4d1e909ad1bmr14335133f8f.27.1796642862496;
        Mon, 07 Dec 2026 03:27:42 -0800 (PST)
X-Received: by 2002:adf:e011:0:10b0:4b7:6d41:f12d with SMTP id ffacd0b85a97d-4d1e909ad1bmr14335103f8f.27.1796642862096;
        Mon, 07 Dec 2026 03:27:42 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm22663298f8f.55.2026.12.07.03.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:27:41 -0800 (PST)
Message-ID: <2ba80e37f3e5c025e5c0fb61a1a8d59c2859e741.camel@redhat.com>
Subject: Re: [PATCH] rv: Normalize opid IRQ state to a boolean
From: Gabriele Monaco <gmonaco@redhat.com>
To: Nam Cao <namcao@linutronix.de>, Karl Mehltretter
 <kmehltretter@gmail.com>,  Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 12:27:40 +0100
In-Reply-To: <87zeuixj7t.fsf@yellow.woof>
References: <20261020035158.90190-1-kmehltretter@gmail.com>
	 <87zeuixj7t.fsf@yellow.woof>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-06 at 21:11 +0100, Nam Cao wrote:
> Karl Mehltretter <kmehltretter@gmail.com> writes:
> > The opid hybrid-automaton guards compare irq_off with 1. However,
> > irqs_disabled() only guarantees zero or nonzero. On 32-bit Arm,
> > arch_irqs_disabled_flags() returns the CPSR I bit, 0x80. Consequently,
> > valid events with interrupts disabled fail the guard and spuriously
> > trigger the reactor.
> >=20
> > Normalize the value before returning it. Add a KUnit regression test
> > that handles a need-resched event with local interrupts disabled.
> > Without the normalization, the test triggers a reaction on Arm.
>=20
> This patch looks fine. But I wonder if instead we should change
> irqs_disabled()'s return type to bool. Its name clearly hints a boolean
> return type.

Mmh, that would make sense, I quickly checked all users and they seem to ex=
pect
a boolean, besides a few printing the value (e.g. __cant_migrate() ).

Now however, I'm not sure if everyone would be happy about this. It's
essentially a change in behaviour.
Previous users may expect to see some extended flag (e.g. 0x80) while debug=
ging
and would simply find 1.

The opid monitor was simply the only one expecting true to be 1, so essenti=
ally
this patch isn't doing anything wrong, though it would be superfluous if
(everybody agreed that) irqs_disabled() was boolean.

I think I would still send this patch in the next pull request, probably in=
 the
next couple of days after a few public holidays.

Do you believe this should be dropped for now until there's a clear Ack/Nac=
k to
your change to bool?

Thanks,
Gabriele

>=20
> diff --git a/arch/arc/include/asm/irqflags-arcv2.h
> b/arch/arc/include/asm/irqflags-arcv2.h
> index 30aea562f8aa..74fb1069f747 100644
> --- a/arch/arc/include/asm/irqflags-arcv2.h
> +++ b/arch/arc/include/asm/irqflags-arcv2.h
> @@ -119,12 +119,12 @@ static inline long arch_local_save_flags(void)
> =C2=A0/*
> =C2=A0 * Query IRQ state
> =C2=A0 */
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & CLRI_STATUS_IE_MASK);
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/arc/include/asm/irqflags-compact.h
> b/arch/arc/include/asm/irqflags-compact.h
> index 85c2f6bcde0c..72ec9ab891e2 100644
> --- a/arch/arc/include/asm/irqflags-compact.h
> +++ b/arch/arc/include/asm/irqflags-compact.h
> @@ -146,7 +146,7 @@ static inline long arch_local_save_flags(void)
> =C2=A0/*
> =C2=A0 * Query IRQ state
> =C2=A0 */
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & (STATUS_E1_MASK
> =C2=A0#ifdef CONFIG_ARC_COMPACT_IRQ_LEVELS
> @@ -155,7 +155,7 @@ static inline int arch_irqs_disabled_flags(unsigned l=
ong
> flags)
> =C2=A0=09=09));
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/arm/include/asm/irqflags.h b/arch/arm/include/asm/irqfl=
ags.h
> index aeec7f24eb75..21de8f1af50b 100644
> --- a/arch/arm/include/asm/irqflags.h
> +++ b/arch/arm/include/asm/irqflags.h
> @@ -176,7 +176,7 @@ static inline void arch_local_irq_restore(unsigned lo=
ng
> flags)
> =C2=A0}
> =C2=A0
> =C2=A0#define arch_irqs_disabled_flags arch_irqs_disabled_flags
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return flags & IRQMASK_I_BIT;
> =C2=A0}
> diff --git a/arch/csky/include/asm/irqflags.h
> b/arch/csky/include/asm/irqflags.h
> index 9e3a569a55d6..01a14ec929de 100644
> --- a/arch/csky/include/asm/irqflags.h
> +++ b/arch/csky/include/asm/irqflags.h
> @@ -38,7 +38,7 @@ static inline void arch_local_irq_restore(unsigned long
> flags)
> =C2=A0}
> =C2=A0#define arch_local_irq_restore arch_local_irq_restore
> =C2=A0
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & (1<<6));
> =C2=A0}
> diff --git a/arch/loongarch/include/asm/irqflags.h
> b/arch/loongarch/include/asm/irqflags.h
> index 620163628a7f..1da9b571d825 100644
> --- a/arch/loongarch/include/asm/irqflags.h
> +++ b/arch/loongarch/include/asm/irqflags.h
> @@ -70,12 +70,12 @@ static inline unsigned long arch_local_save_flags(voi=
d)
> =C2=A0=09return flags;
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & CSR_CRMD_IE);
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/mips/include/asm/irqflags.h
> b/arch/mips/include/asm/irqflags.h
> index 70e5b05fd88b..4586aa0a4ad1 100644
> --- a/arch/mips/include/asm/irqflags.h
> +++ b/arch/mips/include/asm/irqflags.h
> @@ -132,12 +132,12 @@ static inline unsigned long arch_local_save_flags(v=
oid)
> =C2=A0}
> =C2=A0
> =C2=A0
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & 1);
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/nios2/include/asm/irqflags.h
> b/arch/nios2/include/asm/irqflags.h
> index 25acf27862f9..bdfa2a32457d 100644
> --- a/arch/nios2/include/asm/irqflags.h
> +++ b/arch/nios2/include/asm/irqflags.h
> @@ -37,12 +37,12 @@ static inline void arch_local_irq_enable(void)
> =C2=A0=09arch_local_irq_restore(flags | STATUS_PIE);
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return (flags & STATUS_PIE) =3D=3D 0;
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/riscv/include/asm/irqflags.h
> b/arch/riscv/include/asm/irqflags.h
> index 6fd8cbfcfcc7..c756836032c3 100644
> --- a/arch/riscv/include/asm/irqflags.h
> +++ b/arch/riscv/include/asm/irqflags.h
> @@ -34,13 +34,13 @@ static inline unsigned long arch_local_irq_save(void)
> =C2=A0}
> =C2=A0
> =C2=A0/* test flags */
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & SR_IE);
> =C2=A0}
> =C2=A0
> =C2=A0/* test hardware interrupt enable bit */
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/sparc/include/asm/irqflags_64.h
> b/arch/sparc/include/asm/irqflags_64.h
> index 0071566c2c22..bb58287367f0 100644
> --- a/arch/sparc/include/asm/irqflags_64.h
> +++ b/arch/sparc/include/asm/irqflags_64.h
> @@ -57,12 +57,12 @@ static inline notrace void arch_local_irq_enable(void=
)
> =C2=A0=09);
> =C2=A0}
> =C2=A0
> -static inline notrace int arch_irqs_disabled_flags(unsigned long flags)
> +static inline notrace bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return (flags > 0);
> =C2=A0}
> =C2=A0
> -static inline notrace int arch_irqs_disabled(void)
> +static inline notrace bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/x86/include/asm/irqflags.h b/arch/x86/include/asm/irqfl=
ags.h
> index 6f25de05ed58..764b76d1fa4f 100644
> --- a/arch/x86/include/asm/irqflags.h
> +++ b/arch/x86/include/asm/irqflags.h
> @@ -141,12 +141,12 @@ static __always_inline unsigned long
> arch_local_irq_save(void)
> =C2=A0#endif /* CONFIG_PARAVIRT_XXL */
> =C2=A0
> =C2=A0#ifndef __ASSEMBLER__
> -static __always_inline int arch_irqs_disabled_flags(unsigned long flags)
> +static __always_inline bool arch_irqs_disabled_flags(unsigned long flags=
)
> =C2=A0{
> =C2=A0=09return !(flags & X86_EFLAGS_IF);
> =C2=A0}
> =C2=A0
> -static __always_inline int arch_irqs_disabled(void)
> +static __always_inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09unsigned long flags =3D arch_local_save_flags();
> =C2=A0
> diff --git a/include/asm-generic/irqflags.h b/include/asm-generic/irqflag=
s.h
> index 19ccbf483a24..1c25222b173c 100644
> --- a/include/asm-generic/irqflags.h
> +++ b/include/asm-generic/irqflags.h
> @@ -58,7 +58,7 @@ static inline void arch_local_irq_disable(void)
> =C2=A0
> =C2=A0/* test hardware interrupt enable bit */
> =C2=A0#ifndef arch_irqs_disabled
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
