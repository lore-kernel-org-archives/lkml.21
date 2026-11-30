Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796051590;
	b=wDNX1pAOZlcz8d3ROmA/vSRaJwEEqtCke/SVC4fN5zpB4I2jqa7IKDnc4srUslal61m5
	 UQ+1xQhRlwIZmutjxPyRCED9S3CS0duftgs8A6OFNkEbxbg6urXToL9raXb+Qwjwl/9ol
	 l5KbpY+uYPgJSwfBOJ03kYfl2BTVcluO/itZ5IyJmNyYQUptqQF64Yfn7S8vAcRT6jEFj
	 WY7RCJXVBZxn3+uDw0Wn9TTNPrSsq5CinTun880P3CeMcz24KiLxKN7zWreLe+yBJsPEd
	 8hsn2OMMiRBTxk44ibUB5Kq/IclgQJTPJldSz++xpSfzy++5EoNGOlvsWl3gGoJgT1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LJ38aXV8b7/Lf681UmQTgZffh+9cBfI+OQxt7GRuMMI=;
	b=3PFgbKC+sWwSoo4NHAN3fUJGzCbdY+1gUQww/mwrmdD0d0yWvjJ6d6b9NdKwAyErrdmv
	 Ay/i0EgDSdREYJGe7yhFgEA+6NnXYukAtOYYfzJhiPT/rIwV4PfrfOZliZNVuI4UBj5YF
	 Idvv9gWPm0JJenBVNoMatb6ltSbW6UdBFPZW4dQ9t0RjyQnKUvIyaqa8D88VutnlAg0pn
	 tr7jtoXAVaCgOd2QWJWjAcTqrg6F7/yvJnq53bMxVaCYrwLLm4L2q1PDL67oRRfmMDdzw
	 a4rv4Lzf2itaVAex8syfL3gO60Uen1gZpSXI3lTtZf0TSEjzrH8nNvuIJz8EvXOwD8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lqo+uqKO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB97606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB97606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lqo+uqKO
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ac798b8bbso6314264eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:13:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796051589; cv=none;
        d=google.com; s=arc-20260327;
        b=Cu7zRFNJzDhmgDZgwhnk8Ib/HIsVGFWSX4bY3Hns6etNfThBzx9K73i1JzVjzsXnYr
         APrfv9i6SBedixTE89qqSQExX25RfSWtqXm+j36PlPc8cpV3RIVAEC7QmtKFjhzZYut8
         dJsy1/jrBTdwBAbT6HHZeU0TN/D/u3pv3x7F/BEaxjFC2mZVwynoeTr723pPoRPR7hrZ
         ff8IUuDElJosdSgtosdaQ0OkmHTwTrNILZR+gtNfVabeGirSSzsiNF+6s7+yp+DoaFPH
         O3G5hkS4zfJJN3I8CN6yoQbkjxctBkQyKoacLakPy6x0y6J45pXEj2k5ZTe/lVQ4qZIS
         3f/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LJ38aXV8b7/Lf681UmQTgZffh+9cBfI+OQxt7GRuMMI=;
        fh=KOZmM8H9gmJs5cRPzxuk2NIqKXfqfQ0w+JnG+bHDSKo=;
        b=AIlZeWoV3YVfT9Gv0kR99TYzTBsQBETik4U6n5EbhH7mkkacfXbmpBc3Fo0c8E9aqe
         1NJnsYx0WpNlHlgRHRTvR6R/JF7whL/NciZ4eY64aT2GHqu66vyLyUS/VvEZmFV3+EAY
         RhwGa1ai5FOocC3DlYS2zy5DcbXDaofxt53Nc7zFGlGxiepCX+Ois+bGXILHCuieyRiL
         GxiDnMgXF8uwrwjAvJzWr/1SeuTc/Sk4Yzfuu3biEpuHg7JYxwZp2Wm3rfvXWW4YxJN2
         Wq5BrZpJhR9dkz8tGzhloEeVRjlrST5tYLT3cKgrCIxvI7nIfWY+dQ7lUMHy7YOUbDjX
         5z4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051589; x=1796656389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LJ38aXV8b7/Lf681UmQTgZffh+9cBfI+OQxt7GRuMMI=;
        b=Lqo+uqKOs/MUQV1hC+a38JG1qcUKML98A3a4TXbeh2lYDKYeOe1uz5HQI3gKrfZt/0
         G0DLGWWzhovpKdMJWLDPLTQ+DtY2sASMu+LZ8kvSGj9Uw0+7zJIGXrFb6FjcACIMfCAT
         8UBMcxv2Y7+gLVPPfDZlF7GGSAcSYX8nd4hbhFL6uf5ELqt0e9DWLC4pEfNdWhiehcQI
         sXxJWquf7wlCJW8PbhN3NrXFrmECXb/+IEnKi4AtirZgLYEGiL7Hmg8Sfd5FYgBI4lif
         O7gTcaHjc90ebynKRvtU/zPKDTACW/+pV7cUsXXKh34uTJbg6NhGvRoynMhDyp5i1C4a
         7Y7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051589; x=1796656389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJ38aXV8b7/Lf681UmQTgZffh+9cBfI+OQxt7GRuMMI=;
        b=h/Gdo2oIgQwPEJEHClgk+h1WeOZXSmwYZqlJqvMmTEsetWWAfhrrtekKBgUJrYeOaE
         TCRR29zENWT7zsQ4ct3/sKs6Tx5jd/XLqg1UC7Y3kU95bLPPUZTYUlO4pkMQeOrGI35R
         dlhT2ZyCLsObt0gQdlxkwNVy9dQ5ieN7KGl+TB3WSvKKEp4fdR2sh5FYyWmyQ/EeqxbV
         Bx2iIoWov872kGjCC4tH5tmHpsSa43V11fCgUgjsYd05ZaeIT94wQvbE9oGdBhZEMVeU
         jxMWy3zvGWQGPNmNsIvGY0ehevNGP9exlNr3GSwdont5CD/gTErEavFWCnE0D73mQduN
         mL0w==
