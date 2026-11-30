Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032317;
	b=sowGo9afrL9ALPV523lhpseXazr3u+I7xMVLoA62DCN5D4/4PEsRN61KQvbywpw20e5M
	 ei3wllPapyuVGQAaDd/XtCXqqlQOp6aiuV+/kQX8m5LHhxcV1VKn75IXosHI5Nu/Nl13Y
	 msv9hOfwHECfRZmK2q3SzGl6jjC56hM5nuNgs48pGYhRrk7DoR7kXLlGE28ySoxSZFFqA
	 m6TUL5ci6g8cm5eTuPQeRgPVyQX9B62OdF8aURTEyb9FKZMIZHqAz2VyU9zl7bmgOkV21
	 NJiceWMwC5gSYKN56U8i8o/a99KSqrw1RitonHLjHElMGQ/qCppDPbFtVBJ4AAaREHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:To:References:In-Reply-To;
	bh=TYwsYl0jzPqcd0twSuiLSZhlpvSargcAOjkAcUbQTY4=;
	b=P2Rj1micVlBPQ3O62Y7J39CqToLj9idO/OrIbHcnnOTCSRyh+JXxsdUynGqH6wxjq3D8
	 dpWC6MXt6ttw1gMeEltENZGacmprC6bp07sgz0uUbYSxbyFvOZq1dxUNKhotHTbRAqO5Z
	 r507wTEiv/AY4hxcXKbBRy70a2livgJUS5XiRlImwh8tVaBtUL74K7WhzqEDgI7E1bm1Z
	 Ne5LKFQwBz35/0HXnP/Yz1uJ4Iw1nnAz+sq+MraVST2MiFE0EHlA3PIptlW/21xNxXcq5
	 GwaJ9NRj82ZO1okr/vE0/9ojrdSYL+8aayZL1czco7dhPyz3iGbDnXTipNxwwuw9z8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="t1X1Rf/O";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A1560A2608
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A1560A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t1X1Rf/O
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so59897085e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796032315; x=1796637115; darn=vger.kernel.org;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYwsYl0jzPqcd0twSuiLSZhlpvSargcAOjkAcUbQTY4=;
        b=t1X1Rf/Of7mbMTTEta1OsaYZarklVhYTF4rDwBYCq+gb01H4UveA1Vau+5plxk8wm2
         wlDAsSqOFFQIl9bihqze1PPqiD58aACEtvXUlDTx2rdLhS6HaEk5LYB6VQ5rGNzXm3hY
         9a5+ksHpDeEyapjQDxn+Lye43pDgOJAbWyB+3L9FyyyvnIMf94FSqghYVJaL2kA3ddU2
         fI9t6X88dSBBwwB2FEox//0+ctLO6lBPflvIcGBP19rLvQo2yDiluQuOeGaoSJEldSl1
         /VeAzNc20+QH6xBCQra1HKKrZCVqChZhVd4kl4wsFK3TOF6dE9MFMm58fzxf9/SinPgB
         WgoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032315; x=1796637115;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYwsYl0jzPqcd0twSuiLSZhlpvSargcAOjkAcUbQTY4=;
        b=i6sKFa4l8s3WSlaAl5UXIkeY/veNGokui30KNEOqKUaHSqUehRyLyjufVnth5TUKYa
         3QNJofdCXGqLwVPiBvBiRJQ8bURLAt95zgWbqsE63vZi4YdlOegLdK2IWylSV3AruYhG
         +IKjJiMQUSZzv8e/DIm+cudFhvAKInDMiPHPYqCwUpOIz9ooSph4D93Pw2z6mx63BePa
         DUoqw8kT0R5e47MpQ5BbJfq2bCK0tx8TBz8XJ2EGtA6EDAw8QA7x+GE1PMOw0KS2QmcL
         XeZY8p/fvfBItgNHE9MRYUMIBOq9khF1pvw929snVu5E5Y5S/SCjc5y9dpnwYs1AYXO5
         eUNg==
X-Forwarded-Encrypted: i=1; AL+hErFmc6G32dyaxTuh5eEkJvUrpuyfVljzonJNEQItlTW/CteKtqEk8f03xWkwT/u+0UtZGC6RwDxVyBU3Pj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FA0le95seXzAsxblhApHb1/cnXAO6QOIxtuI4spIaooGqLJ30
	0Zsz7p4CW/i9JrL4+ENS90/mxFxF9VwNoe7x4gq+DLr8Z2+XZN4vO9wyBjl/wE3qs1g=
