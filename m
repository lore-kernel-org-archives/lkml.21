Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052201;
	b=w2VxPnGAqpglSbal94P6cqU0pC58Cd73Crd+3W4MjDXjEgPcpyXtMqsDxh9FMT2MVKvu
	 Y5qjdejSE6vTdgZqnAC5Tw6N8EPj3t68ucyTQNg4u/vkx7qZwNTVMS9OTU0V6NigEYj59
	 SixfCdPcny+pwNNJXjMyZUgLwBCZtFEwIo8oQ75zIVU3KFdp8wcTOQnrXpyBiK/O9qQ5d
	 v40OYmePB9paX2zAWJbDBtzSanD1z4WeB8ODNy3nyewlL4DJEZloID2UqRsxDb2rC/391
	 uiIBD+3S6w0Cqzf8sTDqMPkuz82sk0bxqJX4jxr19PyX5xtvDXgXxAYMOeOONSmxEvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TstAgX4hPwFs1fE1ZXsCL2LZH9EnF+ApT3/0QVXbQJU=;
	b=ftKQ5xyZwt/kaL1XL1l0g8KIhFFCPuSmyEGzcbTRZU2OaFy1HhUapNjEU2CWQ1Zr49e6
	 cclRaQ+LQFBObyvrIfgmPekyzhpWTykm0BxMSCO3WBrwyvmH+ilUWWVSEPTKA8GMr1hxW
	 sfq7zON+ERj/gWukjMx2QwAXmGHRjRtCilQC6+iA3jEzkJRP+VYt81ZQ1Lg15wuwAXjzI
	 YViSKrDAxB9lZrzSg7H3J83U+pHAeq6oh2E3/WmuGu4xwT3pg905pqwi3nCqF2A2Z1PRQ
	 hDJDSr9JUUlBF8uftIVaocikqv/Spu0Yg5fqU6FVT/Pgs0paOvusP4i+MUhY5KXW1AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hq/EvzyS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147B5606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 147B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hq/EvzyS
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4911df1e196so5668917fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:23:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052200; cv=none;
        d=google.com; s=arc-20260327;
        b=CNJXlWA+woOKB3E0qJor8jcxARsLXRO0tpLLEf/b9rSKLd72EsGILy4KwWlls3VSyW
         P03UBwlO+lYqiD1Fs+RTXi437dh/0EIxR5ByPrSbkqyFVgzHuPM1dKwJI8Pzw6f6of0z
         EbnvoeKBAc5tc0VKGmItUr2OjlyFY/3ljDdnghcoHDeS0JMMDD2VvYJ8gB79Zpi/mPm/
         KtGgBCnZ3ObnYCAMA1HDxKejl7I8iLwgOG2nyZk7tx7cC/vJ6pl4sALxPEJZD9nL1rxT
         cygBrj2z3QubNFsih8hjN1UHnsVdZbtPi0BWgkscJavoDlFDIjZdCqCjZdOFVs+aFoES
         Q7iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TstAgX4hPwFs1fE1ZXsCL2LZH9EnF+ApT3/0QVXbQJU=;
        fh=xiC2wezrI0oqoZZGyJc3zUyMfDL4tQ7jF8Egj6LJ8K4=;
        b=gz7+Mc10mzaEqgv8EGhuO39SdDiNddsOdWpBEgA3kGulGNdP/uVJb7vRrNPa2NC8BG
         uLOTr4YYmZNptQLzOLZi6DlotcoNPsPCF1Pyd0RMcvngllKcJoUexGSvzmCk5KySobVA
         6XKPEnc6XEVfUvOETnFsnmwztOwMoXCTw++3d28ab1zHpIu3uC1FADamTzZm2YhnULz2
         dZeBCG/pzog7geLH77kZtk784+KD/v+O8mQAiPfvt9pc87JiX110MLjcgIeX7oSQZFfK
         ONZQNBSba8l801nrLbI3LvmZbgJpQeXS1J8//IvtyFUfRzX51Ul82WMG0zHvWh/LQVZa
         a+ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052200; x=1796657000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TstAgX4hPwFs1fE1ZXsCL2LZH9EnF+ApT3/0QVXbQJU=;
        b=Hq/EvzySj8RZoOIEGxB2lzzglPwhHOSQGAc6flZXalhYbYOGXFspGq97bWEWSUYS1U
         ij3rlVggBrLpJJIVjP6f7fdoYog9SuAt13WfcWTOK+vkTW/3dxooPXb23DxNj9Y4V4TF
         9EDpjhvSpUtyFUioP/fHh8xO8f3cmyPPkitrAYxOWlCK2Orpl+cacQP5Qyl7BvJqF8kF
         xeAvsWf3SagaQCR0LphFnz3QeNI7BOc0NZ6yx/ULyH1h+PsGsG+RGv24g6O5gNTTw046
         RfU34c+dxQwiGIkP+OgVyntUEt1Mf33MkzYKdTBetR8tqIZLZdzZFBZC3YhEVfmUDKdJ
         3uBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052200; x=1796657000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TstAgX4hPwFs1fE1ZXsCL2LZH9EnF+ApT3/0QVXbQJU=;
        b=dE89PDHG6tCP+k8vX9CzzzsE7/cSydCvQOqpr+S0V2hQhdjYDVRVPqg8J/1PbYD+li
         EsFJ05QrXGC75154Dz9wZ1RjChqMtHSV75/ThBcmYkBl4UN6YQpy0BM9UouvL/St8FFT
         LBPnlDozbmB+ClSAJuChdIKEfv3mfHFP+uK+gRkPq0pr7qkg70TobWz1Jjd5ohmbepAv
         IRYnpkaTAlizL/P5hsKeLooqo8tG/YApKZvksqO2+ib2mcucjMu6qViPkiXisY7gAwKv
         0TOdtyG23QjEjS6abc4WVQyBTkYT0Cbzg6R9otg3F9q0LkRge0mPtJgfAeMz8+q4KaB/
         tRUw==
