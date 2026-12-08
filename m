Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715772;
	b=CP6nDWdABkH9k3QxFc6qTXMc8j8rZWHIUKk2E02Z+5Blp1dfJiV6Adxiyx04jtFXzCHH
	 BKG+5QM8JWFNbm+MR35MEeky7vTbZKT9tdrFgtTXjjmQyS5ABsAVne7U9SJbhT1h7J3hD
	 0rSQW+6G/lXbfozTfnygpO7wpwHqYmR30zCpSLsEGjt4w7obhtfHb8uneIRX5Pe93r1np
	 L6a7m/nW3go817nmqhSc7d58OgyRJu1Pzxf3h09sSn0J44e8MovaDLSqhNtJncLSFBBST
	 M1ZukTqFW+bfLRC7XQOWpGLTabZSQgvy5Pb3eIEbXROhgybjN9dlvVCdXy5MnoTemfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UGTITXx19LsZXhpxait8whieJ03vWilaFteD7c8fyWY=;
	b=qpYal2fsuMNsvUwP2uRPHRdsSZ9WSxBIs6BYgPPIfFPv8AmREyHWXkh7XbDXYqzzbEOw
	 Qb5mhcBAHeqEh9FPc8F377ooQ3VEswuaS6dpmG7w2QPSyDjZm8Y0uuI1lWniGs8zTIIju
	 KasgAfPfNToM3rWZwseReP0z+lEJdcbLcJXLtleVynxyfyxpA9KII4e8CWNjWYRV8Sazc
	 9DIsUVTobVHAlCu3qhLgfYU3/q9Yy4KWYqf1AZbwUf6/17pZ581s0Jtu3hMx8ws8GLlzi
	 EXoB5Mc71VYD/sp33vGybIfmsZ9tE41xr4LYe+IFlQMIBrObElba7O6FEyWw7BIPojQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chLYq+jg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6FF606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chLYq+jg
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55435ba668so89376766b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:42:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715770; cv=none;
        d=google.com; s=arc-20260327;
        b=IAMbh9Ge2q/WmqTYhgvFPoxbT8ntIRmz/6Bm2oM20XHHL0QQDaxXcLMxHKYg5P3ja4
         GBpc52VQDk+/32K6bWWBIl8j+TJnz1ermPMNrY2BcCk6xqZnhFYplAnvJN186IupKlEh
         iB1J7cezY9ZVeKYXC18c03ph6cc5ZaXvboziQLYzOukyZA8vhBQRFwlPxVRH258ivNWj
         kbsXIfC+AaDoIKdrUJJsR18pZemHtjlmwrCPlr57pG3ousucgNNDzZWY8CLwMz462DeJ
         fk/G0tJjPsiTmPEyVHr1jItk2hoM5F0/N0+ZSd1N97MMJEbvIqWhDuz3UYQqjYRfZnZw
         kwRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UGTITXx19LsZXhpxait8whieJ03vWilaFteD7c8fyWY=;
        fh=o9Sw8o8KHj9+8VsJPUiiW5rcP8Kpb1+BCV7/IZ8fz1E=;
        b=Fji6osNqcocvVAZYc2siOYiA6Oh9yUdH62ZcXG1Oj/mDZB5k7AUIWM72OgPye4OpXH
         Sdws/inVvypi6MhvlKPOrSI+8KpaHfLDicYBdgLnsNvBVS0MDXRp6As2tIgQm57o0rbY
         4w1tutYa88b8dQsKwzySrB5O1Kk1W2pEED4j4drKWMftQU+P14iHUH0yzOA2VINFJ80n
         cMt1U4pg+6JPHYVQP6USm0ui8oC7Ec/UVypiaItDW0pboIyg80wyqOMZkw+2JS1N/WLQ
         ALyBawbXV6CjzQrtM+RGk1rCALjRFXZJ3yN/rBzNNBPPPMh7ce7Pkh+VdxzkVfLoPTF8
         tyHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715770; x=1797320570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UGTITXx19LsZXhpxait8whieJ03vWilaFteD7c8fyWY=;
        b=chLYq+jgtcwnRWg0B5rdmH2A9Q7UHJuw8f6bhI1TwSZtFKN03XTKikkWfR5K/qmNPr
         qL8JAkD5iO8vPgdvxUS3YzFWJUWmLA8J2x5R/jBsSry0xjK/z/A7q6H1b6apLak83Jwy
         PHuYZDoy/ZaOtvrfZxPBFRUpIyZ4s3cC6xtpzRv2+G7kHkf13oPH+YiZVC/3fCXeEEUu
         pJZq7jsQxL5IM00jPekOiGXRQRXbUiRCxgD/rxMyOKP425pwUCPIsltiEZTlE2JsATYI
         S3thUtl/cngDIyG4DXpa54x5O0+B39t7QH5ZKyIU920JMj0JNB1m9QJzEPHyujzgukIE
         0duQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715770; x=1797320570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGTITXx19LsZXhpxait8whieJ03vWilaFteD7c8fyWY=;
        b=0gsvuX4bKfky94LfgWWioP8AbX7uFGC3k6evWgQC+dCF5HPuSZrkmmU+C4BMmDjGjR
         ANWVkGrPcXtdiNbgM/iFR0tNTGeMPCb4qca5Q3Z3ot2BwHzXI/eAq5eDCkjqXQWn5hca
         K4VF3tYA+fdVQ44G24uzLunH+u1aq9o2Y/BsSTeL2KmmM8ZvrQdqBfUwKKz/OQgRWH0I
         Gj0VPYtJC8VppyXDtEqfQJkTcp72GtWtqfEY/C7SATdpLvjqpiOpugBCY2muXYRujXSM
         GsjCwTbJ/tbO6XwrBr5GXtLSvTAyBFVMOAbUzP0hiBths3larA5Y7tXv7NJpdJYUA3Dp
         oeIw==
