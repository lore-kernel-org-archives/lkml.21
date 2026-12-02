Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229528;
	b=4lJzzgpij5jpu1azw+MPM6nveEk2ByFxOZfmlfeFdaLIEALjRQn4WvMgrkanNSebxQ4/
	 viR3K5ohRO9kmlQpRAVehxGrB3qQuKYmg4x8PQ43bJVGHyy2aNSXUGfi5ZkewUILfKkib
	 AMeHc0BlKnZQlFVvNwucmfUTq1aLOfekFcBoMRh22vpL0OmYqUSuBUl0D2DxG3gP+jFfB
	 B1rDl9iYYp1vciVoDIDW7WLwBPEOA2/RG+DLPefGzYL3xp2wrK9sNHfMP7oEGOHtJSq54
	 G8fCeyYpIZE9Kpykz0TU4ew0QEvojYWX2TGCMGzsCDxW+ka32eEd01KQcS24lJC9wBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8nwDm7SJibo52PineH/SerLkBuuV7gQ5Y+6OGC6t1w8=;
	b=Rx6dQZS+F3w25yf4cs/2aW1wBa2GzzVdHTJOhva0T/5gg0ns+rHCTllx3A/c6Sa1H/RI
	 XA05Yu81i+w//yI01BIoKUtU3thx6LMT7gLizy5HKP8T1XgBOVqJ87B8e/iIGiIyVMp1N
	 gv3XFEWsq67GpUR2QV9cZN91B/q3YKS9fFnUCohX0rtoksdbjsA7+bpQLWu1XntXk2ToC
	 x6b0hu0rfA7HPTweGjVUsm/pZ1fIr1/8isw5eoSwbCKhvQt47pXYIQ8MDgxTq3qLKU6pi
	 FFIBI3TRVd0LCJ2ow6uroaP6ZibnQHYa3CxYwxZdkZ5R2btQS2g5YJDeO/2W25f0hRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9fTC0q9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D89E606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D89E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9fTC0q9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so2517946eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:38:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229527; cv=none;
        d=google.com; s=arc-20260327;
        b=K4bp9I9YkIvzfeZbpcUI1GtibWQQDukITv34OAyj0u2cT70ofU5zfQTuV3Cmb33mbB
         FL7AhoEcBhmvlBCetk+GyDFxLhjLi2ousJOnmgqNeXbCwF+tdqwptHEAKr2J2XvB4Qm+
         n+6j8f5dqePNN6j3FGEwKZEEuU6N3iYpTEJWW1KJuHIzNBBB1oH5SggOZSdhKPVsOl4U
         7ZHCkEZw0opgAODIgJ4RiylOJ77phoSAV6f7ZDFJ3rdW/aFxc7cUGoOSwp8uJw2TyWyP
         daK6E7r6DQkFreXdkg4GH6Y1VIl96DYHzSVj67a1g3F3M2DcxVOZUEbvKx2qGwVMuVFK
         lXvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8nwDm7SJibo52PineH/SerLkBuuV7gQ5Y+6OGC6t1w8=;
        fh=ZkfbzEzQcg6RIkMyCUpdeuc0rkR3r6bZN/aQf/zW4/4=;
        b=bSA09oopnNdPDD02sHr49vMV4xBnK/88Qj8J05nYb08idsVhtap8w9mk2K6bplpRwv
         hDdl9yDZxp8Gb17PXq3yRxoKWy7wQ+cVRoQ+ZVCdaSsZkpdOGOgoP/c/JhXgx0APL2oR
         K/R7g2UiHHdVlvE9Kt3a7ILqDincUGXy7Bwig39OBI6GCHusyOYmepFD9tCnmOvzfWP/
         CLvNzSsyxtI6QOS14lH/jhoudtGcHzAdQEWtSPgrubvnCamEaobMu8bzA5r2f02ywBzE
         xlp5JkP5PcB62B37mxS/R3jWFeMCv4M8XXk51H+5zXrc/iNdrsyY2jQ4NoygJ28LMFHX
         onYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229527; x=1796834327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8nwDm7SJibo52PineH/SerLkBuuV7gQ5Y+6OGC6t1w8=;
        b=L9fTC0q9SwrLpACbinv9KTV6pkalTgKh05WBYc4ZIBt2MTGOo3edCpCHeXEEvhhxqd
         bX2DbBdT30nUE+9DD6tarOpagHHMr66rZ7qk+Edb9SxqKEN5nI5D2a7VKS9aGxIL9T4r
         U4BfraYPgOzVQ2HoN3myD72Anwp4mW88OwUGrIPauoBuJwYUAfzVfUC49gmWMCuuRBds
         76iByC6Ut4AdoL3hK0LLKDqLbe/rJtoSrhQ/+l8daCb13lqLkknIa7CPrI6m55UYvFY4
         1HzRx9954Hir+ZkOYEVcA5X57svlUaCTWXnT6yipHoLqtRNqHOovzfu7zkGZdObHPGZa
         6Zww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229527; x=1796834327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nwDm7SJibo52PineH/SerLkBuuV7gQ5Y+6OGC6t1w8=;
        b=HCQF4YhztzjJLy/26IYjBKN/WbNJBvZl5R5RNNwmx6WTjf5ccVZMKw/0x9EwnhCaHH
         2gOfrHLcMdNxS4DR1UTG69jx5saWkzgJWQN8vZwVIoT/JZoXevc3bbsnWv5UK9FmJxFH
         c9R8dUs4Kkk2RWkCjGOPbpJX+h2foryxAChEoX8ChM6qJotiVv18hRkhfFoxG/Qw+Rnb
         qH9DO6d4R1F5NP9Gg+Rz4gLY04kRa9LZ+KvaVwabl18qbEqT2h0U8J7j6qa4x3DOTQ4u
         jLPjWEhMAv+zbv0JCFsuTESgAApQlgoX/vO/fv0dpDJpquALt4wbf09h80sECQ/IQZDS
         0yow==
