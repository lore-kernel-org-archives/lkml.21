Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796231833;
	b=E7LCB+goE3l1olAoe5rLjFJIFt/6QuwyZzhP+iHWiymkVX9wD/2Hl78zEij3g87hcd6u
	 W/1wT76X4CRdteItVSk+X16O8bDGeHqQhYSsfOdY5hbqdL9JKrr1GHGP40zxtBKXn5GsO
	 c9GdJFR3qlWxwETPqn7itrQ4RmTDGzEd31i0Cw4US23F9pw0r7WvDKmMODWcyFg5NE/8b
	 pQjEIiwlgjcFVkE/S8uF1cbUGWDDI1lCBB4MhFym56ngO51EBCKZRKxymHD3xeBVTrusw
	 5IZalH0HYnBj+Ng/Nxm31x5lXOvagMpLF5Yjmi3kfwGBfG29NtySBJktEqgBr6tpnXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
	b=mZXuXMyvTiZ7sl+TdRsHNokzGI4iAPWUibsJh4r5e/9Epy9OkMiNZ/kPnrqb2wpnwtEc
	 5UBf0qUJdSXunxJ7jevZWVLgWFNvW6kV7iTDFQVJSxBc1BAUCw9NgQ7ogHj7muEmwb4fs
	 5tsfPaT+JKXtsgr+MrHEBSRiomK8SZH6N34a/gJykoMj37rizIMbNIvvuug8GVyTlfIMT
	 GUU4yrCEmH5OOdzTk6M/Zq8KN5RvPiMgaaLZvTbKfOMz5yLjQUWt88aGpneU+JMaHLtB0
	 p6KLrv3TrJYl9K+Af8muBo5K5dTikk4QG7dAzkWD2YEiIJ7F+wBx0LTl3Cf+e/cDu2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYzflbZm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C425A606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C425A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYzflbZm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38692f62b22so3412589eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796231832; cv=none;
        d=google.com; s=arc-20260327;
        b=S4HG7xeR75do2wIUrXCFFo7Ld78LgLwllJ4W/Mfw2X5AmEpzIoCfJSxyKy0aVP3PpY
         Y+nC61+kqhCTb5pb7N7sQoH/KBurgpLrIsOIQs1BNS6elQzzXyzmSB8u+cgDFJOAURq6
         mSYXQHwpwrmPYSgYBwxPEG+5JnI4f/irCMI6QIeik6opThBm9pzJsDSC/OEQlC3pZdJO
         pxZA8gIXG054rRDzBi+c81PeOM3qPulApDZv6YHloSV1+5h0QFDZo4l65r1zPLyhpq5y
         +QTqgvy/jVDzXiRu6RFacxqCAPiJfPRBY0QdE6btdENp/nag3kborIzKYA/mLhMtSVcU
         QnnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        fh=MyxKnd8P2PyDIYIrn5m5gNYhjlpu2tuJvHwY1zWH7ek=;
        b=eFdLA/G0tfHKvUN6c23lMVRA5PC4phstnPo0DEXEtel56NKQZUMmFgI17UixoUdyPL
         IdnB2Ucacx+CEz1jm5nCrxevetb5dY05FREcfWPtc4AVan8XyI6uwjXGkObV7KU7y9vO
         uFUHWBoVjxM0TfF14BJwSzsAc8PrJmzZDCLrsWAPmFBHziwqnwk407qXMqsB8P8IY4VV
         q924gB3Z0EoegGiJ7rfYh2DmMA5WUTD+2SEDWocEIxWII9Ky10IrwBJGrfDca4zzRqpj
         5ovZpBjsTE7tYeD2SaDZbmm5VCVOxuoBEbhjwz3tD66GJrUDlosjCugH/P6+tjijV6mr
         tPYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231832; x=1796836632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        b=fYzflbZmErKAzf6TZEToQSGTIO+S99vTZHnM3tqqaia5UGiT/8azTcGLexGkPm8tfq
         W6tKQ5f/0eRKjHbkaVqiazQyrYQOUumG4fPTi6ydZiQ8rn4xWjtcpIlXGA1vKcVYM75a
         Zg3BCO8Sv4IPJXihUuUMP1C4E0No0PY9nLT6vu1wyk3/lGkcyWe/HdgWrC3iKevAMpv2
         l87r4nmi7URbt56bKHoVm0jToER5l42XcIA3HhTHCEq0550zqImWhpzO6cIJO39WFkwt
         WIDqv14pJzOkobBWM8m/rgRD6ArgQUwiKAbiUWZGA+nFY+LUCbSfSPc4CYXnEFqK+XSK
         aMRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231832; x=1796836632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60egfN0tk74q+wEeLO2+goqrllFxJvvTdlodHUnd2ZM=;
        b=Fc5rHm7Cth46ihwIog47Pu9A3k1KkFidqPFTqYo84o5MJkOwUW9v0pec8KyDUAP/LC
         /vTGnW65iDo+gvcogBjHp28WDfHsBV+h6pzY8An5BTbvKy+1cHSxC6O+a1cZx523iew8
         okzFp+W5ZXqvRBIGmkLkaakDkTolwjBMrk9LshiHBcyTchiubgmdk/WJrFdj3j18K1bv
         Midd3Q3VmZh3X9wWuj6oqYC5ZHCwc6NTbkCX+eBa/y9oOr0Znylm8M5NVhPUHNiOBHGl
         j8+FP0wMqbwAZ64pc3LSTgR6ZhI/HwJADKGY0+cA7ZyL+j1Vn8amt38hOiEQSHiUazvF
         RUZA==
