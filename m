Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230120;
	b=jj3poPOZgWs8eZTJZIym7sZAJvRrHRsf8LecV4hag/bSCRMlXkKT16oiamnK6kC8SmJe
	 5M11fLxLrkhc11xIeg9KjxPXZm9S1H7bz0FQUwgcSSxQYvV2HUkUbjEkZFyr1vYh73q0P
	 h+g0ElId0U1ciZBijuP898KhZLuYL6uBQXqcryyaInqVfRtlhYxtVjVmoLwNsPFV2F90A
	 N4XnGT83fHhcwoAF7bJOaEj5qhXQWFwulppR/af18vDjyE/BWTOAuA1ay9aA1recBozq+
	 WXPnxBvcqDxiFNkckqR+bh7j1W7aBJVGhc7uHTbm4Ge0QsfKDYBAzj9HnR/KfZQQJdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
	b=y17+SfNFA47r+8jSFgZrnMi6R+Oxh63EIIoKifzr+/kFpbjpMy4BSVGP00BDtmYHlxEL
	 jq8ab6bdvyucp197tTvzrJ9RMe1YJsXychiKbP3eEe4Uvavhk/CqxbjOU3QBAce91Ot4X
	 TFl6dee64OxiykaHsFzC69nAGk8r5DHMZyvImDw66DhFs3sTETA+VOoUd+ULHD4H1LTdJ
	 MnhnyGR1oxCcqh1FufBL3IvtwLKATh0wS5biUDNpwENm59npwUCfEjAdyeahuaNaBkbrG
	 P3uAUMH8yrrmIQU/olF0wQYj1UNFtzJfkzZI4cfCll1nebYExQaEnojGUhDKJ/vtgpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Apu/M1y3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE637606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE637606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Apu/M1y3
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so2547087eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:48:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230118; cv=none;
        d=google.com; s=arc-20260327;
        b=pJL2HaCskq1PQbeTO3smgEG9ExaBmw5y1D4J8tbkz6Xx19/5I9bJAD/t1kIkiuKp7E
         epQqjKHI2zyzuFIkcXnErP50p5VurUh2YnFshGDxlAMUXii2/IbS0t98Y0p0SCgR0Zf3
         /26xhDuon9+WavhwjzMSMuEeGli8qe+3lLSDJ4eohrtzkirJmzs9ZxaZLHWuea0/8Au1
         2eFGMpIGKEFnorJCPXjxOa85yFcCWltGNJtCTWthuMFjau1vLkS2R1vN1FRJbDiaqr3N
         CQ22sm2s654rDqxhtn3OT3W5O4y1uSWPzUdZUwsG1ZRVt/mwVxtZSEkB2QnvjmcA/407
         7xKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        fh=w4e3qFKlI0BgRmjROXjHZ0+Dy964QqdmOAB6Zcq329s=;
        b=q4C37nEbr6OFg4N1wEBfeiQiYmbsYogU3Up15gOFIIlqrbWJLbl7ObODiiDPcjQt2I
         ntYelENGA9cMVJbmHpWYY2TSD8upzPwPB3oTqptUj5GPu1ufuONGS8P27BXVP5AcrCJi
         PD6UQAg+t49Uga1rlXOA/n+OdRuxRGac41T2h293kTWEjItFBttUBmowWO1DlMP8XOKl
         lakH+2Cw6nJTQutrQ2pd5JbjCIRcVTWSyO9+ZW6X2mTz7pKzm1qDmAwhZVX0O9RxTpvp
         s36Edc4cul9WO2g9atXuGEs8hoTDN7Y8fVV/vuKveybbsLUDdjXfyFFqCuNv4LNEosoy
         ZMiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230118; x=1796834918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        b=Apu/M1y3PPaAt6+ol9eBvbb6tpW0kjQ9yQvn6VDBQi0WBEP1ssmBLq5bCK5oXvG4bP
         IW1bbz35tDR06DrWw+JLlnFOsOOSZflObU2nBJ0HlqwySRlqQrSP636lQKitmY830Cqh
         PVNu/6NzpD7muF4JD65ANm+3H8d1ooHmWLU26UEEIZbRJ9eANBtjFF5I/2hLL8yhAkBS
         9u9XU1QlkawYviO7YehHI5gTTJuFbH7FpJe8QWM9e+a0ZdGUzZ9PFFg9S195rJWUQsO+
         J6PLXb6vV+5ZWZF4qJxBrl1xLsPAzOKVkd+eKFHh+VdMOgOOJWCL5pv9FHNuE7D4JyrO
         EfzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230118; x=1796834918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O0rBOAJCWWi/rr1ihKVoXUks2/IVTehSD/2UWF5rv6w=;
        b=p/DilkJXmEx+1MRZqO86eJdcJx9Vp00ioP2ALbDtcA+Y6YHeLLw9WLG4goyX498IKU
         XKT4Xg/DAZVV3hvo8viw+ZbzvvL6QByNfkCQHhlr26e7RR51vP1a43Q7MRsAEj8QVKDe
         dotbWNS+ldvlXhGsou/VDVzDdJ5UIivhuSoDHeAmCzH5zyxpNgWljgSJGkON18bbQV8O
         vj2O739eb9USKjWJo6JfdQZx1HKDvNbHH2z/gb21LtLXhk+9h1IM07YwQ7dWhTBxVL7K
         RU0eaeTaekZngiUxIwu58d0JS3//v11hUFuGKVXRa3q1K1ClTeVblOz4Vzqh072p5FAu
         HrcQ==
