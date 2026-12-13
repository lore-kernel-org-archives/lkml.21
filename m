Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175373;
	b=RUlf8mOqZjpx8V8yhwLLv/1fhVelP8Nm8Q4VFrZ1RzutE2JIzUBxmsry5LKdEfXVkTYg
	 rJo5RbKwFiWI3xUD6XNOAAh6zxrWY2xd2Jv/J8ozqhZsOEsdxa/LRIjHVschGP7F/CxyR
	 kN+NtuWZ3jTJGqfKDKpfOVsboqT+w9lKgjvn4Ef7CLWF5BsW5EvWf63rFwMczmHRCHP5K
	 GlVXAsm+ghQOj18deSxMSrzpsaQOcadExdJ2t2/gFTYodeJLg9kNno+I15q5nTrk+Ub4U
	 KiKEZqOQIaiDdRkrkRWQUSJq7cziFoc0C3qSojng3LdMSq2piAl/bT0efKKYlD8N2vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gb/+m9FNqomouRkQIz3Mdq5968zJD6OFiqVWi/vZM4o=;
	b=QxNJG0TgArvBPR8mkJUGfkrSw9jpzzbvGioVrC+wDLGAU5eorh6x+vKunl7ssBPQA2Os
	 Em48mNQr+raVzMRBOWEBc/DxM9SGqvsWSVQg3gLoNST6QHagr2BAN8UoTWxjxikmuC21d
	 1a0OaQC6/6IPA1sUsBVQCNRdvGLrOwOVkiyInErFjgR7ZO5GB3ZaVXgbYiqgWF7tt1jfr
	 O70jwssCenWXg8AC7G4bAW87Kyl72cPwPyT6TOSDvhnq99rbkT3eE+pt0lZ0rpJWEfgEV
	 Zl2CgN7jPUNqv1jQZAomH2XuH+ndpq1QNVB+E+Sz2upJ8HXu20+mgdrfOR3yniP6YLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLmDVy6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5FB606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLmDVy6M
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so921221a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:22:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175371; cv=none;
        d=google.com; s=arc-20260327;
        b=aVaif2ha+qB+DTGAlMtQFzYjy+0YXNrk6YfHhVQvidAnNKdcEtlOn9Ss+pb14QEtw8
         5wWVLVD4TtbjY9hthTFj4DSp4cNGyXXJfA+megEqHCw4vw/QyYgnCtBLMFrpmLZYdc6v
         UNAXXZL0jhWi8BkR9phNtsg4kWOTtkdPW3yqjEgoSiv6LGPD9EGow5cxlE9tLFGz+oz/
         KZ5a6KekOD5W/HialfnmaPVehh4N7i5oKv9bi+gPd7HLExmfuy0wDXJFw6uyyolM+FwQ
         Qd7REmd9SiSRrK9FYImFqCAAJwZ2vI1TCye2laAZkFDXDn62J8zDC7sDaHRhHF3lmRY7
         56pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gb/+m9FNqomouRkQIz3Mdq5968zJD6OFiqVWi/vZM4o=;
        fh=SbUfk6HfaN6+d9csUJ9fm/IYy5xP3xQtVjQyOLq1La0=;
        b=O4gM/ws9ueX6HuV+GgsB6R2w996qUnTSNZ2ziAkIyYz/TvKwt30AWk+lXtqeKj+V+0
         Y313fa35Z8LUKKx9RfFDtHkL9sHeSoshdHCfD/4u8SXA4xt4C0NwLa0TBvWzEaMdGhZV
         0hk6IT3yb/o+ecDwcQvIvHU/RuU9lr3KME21DbE/3St6y2Tfg/NJZ9QxyDyTCUso4FOr
         RK3Pw6w75+d6hfw/a3aIACO0syyaxDEIctSpwrhNNHD8X0f2BbCQYmGZqnCButRmaOcH
         cFdAbn6+EtKZu539z8rd0jk928fuTRMaoiy6d/v0FTvFyysFLKOHRUFMNXgbTywmnUb3
         dfyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175371; x=1797780171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gb/+m9FNqomouRkQIz3Mdq5968zJD6OFiqVWi/vZM4o=;
        b=HLmDVy6Ms81sGcKtQLo2giSMKBYpmzlgbhkCuQn/wyrgJLrb04aAcsfGjbjpAGab/b
         kuXmlSQjl7oHY6b0k1YcMtqiFYK2uX5rrm4rFZPb+hDJ77dpPOgc6U1g9a5sm69KmJ+7
         Vh8gDU5JmruRpRirImOno9eN5G+WOQAVMZ4bvUUf6eXTLUgl6LM/Lt+/ZntGbrohgt2U
         6WShvKwGmrqPMG+wqttWMu7ESCcbHS4GJSDIgqxUJnChVdbxkBUIydzN8ZJkpIMKHg0f
         le4HvtqC9hZSthDMzyM2gKls9UAhcSelPPHTVPeiHZa4UrI6XbptbAGg2n/G7bVn7OYZ
         HvXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175371; x=1797780171;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gb/+m9FNqomouRkQIz3Mdq5968zJD6OFiqVWi/vZM4o=;
        b=Z+jOAUDzmnGSpK/tAzjS1NHN4uLty4tQtPwh+1frn0OJJiubBnUsw50Z3WJa11s64A
         25CdxgvoHqEdydlEiuuFxpTjMHODinMbtgv2J24u+EXaUW2VGdot2tdD1B3MpkjV/Gzo
         d9T8l8Z1WyMc6mcTTj7GggKVmmKTEGS6P1tueadNN/8EnHK60G6RBiu7yj+WSMjYRZi+
         WSfkniwSlFyQ/4b7+cikJ2ADIbbrRZXRG2fiyI8RLB6ljLVHQoEzR4Z0q4QhM3EdaZhV
         xeNAXOSi//E2TzL0fAMZhAmf8gOx0bycMSksXdvXXgj/KbeqD+fWwg7/k6JWDF3dPZ4A
         aWXw==