X-Forwarded-Encrypted: i=1; AL+hErFe1t04SY0ZlOUJppnN1m4x/7ZjqHqZRIpvbCRBHWZHeR5Vb7hVZXoPv7O6zNb9THPMD+6Myf1T/MarKnU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uDYuSalvw/clu3QmQ1VfpMuQM45P+UtlwtrEiYU8jwpVuPD3Y
	WeGX4gK/pmGdwKLAjRjovjk19XNzcFzQrb5Fli3ynG6ZTX4q5T0MdE26qulwO2LGTTpKIaHza/t
	G3S+Z6YvsJS97onhDxMmNcmLSdJA0pyw=
X-Gm-Gg: AZFdTZdULEaJOER1pHcsI0F64hW0Fraxbb3KK2tYJ9TFeqgxekz7d3oq1lpXAYd2noi
	JIHKhf4PqRNhc33EqV4JHEyCBVyODJIBwBY2vSIfaK52Sg/cnkcu9rPm0oWoaZD7B7TxWy5GEEU
	U6sWHLYYnLcmDf4WJXAFvNoD91nxcvO2Vv7EBcf6ZDxVzBEKGlB0yg8nBoFUdv5Vy0SrVAAEMJy
	LwSB9KnYSdi5YVhn9/tbwkrHeL7Rscjk7e36podBy3nP1DYoixt5zvbVxVrG6ZIj8S1DjyiiaBV
	nkI0QXBGvCi/JN31KqZi2hYH+w7Cv4wNGlwdT3t76SEoA4iKkk0/OVeCz2RJjEiOFbJGv7Sf25y
	5Gtf7fXXv2YkjnJxwRZCyfoUMHsHktb26RorKLGWWEREXRZvQpuzeXbqktQwFFuOkWBxb39gniO
	p7eAaKhjxkQ/1s2LINv6cKxYecjnAkgbuMmg3wmapqv+apgf2ahm8=
X-Received: by 2002:a05:693c:8819:10b0:387:30df:333 with SMTP id
 5a478bee46e88-38730df035fmr3362401eec.11.1796231831557; Wed, 02 Dec 2026
 09:17:11 -0800 (PST)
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
 <179568533810.32537.9645200165381940400@kernel.org> <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
In-Reply-To: <CAPVz0n1yq=vfEj2g0D3bMR1Y8viubphnEABJUiDD=xKMxjz0xA@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 19:16:59 +0200
X-Gm-Features: Aa3M54piT_ahdwyhc7cFKhCG01skzpel4yy2CMkGrM_qpupUQ0ReBBlGdq3b7Sw
Message-ID: <CAPVz0n2yqS-UEzuMHDvxGeW+GBXhsHy603yaBEmQM0NkSZuTLg@mail.gmail.com>
Subject: Re: [PATCH v6 2/5] mfd: max8907: Remove platform_data based probing
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:48=
 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:=