X-Forwarded-Encrypted: i=1; AL+hErHGix5r9lTeZZ9JzbsRHYzHc3X3EfLyg4FrBlPD9W9o50HFxdLDd8eMkOPzC2C3VdXPpIxy+KZO1RPTU/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NoOLG5iDTdRN7vMGjTbwJkt4JROyLSr0Uua1QyqAJWsqSRCwP
	AHl1p74pasN7IksA8jwrwG1cxGl/Y760K4xYqfCaoej7X0jRoiv/oqGKS37mvTzkJ3Swyi3TLeZ
	v+3XdnbyII/uZC4SDAKpszE43pkFPJ1A=
X-Gm-Gg: AZFdTZe9+Kgly16bYVfAjMw5LYAeo1rcwH9OmTsyrZievTH4ZbPL9hxpxwZnaN0FOFY
	V0W/VR94sv7/GRLjKTACTknsY7lnA5HUGrTnmE83sqpBAbRv5LczntZ1YwBKml0QFjPjPOA6w7F
	LALA/Jp6hAJlAMVT6yyK3d5zaZoi7ZgJibOR6g6lzJAHDy1BikGDnlJsP7zEWvXloFn/Fwbi1mn
	eYaZAYCExbj1HhwK9IM1/DWt3OdBHnmYbpH6Mo3UYxgb3CXiEGvx787bsUUNqkkeOpcIgSd21w7
	CkESMkIieW6amHif8mpeJVLSc2Z+D7VvcQU35qHyDIWh9myRtDD5ctt1DhvC3JIWJrI44M5zJiY
	VSzJ0uCku5hP80TwDtXxPcK8uaATC2Wftr71LFsIHJ7ziDp9K/7R1djzfPOeIhT6OCEk0Q+oYe5
	fDLc1T/SVPmZWBrvDjGoBisQ3Ah68CWQ==
X-Received: by 2002:a05:7301:4d0c:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-3856ec3ec8bmr43084768eec.17.1796229526938; Wed, 02 Dec 2026
 08:38:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115084347.70592-1-clamor95@gmail.com> <20261115084347.70592-2-clamor95@gmail.com>
 <179510287166.63755.11402400428284590628@kernel.org> <CAPVz0n32D79qTnhpVmMD5AHfVG+BRMKCkdDx1eDBLJQogr3bcw@mail.gmail.com>
 <20261202153309.GF43081@kernel.org>
In-Reply-To: <20261202153309.GF43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:38:34 +0200
X-Gm-Features: Aa3M54rpuwN0J7DFsqiZpfrtXnsLgd0ZMQxxvfbth1ZtLdkZ-NuT1nox00e9mBc
Message-ID: <CAPVz0n3G9ApurueBwf56PRPGeV6AdfXJKB_PSLKQyXkG0oOEQQ@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] leds: lm3533: Clean up probe and use managed helpers
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:33=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
13:41 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > Clean up the lm3533 LED driver probe and remove routines by adoptin=
g
> > > > managed device helpers and modernizing error handling:
> > > >
> > > > - Introduce a local `struct device *dev` variable to clean up repea=
ted
> > > >   `&pdev->dev` references.
> > > > - Use `dev_err_probe()` for cleaner error handling on invalid IDs a=
nd
> > > >   LED class registration failures.
> > > > - Switch to `devm_led_classdev_register()` to automatically handle =
LED
> > > >   class device unregistration, removing the need for manual cleanup=
 in
> > > >   error paths and the `remove` hook.
> > > > - Remove redundant `dev_dbg()` statements and cleanup unused cleanu=
p
> > > >   labels.
> > > >
> > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > ---
> > > >  drivers/leds/leds-lm3533.c | 48 +++++++++++-----------------------=
----
> > > >  1 file changed, 14 insertions(+), 34 deletions(-)
> > > >
> > > > diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.=
c
> > > > index d5997cbd88dfc..7db1105bee5c2 100644
> > > > --- a/drivers/leds/leds-lm3533.c
> > > > +++ b/drivers/leds/leds-lm3533.c
> > > > @@ -633,22 +633,19 @@ static int lm3533_led_setup(struct lm3533_led=
 *led)
