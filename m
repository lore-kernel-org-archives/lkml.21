Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797037682;
	b=PbRWmzS8m1INuf3OL18BpCas+84rDzJlrTdWS46TbCt/ZHPYisNulP5sYCOladX9P5Rl
	 Q2EWoZ1OM8yrnG1Xa3uZ49jB/CkSSl8A2QGB7bw5w19Yyg0NjhHpVuDL5Auz60uxz7NBB
	 TUT8uvXWJgFvy/hLWDXtAjJ3qSJRlx7OYQVNmMKEtniNb3bqDAIzE3LdMUcjng0K6Iivt
	 NGydP4Fr8SoNwpLTaOGBYJcGSTTexLV7wTtVcOqrSrDdOYL5RV5itD7Mv/mMdFvrpBbZ3
	 B26U+IAj7AUGNLnoyhtNybTl1VsNNFhRbpTTf6fx9YcIkPSha8yXnrctniMZ+fi2SyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
	b=QqWIUtR19qUVLhYdaB2Ct8rT50uY68JJr6tl9bXLu2pxXA7oQhieNchDLFYhvuojzH/Z
	 k0gnB9bVBZCZdz7v3/UeVz3AnyW54qxKXnJusdFh2f/Pyu3oOEdoM/dd2vzh72NleQxB6
	 QrLAigM+2J9WssD9odX3x4p67uoVAX1IZvdKUDSBgTcs3eMk7DyIrhp9uMjxnfv90K5sH
	 cciSKJLAD/FVh3jg/JOjgW449nS5qpePdIqEomWaM97yPUmllnmt4Tf1uhVSDtxDyQ/R9
	 iIh866RjLj5bliO4xmwYfob7N5xj3ksKSK5pvN592HNhj42eBdlU37U17b6FdLfjXTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WLefh6HZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD956606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD956606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WLefh6HZ
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71bb0f27587so970691eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797037681; cv=none;
        d=google.com; s=arc-20260327;
        b=UxOZXtuyfuCYbsjK/sKxynDeBXgkZTaCyA0kHCmGZG4asJxXfUxXCjOPwALjpAxI+x
         /Z/ive21tD/deGClIlt/f+rNskDxkitNj+xJ//lzcWyYx3x8G8OpfkCA4+VOJ7e7ExXY
         3txbdNRvhZ7fUou5q17UqVUwDVH+VeqXbRmfnDzTmEfKrXIP6Gg3hu6gH1zfDELJLRDB
         7e5wWQnqsI0GUtXXUIyHKuxJYJ1+rPRSsq7X1e/GEBNvDs7bIf3yLZndn5c6gMRAUlad
         yNClP1/USodmzDyjeYlZNhvgkbXXycDR317hlkKECQn8OxBbx77t2XSbg1g0gHY10jOQ
         pkLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        fh=bmGdU1ov9za9AGUAdpzX3yY90DyPT7090w7UpkjT2Q0=;
        b=EjvlXf9cy64o2QDr5X5Uq+jd+BW550eAL33mKZSQTuK3z7ec1sp4B2YV1zlOyiyWiL
         uUnKAhDszNG1kIirM6Ei6VVtKt79+vxokhLACUqUUHKjrFNyqHKiW9azTzwwET0UJ7YE
         PXGclbS9Ag3cQZ5RiOZbXCn0sE69h/V4MZSDLYjlQwGCawVBkxsS5NNMWEGt7P3OxEy9
         +ytbBti9b+67aS+27UjDWFXImBg1jldtb5xnX5dQX1GV+nCrNh3FzBMrS+6ytnGPFenc
         LSIbipKOxzOHIXvz8RnUP9b7K1c/Ee9apdT02+3tOBwi5ZH34jcdawK8LGz5D4BVbEW5
         8leQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037681; x=1797642481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        b=WLefh6HZjqSOBq4slPpoe98uRpRsRDM/NfttZfD7ISvOATB/jgrGmxZJwa9d13Jg06
         AfQrHbMY3FDnd6oTN5VkiEbyqGJ3tMJzaNU+13swt3midJWScM7oZDRcXcx5jdIcqar7
         MhzFyMPT8i7ByvOQduLgwhDBMURvy78tifSAU1KDr0nGzu7ZTB/TPbAOsYod+6nWXz44
         ITYiOzjomSDmMmgVTXh5qoiVpH+nh2tT1IWKM+7bzzxJkCRsqUcFn1K/VMJfynanPpu6
         /ViKr0odkku7Qwq7s4V97NBu9ezwUnZ9LhtTl2dvUYnZNOrH81NseONHrP0M5/BsGvcT
         D+Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037681; x=1797642481;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        b=NDE6vukS/+l2A9ehCFmS0GC9kCfWDkkDfRMrugP4VQO2mi52e4UC5m7o963ikUxKPB
         e837+W6U6qUoiOHCJt1K0muIrPE9M8Fc/iGj8CupeN0XoLHqqd/Kd5w6CpNqwj23lDQH
         agHAywsR21cm7blpaNuaeK2Z6/c17SDy+g8d89W+Xx1b2ayXYnMikBzoza6/8Bu0QyNH
         JvG8VHUKIoHwRoDU+AY4taUzcANMafLwTUZGrzW4S+CV2bknRJMYUsmaHb4ZrDw/XGCx
         6PfpXS+2XB9pudq+CrMRMC3ovpaBpzoMSJ+KQkuhuypT/6lG8QWNoS+fZZJclyiXfdQn
         jwKA==