X-Forwarded-Encrypted: i=1; AL+hErFfzRXnxbNMxRwMIiYlLAa5M5nRAW43erTgi8R5ezZnuuU97Zv4O0MKyoFGBdwWVrnLBH7plzYfpTX3cG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z95jKT7qtZUzEK5iWpUfsUNtV36XnFOrpJk4xUxyuA0mF10dLC3
	QEfcgUfjqgvEzzoegniEecwU3PVoSPNoK4YYXyN4myJGux05DNtIcuIgTepWgUXyyushCLcb6m1
	gOv+5uBviKwoA1Ffz0oVmhGBmDb047yE=
X-Gm-Gg: AZFdTZdZ657ZE9zrEMMwwhuZzCa13Dr5gqjDHIH/UuGacYIqn6jJHxkUW6WgTUg8+pq
	cQ50NmCOGLbJyq9mFArokbQNUhpcN1P3MmXsiD0RluOPRageyNqNwf8Ne7miGywMpvKipnOQU+J
	kglgjlMT/T0FeGaNt/dclxA5x76tNlIPMURmiAooaNgMY/bCZGrCTu1p7qJO7i2ANvXUJvbDNTP
	OMk0MwUqg9xgn8goZaoC30o2re9KYwVgmy1liVkaVmNdmPSDMaYDZqeb+r1lpnTxQjSd8LMsYwt
	y9LS5j5X1SWUmflfLTVIpXYu8mt0dtwgwZfoAdqvsHL0aTDLl4+wEhzg/VLUMktrcD/kQ/pagGD
	hLoZi8H5IxDbwNEWI8y7jmYXoqkc4VgrXIjc8w7dmvyjseBCcIRs/lV450XAZS/upU++ePDVzQ1
	SQYxcVOs0n/dQiZ280CmRG/h+amhs9AnA=
