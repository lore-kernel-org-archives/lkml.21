Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234690;
	b=Dcg37eAkxmvEyq70h4LaogPkOJT4hVnFVlaHoQ9NY4hXBoVDlUVoxAQpVxkeSKYSZkFA
	 SK/XfPyGHFugvdiCvTgkYJyH0TPY7mWvIIKUf7J8Brfd5vNP5T+2sbV0RIvEC28aroOWM
	 rNb4KabVPYM1weAkT71/wphSKnQPASL/zVJeNJZm+rQnZmPDZdIVkUnFp+zCez3+c832k
	 vUruiuOpWo3xwMn1c/mKHky9KtdWb5tQf3kdHOwuHtVr5L5NEbepO3nB0Vk3oq1wL6L6C
	 NKXlwEExHJzrgetqlfxbHtw0oQqFSaUlz9aPW526PLeIHZ/HOI5wQkOpOQXI8EMgi7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v1Qg07BkiJgne8TEBg5RyNMjHRaTPMkA1U4A3ggEpZ4=;
	b=179vBo23tfDOltlENO7VUgnhgkRCFE/sl5CKIGTuos/NPSrpVd0STJkEY9KFrKZZjdSC
	 swxP1ufEuTqSu1ow+Rr+3YVx9SCOSFkldJ5JYEH3xpOz1rb9SUN0XnThNsdnRdE4Qc7fL
	 muk8bpEI1WZjMgAQAVMC5kglh7HkvsA6L8q4ja3ReW0Y9klIafNUnClq8qPpt1eizEr3J
	 l24U3wS4V7ggdVmuPtC2ZJFLXO+49eSduH77XI7PKPQNu9y9J77mj7qhuja2iUdHhl6yN
	 Iz/QoChFnkYDa32/bLX5jsoE1SSUNnmGm8HaCyaoAl6bcgMRAAsg7/4nOxmmtODiHPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyTDYZOn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50492606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50492606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyTDYZOn
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b51389f58cso147663157b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234689; cv=none;
        d=google.com; s=arc-20260327;
        b=n/fcreAeHj43rfXTnbOqDXlyTnOTLaSML3wP0bgI33es/2IERPI37AbAJnuFcCUauE
         7BvoEwv2SZinQdFIh3oUIwyiDn+kkexxOUNDSW6TA7ls5dBvOU7j6nSzC/JO/Oa8GNuE
         wXDoJCw8cHkeDRWTwq0NnVmX5TW1e5ZapL9g9/pQNGZi1wLrRjl8+Ynnywvxw34Rs/fH
         evA2mFOhrOfCbI5oljwecCBH/54PzQpzpJOuT36kyz7bvnUqAWUHQmYQanhFTrpyqdnq
         /Fqe9zxHbUsPtcrsZgUDLk1hFcVDOat2vRT6BuplZh+Fx/RjlD5YhZcj+ObVZeCBNotR
         NrOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v1Qg07BkiJgne8TEBg5RyNMjHRaTPMkA1U4A3ggEpZ4=;
        fh=XqcUldX8AOe7wOvhnG/mi+nVwpNa1sJZ1r43DeRFcck=;
        b=CHoANWN+C8leoJaW79hDu8DR45+AqL5xksM/znRafLAvyc6qvCFY1J6lTR1hwqaoqs
         JbkMQqBirJouuKREq7Htrtiz0fTyDOeLM812UQyY+1l9YLWJtpvvx2VjzChsHzfS98Wf
         WxJn06NkHdpHY8nD9Q4SoK/6rLaz/nYBe/8zGUq0Kmp2qLOCVZSsDAcjdXGAv8pHhVwB
         BcEXh1jsYNXKL3q6JEG7zTAMSvRcJl5k4RZVZkeBVpce5mfBv9+Jl883YzMDiS81MQBN
         JO1u+i7oGzfvmrGOUL5gld4nl78IoXWxVzcH3qiOZ0mom5X1JcB806W4loTqBGKV2ov9
         GSPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234689; x=1796839489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v1Qg07BkiJgne8TEBg5RyNMjHRaTPMkA1U4A3ggEpZ4=;
        b=FyTDYZOnRQKpFVfJk2s8SvLjCe/M7o6zdzFtNuxujF49Z6IzuchReF3E37RwPpIuL9
         y42AFTwKzli4JbAv7AxCmEUNQ5WRsb+SJzWgV6203x1g0gkIBGAJCliiD0UTsKHX8k2U
         rkZ7tQard2X98X2LI6iq8vcUesyu281OJFi6xL6WkUVGcJ7EnlyNzlrc7nCIw0bATuEI
         g+ae87hIPZGaFgpLDT9A//YdUrdP9DIYT0xbPWgL+vlmcdFr1a2tEB4RWSjbDZYsl8KS
         tIFP7CjOj8Ck7xlcpZABn2Z24jvelOD7v+eVx4r0GTI2bvzBZpcu1G+/UPWWX22Xt/pk
         ScNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234689; x=1796839489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1Qg07BkiJgne8TEBg5RyNMjHRaTPMkA1U4A3ggEpZ4=;
        b=T6eR1kHSrCYyXD8qQAbdov8iUHn9xX9IVNY3qdY+uDGxH9EloKRiC+SaHZu1XWas+R
         fiS9ivE4wumWuitDFT3XBnTbtViV4YbCFGUBQ8T1FQt5HyZu2+gUqqKk11ND6qvbGIZj
         zGXJfksH2X/MIpkid58v/E5GFeY4a+ZClE1Y+bz5wuqgvyrDzG9wDIj6Kn1ObB32LNNj
         N3CMFic0WNGy1x2rRnUUrQf8wdyGQoNBQRMXtkJ5hLNwKdkYZ1EMd9DeIX2MvRAk9EyY
         +BJ4MgW//rBT/wckE3XRseBmcAQ5cWpW4uw1mFKY+affH908F0iie1coL0vjbBhzz8if
         x2PQ==