X-Forwarded-Encrypted: i=1; AL+hErGE4TEogOA+KNbDBsKiUiRKFoLeArOS+bHCSWi/ofQ/weN7kbXC4HPFAgGEktdZbqfUyNVjziXTLNqTYwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO3/qgeY3VeKNWrz05i8qhOjWHNTPIxjMib4Anf4aonDM18MEG
	44/skLuvEmDwra+qkuhiax4fy7vAQRNcm+5379UFzQum3gf6OBC20IW8h+ep7lX6iddr9GFbwsh
	Awermr2KfSu6O5DxWjiBFiE4s68LVQUs=
X-Gm-Gg: AZFdTZd+Lr6L+4o6HjuU9apN6W/dJiNuotChPg7nnWzKh/fCh08VXHe31vUTM3Eo1lj
	ksfH7paHa5XK9Ie5c4T/L4K/Z8bz7S1Tm4/bHAndviIip4wOe4WnQci7XIwJoUDXS77Mpcxjonz
	OD2SMV8noU80xQfDiUowhTc8a0pL72jTwoIvrfwoJKniSqQNNJPLUlBSCgMjEgNg/PRi5u+vR5o
	k6RA3cQu0ZqF44XwFgJmLjgd16NVY4CtcCw1YOvCScAoQ/hyOZeWyL1DouhC1yq+4wqoakyjFcF
	SIlyqEXnGo1+Q176878tKVDDMmUmckNZtVVReoRf4DdC7KrY7oZcoZzDVwuZ2Sppt4Ev/pXqNoN
	Dp5xNH4HZvtVPD1Sw8+JSCSLVnKRZu6IocfI+tV8rD1W514oA8nvkUfhtsofaBcehqa48Eda5u8
	e+yz9+sqSpKZdKWyBibgNdPsst3KDVqApL/Yg+yQKlhVQ9whpuEr7DR3DzcuWERlYn05eHzAXym
	lc=
X-Received: by 2002:a17:907:d8d:b0:c52:4f39:534d with SMTP id
 a640c23a62f3a-c55f3971af5mr198001566b.21.1797175371117; Sun, 13 Dec 2026
 07:22:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>
 <20261210101646.GC12361@kernel.org>
In-Reply-To: <20261210101646.GC12361@kernel.org>
From: Peter LaDow <pladow@gmail.com>
Date: Sun, 13 Dec 2026 07:22:39 -0800
X-Gm-Features: Aa3M54o-WGL0RRiC4rcsNBNIXKP8RRN_lgR9JfzLKMu7UfCubrelPGrmTZwMdVc
Message-ID: <CAN8Q1EcPAPcQWTuau7a=J2kuR0dwGAGiywHnaN3iTgJ4=Dentg@mail.gmail.com>
Subject: Re: [PATCH v2] leds: rgb: lp5860: Fix DOTONOFF register offsets
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Steffen Trumtrar <s.trumtrar@pengutronix.de>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'm happy to clean things up.  Just quick question on making things cleaner=
.

