Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848449;
	b=pmnvzJePyQm7VThGapdo+sYqM/awHUddTFLA1cerCZM0yxYcwHPD2Z/S4jHKaGeraE1Z
	 KXuvpLaCbzyJI0ba/m2DRIXPoPE3EgRkVJUaD31sYGMSzkiLlCmakwfXP3M7euXQtgRz2
	 6Q6bYRiojboh7pik3+uzGQVq3Ztk1phyAhJirnOquPjVK2aA9eKDHD+VzH3NDE3pY/Obl
	 hpNut725srJvpT4+v7o1fmfuaX6u+rIq7RHcHfD5xgAtLrqr3kQ2pPYoCDvOFlZBQYxLf
	 KXP6uEytD3Or14NHvxw99odC/PkyszXQI04nDYsOpqar0HXdTZBgrty0MYYdvE8AxVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=TR8NIdvXljGABMx7lSoCoTKQSWGezVHetZDAiOU4sDo=;
	b=W/PbjtiwV3/SbXHB81hlFKY666H/HTpxzuBTo4v6nqUFPf2ERPwHi5U9z85hj6Z1I7H/
	 t9ikVYoRNbj6ZQxpRxpXdsjp3JpWNtIjasyDdA9KVT2lYY2ZYC2IBmJ889JweqqBoI1E9
	 Goq/X/RLoUd15eSvykn94S/KgarOvV8ZsXgSyOX/cHci6dF8J3kBfegRdTFl5nEYiHhLU
	 De7E2RM44Yyx1z4UOG6gmcvmGlu4C8U/v5nqpc0dGCcamx06fQw6PhpicURfuLTd3tOXk
	 yd8gI/X/3nACc+4dZ/sKvi2/xfTQz9fyVP92aek52xKCoVya35Gb+OfeBuyHdjXVPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dl8zvSi9;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2167606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2167606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dl8zvSi9
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1989982f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797848447; x=1798453247; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TR8NIdvXljGABMx7lSoCoTKQSWGezVHetZDAiOU4sDo=;
        b=dl8zvSi9NgUpe7BSMiNqFf9fcgshz6Zyg5VuGcVaRKyKIn+96iteXslco60FjczXSJ
         nYun+u1oFD8i7s6ycmRSOnpkHAQn+z8KyuBHDf67D0yfJIdGYhYBXp6UuTWQBtD/hPUo
         l+Wv8/X5AzlO/eBES8r0+69lHqmGDK6UIjirT5Ojz5+oft9WOo8mX2/QkeeAxbxHa/78
         Jiro9VJEfCLpljP3gYCxiyUE+LBG1UyHIbR257XxdAa/ZZMv2joJtIsZCUGJlZ7LP2Xi
         Qvh1C2XtR1pYN4rNok/9gP9qvoecGT2y6iuY1G0zXEeZP4PzjuO4wBk8ZtU11x76aHU5
         gqtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848447; x=1798453247;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TR8NIdvXljGABMx7lSoCoTKQSWGezVHetZDAiOU4sDo=;
        b=gTKWPej7Lqxt9T+w9vUzDmdwpKNCGd5BoSgtWVPLVqmqIK7pYmnCq1162y8y4Hth+J
         ZUq3PTQrYseXQ9ynW78gvRB/pkYTQLxPQNNGIlXSKwcoxW59KOWnokXBWe4/1BQKqxI0
         Cu0wtblE/QsJVI1quuFhTZEzF3mwFoAEfZVBx8tAGng9n9q9+xdJXY3zZmQS555nVqlN
         QKXG0udbc3OcY+nnJ8k75ta/8toR+WL0LgQZV+oineX/Z6ArwMFqni3mlhg3TtCVh41M
         /WX7f5+kSO/Wrr3MGkfkckR6/NNaJDQrahdo479Lo3ey92gIAjay39lXO469G4B2L2sa
         W9/A==
X-Forwarded-Encrypted: i=1; AL+hErFHLiJK7TPl1XHYrmVSPkzgengN8GzbN6er/qVExiky8ajSl1qrM24GfBVY48c7aw7LpTy07YKvUjWFMaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhDgQpgoAiEWULx3ushFA8SamZdvlPDKJF2vgZMztEna/Lad9H
	/i0bpdGbXwyCYqezOrKz1pV9YiQFC1oxlw7cfD4Yro1qorMS0VNj0GT3fs0OpuOqoDQ=
