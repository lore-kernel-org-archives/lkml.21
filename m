Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033701;
	b=XoCecemKIurE/Nt9i9PQFIYTcR5vbj4aTEnXp1cjoD1eTB0MTuO+c3kJecEylLjd1Lse
	 DTUUkhzr+LjW9pnja6MQyfsoLgeFFdCxXKVNihR4h2a93XS7Ij+L6rECxVeVRMPOWEeeZ
	 +e4ZVJ/gkFraRhWvENrSEdVdpm1qVttz7eNToLqZv/niDllsNch24DwA+RDsUHQaXZLrb
	 3ckbI47XXmO1867Z7r0/KJ//frpbUtaLj0IBasv+VffwN61kW9zHSt4GRZU1xnkRz+Az0
	 m5IHpnwjsvG6QIlabBzLYLRWWNZMU/8yEQm1uz3H9g4V06abxsVR+11KiSlST/xRbRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
	b=BMsPYLxQi9NQhrElnJfdAHShb0+rb9UWX4JjbiwD97Ze55mJHP7qRfYR2t9Jqif7Kr/s
	 ZHjTak8aMLWXov4/QytCTvAqbR0A22rO3b4rOkcPhPt4YsyATB4/RnG9otq3oerL65u0c
	 kzmyLy13IlUlhB56m70zjIaL23/7pcxVmifWvi1PG8eqJ6uTTl5yKjzc6HCSfL5S94y9Y
	 mJ7nzPwWqcDrGFni8nFDcIJ4Oo+1WRJ2eGASCfbLk8m+Q5KE5D1Bu+iBBeReKlMzVX3tg
	 LwiEByg7AUQ4iq/vnnAAJGPAGd2P90zSvqAEMaxvGzeUg4TvVIS/UQhgBOIDVKt9kOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoMMbugF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58F4606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoMMbugF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so5941595f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:15:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033699; cv=none;
        d=google.com; s=arc-20260327;
        b=sQ64218BlmhWfq//l2HTo745c4BJeIfC3ImlGbLuAoLn3HtPSYn6sk4F1ih0o+tLn7
         GL3fsni4rRtJ0L4q+HQE5h1fQOgH5bysZMIljwL4DkIrpSSBGkSE4EjkuP3b3LQ10raN
         GnXCyl23Ae2av87tXGH8M4MIJeJ213K9sTKhwIrC5f5i1JPVJEjp3mg+St8jZSEeU4r6
         +JlxYIBP4Bczb8l1JIaxEMOPzChc7aJEZdy56q6tPmlof7Iypd6qXy+PdzN5gMQLAr/2
         7mDbtGO2t+YKo1qPl9y5rjd1OpR0/ZlZucLQHgAYb3VYfyh6jJ0iJW5e0J6LmXttqc4X
         290w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        fh=hqZbryIlTJmawg3yxiNjG6+zAqgUaQqPjUau+nTrvc0=;
        b=aS+pk7ls0TAE6y7jicxvmU0urf93qmDvji7z8DSqUzvqvQmqJQQ2PfrayHQ9zNkrLU
         Vk8n/TmBLDzKuTi7/zXZHOsQC1JM0uOTrwGAxT2Kinym7Bhsumr+GAh997bUy039HSZl
         w+qEYllYcsWzdHqfnEhJUbmSwQTXKOEqNj/9XrVkT21N4vcJ8d9doLeUlACVRFy2AcH7
         od3w2W3BP/b+PDAR0oKX5G2lH4jZDCxpqlvlN6Whbd3QK6Tv7veJH4Q2Cm7AbnuG4iU0
         fv7+KqqIdWLzRwt+LR/aiPtmZCJAmqcBiiXIEHIiLqENEmN0O3rJvYOfT9HFl3Lf0R0k
         rw+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796033699; x=1796638499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        b=qoMMbugFwcM/Y+K5J52BXYXKkRdYtkILJ/tSJlafeB7VdVf+e7sG6nAn52rHe2RDY2
         2Mp5zdRuRtc/xElZ+Y9nesQ8grx1ikIJV/aE5/9WxUyKhxLAWJ9CfyLRqFigy7Z9Z0np
         FLW1pBZ5a6PfUIi1mNe2JNU7reiRc6bcGEyWhFXY81/9WchYxfR9EnUw0aVhHc9MGpV5
         aFHXj6oOGYjjnx6GO5k+vUXzPUE7VmHKkLUKtzOzV+0LbGCICIEI2GuSGDqEmmHCdHMr
         2DkgZIvGj2WENR9jJN/qDtS0Vb00bMGTQ5TtryF145yONz0vMWS3saWP2dbMxl7B0SS+
         qZTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033699; x=1796638499;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        b=wS8wPhGnewf/6TZ2Xgjymq2x1qqVxtREwtHHDVb4wHUsHq/wd5AEhwfKe7cENEJPJo
         c9wFB2ttL+OVjULfLWYGkPfuYJRPdyXDEnz4FnqpaeWxLdpw7NDYo6ijjh0Pr/WzPJsg
         4WcwGQvN04nV6sw5JtyL9QRXvcxK1thbOQVZ6Rf4Ws2tF6ZRoKlJTS3N7e1CNH2W+1vs
         EH6FOJbUKBgVwgzairSzf/BHLD7mtnmdBZOHqhWkEejQ/q3sMsHy1UuNXcwIW2BiWZTD
         Kq73lHB01OCV3aYFK3fSQTw07UTWOKoSM/137R2GXkjCLaBQlMhLDc6V+XsnLoO42cO2
         pU3w==