X-Forwarded-Encrypted: i=1; AL+hErFtQD/cQfpWeLQs2TP5CioPWbRaxjV6/tRqIhhQfwyUHgHYKHGfzZ3ljuHJzPRwxaLtT/8kSro5yEKYrjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5wO0S4jjJ9TEgdNWsbor47L3NbZ9p65lBzK1cGMIvf7OUh1Wf
	mpxRObUASrF99hMHNJD2TQzF4kMdtH5WD1BYBcorCPH8hy+/heNPNzpfU6vmwwMCAxqlIHfe9qG
	f8Qty5tK9Nh3YRpAU3pd4pAYeloON+Eo=
X-Gm-Gg: AZFdTZc7mEXhm/DCf/kdXavuRZNuPldQsB7yRSBCgqZa5EX4JvOBLnZZoQsYvze+j2p
	9yA4NtBKRsNgpXYpYb1YcUzF/tDT7WaTvJN8BtnEONV4mw9meMf2E2ApxBouF7w7AV2kocQZwdw
	iAs3uSOjw9mb2fSygIDJwAkQAZfR7k5WdHWGMZ6Cn9EV0tZ83SoXRqruN5W353CHkSIio3Ybd1v
	hrwc9kK/s2VdwZjqhnTKr//htBIO3xU7GHnbHQEbKuq77mjjayBsHP/sBTFr5/fvn8lzctJG1x/
	LjCtGv35JKb8Qjzg/fzX8sxlDlOvbqCo5vz0lzHyQm4QklXy5hyfHvWspZhwYQ1RCWvCAm/GlTB
	NPCRUHcE/xm9+uc3I3JkRsgcOBP6oLAG8Es1QFTqkXaS/VTvLm/GXptLcCFj/fknIdNZ41BQ2ox
	rsdKPUu8sNQ9xp2esf/pW7Od32Q7YlxbA=