X-Forwarded-Encrypted: i=1; AL+hErFJJGCDMxKUJXcMafnHuohaPfgfdqfVdDc3A8c5X4Xvd/FVbkNM0zkw9MStZ4bshQzx3METOZ+OFn1LbMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nOIYvqZQpCT+ywYsBaUnZ8msS6luXpAgLqV+iwS7XU7nryv0R
	MNo7RaRRsxbhn3UosvriUsY/cngI8dHe/BCJjHZuyCPnA5mKy+PRle/RHkjc40hHAOzBcj77mHg
	4tddZnn+wMyf7rx3dF2xRzX9OGvqBD4w=
X-Gm-Gg: AZFdTZeTXyPSASadjqm3B/qEaoIMCmATiEfFmVs3JiB9lZmnmtt1H/uVmJu7b6YXHqE
	EGXozGqV4arF9iMXbBfN1BxTZNxAzRE+syXAcQ4dF7up/3k9ho7PjOfcXc0oecd3jaOT2mC5EXF
	1CWUsGQdqA6kRoUMc8QVeSJGMbVcKxP36QdgnOckLR7YQJSS53yVnry8BvZOTu13WBjaz6bA2Ql
	eXT6r+vmRlNGCTG7+hFKq8wRhAw89+Prg/ilh+w6xgHRisWmciyZ4JjDeh7mt7d5I/rAV27DCaa
	0m/rM2+/lAgrtSxdisZW3Ar0xLAICmKvNH8mrlUoWwMkaq4Zs88IKyNQUiWT7NGES261Nwds7Fr
	GuaUR18O2c3jxfISFnYl+ckXiFzGNLVtIcV7ZaTgash5+fpbSGFQ4rk6RFyxrYszkxIa254wX2K
	7ZUD+4K2DzxQrI2lbwk2Oj2/VI
X-Received: by 2002:a17:907:60c9:b0:c51:c6e1:3cf4 with SMTP id
 a640c23a62f3a-c5261ecb436mr817248066b.6.1796715770451; Mon, 07 Dec 2026
 23:42:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com> <20261207-alpha-rpcc-smp-v2-2-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-2-12c3c524cf34@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Tue, 8 Dec 2026 08:42:38 +0100
