Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886734;
	b=2/uM7XqTdZYFcOaa0vx6kl61671YJmWVCZcFESFU+MniooAJKlHhlErRHV3vmMIMcQkW
	 1ipSrE9/sNBxf46G61ojIWX+IhUUEG4/e47+QpKDQ8z/5Qr8x7cSsIonhC6Rvki0IQzh/
	 E8mgkj4oLSqxBRWikOGKUPv8RdrS+pZXyQuCLMUFKG2WzV2eZzkuMW5kaVtIxkjCtazs/
	 R6DK/4r7x/1xkdhi9EMQec5pubqVTCh0bb7BbidKpNNBVdkEgXc4fhnCPYqVZA41BF1AA
	 Oz7psLRXjBXpxxWkdQkz48dwIIUjundiYj/xQYtfvqRYujM8Sm8l6V4RS7MOqJwlRfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
	b=2QzD6NQirLuQcH4N+I5JF74dfkfip63X0Ug63+xyOh0QppOpJ/iU0W1lTKxzwagbdYDS
	 jwcBCNNAxkqV/hS1peMFsNDj5dKIjpxYIGcyKW6Kq7WmOKRmz6KruMcIP6f2f5uu5YeGq
	 dmrHu9E57Pfo5kEnIb9HD62YgvQbVBCstDUuN+13gkNNWdZCC2Xl8XAlF/d1zCJ7knrhk
	 jSO5DmKL1Fg91gY4ToW+wYDhCJiDYiBjJXX9OXfEHsGeJoRJ4H8qI08tkFEwOCnnfepU/
	 12Kbjfxrv247jGwqFF0O7maeOjbUSM8JKKiPZ1EDk99pyDz559YLPr3JkClyXVltO2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CFdjcV5o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6105A606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6105A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CFdjcV5o
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86649c36fa0so143442a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:58:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797886733; cv=none;
        d=google.com; s=arc-20260327;
        b=eq90vAqAvHJkXVpIQsHPYiAPWJoLhvR1sIMEuFQSUOdVQS7YiwNPXH4sbFSHyZbV1L
         aLkdntBetgCaKwUwun9FusbYogTDNQz9vOfWHz5uVX4Hr95GP9nWofyhA+caMuUSJKH0
         T7PnB06IgnTM4UGbb9H6WAK0Hc25v9T7YeFkBr5cMicsmh6UIvswPZ2TtgEfTHhpVyiQ
         k2W+W5MLxb3qJOP6ZkqCcf0LJ9dXgJvV7aPqIlnXfkSbcGYmDJIvd792KfqRGCnhAFLq
         1XPkkqCzHNaAMBxL92ICvGWvUoDeXkXVUn+t7H4OfIvUDNJlEfqZphI/18EGX4I12VsW
         WlVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        fh=kSHhNwXhHMb0iORT9v1RpvxGrPIbSjcCNJJFcffZ784=;
        b=ILFUOtuIRII5kT/27v0LoreffR08ymQGaR1OjqVd5uwqU3Ni75/1x17DJUaU2+1uS4
         BJwjMTRnlXRNM1O1l0S5TKzWsJZBKro3k426IWpRmtJwU0MoT/+E3PZNzaWvooaIHP9O
         /Mj1gagHfSqXSjd0ItoTTW3dEx0esT5SgOnkgq8qnizhpwHpgKw1HS9aLk/rlFkG7Nab
         B3KjiVIzOpf3u0mS1jv/V5NUjFByWVNL/nUUa2CSCVpSSFrtOpPPD9il0l+DIxIu4/8Y
         WXPtlYF4XagREjSpcoHrMIensYZUGGukB2pjMZV1UF/5cNkgthb3D4QMWqJ+C9pgPiSS
         BloQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797886733; x=1798491533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        b=CFdjcV5oU3RsODfpzOY87B6sB5BXBmvb0Y2xCOzknsKao2aGQS3iD02Jo2E8XP9z/V
         bNYFvm1XvQb/BMHmT5LBcbB8ss1KwmRh/8dWmgfdTBrFCZ4EmiCq7gcPE1By5eN//QxP
         NGfbI0gPYbYULudc2oqjueEyl0kOGKS2N/t5mHzfxRB9o4+//y+sUSVfOfS9FQtxLsHT
         Ye38lSV/JeSNA4Fp8z4tUng8mfV66WKO+fjoaGiI9nwM+y8MuZAYQucUsVAZPdRqC0A4
         K65vaxKEFo2dUUWnnj4KWTjC/QVU9yAig9EYN1MwZxm1Um5AqoLA6ImUiP/IMMntMOvc
         j0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886733; x=1798491533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        b=UF7BGd09qAnNN8sDldlckvT5c/eixOrPrF6jhJGAlhXvmEQIwuLizGBagVQpJECh+H
         1FEaNM+1a2bIcndOxqKmkTDUATViqhxQGpCS+6Q+s/2bOzWGZZo7o7EgRryhQHmXR3Uy
         a+AmJyDrfRsbVai2BCzr8l3RJ2t1sPGVKueK9/TryEC+/NYKPPW5YZMnFX/6cM5OTuo/
         JustWs5e89ObrRhWqLWqNSWFjDRO6fELRYVqGVl+J1NI2FsuEsWbXXvZhhyrGNcxzcon
         2XMBMUwdObd/cIscx7dlS/nYJakOIrinbIJRVMoNajlQxMs7Xrs1ZledlGjzf0a/sMZj
         9C6Q==