X-Forwarded-Encrypted: i=1; AL+hErELNxRi/eEZERENnjnselob/e62pwvMyBe5GlHk8PQ1HjxvGNKDYd2yjsmz1zxNueKaOMrGEie0jB6a/tA=@vger.kernel.org
X-Gm-Message-State: APuU4Z93D23KcU8WcyVut5iJgfxKRAGxsJATcuNiH7XChRi3Byiiuycy
	RXoNHMJ2BwaDmNGgRkoWYmYWSPp+IKYoUpjRAsZvCAn36niuXudDESq1C7DYKV9r0S9JKmD0NRQ
	LEXlZInHirJYVgP3OOQ+e48Cfmo/e0J1+fWZmLu8b
X-Gm-Gg: AZFdTZeQ10De7TsUos5CwHBu3IDzvpab9ggFyZq94eVzuRkpGlnVXDmps2VTK4+LU7x
	Q1S6yUvpKJViM/fgqG7fsmYT+LvZ+9QeD4+NkiQpVERzrztNAD5XyTMKlL1JlJTs+Lkoc9+Wdxe
	WCYiBdjpyx8rkA/K58/R1B8PXmRH4Q1ftrYuCodubfrvcH3VC6JSvXDaDjoYTZ8hI07y82gtNgL
	HY7GwNiPMMQzuFcSw9zOr652peiK2ATP+4NybXKYCa+l+sfUlrunzRegh2e2QTDkQdcQMpfU+Il
	p1WHMpbCzI3Uglyg+LMOtNJ1Fj1T/ML1IaYy5yge0Wyqm7DtAH/4eE7WBncO6tvZ/ZTTKNay5EH
	uA9Nqs4eAxc8tJvAgfhXpHz83dOlYkAqGO0bfDCj07GkHtNLl4UlAyg0X4wuGpF3EWVEUtxyCpC
	rgS7T+XX6qtgR/vw==
X-Received: by 2002:a05:6820:210:b0:71b:416d:eb26 with SMTP id
 006d021491bc7-71c4cf03bfdmr3709431eaf.24.1797037680373; Fri, 11 Dec 2026
 17:08:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112031629.396819-1-mrungta@google.com> <20261112031629.396819-2-mrungta@google.com>
 <87a4mbfimr.ffs@fw13>