X-Forwarded-Encrypted: i=1; AL+hErExPMRSF1k2jJbQQuCAdLZMCSWTY8TUwuAGuREgHR5+j6+g1PElwR3Kr1Weps2ZWa/SpKS1ohYmF4GPjNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ApGhEXRiFHyKfUaW5liivU/wQmgP7JAgzwAVontMiFpxVWWT6
	+/955lr/yElgVoxF8Z2ly3VzEyO+m7oHcniUrAxtJtjpeJ2QLomj2UKe2H3H5J7aad/INZFy+3U
	vu/Xbn5blEPzHYxCqiTSlfk9bDPTDfpo=
X-Gm-Gg: AZFdTZdo4QyJqjU/fVh6pJQJsexLDNPKJ9g0gzBOfqroPJvY/cEUXoSWCNCLxp7+cCr
	UU3oBbyBe+df4x+7swtmPn3RuWe5BkUbNd71iXo2z7utmVTtoaWwM5SRQ9lxqRHF41AbqBHXE4u
	BlZqJqnor2W0L6DG5G67dqTYU0x9gy+OF1VqGXZxvUZxIYE6oEWk95T4vlKHYFNwESgbo0s/4AS
	4kSFvvRsULUOVq0Sw8j8hR6x1u/5FwN26ENla7nsP01x1dKQ9uiSfuJGn9uuoHN534AyZKokbsG
	b9Df3EEUSv1s+LSP+135ERwVMoQJV5pJaIDjdFQliDAodwcg1JgaIUOnacMzYrEGxalRt0CIjza
	2fF5Lx7F/bDA0j1rnsPSnpohHC4JWt2yffAsVkG/3c+xfvJPoln0AyLanv+ej4fanb+zt8cZhIl
	Haa52oxUUdvpuv43XPUy6JCqJNly++pA==
X-Received: by 2002:a05:693c:414e:10b0:386:a1ae:6762 with SMTP id
 5a478bee46e88-386a1ae6d5fmr38408098eec.36.1796230117856; Wed, 02 Dec 2026
 08:48:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-3-clamor95@gmail.com>
 <179568533810.32537.9645200165381940400@kernel.org>