X-Forwarded-Encrypted: i=1; AL+hErHPKUnY15pEQgCsgxbHoLhLYUHa9ti1fwTjri+eyA+DwpKz/2OPdT6cgUVHDsTXHLINeoYmsJaKCCxPePo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP/2FqTxa7tGMMqIp91eJIWT/Xz0NsT78ZeI/aE3H1SaXprQTQ
	d/QQ0PufM30+riET7S/MPg+6ANoMy2rOyqD8sLdPpaBHCNld9edm4jkpEjTvUtejl1OmHZLRUrW
	N58N9FBaelw3B0Om0+7ZATEzXClpExmoB11EZZoiJ
X-Gm-Gg: AZFdTZeJnoLbJmfUri8gGQyowHBVVqZpeujKKMrw6kanZ7Kyz/HABCiqSOZCNloJ40k
	9pPoKXDvj7hXclw9w+TiKT7xYxv6fBDoRMYHQ0b0f+kuVRZ3yMuv7UTNkMq3v5+ssP0A9swmuXV
	zlvqF6YNvtVkuqLrUV4e8mSlmuAILMOjSUnCPugbk7cpHpjD7Kk0rkZQaD1sT2OrvxS75JDd04c
	oVMiWW9pgNkEUOnVxAssHrwtudhelwlTjYDNg+8izykbEWOkqWAleDNJwr5I3a+ZyXp9YD2NmkD
	eBwERX9BOJZeMc5U1GRmHWAABEWwPZrzKhXbO3geFzqvd+wy+SPP/FYorQc4zzjE6N1htj4Fu0G
	zfmfX+IqS4uDq7d0o58uTRG++V8pNpCA3kfYX0NRILW9P5pV0+rPniGfVyRz7clcHmfCKopD8YL
	pR3xEm8ShgkmbYFgEq1IZ1y9X3votF+KcXKJtl
X-Received: by 2002:a05:6830:84a2:b0:864:4cf7:f4f2 with SMTP id
 46e09a7af769-8667b50c24cmr886014a34.25.1797886732873; Mon, 21 Dec 2026
 12:58:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com> <20261216182337.2106581-2-mrungta@google.com>
 <86zeu4tfge.wl-maz@kernel.org>
In-Reply-To: <86zeu4tfge.wl-maz@kernel.org>
From: Mayank Rungta <mrungta@google.com>
Date: Mon, 21 Dec 2026 12:58:40 -0800
X-Gm-Features: Aa3M54q7tikr8BFNok73_uBYuRYjMXHcb09w59Vw64FuFltGcvSqtscFMUyoROw
Message-ID: <CABz7rdDUE1GXB3BhH44VuZwSC_RGBPOC=-u75hjJYj_yMyYN2g@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] irqchip/gic-v3: Make NMI EOI safe against
 concurrent affinity updates
To: Marc Zyngier <maz@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:38=E2=80=AFAM Marc Zyngier <maz@kernel.org> wrote=
:
> [...]
> > @@ -660,13 +660,17 @@ static bool gic_arm64_erratum_2941627_needed(stru=
ct irq_data *d)
> >       range =3D get_intid_range(d);
> >
> >       /*
> > -      * The workaround is needed if the IRQ is an SPI and
> > -      * the target cpu is different from the one we are
> > -      * executing on.
> > +      * The workaround is needed if the IRQ is an SPI and the target C=
PU is
> > +      * different from the one we are executing on. Because handle_fas=
teoi_nmi()
> > +      * invokes EOI without desc->lock, a migratable (non-per-CPU) SPI=
 NMI can
> > +      * race with gic_set_affinity(); always apply the workaround in t=
hat case
> > +      * to avoid reading effective_affinity locklessly (IRQD_PER_CPU i=
s
> > +      * immutable while active).
> >        */
> >       return (range =3D=3D SPI_RANGE || range =3D=3D ESPI_RANGE) &&
> > -             !cpumask_test_cpu(raw_smp_processor_id(),
> > -                               irq_data_get_effective_affinity_mask(d)=
);
> > +             ((in_nmi() && !data_race(irqd_is_per_cpu(d))) ||
> > +              !cpumask_test_cpu(raw_smp_processor_id(),
> > +                                irq_data_get_effective_affinity_mask(d=
)));
>
> I don't really see what the irqd_is_per_cpu() check buys us. NMIs are
> rare and few, SPI NMIs are almost non-existent, and those that would
> eventually be global are a count of exactly *one*.
>
> Please keep things simple.
>

Makes sense. I will drop the irqd_is_per_cpu() check and simplify this
to just in_nmi() in v6.

> >  }
> >
> >  static void gic_eoi_irq(struct irq_data *d)
> > @@ -688,10 +692,12 @@ static void gic_eoi_irq(struct irq_data *d)
> >  static void gic_eoimode1_eoi_irq(struct irq_data *d)
> >  {
> >       /*
> > -      * No need to deactivate an LPI, or an interrupt that
> > -      * is getting forwarded to a vcpu.
> > +      * No need to deactivate an LPI, or an interrupt that is getting
> > +      * forwarded to a vcpu. Use data_race() because handle_fasteoi_nm=
i()
> > +      * runs EOI without desc->lock while sibling state bits may updat=
e
> > +      * concurrently (e.g. during affinity migration).
> >        */
> > -     if (irqd_to_hwirq(d) >=3D 8192 || irqd_is_forwarded_to_vcpu(d))
> > +     if (irqd_to_hwirq(d) >=3D 8192 || data_race(irqd_is_forwarded_to_=
vcpu(d)))
> >               return;
>
> As I said above, I don't think this belongs here. Either the helpers
> are always safe and the annotation belongs to the helper, or this
> isn't safe at all.
>

Understood. I will drop the data_race() annotations from irq-gic-v3.c
and leave gic_eoimode1_eoi_irq() untouched. I'll defer to Thomas on
whether the helper in include/linux/irq.h should be annotated.

Thanks,
Mayank