> > > >
> > > >  static int lm3533_led_probe(struct platform_device *pdev)
> > > >  {
> > > > +     struct device *dev =3D &pdev->dev;
> > > >       struct lm3533 *lm3533;
> > > >       struct lm3533_led *led;
> > > >       int ret;
> > > >
> > > > -     dev_dbg(&pdev->dev, "%s\n", __func__);
> > > > -
> > > > -     lm3533 =3D dev_get_drvdata(pdev->dev.parent);
> > > > +     lm3533 =3D dev_get_drvdata(dev->parent);
> > > >       if (!lm3533)
> > > >               return -EINVAL;
> > > >
> > > > -     if (pdev->id < 0 || pdev->id >=3D LM3533_LVCTRLBANK_COUNT) {
> > > > -             dev_err(&pdev->dev, "illegal LED id %d\n", pdev->id);
> > > > -             return -EINVAL;
> > > > -     }
> > > > +     if (pdev->id < 0 || pdev->id >=3D LM3533_LVCTRLBANK_COUNT)
> > > > +             return dev_err_probe(dev, -EINVAL, "Illegal LED id %d=
\n", pdev->id);
> > > >
> > > > -     led =3D devm_kzalloc_obj(&pdev->dev, *led);
> > > > +     led =3D devm_kzalloc_obj(dev, *led);
> > > >       if (!led)
> > > >               return -ENOMEM;
> > > >
> > > > @@ -662,14 +659,12 @@ static int lm3533_led_probe(struct platform_d=
evice *pdev)
> > > >       led->cdev.groups =3D lm3533_led_attribute_groups;
> > > >       led->id =3D pdev->id;
> > > >
> > > > -     led->cdev.name =3D devm_kasprintf(&pdev->dev, GFP_KERNEL, "%s=
-%d",
> > > > -                                     pdev->name, led->id);
> > > > +     led->cdev.name =3D devm_kasprintf(dev, GFP_KERNEL, "%s-%d", p=
dev->name, led->id);
> > > >       if (!led->cdev.name)
> > > >               return -ENOMEM;
> > > >
> > > >       led->cdev.default_trigger =3D "none";
> > > > -     device_property_read_string(&pdev->dev, "linux,default-trigge=
r",
> > > > -                                 &led->cdev.default_trigger);
> > > > +     device_property_read_string(dev, "linux,default-trigger", &le=
d->cdev.default_trigger);
> > > >
> > > >       mutex_init(&led->mutex);
> > > >
> > > > @@ -683,45 +678,30 @@ static int lm3533_led_probe(struct platform_d=
evice *pdev)
> > > >
> > > >       platform_set_drvdata(pdev, led);
> > > >
> > > > -     ret =3D led_classdev_register(&pdev->dev, &led->cdev);
> > > > -     if (ret) {
> > > > -             dev_err(&pdev->dev, "failed to register LED %d\n", pd=
ev->id);
> > > > -             return ret;
> > > > -     }
> > > > +     ret =3D devm_led_classdev_register(dev, &led->cdev);
> > > > +     if (ret)
> > > > +             return dev_err_probe(dev, ret, "Failed to register LE=
D %d\n", pdev->id);
> > >
> > > Using devm_led_classdev_register() here while keeping lm3533_ctrlbank=
_disable()
> > > in remove() reverses the teardown order: on unbind, the control bank =
will now be
> > > disabled before the LED class device and its active triggers/sysfs at=
tributes
> > > are unregistered.
> > >
> >
> > This is exactly the order which originally was: disable bank >
> > unregister dev. I did not change it with this adjustment.
>
> Yes, it was already that way in lm3533_led_remove().  However, mixing
> manual teardown in remove() with devm_led_classdev_register() makes the
> lifecycle harder to follow and leaves the LED class device exposed after
> the bank has been disabled.
>
> Generally mixing managed and manual resource handling is a bad idea.
>

I will wrap lm3533_ctrlbank_disable() in devm_add_action_or_reser(),
would that be acceptable?

> > > Also, shouldn't the hardware setup and lm3533_ctrlbank_enable() happe=
n
> > > before registering the LED class device (or be wrapped with
> > > devm_add_action_or_reset() prior to registration) so that the teardow=
n
> > > order remains symmetric and the LED is ready as soon as it is exposed=
 to
> > > userspace?
> > >
> >
> > lm3533_ctrlbank_enable() requires led device to be passed to it so no.
>
> 'led->cb.dev' is only used for dev_dbg() and dev_err() inside the ctrlban=
k
> helpers, and notice the comment and assignment just above
> led_classdev_register():
>
>     /* The class framework makes a callback to get brightness during
>      * registration so use parent device (for error reporting) until
>      * registered.
>      */
>     led->cb.regmap =3D lm3533->regmap;
>     led->cb.id =3D lm3533_led_get_ctrlbank_id(led);
>     led->cb.dev =3D lm3533->dev;
>
> So 'led->cb.dev' is already populated with a valid 'struct device *' (or =
could
> simply be set to 'dev') before registration.  There is no reason
> lm3533_led_setup() and lm3533_ctrlbank_enable() cannot run before
> devm_led_classdev_register().
>

Ok, fine.

> --
> Lee Jones