X-Gm-Gg: AZFdTZff/8D2xDiH0NbSxVLRkmAqS3qwKEvbnNGahRnoDefijwm3xQCi2pn9Ao6Ig0+
	GTBVWx7nHjcLXhFpcLM6De5wMaE8zZKsvEEgEyfVl0AJ1KCrPblblgxYx5jtceSmDwTS2SSVWRN
	TGFYe4q/XLojvbem89BnXW/q1yxX0T1GKM3xv4UsATKQDS6+nLldpeHGS5s/ZtD7hhc8gk93O3E
	xSgMOxyzz/jdIiLjs8pfPZ5KiFxwMUwWpzeTBrGKoEaWWAwc8v1m8ZMdxx3+c5C8vYIspV/3fAI
	ZKDzISkRAtyK1N088RUpWu1jDNoLTfxujeiqonRDQxJ7judVRBIFvJg73z6j5w/s3e1/W2+qNl8
	aymlScFSsi+cFiWdAtrzu8vsMn1teoUbUgSXYkgjthQt5+BqPaldYqZwQnlcdyi8IHmziBbKdyL
	dF8vsyr3nWnYGetwiWFCEwoV1XsQx3tN+qjYaKSkJEA68PMMzjID9LH/qM3nb4M1ntUIUSAAB2s
	zSc/G7NgeL+J7Ov/Z4WRawg9RXho+H+OI/fXuuPYGebZrFWL4DUz5C50ISxbYoap7tk1UNREmtg
	KEeLHaPSFiUeqz2fqA+JhX7gyt/7YA==
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bb887e220emr657138075e9.2.1796032315242;
        Mon, 30 Nov 2026 01:51:55 -0800 (PST)
Received: from localhost ([2a01:11:8f11:bb70:17d2:d825:e2b8:2e8f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm581122105e9.2.2026.11.30.01.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:51:54 -0800 (PST)
From: Rui Miguel Silva <rui.silva@linaro.org>
X-Google-Original-From: "Rui Miguel Silva" <rui.silva@linaro.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 09:51:54 +0000
Message-Id: <DN8GBIMO8WM9.Z1KCPU00354G@linaro.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 <greybus-dev@lists.linaro.org>, <linux-staging@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] staging: greybus: light: use sysfs_emit() in show
 callbacks
To: "Vaskar Kafle" <vaskkaphle@gmail.com>, "Rui Miguel Silva"
 <rmfrfs@gmail.com>, "Johan Hovold" <johan@kernel.org>, "Alex Elder"
 <elder@kernel.org>
References: <179592911275.2222.17091269596651467903@gmail.com>
In-Reply-To: <179592911275.2222.17091269596651467903@gmail.com>

Hi Vaskar,
On Sun Nov 29, 2026 at 5:11 AM WET, Vaskar Kafle wrote:

> The sysfs show() callbacks in the greybus lights driver format their
> output into the page buffer with sprintf(). Use sysfs_emit() instead,
> which is the preferred helper for sysfs show() callbacks as it checks
> the buffer bounds.
>
> This aligns the lights driver with the other greybus staging drivers
> (gbphy.c, loopback.c, audio_manager_module.c) that already use
> sysfs_emit(). No functional change intended.
>
> Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>

Please look at the archives [0], this change was already
submitted several times and dropped.

The sprintf is ok in here.

Thanks.
Cheers,
    Rui

[0]: https://lore.kernel.org/all/?q=3Dgreybus:%20light:%20sysfs_emit

> ---
>  drivers/staging/greybus/light.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/staging/greybus/light.c b/drivers/staging/greybus/li=
ght.c
> index cab02b5d..2689f9a7 100644
> --- a/drivers/staging/greybus/light.c
> +++ b/drivers/staging/greybus/light.c
> @@ -173,7 +173,7 @@ static ssize_t fade_##__dir##_show(struct device *dev=
,			\
>  	struct led_classdev *cdev =3D dev_get_drvdata(dev);		\
>  	struct gb_channel *channel =3D get_channel_from_cdev(cdev);	\
>  									\
> -	return sprintf(buf, "%u\n", channel->fade_##__dir);		\
> +	return sysfs_emit(buf, "%u\n", channel->fade_##__dir);		\
>  }									\
>  									\
>  static ssize_t fade_##__dir##_store(struct device *dev,			\
> @@ -220,7 +220,7 @@ static ssize_t color_show(struct device *dev, struct =
device_attribute *attr,
>  	struct led_classdev *cdev =3D dev_get_drvdata(dev);
>  	struct gb_channel *channel =3D get_channel_from_cdev(cdev);
> =20
> -	return sprintf(buf, "0x%08x\n", channel->color);
> +	return sysfs_emit(buf, "0x%08x\n", channel->color);
>  }
> =20
>  static ssize_t color_store(struct device *dev, struct device_attribute *=
attr,
> --=20
> 2.47.3