X-Forwarded-Encrypted: i=1; AL+hErFeIaTEcWpm+mYJLgf2urEnmvVgDpjLqXk+q9yIyc51/AbLnq5jZ3Rh70wtp9QG8+TaYXUgc33CtIFrpmY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+r73Lp2TC0pSIIJ/khDhrLMm5S+OuQ8AsHz10dKXyaMMOPsjoq
	vdoonmHSChOaRka7Hp6pnQdPdGau8ou8PAS+4NyqH+l9YvLG70JoWoM/WBH1ngYe4qKYp1LRyxX
	TW5YMErRSc7npBoN/cLqH6YlRcHk225fshdCL
X-Gm-Gg: AZFdTZfvLcB4IDP6KHyKfcIuWKt1U8OY4f369wUXmhbAQVr5tS5VDgyvHDfmBgb/VMX
	sG0O9STKWiv3ZDy2I8DjgSt7nmYepdgqDkh9lF7s7SpFgxQ674SeQBuUQAEX8LrVzxXnsnNGCUB
	Ji7BABsbNtXDkHxQRN6Y1fIvKMHNAk7d9JPRmyxAA4SdZiew0xbOUZGc/2XjtXv5NBRJSp1BgEp
	ZyQIaBjBF2TnCjueaGEgeifSzVdwPxT/byuK4n5gDQQVg5bZ8J5OL6urJrAqrOK3kj5h3ye5rtg
	XxlOTI6PHi/vVfbVLulZpOXsrIFR8mlfz8AE3m1w881co/C9Q+o+i2Lb1P4Wkl1kESM30kKdtiy
	YBYIxo60l1PDD4H7SyZiD9pjKrtEBmA986wrT9A==
X-Received: by 2002:a05:690c:e003:20b0:8b5:240a:1b12 with SMTP id
 00721157ae682-8b5240a1d93mr125053707b3.22.1796234689297; Wed, 02 Dec 2026
 10:04:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125125719.2565828-1-congnt264@gmail.com> <179568526384.32537.11533501956407076839@kernel.org>