Perhaps move DIV_ROUND_UP into it's own macro?  Something like:

#define LP5860_REGS_PER_LINE DIV_ROUND_UP( LP5860_MAX_LED_CONSTANT,
LP5860_MAX_DOT_ONOFF_GROUP_NUM)

Then the code becomes:

+     unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
+     unsigned int channel =3D dot % LP5860_MAX_LED_CONSTANT;
+     unsigned int offset =3D line * LP5860_REGS_PER_LINE +
+                           channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
+     unsigned int mask =3D BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NUM);

Or perhaps push all this calculation into a local function to
calculate the offset and mask?  But I don't think that makes it any
easier to read.

I tried to stay in the lanes already defined with the existing macros.
Alternatively, I could rework the macros and get something like:

#define LP5860_BITS_PER_LINE 24

        unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
        unsigned int bit  =3D line * LP5860_BITS_PER_LINE +
                            dot % LP5860_BITS_PER_LINE;
        unsigned int offset =3D bit / BITS_PER_BYTE;
        unsigned int mask =3D BIT(bit % BITS_PER_BYTE);

Is this the cleaner?

To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.


On Thu, Dec 10, 2026 at 2:16=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> On Wed, 02 Dec 2026, Peter LaDow via B4 Relay wrote:
>
> > From: Peter LaDow <pladow@gmail.com>
> >
> > In the TI LP5860, the 18 current sinks for each scan line are spread
> > across three 8-bit registers (Dot_onoff0..2 for L0, Dot_onoff3..5 for
> > L1, and so on, with bits [7:2] reserved in the third register of each
> > line). The current driver assumes the dot enable bits are tightly
> > packed across consecutive registers without padding, resulting in
> > incorrect register offsets and bitmasks for lines after L0.
> >
> > Calculate the target scan line first to determine the base register
> > offset for that line, then compute the sub-register offset and bitmask
> > for the current sink.
> >
> > Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D222303
> > Fixes: f0a66563aa2d ("leds: Add support for TI LP5860 LED driver chip")
> > Signed-off-by: Peter LaDow <pladow@gmail.com>
> > ---
> > Changes in v2:
> > - Remove the long ASCII register table and inline comments
> > - Wrap the register offset calculation to stay under 100 columns
> > - Include <linux/math.h> for DIV_ROUND_UP
> > - Add Closes: tag for Bugzilla #222303
> > - Link to v1: https://lore.kernel.org/r/20261120-fix-lp5860-dotonoff-re=
gister-offset-calculation-v1-1-ec1e78842380@gmail.com
> > ---
> >  drivers/leds/rgb/leds-lp5860-core.c | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/led=
s-lp5860-core.c
> > index e21d5f2302be..6310fb21894c 100644
> > --- a/drivers/leds/rgb/leds-lp5860-core.c
> > +++ b/drivers/leds/rgb/leds-lp5860-core.c
> > @@ -8,6 +8,7 @@
> >  #include <linux/led-class-multicolor.h>
> >  #include <linux/module.h>
> >  #include <linux/mutex.h>
> > +#include <linux/math.h>
>
> Nit: Alphabetical.
>
> >  #include <linux/of_platform.h>
> >  #include <linux/property.h>
> >  #include <linux/regmap.h>
> > @@ -21,8 +22,13 @@ static struct lp5860_led *mcled_cdev_to_led(struct l=
ed_classdev_mc *mc_cdev)
> >
> >  static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int d=
ot, bool enable)
> >  {
> > -     unsigned int offset =3D dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > -     unsigned int mask =3D BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
> > +     unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
> > +     unsigned int channel =3D dot % LP5860_MAX_LED_CONSTANT;
> > +     unsigned int reg_per_line =3D DIV_ROUND_UP(LP5860_MAX_LED_CONSTAN=
T,
> > +                                              LP5860_MAX_DOT_ONOFF_GRO=
UP_NUM);
> > +     unsigned int offset =3D line * reg_per_line +
> > +                           channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > +     unsigned int mask =3D BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NU=
M);
> >
> >       if (dot > LP5860_MAX_LED)
> >               return -EINVAL;
>
> Rest looks fine, if a little messy / hard to read.
>
> --
> Lee Jones



--=20
To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.