X-Received: by 2002:a05:6871:8912:b0:4b4:4d98:2514 with SMTP id
 586e51a60fabf-4bc8259c9c6mr33509546fac.11.1796052199644; Mon, 30 Nov 2026
 07:23:19 -0800 (PST)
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
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com>
 <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com>
 <CAHi4H7H+=WiAXhDQPRP9epDtzOWFZ+UcMLPVO9L=9E6F6bpNWg@mail.gmail.com> <CABOQOSVJjKyQWWFEhNrL+pmPbHknSb88DCoeWBSXrOG7u1fOzA@mail.gmail.com>
In-Reply-To: <CABOQOSVJjKyQWWFEhNrL+pmPbHknSb88DCoeWBSXrOG7u1fOzA@mail.gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:22:43 +0800
X-Gm-Features: Aa3M54oN8H_pbfJThaoG83Vv5NGnSzz7dYZHNux0O0dlutR_jhfAGDJiJl7txpE
Message-ID: <CABOQOSWvAQ2C24gZLxs-ebmkmaiYKaK=sdUMtV46pwiDqzJgTQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: bcm: support more than two CPUs on BCMBCA
To: William Zhang <william.zhang@broadcom.com>
Cc: Linus Walleij <linusw@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 30 Nov 2026 at 23:12, Jie Feng <hjf3108@gmail.com> wrote:
>
> Hi William,
>
> On Fri, 27 Nov 2026 at 10:49, William Zhang <william.zhang@broadcom.com> =
wrote:
> >
> > Hi Jie,
> >
> > On Wed, Nov 25, 2026 at 7:06=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wr=
ote:
> > >
> > > Hi Linus,
> > >
> > > On Thu, 26 Nov 2026 at 05:01, Linus Walleij <linusw@kernel.org> wrote=
:
> > > >
> > > > Hi Ho Jie,
> > > >
> > > > thanks for your patch! It's nice to see others building on this
> > > > idea, for a while I thought I was the only person in the world
> > > > who care about BCMBCA upstream.
> > > I'm also trying to boot OpenWrt on a BCMBCA router and already got
> > > many things working. Going to send the dts upstream soon.
> > >
> > > > On Mon, Nov 23, 2026 at 3:22=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.=
com> wrote:
> > > >
> > > > > +++ b/arch/arm/mach-bcm/bcmbca_headsmp.S
> > > >
> > > > > +#include <linux/linkage.h>
> > > > > +#include <asm/assembler.h>
> > > > > +
> > > > > +       .arm
> > > > > +ENTRY(bcmbca_secondary_startup)
> > > > > + ARM_BE8(setend        be)
> > > >
> > > > Are you aware about any people booting these platforms
> > > > in big endian? I don't think that works, just skip this.
> > > >
> > > > > + THUMB(        badr    r9, 1f          )
> > > > > + THUMB(        bx      r9              )
> > > > > + THUMB(        .thumb                  )
> > > > > + THUMB(1:                      )
> > > >
> > > > This code is for the CPU to switch from thumb mode to
> > > > ARM mode if it was booting in thumb mode. Does this
> > > > actually happen in practice? Else you can skip this too.
> > > > It just looks overly cautious.
> > > I am not very familiar with how bcmbca is used. Since these kernels
> > > can be booted by CFE and I do not know what kinds of CFEs or
> > > bootloaders are there, I left that in.
> > Neither CFE nor u-boot bootloader on these chips use thumb mode.
> W
Typo, I meant to type Will fix in v2
> > >
> > > > Also the ordinary secondary_startup_arm does the same things alread=
y!
> > > >
> > > > > +       mrc     p15, 0, r0, c0, c0, 5
> > > > > +       bic     r0, #0xff000000
> > > > > +       adr_l   r6, bcmbca_cpu_release
> > > > > +pen:   ldr     r7, [r6]
> > > > > +       cmp     r7, r0
> > > > > +       bne     pen
> > > > > +
> > > > > +       b       secondary_startup
> > > >
> > > > And why are you first spinning on the GPIO address
> > > > and then spinning again in this "pen" (as a place for
> > > > livestock, such as CPUs ;) it was added to mach-versatile
> > > > to work around a CPU bug in early silicon.
> > > >
> > > > As Russell King writes in 2018:
> > > > https://lore.kernel.org/linux-arm-kernel/20181213175952.GC26090@n21=
00.armlinux.org.uk/
> > > >
> > > > > The "pen_release" thing was created for ARM Ltd development platf=
orms
> > > > > where there was no way to individually control secondary CPUs lea=
ving
> > > > > the boot loader - they all jumped to whatever physical code addre=
ss
> > > > > was supplied at the same time.  This made it necessary for _these=
_
> > > > > platforms to have a "holding pen" for the CPUs while the kernel
> > > > > initialised.
> > > >
> > BCMBCA SoC is not subject to this silicon bug.
> >
> > > > The "pen" is only needed if all CPUs jump to that address at the sa=
me
> > > > time. I don't think the BCMBCA platforms do that because you send
> > > > one IPI to each CPU?
> > > I can experiment with that.
> > >
> > > > So I would skip this assembly completely...
> > > > I don't understand why you're doing this other
> > > > than copy/paste?
> > > >
> > > This is obtained from the vendor source code where there is also a ho=
lding pen:
> > > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release=
/src-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/platsmp.c
> > > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release=
/src-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/plat-ca9mp-h=
eadsmp.S
> > >
> > >
> > > > > @@ -58,17 +76,27 @@ static int bcmbca_boot_secondary(unsigned int=
 cpu, struct task_struct *idle)