In-Reply-To: <179568533810.32537.9645200165381940400@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:48:25 +0200
X-Gm-Features: Aa3M54pSXbcTIByy7HVwBdSZdzM5M-4h_nIemExKOggS299q65a0fuS_XJnFwzY
Message-ID: <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
Subject: Re: [PATCH v6 2/5] mfd: max8907: Remove platform_data based probing
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:44=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, 23 Nov 2026, Svyatoslav Ryhel wrote:
> > There are no in-tree users of this driver, but it supports devicetree
> > based probing, which means external dtb files may exist that work with
> > this.
> >
> > Remove the unused legacy code and make this a DT-only driver.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  drivers/mfd/max8907.c                 | 8 +-------
> >  drivers/regulator/max8907-regulator.c | 8 +++-----
> >  include/linux/mfd/max8907.h           | 5 -----
> >  3 files changed, 4 insertions(+), 17 deletions(-)
> >
> > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > index 2f91791410538..a0e0c480ff43e 100644
> > --- a/drivers/mfd/max8907.c
> > +++ b/drivers/mfd/max8907.c
> > @@ -188,13 +188,7 @@ static int max8907_i2c_probe(struct i2c_client *i2=
c)
> >  {
> >       struct max8907 *max8907;
> >       int ret;
> > -     struct max8907_platform_data *pdata =3D dev_get_platdata(&i2c->de=
v);
> > -     bool pm_off =3D false;
> > -
> > -     if (pdata)
> > -             pm_off =3D pdata->pm_off;
> > -     else if (i2c->dev.of_node)
> > -             pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > +     bool pm_off =3D of_property_read_bool(i2c->dev.of_node,
> >                                       "maxim,system-power-controller");
> >
> >       max8907 =3D devm_kzalloc_obj(&i2c->dev, struct max8907);
> > diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulator/=
max8907-regulator.c
> > index fd227fd136121..84de0c443c945 100644
> > --- a/drivers/regulator/max8907-regulator.c
> > +++ b/drivers/regulator/max8907-regulator.c
> > @@ -274,7 +274,6 @@ static inline struct device_node *match_of_node(int=
 index)
> >  static int max8907_regulator_probe(struct platform_device *pdev)
> >  {
> >       struct max8907 *max8907 =3D dev_get_drvdata(pdev->dev.parent);
> > -     struct max8907_platform_data *pdata =3D dev_get_platdata(max8907-=
>dev);
> >       int ret;
> >       struct max8907_regulator *pmic;
> >       unsigned int val;
> > @@ -312,10 +311,9 @@ static int max8907_regulator_probe(struct platform=
_device *pdev)
> >               struct regulator_dev *rdev;
> >
> >               config.dev =3D pdev->dev.parent;
> > -             if (pdata)
> > -                     idata =3D pdata->init_data[i];
> > -             else
> > -                     idata =3D match_init_data(i);
> > +
> > +             idata =3D match_init_data(i);
>
> In v3's changelog you noted:
>
> "added idata check in max8907_regulator_probe() for BBAT/SDBY/VRTC"
>
> ... but that NULL guard around 'idata->supply_regulator' seems to have
> been dropped here?  When a DT omits the 'bbat', 'sdby', or 'vrtc' child
> node, match_init_data() returns NULL and it will dereference a NULL
> pointer, no?
>

It was accidentally removed between v5 and v6.

> >               config.init_data =3D idata;
> >               config.driver_data =3D pmic;
> >               config.regmap =3D max8907->regmap_gen;
> > diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.h
> > index 4be3c2370e2a4..e222250f0cc1e 100644
> > --- a/include/linux/mfd/max8907.h
> > +++ b/include/linux/mfd/max8907.h
> > @@ -227,11 +227,6 @@ enum {
> >       MAX8907_IRQ_RTC_ALARM0,
> >  };
> >
> > -struct max8907_platform_data {
> > -     struct regulator_init_data *init_data[MAX8907_NUM_REGULATORS];
> > -     bool pm_off;
> > -};
> > -
> >  struct regmap_irq_chips_data;
> >
> >  struct max8907 {
> > --
> > 2.53.0
> >
>
> --
> Lee Jones