In-Reply-To: <87a4mbfimr.ffs@fw13>
From: Mayank Rungta <mrungta@google.com>
Date: Fri, 11 Dec 2026 17:07:49 -0800
X-Gm-Features: Aa3M54qQumEdfjr-IEsPDEOx2Cw2s4PlMggrI6uNDtRGpPaqrHDQs3a1e9WF1YI
Message-ID: <CABz7rdBiwZgSObSG_PWfm37aNoU6KzJeKswGvtC0pEgGJf4Usw@mail.gmail.com>
Subject: Re: [PATCH v4 1/7] genirq: Synchronize in-flight handlers during NMI teardown
To: Thomas Gleixner <tglx@kernel.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Radu Rendec <radu@rendec.net>, Marc Zyngier <maz@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-watchdog@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	"Kirill A . Shutemov" <kas@kernel.org>, Douglas Anderson <dianders@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:27=E2=80=AFPM Thomas Gleixner <tglx@kernel.org> w=
rote:
>
> On Wed, Nov 11 2026 at 19:16, Mayank Rungta wrote:
> > diff --git a/kernel/irq/chip.c b/kernel/irq/chip.c
> > index de754db414d1..565cb0233fff 100644
> > --- a/kernel/irq/chip.c
> > +++ b/kernel/irq/chip.c
> > @@ -364,13 +364,19 @@ static void __irq_disable(struct irq_desc *desc, =
bool mask)
> >               if (mask)
> >                       mask_irq(desc);
> >       } else {
> > -             irq_state_set_disabled(desc);
> >               if (desc->irq_data.chip->irq_disable) {
> >                       desc->irq_data.chip->irq_disable(&desc->irq_data)=
;
> >                       irq_state_set_masked(desc);
> >               } else if (mask) {
> >                       mask_irq(desc);
> >               }
> > +             /*
> > +              * Mask in hardware before setting IRQD_IRQ_DISABLED so a
> > +              * lockless NMI firing before hardware masking completes =
does
> > +              * not observe IRQD_IRQ_DISABLED, skip its handler, and E=
OI an
> > +              * unmasked level-triggered line into an infinite NMI sto=
rm.
> > +              */
> > +             irq_state_set_disabled(desc);
> >       }
> >  }
>
> If at all this want's to be split out. This patch is doing way too much
> things at once.
>
> The current code is correct because it's fully serialized, but it's
> arguable that the state should be set after the masking even without NMI
> in mind.
>
> Though this abuse of non-NMI safe state is just wrong. See below.
>
> > @@ -792,21 +798,32 @@ EXPORT_SYMBOL_GPL(handle_fasteoi_irq);
> >  void handle_fasteoi_nmi(struct irq_desc *desc)
> >  {
> >       struct irq_chip *chip =3D irq_desc_get_chip(desc);
> > -     struct irqaction *action =3D desc->action;
> >       unsigned int irq =3D irq_desc_get_irq(desc);
> > +     struct irqaction *action;
> >       irqreturn_t res;
> >
> > -     __kstat_incr_irqs_this_cpu(desc);
> > +     atomic_inc(&desc->nmi_active);
> > +     /* Ensure nmi_active is visible before reading action or disabled=
 state */
> > +     smp_mb__after_atomic();
>
> Seriously?
>
> You want to inflict an atomic operation _and_ a full smp barrier into
> the NMI hotpath just to be able to tear down a NMI and thereby
> inflicting the penalty on everyone. And then you use a racy access in
> irqd_disabled() to figure out state, which will be flagged by KCSAN in
> no time.
>
> The point is that the NMI handler has to be as low overhead as possible
> and the overhead in the teardown synchronization path does not matter at
> all.
>
> Though you decided to "design" for an easy synchronization path by
> making the hotpath more expensive, where "design" means "add enough duct
> tape to make it work".
>
> Stop abusing existing infrastructure and create a mechanism which is
> explicitly designed for the NMI use case and avoids all this insanity.
>
> It's not rocket science to come up with something sane.
>
> But before we debate that I want a coherent explanation why removing an
> installed watchdog is useful for a production environment. It's surely
> useful for development and testing, but that does not justify adding
> overhead to everyone just because it's conveniant to you.
>
> If you can't come up with a coherent explanation for that, I'm not going
> to waste time on discussions about a proper design.
>
> Thanks,
>
>         tglx
>

Hi Thomas,

Fair point, putting atomics, full barriers, and an unsynchronized
irqd_irq_disabled() read into handle_fasteoi_nmi() was wrong.

To answer your question directly: there is no production use case for
removing or unbinding an installed SoC hardware watchdog. The only
production requirement is that qcom-wdt can be built as a loadable
module (CONFIG_QCOM_WDT=3Dm) for generic ARM64 / GKI kernels, not that
it be unloadable or unbindable once armed.

If we make qcom-wdt non-removable (builtin_platform_driver() +
suppress_bind_attrs =3D true) and register/enable the NMI with
IRQF_NO_SUSPEND at the end of probe:

- Patches 1 and 3 (handle_fasteoi_nmi() tracking, __synchronize_nmi(),
and disable_nmi()) can be dropped completely, leaving the NMI hotpath
untouched.
- Only request_nmi() and enable_nmi() need to be exported to qcom-wdt
(not free_nmi() or disable_nmi()).

Would that approach be acceptable?

Thanks,
Mayank