> > > > >         /*
> > > > >          * The CFE stub reads GPIO GeneralPurpose after an interr=
upt and
> > > > >          * branches to it in ARM state. Clear any Thumb function =
pointer
> > > > > -        * tag and complete the MMIO write before sending the wak=
eup IPI.
> > > > > +        * tag and complete the MMIO write before opening the pen=
 and
> > > > > +        * sending the wakeup IPI.
> > > > >          */
> > > > > -       writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
> > > > > +       writel(__pa_symbol(bcmbca_secondary_startup) & ~1, mailbo=
x);
> > > > >         dsb(sy);
> > > > > -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> > > >
> > > > Have you actually tested *not* changing this code and see if
> > > > all CPUs just come up? It should just send each CPU in order to
> > > > secondary_startup_arm like we want?
> > > I traced the code to drivers/irqchip/irq-gic.c, since
> > > arch_send_wakeup_ipi_mask will eventually end up there.
> > >
> > > - Line 1248-1253 every gic_cpu_map[] entry is set to 0xff
> > > https://elixir.bootlin.com/linux/v7.4-rc1/source/drivers/irqchip/irq-=
gic.c#L1253
> > > - Line 836, 845 the driver ORs the map, so IPI get sent to all second=
ary CPUs
> > > https://elixir.bootlin.com/linux/v7.4-rc1/source/drivers/irqchip/irq-=
gic.c#L836
> > >
> > > Since this platform is booted by the CFE and not using PSCI, I decide=
d
> > > to use the vendor source code since it looks like the safest option.
> > >
> > The Asus-Merlin code you referenced is not too old and it supports
> > PSCI by default with u-boot instead of CFE. See psci node in this dts:
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/dts/ip/bcm_cortexA7_quad.dtsi
> >
> > If  Asus-Merlin still uses CFE, it is fine but the
> > plat-ca9mp-headsmp.S code for non-PSCI CFE boot is bit out of date,
> > although it still works. However, we don't use it in our production
> > which uses PSCI.
> > It should be replaced by kernel existing secondary_startup_arm
> > function as Linus suggested and should work. And you correctly pointed
> > out that it also covers the l1 cache invalid.
> The router I have uses CFE as the bootloader and there is no PSCI in
> there. The CFE wakes all of the secondary CPUs and parks them, and
> sending an IPI will get them out of it. Calling
> arch_send_wakeup_ipi_mask will wake up all the secondary CPUs, due to
> the cpu map being 0xff.
> Sending individual IPIs does work, but requires bypassing irq-gic and
> probing registers directly. I didn't think that would be accepted
> upstream.
> Vendor source includes source code to power up CPUs from reset in the
> bootloader, but those registers are not accessible, probably only
> available to the CFE before it drops down to the non secure level.
> I am not sure how to solve this without a holding pen.
>
> Best regards,
> Jie Feng