X-Gm-Gg: AZFdTZeiqmTk4wUJ7ZjnVZ9OKQCdOXC3HB5H51IGLF3W0gkIB1w2NEs263PS6V/6H33
	rrd6ymDDshnbqX5St0tizb1InCt1FUh7msU0lqoAaFuqqo1GnhD6UH/CHOJbQ7GmcrAd4cAB07q
	5VF5EEhAP1OdIt8HDXmlLJ2/3AXYecVrSLyf/WIxuXq9Tg4wIWPIlo5Pn+wvQYFhfnKqvE7uA9F
	dZNMe7LPcIpIrg2ssjXqK0wuPMwcLcKgArd712AhYNHr3pzw+TufT4RQHV44Hw8oCuKZKlZSBUq
	OGuawv9WgnFvH88Epu+rBCvKyEfUSi5IlSCqTDJ6ICfg85/FrgHJ1FDUpr62OVHaT39hkDWuJe4
	xyr5uIaUTVoHoRI2TB7NdfuajxAF0gDSHrTZqeeCpY6gCImL9+3vk8T9qFYJpcHNHpT+wfgn/W+
	8MnsC4FLhXJi1Eh7N3uQmEiKBr7V0rAWc6yWgidJieofgJXOGoUIWGlhg98CVOldQs2HBBsS2YO
	yM5M3cTGzUoXON1rZWEvfQUJG/hOF12AXvYURzEE1j9pRcSY3e1nkX5tfXUNBZdy8dR/z1rYqHj
	9ZzBqMLB8UaSHR4mqBgJ69/Fa8m/xhe4fc8O/+elQwgvHX89rfKJ3qP1DwPubP5bMbnsBmHunV2
	D
X-Received: by 2002:a5d:6584:0:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4eee37bf69cmr8445360f8f.46.1797848446910;
        Mon, 21 Dec 2026 02:20:46 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm15730367f8f.43.2026.12.21.02.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:20:46 -0800 (PST)
Message-ID: <f17b9103ae57ee38a8040a847a165629fd553d02.camel@linaro.org>
Subject: Re: [PATCH 1/5] power: supply: max17042_battery: Treat a missing
 platform IRQ as no IRQ
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:21:33 +0000
In-Reply-To: <20261221-b4-max17042-v1-1-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-1-90ae61a26cc5@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erik,

Thanks for your patch!

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The platform driver serves gauges that a multi-function device registers
> as a cell, such as the MAX77705's. Such a cell may have no interrupt,
> and max17042_probe() supports that: irq 0 means "no ALRT interrupt".
> But max17042_platform_probe() uses platform_get_irq(), which logs an
> error and returns -ENXIO when there is no interrupt, and
> max17042_probe() then passes that negative number to
> devm_request_threaded_irq():
>=20
> =C2=A0 max17042 max77705-battery.0.auto: error -ENXIO: IRQ index 0 not fo=
und
> =C2=A0 max17042 max77705-battery.0.auto: Failed to get IRQ
>=20
> This happens on a Samsung Galaxy Tab S7+, whose MAX77705 gauge is
> registered by simple-mfd-i2c without an interrupt. The gauge then works
> without alerts, as it should, after two misleading errors.
>=20
> Use platform_get_irq_optional(). Pass a probe deferral on, and treat any
> other error as no interrupt, as the I2C probe path does for a client
> without one.
>=20
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>=20
> Signed-off-by: Erik Peterson <emcp@enser.io>

Missing Fixes:

> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index e965659cd49a..71f2e82833fb 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -1608,7 +1608,11 @@ static int max17042_platform_probe(struct platform=
_device *pdev)
> =C2=A0=09device_set_of_node_from_dev(dev, dev->parent);
> =C2=A0
> =C2=A0=09id =3D platform_get_device_id(pdev);
> -=09irq =3D platform_get_irq(pdev, 0);
> +=09irq =3D platform_get_irq_optional(pdev, 0);
> +=09if (irq =3D=3D -EPROBE_DEFER)
> +=09=09return irq;
> +=09if (irq < 0)
> +=09=09irq =3D 0;

I think this should be something like the following instead:

    irq =3D platform_get_irq_optional(pdev, 0);
    if (irq =3D=3D -ENXIO)
        irq =3D 0;
    else if (irq < 0)
        return dev_err_probe ...

You still need to propagate errors other than ENXIO instead of
swallowing them. platform_get_irq_optional() returns -ENXIO when
no interrupt is present and other negative errors indicate real
failures, not just EPROBE_DEFER.


Cheers,
Andre'