44 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > On Mon, 23 Nov 2026, Svyatoslav Ryhel wrote:
> > > There are no in-tree users of this driver, but it supports devicetree
> > > based probing, which means external dtb files may exist that work wit=
h
> > > this.
> > >
> > > Remove the unused legacy code and make this a DT-only driver.
> > >
> > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > ---
> > >  drivers/mfd/max8907.c                 | 8 +-------
> > >  drivers/regulator/max8907-regulator.c | 8 +++-----
> > >  include/linux/mfd/max8907.h           | 5 -----
> > >  3 files changed, 4 insertions(+), 17 deletions(-)
> > >
> > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > index 2f91791410538..a0e0c480ff43e 100644
> > > --- a/drivers/mfd/max8907.c
> > > +++ b/drivers/mfd/max8907.c
> > > @@ -188,13 +188,7 @@ static int max8907_i2c_probe(struct i2c_client *=
i2c)
> > >  {
> > >       struct max8907 *max8907;
> > >       int ret;
> > > -     struct max8907_platform_data *pdata =3D dev_get_platdata(&i2c->=
dev);
> > > -     bool pm_off =3D false;
> > > -
> > > -     if (pdata)
> > > -             pm_off =3D pdata->pm_off;
> > > -     else if (i2c->dev.of_node)
> > > -             pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > > +     bool pm_off =3D of_property_read_bool(i2c->dev.of_node,
> > >                                       "maxim,system-power-controller"=
);
> > >
> > >       max8907 =3D devm_kzalloc_obj(&i2c->dev, struct max8907);
> > > diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulato=
r/max8907-regulator.c
> > > index fd227fd136121..84de0c443c945 100644
> > > --- a/drivers/regulator/max8907-regulator.c
> > > +++ b/drivers/regulator/max8907-regulator.c
> > > @@ -274,7 +274,6 @@ static inline struct device_node *match_of_node(i=
nt index)
> > >  static int max8907_regulator_probe(struct platform_device *pdev)
> > >  {
> > >       struct max8907 *max8907 =3D dev_get_drvdata(pdev->dev.parent);
> > > -     struct max8907_platform_data *pdata =3D dev_get_platdata(max890=
7->dev);
> > >       int ret;
> > >       struct max8907_regulator *pmic;
> > >       unsigned int val;
> > > @@ -312,10 +311,9 @@ static int max8907_regulator_probe(struct platfo=
rm_device *pdev)
> > >               struct regulator_dev *rdev;
> > >
> > >               config.dev =3D pdev->dev.parent;
> > > -             if (pdata)
> > > -                     idata =3D pdata->init_data[i];
> > > -             else
> > > -                     idata =3D match_init_data(i);
> > > +
> > > +             idata =3D match_init_data(i);
> >
> > In v3's changelog you noted:
> >
> > "added idata check in max8907_regulator_probe() for BBAT/SDBY/VRTC"
> >
> > ... but that NULL guard around 'idata->supply_regulator' seems to have
> > been dropped here?  When a DT omits the 'bbat', 'sdby', or 'vrtc' child
> > node, match_init_data() returns NULL and it will dereference a NULL
> > pointer, no?
> >
>
> It was accidentally removed between v5 and v6.
>

LOOL, it was fixed BY YOU!

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/=
drivers/regulator/max8907-regulator.c?id=3D8c7542439d56f734fb6598b141c14e69=
b705e2fc

> > >               config.init_data =3D idata;
> > >               config.driver_data =3D pmic;
> > >               config.regmap =3D max8907->regmap_gen;
> > > diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.=
h
> > > index 4be3c2370e2a4..e222250f0cc1e 100644
> > > --- a/include/linux/mfd/max8907.h
> > > +++ b/include/linux/mfd/max8907.h
> > > @@ -227,11 +227,6 @@ enum {
> > >       MAX8907_IRQ_RTC_ALARM0,
> > >  };
> > >
> > > -struct max8907_platform_data {
> > > -     struct regulator_init_data *init_data[MAX8907_NUM_REGULATORS];
> > > -     bool pm_off;
> > > -};
> > > -
> > >  struct regmap_irq_chips_data;
> > >
> > >  struct max8907 {
> > > --
> > > 2.53.0
> > >
> >
> > --
> > Lee Jones