In-Reply-To: <179568526384.32537.11533501956407076839@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Thu, 3 Dec 2026 01:04:37 +0700
X-Gm-Features: Aa3M54qpFJ9ZnhraIwfbiWFAtBbGbEjo8Ou1Ac5e9uCjhDdaaTGeWkHesvf8LK4
Message-ID: <CAJpJ=GtDnHDRQubN1H7jjEzXBqcCAbRP4kKkAS9UncnpFCZy7g@mail.gmail.com>
Subject: Re: [PATCH v2] leds: rgb: ktd202x: allocate the LED array for the
 chip's LED count
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, =?UTF-8?Q?Andr=C3=A9_Apitzsch?= <git@apitzsch.eu>, 
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:16=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> On Wed, 25 Nov 2026, Cong Nguyen wrote:
>
> > ktd202x_probe() allocates chip->leds[] with one entry per LED child nod=
e.
> > The allocation helper sets chip->num_leds to that count, but probe then
> > overwrites it with the number of LEDs the chip supports (3 for KTD2026,
> > 4 for KTD2027).
> >
> > If the firmware describes fewer LEDs than the chip supports,
> > ktd202x_chip_in_use() reads entries past the end of the allocation each
> > time a brightness is set.
> >
> > Allocate the array with the number of LEDs the chip supports, and set
> > chip->num_leds right after the allocation, because the helper only sets
> > the counter on compilers that support __builtin_counted_by_ref. Entries
> > without a firmware node stay zeroed.
> >
> > Fixes: 0ebdb7210943 ("leds: Add ktd202x driver")
> > Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> > ---
> > Changes in v2:
> > - Set chip->num_leds explicitly after the allocation. v1 relied on
> >   devm_kzalloc_flex() to set it, but on compilers without a working
> >   __builtin_counted_by_ref() the helper does not set the counter, so
> >   num_leds stayed 0 and probe failed with -EINVAL.
> >
> > v1: https://lore.kernel.org/r/20261124095707.3852724-1-congnt264@gmail.=
com
> > ---
> >  drivers/leds/rgb/leds-ktd202x.c | 9 ++++++---
> >  1 file changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/leds/rgb/leds-ktd202x.c b/drivers/leds/rgb/leds-kt=
d202x.c
> > index f1822281c3e6..bfb28c38ba14 100644
> > --- a/drivers/leds/rgb/leds-ktd202x.c
> > +++ b/drivers/leds/rgb/leds-ktd202x.c
> > @@ -533,6 +533,7 @@ static int ktd202x_probe(struct i2c_client *client)
> >  {
> >       struct device *dev =3D &client->dev;
> >       struct ktd202x *chip;
> > +     unsigned long num_leds;
> >       int count;
> >       int ret;
> >
> > @@ -540,10 +541,14 @@ static int ktd202x_probe(struct i2c_client *clien=
t)
> >       if (!count || count > KTD202X_MAX_LEDS)
> >               return dev_err_probe(dev, -EINVAL, "Incorrect number of l=
eds (%d)", count);
> >
> > -     chip =3D devm_kzalloc_flex(dev, *chip, leds, count);
> > +     num_leds =3D (unsigned long)i2c_get_match_data(client);
> > +
> > +     chip =3D devm_kzalloc_flex(dev, *chip, leds, num_leds);
>
> Shouldn't the array only be as large as the number of LEDs actually
> defined in the firmware ('count'), rather than over-allocating for
> unused channels?  Looking at the driver, 'chip->num_leds' is used both
> as the hardware channel limit in ktd202x_add_led() and as the array
> bound in ktd202x_chip_in_use() and ktd202x_probe_fw().
>
> Why not keep 'chip->num_leds' as the actual number of allocated LEDs
> ('count'), and check the hardware limit against
> i2c_get_match_data(client) during probe?
Hi Lee,

Thanks. This is already fixed in for-leds-next by 8cc3cc7d69ae ("leds:
rgb: ktd202x: Fix an
out-of-bounds read with unused channels"), which allocates one entry
per channel. Please
drop my patch. Sorry for the noise.

Cong
>
> >       if (!chip)
> >               return -ENOMEM;
> >
> > +     chip->num_leds =3D num_leds;
> > +
> >       chip->dev =3D dev;
> >       i2c_set_clientdata(client, chip);
> >
> > @@ -558,8 +563,6 @@ static int ktd202x_probe(struct i2c_client *client)
> >       if (ret)
> >               return ret;
> >
> > -     chip->num_leds =3D (unsigned long)i2c_get_match_data(client);
> > -
> >       chip->regulators[0].supply =3D "vin";
> >       chip->regulators[1].supply =3D "vio";
> >       ret =3D devm_regulator_bulk_get(dev, ARRAY_SIZE(chip->regulators)=
, chip->regulators);
> > --
> > 2.25.1
> >
> >
>
> --
> Lee Jones