X-Gm-Features: Aa3M54pYSz8bF6yWIbMspU-FuHha4ogbf2fbYqEmr7fw-uU9arO5sXKxOOfaCAM
Message-ID: <CA+=Fv5TGCtwV27+6tXgNj7wvOp=e=-x_NpvAaOVBPFKBECUeew@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] alpha: Use rpcc when WTINT is configured but not implemented
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Tue, Dec 8, 2026 at 3:14=E2=80=AFAM Matt Turner <mattst88@gmail.com> wro=
te:
>
> With CONFIG_ALPHA_WTINT, which most SMP configurations enable, the
> rpcc clocksource is compiled out: CALL_PAL WTINT may slow or stop the
> cycle counter while the CPU waits for an interrupt. But not every PALcode
> implements WTINT. Where it does not, the call raises an OPCDEC fault
> and handle_entIF() patches it into a no-op, so the counter keeps running
> and the kernel is left on the jiffies clocksource for no reason.
>
> The Tru64 PALcode in the Marvel (ES47, GS1280) firmware is one of
> these: its WTINT entry is the same stub as its unassigned CALL_PAL
> functions, and on an ES47 the call traps.
>
> Always build the rpcc clocksource and record in handle_entIF() that WTINT
> had to be emulated. Register the clocksource from a device_initcall()
> instead of time_init(), which runs with interrupts disabled, and before
> that call WTINT once with interrupts enabled: where it is implemented
> it returns at the next interrupt, and where it is not, the emulation
> says so.
>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>  arch/alpha/kernel/proto.h |  1 +
>  arch/alpha/kernel/time.c  | 40 ++++++++++++++++++++++++++++++++--------
>  arch/alpha/kernel/traps.c |  4 ++++
>  3 files changed, 37 insertions(+), 8 deletions(-)
>
> diff --git a/arch/alpha/kernel/proto.h b/arch/alpha/kernel/proto.h
> index dc4ae0e0ed05..28150670bb83 100644
> --- a/arch/alpha/kernel/proto.h
> +++ b/arch/alpha/kernel/proto.h
> @@ -189,6 +189,7 @@ extern void do_entDbg(struct pt_regs *);
>  struct allregs;
>  extern void do_entUna(void *, unsigned long, unsigned long, struct allre=
gs *);
>  extern void do_entUnaUser(void __user *, unsigned long, unsigned long, s=
truct pt_regs *);
> +extern bool alpha_wtint_missing;
>
>  /* irq_alpha.c */
>  extern void notrace lockdep_on_restore(unsigned long ps, unsigned long i=
p);
> diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
> index 4d01c392ab14..7a5aa0ce5ac5 100644
> --- a/arch/alpha/kernel/time.c
> +++ b/arch/alpha/kernel/time.c
> @@ -246,7 +246,6 @@ common_init_rtc(void)
>  }
>
>
> -#ifndef CONFIG_ALPHA_WTINT
>  /*
>   * The RPCC as a clocksource primitive.
>   *
> @@ -258,7 +257,7 @@ common_init_rtc(void)
>   *
>   * When using the WTINT PALcall, the RPCC may shift to a lower frequency=
,
>   * or stop altogether, while waiting for the interrupt.  Therefore we ca=
nnot
> - * use this method when WTINT is in use.
> + * use this method when the PALcode implements WTINT.
>   */
>
>  static u64 read_rpcc(struct clocksource *cs)
> @@ -273,7 +272,8 @@ static struct clocksource clocksource_rpcc =3D {
>         .mask                   =3D CLOCKSOURCE_MASK(32),
>         .flags                  =3D CLOCK_SOURCE_IS_CONTINUOUS
>  };
> -#endif /* ALPHA_WTINT */
> +
> +static unsigned long rpcc_freq __initdata;
>
>
>  /* Validate a computed cycle counter result against the known bounds for
> @@ -434,17 +434,41 @@ time_init(void)
>                        "and unable to estimate a proper value!\n");
>         }
>
> -       /* See above for restrictions on using clocksource_rpcc.  */
> -#ifndef CONFIG_ALPHA_WTINT
> -       if (hwrpb->nr_processors =3D=3D 1)
> -               clocksource_register_hz(&clocksource_rpcc, cycle_freq);
> -#endif
> +       /* Registered by init_rpcc_clocksource().  */
> +       rpcc_freq =3D cycle_freq;
>
>         /* Startup the timer source. */
>         alpha_mv.init_rtc();
>         init_rtc_clockevent();
>  }
>
> +/*
> + * Registered from an initcall rather than time_init(), which runs with
> + * interrupts disabled, too early to probe for WTINT.
> + */
> +static int __init init_rpcc_clocksource(void)
> +{
> +       /* QEMU uses qemu_cs; time_init() leaves rpcc_freq unset.  */
> +       if (alpha_using_qemu)
> +               return 0;
> +
> +       /* See above for restrictions on using clocksource_rpcc.  */
> +       if (hwrpb->nr_processors !=3D 1)
> +               return 0;
> +
> +       if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
> +               /* Returns at the next interrupt, or traps if unimplement=
ed. */
> +               wtint(0);
> +               if (!alpha_wtint_missing)
> +                       return 0;
> +       }
> +
> +       clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
> +
> +       return 0;
> +}
> +device_initcall(init_rpcc_clocksource);
> +
>  /* Initialize the clock_event_device for secondary cpus.  */
>  #ifdef CONFIG_SMP
>  void __init
> diff --git a/arch/alpha/kernel/traps.c b/arch/alpha/kernel/traps.c
> index e2d37585cf1d..fbf2784b680d 100644
> --- a/arch/alpha/kernel/traps.c
> +++ b/arch/alpha/kernel/traps.c
> @@ -218,6 +218,9 @@ do_entArith(unsigned long summary, unsigned long writ=
e_mask,
>  /* What handle_entIF() overwrites an unimplemented CALL_PAL WTINT with. =
*/
>  #define WTINT_EMULATED 0x47e01400      /* mov 0,$0 */
>
> +/* Set once handle_entIF() has had to emulate CALL_PAL WTINT. */
> +bool alpha_wtint_missing;
> +
>  static void
>  handle_entIF(unsigned long type, struct pt_regs *regs)
>  {
> @@ -250,6 +253,7 @@ handle_entIF(unsigned long type, struct pt_regs *regs=
)
>                                         WRITE_ONCE(*pinsn, WTINT_EMULATED=
);
>                                 imb();
>                                 regs->r0 =3D 0;
> +                               alpha_wtint_missing =3D true;
>                                 return;
>                         }
>                 }
>
> --
> 2.56.1
>

With CONFIG_ALPHA_WTINT=3Dy on my three-CPU ES40, I confirmed that
alpha_wtint_missing was set and the WTINT call in arch_cpu_idle()
had been patched to 0x47e01400. With the full series applied, the
kernel switched from jiffies to rpcc at boot.

One question: Is it worth using WRITE_ONCE() and READ_ONCE() for
alpha_wtint_missing? An idle CPU can set it while the initcall is
checking it.

Reviewed-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>