X-Received: by 2002:a05:6820:828:b0:716:e9e0:5440 with SMTP id
 006d021491bc7-71b865f73c2mr13943870eaf.63.1796051587260; Mon, 30 Nov 2026
 07:13:07 -0800 (PST)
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
 <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com> <CAHi4H7H+=WiAXhDQPRP9epDtzOWFZ+UcMLPVO9L=9E6F6bpNWg@mail.gmail.com>
In-Reply-To: <CAHi4H7H+=WiAXhDQPRP9epDtzOWFZ+UcMLPVO9L=9E6F6bpNWg@mail.gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:12:29 +0800
X-Gm-Features: Aa3M54pvNCjgTofCJOjc_lGjhiDexG9GHhuDdRG6Rnqk6E4ynn8Un0o1zT2HxKc
Message-ID: <CABOQOSVJjKyQWWFEhNrL+pmPbHknSb88DCoeWBSXrOG7u1fOzA@mail.gmail.com>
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

Hi William,

On Fri, 27 Nov 2026 at 10:49, William Zhang <william.zhang@broadcom.com> wr=
ote:
>
> Hi Jie,
>
> On Wed, Nov 25, 2026 at 7:06=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wrot=
e:
> >
> > Hi Linus,
> >
> > On Thu, 26 Nov 2026 at 05:01, Linus Walleij <linusw@kernel.org> wrote:
> > >
> > > Hi Ho Jie,
> > >
> > > thanks for your patch! It's nice to see others building on this
> > > idea, for a while I thought I was the only person in the world
> > > who care about BCMBCA upstream.
> > I'm also trying to boot OpenWrt on a BCMBCA router and already got
> > many things working. Going to send the dts upstream soon.
> >
> > > On Mon, Nov 23, 2026 at 3:22=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.co=
m> wrote:
> > >
> > > > +++ b/arch/arm/mach-bcm/bcmbca_headsmp.S
> > >
> > > > +#include <linux/linkage.h>
> > > > +#include <asm/assembler.h>
> > > > +
> > > > +       .arm
> > > > +ENTRY(bcmbca_secondary_startup)
> > > > + ARM_BE8(setend        be)
> > >
> > > Are you aware about any people booting these platforms
> > > in big endian? I don't think that works, just skip this.
> > >
> > > > + THUMB(        badr    r9, 1f          )
> > > > + THUMB(        bx      r9              )
> > > > + THUMB(        .thumb                  )
> > > > + THUMB(1:                      )
> > >
> > > This code is for the CPU to switch from thumb mode to
> > > ARM mode if it was booting in thumb mode. Does this
> > > actually happen in practice? Else you can skip this too.
> > > It just looks overly cautious.
> > I am not very familiar with how bcmbca is used. Since these kernels
> > can be booted by CFE and I do not know what kinds of CFEs or
> > bootloaders are there, I left that in.
> Neither CFE nor u-boot bootloader on these chips use thumb mode.
W
> >
> > > Also the ordinary secondary_startup_arm does the same things already!
> > >
> > > > +       mrc     p15, 0, r0, c0, c0, 5
> > > > +       bic     r0, #0xff000000
> > > > +       adr_l   r6, bcmbca_cpu_release
> > > > +pen:   ldr     r7, [r6]
> > > > +       cmp     r7, r0
> > > > +       bne     pen
> > > > +
> > > > +       b       secondary_startup
> > >
> > > And why are you first spinning on the GPIO address
> > > and then spinning again in this "pen" (as a place for
> > > livestock, such as CPUs ;) it was added to mach-versatile
> > > to work around a CPU bug in early silicon.
> > >
> > > As Russell King writes in 2018:
> > > https://lore.kernel.org/linux-arm-kernel/20181213175952.GC26090@n2100=
.armlinux.org.uk/
> > >
> > > > The "pen_release" thing was created for ARM Ltd development platfor=
ms
> > > > where there was no way to individually control secondary CPUs leavi=
ng
> > > > the boot loader - they all jumped to whatever physical code address
> > > > was supplied at the same time.  This made it necessary for _these_
> > > > platforms to have a "holding pen" for the CPUs while the kernel
> > > > initialised.
> > >
> BCMBCA SoC is not subject to this silicon bug.
>
> > > The "pen" is only needed if all CPUs jump to that address at the same
> > > time. I don't think the BCMBCA platforms do that because you send
> > > one IPI to each CPU?
> > I can experiment with that.
> >
> > > So I would skip this assembly completely...
> > > I don't understand why you're doing this other
> > > than copy/paste?
> > >
> > This is obtained from the vendor source code where there is also a hold=
ing pen:
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/platsmp.c
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/plat-ca9mp-hea=
dsmp.S
> >
> >
> > > > @@ -58,17 +76,27 @@ static int bcmbca_boot_secondary(unsigned int c=
pu, struct task_struct *idle)
> > > >         /*
> > > >          * The CFE stub reads GPIO GeneralPurpose after an interrup=
t and
> > > >          * branches to it in ARM state. Clear any Thumb function po=
inter
> > > > -        * tag and complete the MMIO write before sending the wakeu=
p IPI.
> > > > +        * tag and complete the MMIO write before opening the pen a=
nd
> > > > +        * sending the wakeup IPI.
> > > >          */
> > > > -       writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
> > > > +       writel(__pa_symbol(bcmbca_secondary_startup) & ~1, mailbox)=
;
> > > >         dsb(sy);
> > > > -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> > >
> > > Have you actually tested *not* changing this code and see if
> > > all CPUs just come up? It should just send each CPU in order to
> > > secondary_startup_arm like we want?
> > I traced the code to drivers/irqchip/irq-gic.c, since
> > arch_send_wakeup_ipi_mask will eventually end up there.
> >
> > - Line 1248-1253 every gic_cpu_map[] entry is set to 0xff
> > https://elixir.bootlin.com/linux/v7.4-rc1/source/drivers/irqchip/irq-gi=
c.c#L1253
> > - Line 836, 845 the driver ORs the map, so IPI get sent to all secondar=
y CPUs
> > https://elixir.bootlin.com/linux/v7.4-rc1/source/drivers/irqchip/irq-gi=
c.c#L836
> >
> > Since this platform is booted by the CFE and not using PSCI, I decided
> > to use the vendor source code since it looks like the safest option.
> >
> The Asus-Merlin code you referenced is not too old and it supports
> PSCI by default with u-boot instead of CFE. See psci node in this dts:
> https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/src=
-rt-5.04axhnd.675x/kernel/dts/ip/bcm_cortexA7_quad.dtsi
>
> If  Asus-Merlin still uses CFE, it is fine but the
> plat-ca9mp-headsmp.S code for non-PSCI CFE boot is bit out of date,
> although it still works. However, we don't use it in our production
> which uses PSCI.
> It should be replaced by kernel existing secondary_startup_arm
> function as Linus suggested and should work. And you correctly pointed
> out that it also covers the l1 cache invalid.
The router I have uses CFE as the bootloader and there is no PSCI in
there. The CFE wakes all of the secondary CPUs and parks them, and
sending an IPI will get them out of it. Calling
arch_send_wakeup_ipi_mask will wake up all the secondary CPUs, due to
the cpu map being 0xff.
Sending individual IPIs does work, but requires bypassing irq-gic and
probing registers directly. I didn't think that would be accepted
upstream.
Vendor source includes source code to power up CPUs from reset in the
bootloader, but those registers are not accessible, probably only
available to the CFE before it drops down to the non secure level.
I am not sure how to solve this without a holding pen.

Best regards,
Jie Feng
