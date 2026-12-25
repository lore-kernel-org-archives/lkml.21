Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798196096;
	b=edlxxqFgAR5t/0rD4IL0DYDLk8ytiHPNVf/2TtCnKvv5rLRBcEDbu0Nz6fZVot9p0L0a
	 83Rd5DMINfVf+9OD+0Dn/QcBME54+vjHttwRcpXNak8k2HocblM9NPqV6Mj9qFJk9BMG1
	 5zwrHGOVQausyjX52LyoMDU0aRSBo03xIkst7C1/SyD6pmkUDwEt8d357s4e1AqdSxPkz
	 7ky/Epsdpgglxqh+a5CHw25YYgwgO3ORgDElvVOiTg297MP/wpJyMmQ51BQjDgnws0US7
	 806mE/nE3qiDsB1IWGz/JtT5cHXee0nCTmQSlHjOhsHrrfHdZ6X2D1yCC/N4t9/lyIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
	b=iNAhuFH0CpspnLVNpVqyAezJTnFJdJvGJPoguxhvO/1KHznzZtGEp+jIIlw0h7shNtEZ
	 9+qiImmrF654eiLVYDi/1eGkpskD/9FHrUQb+kHhHpmz4X/6ZONztfkiBn27rb+i83bjw
	 w2kd4THM8m6u9AhZPWkNGdN4Q73Ihae9+/34oRKbjzW5kLLwWje45lz5qS7jCveBG/+gD
	 CiKs8p26f8Ir1XryJqnrK3RRJYXPYlhO8LtCYXHXd7nB4st9S76Etduh6ymAa851deH8C
	 Y2+CPqTGzCi5S+M96TcDyqL6Yp6l/BDngA52YSeHvwR/bKlehg6BhNWzKojTxqoP/UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv6Gt8EC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699F8606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv6Gt8EC
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso7136747eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:54:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196095; cv=none;
        d=google.com; s=arc-20260327;
        b=Oo/JErwwNGgdrAZdWBfw+4bdfndPDiG0XZ4Q5lZvF929OXJgHR5Oq48yxPGOgB2tyV
         W4poFfe/13JUWW7//5D28+RkcCtVjZ7PoJg90WMjdtOFSrXgLxU2j2+BVby83hezY84P
         hKpeAS/BG96lHBU2IBgdvYaiVaFPM6Xz/2y2SjqHQQqmDZcH1hHMpM0FboTR6Y+ZUm+o
         0PyA8s5NludNgmAiDcjcD8/EGsVwkDXSiEBi8X2X5ayhmQRJop3PxSFnHr+hqFP45N6J
         19iE6gye0yJjlxVtFAGAZMXDQtOQl2FF6rhYK5kS2S+v0xTxAcFPi0yh8UwJ4+cXi30R
         RNkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        fh=slMrzNfVTDErNgvOrvktWxn5G3wpD/APVsEOqljlmyo=;
        b=H6licGjMQe5WVeAX9XjcRXCeatr/2bZV+D6euasZq78h8vFBl5v+Ukz2JyjOiI3sm0
         Lbi3qt3CSKJrXPnXnNjJ8qDGBYi/RmlFwc4OhS8xWcSGfp/BrETvouRzypMmoB1J/Bpa
         mXfHokClVlDGQ00EiJRVLyW3h2xbvmuySWpjpxocFVaJ+9XaaWJmoQifBKsDLuGouixL
         xtF+tNmpJy0oOrAL5XYRWcyKUnhu9OPclD8D9YOY9qY2qjyaNQhuXWKkqAsrSWSCbyjo
         PYm7gKpew02BBaZU49OZG/Xl0GoQlcWXkG3VQoXUNEFTWiN95tL3Fu8i+CAhjvCkNLy1
         YxKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196095; x=1798800895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        b=Uv6Gt8EC+Hhaf4TmsgLgCUWeSCRY79VnzhS6IqcV6xpkpNbitzSWKEPHM8U2Jdkh+D
         zOqaYJhVWXHAJYRwl4vD9znU6liWra5aCmYrKpETJyDjrPDHzdzJDAzsjk+Kz0LfhEsR
         8DG5FsdRr65ClWOL33BhVK4NXu9+53yAToj9Po/gvtmr5GLLy3slHrjT/8Vetaty1/xC
         z1uThQwhfGobfzwUiufC3FNAr+L0AFR+ce1hYLKXaMchcBbdyyR5vL8Gv9KtiukT1Gc+
         Wi9VDbU5Zq81lfhNC21dWd/d1wss98ds2dKJaohWV3oVvd3BSLKbBxEI0UuQD1uz53uf
         VyfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196095; x=1798800895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        b=TsAX1SXZJxeJKri13kUoSwcNB+dPRA5uSiVuBxDlRgnzXXJG7NItlpw2JfhAJycKY7
         OflqlYpXrZjd9V2L21xXAtbae74cVgdU3BXdMGLTMWZBme0diHRzsSOFbd58eqZIhkF+
         FiSMW9zLIaKMBDGjSyjUbecfRxRC2CTNArp/5QGPa5wJHWL+lNNa1fJ64I3UZGJ5wu8W
         gZMitdwyMU3WH5RNg6LWRsumrYpNMd2MIXSCfOQ0eLp0oUiENggYBwNpUkxlsAcXecms
         iSkzZstdHOxlTmIkL4mVg4L5sWW0MLyMxyiKu1+FYoJt3AynkpiNOawHoCVjXl+RxOWG
         3TCA==