X-Forwarded-Encrypted: i=1; AL+hErGt2lfaBA/Ai9PVB6CzWWJdpGsKDcIQyD3SjmoY89+7QMwfWhVXxz/FIaGHZ2MTnpzfUPX6vol7ryKwm4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fKoUCul5jF4gAUfHZZqUdPm1Cye5pQHkrp/KROmlyInb4Berj
	pRk3yXrXq34e8MKsMOymSgv1aAevN+pXC5ll+bLGC0OSZ3wyFw4cBWUokmOYpJQDPl1eZgG7q7R
	787sC6zaOYh9/HwrJKKU6VTBk58+UrDk=
X-Gm-Gg: AZFdTZcFjvzjs+A5HTQFIwSTsAjiovqVfrZ4NxFKuNfYh2SXdJswi+NC1JeQSh/d7HW
	F1/1vSLoLkfGEmUtXjSLOPQHLSWMJzDB/lOD70QpNopeX1W95Xy6tD+sppQ8wytQ27Oqeg+LB/6
	ugL5eXO9RwQds1M4rTD8jt/NP1l0zmYSgPGf4W5fcWiTemBEQDSHGWBSg0xwuRM8FhPZYK2cHqh
	cIrznrz/3ztQzcgdz79SQuD99jDnXCP9U3uVYPL9/RPJ7Ol0lfR7e+EitueuBBV21zkglaTlzvv
	PsMaNEvc25fBDJcCZ6Z5OAk5RONEW352LhhXmUiQWG2DxzWsWmeeBRv48sCUTjBC8KEpR926cGR
	8k48gH+OyzplItlL2UPxTzm99MG6xBNKq3AAV77xpMKruZ05cZ3R6+5VM/p+m
X-Received: by 2002:a05:6000:26c1:b0:48e:5e20:1371 with SMTP id
 ffacd0b85a97d-4abacfea2c9mr68086921f8f.4.1796033698970; Mon, 30 Nov 2026
 02:14:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-0-029071f417d5@gmail.com>
 <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-4-029071f417d5@gmail.com>
 <179603185159.2236070.38743708349831159.b4-review@b4>
In-Reply-To: <179603185159.2236070.38743708349831159.b4-review@b4>
From: GaryWang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 18:14:47 +0800
X-Gm-Features: Aa3M54o7cX1aYJB-7EqTW-6hw4ALjnT-hm4tXgsNqwvD1b8PZ_Hs7iBlZ9w5V_U
Message-ID: <CANYHO6r1VNVbiu-oRgr78CB5UgBkyiWOFzKeK6PzfkwsGCbC-A@mail.gmail.com>
Subject: Re: [PATCH v4 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD
 GPIO OUT not function mode
To: Thomas Richard <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:44=E2=80=AFPM Thomas Richard
<thomas.richard@bootlin.com> wrote:
>
> > The CPLD I2C pin mode setting through pinmux-select is not correct.
> > Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.
> >
> > Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
> > i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
> > with `modes` to prevent the value of `mode` from being 0.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP b=
oards")
> > Signed-off-by: Gary Wang <is0124@gmail.com>
> >
> > diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctr=
l-upboard.c
> > index b9af6dd93c34..bcd2dae9969f 100644
> > --- a/drivers/pinctrl/pinctrl-upboard.c
> > +++ b/drivers/pinctrl/pinctrl-upboard.c
> > @@ -289,8 +289,8 @@ static const unsigned int upboard_up_adc0_pins[] =
=3D {
> >
> >  static const struct upboard_pingroup upboard_up_pin_groups[] =3D {
> >       UPBOARD_PINGROUP("uart1_grp", upboard_up_uart1_pins, &upboard_up_=
uart1_modes[0]),
> > -     UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > -     UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > +     UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MO=
DE_FUNCTION),
> > +     UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MO=
DE_FUNCTION),
> >       UPBOARD_PINGROUP("spi2_grp", upboard_up_spi2_pins, &upboard_up_sp=
i2_modes[0]),
> >       UPBOARD_PINGROUP("i2s0_grp", upboard_up_i2s0_pins, &upboard_up_i2=
s0_modes[0]),
> >       UPBOARD_PINGROUP("pwm0_grp", upboard_up_pwm0_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > @@ -710,7 +710,8 @@ static int upboard_pinctrl_set_mux(struct pinctrl_d=
ev *pctldev, unsigned int fun
> >               return -EINVAL;
> >
> >       for (i =3D 0; i < grp->grp.npins; i++) {
> > -             mode =3D upgroups[group_selector].mode ?: upgroups[group_=
selector].modes[i];
> > +             mode =3D upgroups[group_selector].modes ? upgroups[group_=
selector].modes[i] :
> > +             upgroups[group_selector].mode;
>
> Not readable, can you use a if statement instead please.
Ok, use if statement for readable.
>
> --
> Best Regards,
> Thomas Richard
>
