Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132942;
	b=AHkoNAUWY4vZz8C/g0xVDS4ACk73jcFEVPE2izoELE6OXWZjI5a8O/OJgB1QQieq5GbE
	 IQTs+N5N1AsRK5LTB90fdhxLqD4Boyo+y3YShwxrEGz1K8bPJ/NUikVzdXshIhHhTomIF
	 O6+D+1Y88bYpjPEt3FujN03aSTQ35XZiFELcr2YRw6LGFSySQ7A9piZ9NvxQjtEIJoJyz
	 PNRucRap/lVos9niljTfBwifrJPRFrvaXaoZ3zYQu+PF1EF93jL9DwFmt10VuY8fcJ3EQ
	 R7rFeF/yssmlqtsjutDOJ3d2vtHvijbnkcvrAvoabry7VSqHGiCf92OR2aoMjPDHKpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132942;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T1ZPo20SiKkOmSyOQeqRHAtN8wQca1ClKiyh9zb3ix8=;
	b=H5RUdemM4MQyOb+DYZFMptJxpTuElW1YpxAgN+P64pzXsRXJGo8Xt3WH0NAJfYhpvoAi
	 H0NALKqE8eJ6xkyhbvCsPztzq1DCa8pNeTRIaoGLwZ4veOv9GmwUeJ17iR1neCJFgZ8qO
	 Unrb42Ra+OQyjOdVrXPmzOiAEk2qJaK/tJgLDQHnPWMA0r5xuZuCvp7PqxvX/1Q2EmCfF
	 loKUr0lpA1IafLQ/kZHD6lDwwB6W5r3MuPVFONewjsBOEXxKfxlvwAVVOwFxHrFJPpY7+
	 /DaAggylaVsX4SyL4E9m2wvvlhpAfw4/RTOlX3KxLgfSBKEVbSR7oqT27gqN8Z6a9sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqsXWxe2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2840606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqsXWxe2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538EE1F00927
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132942;
	bh=T1ZPo20SiKkOmSyOQeqRHAtN8wQca1ClKiyh9zb3ix8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DqsXWxe2IQHj6iYxxgPgPSCBVh3H708c8SfaKO8Vp+E2J7xu2ilAsLnvGKS8yo65S
	 +3Tqd2b21KO4sbFhepRwL4SuHJpLihILINNps1xYw5ipYIQTNsPIhFiXvXZngJZt24
	 1hOs8ZFGV0NpZuNP/bBV2NrprCg2XG0cPPn5ArOmyuYhun9uU66B2vyHViU1hhU2aK
	 9x+Oe9ADifdLcSlekcY1wRbg68vH2lQZ0QlhpA6e9/C7Tkog/JenndEv+jeKrSrYV9
	 j26NbllAJcRmHpKucdyecOZVCkxDMbqtM7eZOVEdFZZTdkBx8557Zoa4bnZh5/+F2n
	 3y7aPVfIyvigA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso8028428e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:49:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH94VpIduFvhLy9/nmfOCd1XIxAJ8XKaJBMD/WTbibej//sxCkSiBnSR+XGkpwkP+51mwYagYCCbZK1FNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oMCvgLfFyWiHJFhGlRUTy/ttrJh1OLltqXKY3HvK3U824MV36
	g9rREK7XoBn5pGD8Ws4IfeqmdnNYlcoCCbOjzRKDwslVF7X/4ZtPYqNR8WxtUglg+asEuyMhuTr
	BCX6ewZYnntQyRS0N7j/cEeyDuaThe7g=
X-Received: by 2002:a05:6512:6083:b0:5bf:b708:efc1 with SMTP id
 2adb3069b0e04-5c1bc7dfd2emr9336609e87.35.1796132940974; Tue, 01 Dec 2026
 05:49:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-3-hjf3108@gmail.com>
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com> <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com>
In-Reply-To: <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:48:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com>
X-Gm-Features: Aa3M54pKVlj6t7QpoSObzlS9KYDVUQnBoYoHdLSqrIXbGYAaSGeyT_m4zvaWavo
Message-ID: <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: bcm: support more than two CPUs on BCMBCA
To: Jie Feng <hjf3108@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jie,

On Thu, Nov 26, 2026 at 4:06=E2=80=AFAM Jie Feng <hjf3108@gmail.com> wrote:

> This is obtained from the vendor source code where there is also a holdin=
g pen:
> https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/src=
-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/platsmp.c
> https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/src=
-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/plat-ca9mp-heads=
mp.S
(...)
> > > @@ -58,17 +76,27 @@ static int bcmbca_boot_secondary(unsigned int cpu=
, struct task_struct *idle)
> > >         /*
> > >          * The CFE stub reads GPIO GeneralPurpose after an interrupt =
and
> > >          * branches to it in ARM state. Clear any Thumb function poin=
ter
> > > -        * tag and complete the MMIO write before sending the wakeup =
IPI.
> > > +        * tag and complete the MMIO write before opening the pen and
> > > +        * sending the wakeup IPI.
> > >          */
> > > -       writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
> > > +       writel(__pa_symbol(bcmbca_secondary_startup) & ~1, mailbox);
> > >         dsb(sy);
> > > -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> >
> > Have you actually tested *not* changing this code and see if
> > all CPUs just come up? It should just send each CPU in order to
> > secondary_startup_arm like we want?
> I traced the code to drivers/irqchip/irq-gic.c, since
> arch_send_wakeup_ipi_mask will eventually end up there.

Yes? And it wakes up the secondary core targeted by that IPI,
right?

> Since this platform is booted by the CFE and not using PSCI, I decided
> to use the vendor source code since it looks like the safest option.

Don't trust the vendor code. The vendor code has signs of cargo-cult
programming, and you are carrying it further.
https://en.wikipedia.org/wiki/Cargo_cult_programming

Try my approach instead.

If you don't understand what I want you to try I can send
a patch for you to test.

Yours,
Linus Walleij