X-Forwarded-Encrypted: i=1; AL+hErG4n5m1iwhqVrPgbYEh4ligN3xHLraoWC/GqEPDFz2ms0hkfOzBOwRBxPSpZtFn/U8+VrQpgGV9YjuCACM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFoUdvieGN+ppn4DIIT432bEU6b8cUbuultRaGO/Jbe7pNGyep
	nx/ydR4XzgOB+5meOxQ5nt0m8Fh9LrDOFKYK1i2nwWCb6uC8Ena7CchX7FwDN3TG7hJFwn+HZlZ
	TxYNLnJY/wvNOYHpwqljoRDMrH3vSmTw=
X-Gm-Gg: AZFdTZdBKh7JRbFRpdnecqxbWUi3KoK9XHEqWibrxKdPyZZG80xt7ato5CdNrKNFPBx
	HBRM4OO261y5aiLBFXVZgRtruU15s44DB6aah2GWYeeL83ZZgyGOv4cIgelC0OZdAsI2dvE+8FC
	4NFbagO+ybxWeyFdjb3RpSxxBZCJJXMeG7m8ezHC+4r9Mb/W9536vrBuHhx99tPDwFN3feaUIhN
	FsvtdTZYUxLOMA7l349ykb8j78rU8C7IyuGdsumWl5NLSSAlCToXJ48+pSOYH3H0d4BFzV83Na+
	II3VMHE0aEHuJPEs2YMDn/rg0m0KJW3nN7MkG1xjfXLFtWsxmEzflh7Xayk86ZnltaGVZ14JL6j
	1Z8P7vjpWlsV4j41gkjZdu0uEhaXMlY5mXndeMf11TyQ+thZCKHKNgj8uMO6g2cPQwBtLpQ1uQi
	vDayhYAKMEZuEvEwbcZNZA5Wwc7aC3mLhTekvA64OK7CygtrqTXd8=
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id
 5a478bee46e88-38b142e5dacmr17023553eec.0.1798196095449; Fri, 25 Dec 2026
 02:54:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102310.1983759-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102310.1983759-1-luciano@lucianonery.dev>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 25 Dec 2026 12:54:44 +0200
X-Gm-Features: Aa3M54pumCjjgbu-58Mfho4v73ws0za3H-EHpnWRAdLIOa3znnPhxX-XvrV2Geg
Message-ID: <CAPVz0n3u-csFs8weieONaJn6ZQEOY1dRvBuDBCePS41U_DmASw@mail.gmail.com>
Subject: Re: [PATCH] Input: isa1200 - accept a missing "pwms" property
To: Luciano Nery <luciano@lucianonery.dev>
Cc: dmitry.torokhov@gmail.com, linusw@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 24 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 12:2=
3 Luciano Nery <luciano@lucianonery.dev> =D0=BF=D0=B8=D1=88=D0=B5:
>
> The binding allows a device that has a clock and "imagis,period-ns"
> instead of a PWM, and ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts describe the chip that way. The driver
> handles this case by treating -ENODEV and -EINVAL from devm_pwm_get() as
> "no PWM", but on a device tree node without "pwms" the PWM core returns
> -ENOENT, so probe fails whenever CONFIG_PWM is enabled:
>
>   isa1200 0-0049: error -2: getting PWM
>
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on.
>
> Treat -ENOENT as "no PWM" as well.
>
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Sonnet 5.6 subagents.
>
> Tested in QEMU with i2c-stub and a device tree node that has a clock and
> no "pwms": the driver fails to probe without this change, and binds and
> registers its input device with it. Not tested on real hardware.
>
> Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> ---
> pls dont judge me for the AI, I already got another model, but I didn't
> want to throw away the limits we got for Christmas and already had
>

Hilarious, this made my day.

>  drivers/input/misc/isa1200.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/input/misc/isa1200.c b/drivers/input/misc/isa1200.c
> index 8885c13c57d5..5d1477acdc60 100644
> --- a/drivers/input/misc/isa1200.c
> +++ b/drivers/input/misc/isa1200.c
> @@ -314,7 +314,7 @@ static int isa1200_of_probe(struct i2c_client *client=
)
>         isa->pwm =3D devm_pwm_get(dev, NULL);
>         if (IS_ERR(isa->pwm)) {
>                 err =3D PTR_ERR(isa->pwm);
> -               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
> +               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL || err =3D=
=3D -ENOENT)

This seems to be valid, your model did good. Pls apply Linus's
comment, with that

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>

>                         isa->pwm =3D NULL;
>                 else
>                         return dev_err_probe(dev, err, "getting PWM\n");
>
> base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
> --
> 2.47.3
>
