Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669609;
	b=Eqp0h0uIA9MM75RYtoJPkSPwBd3CABOQFw6ftrq6aYs2sqzajGUwFKGnBtQVb1aneQgv
	 /GGh6Tz/PU5T8ZLv3aNCuTHCtIsZrwfjYmWdcce0+HC2J2xxRCev9r2oQjUVvkN7s6AHW
	 EmvZIdY5G0DshELEtoGUM7N1GUkdfqsnSWtb0pEmMsPYV9GPzMVWikDsYdSx5kFlCNbZ3
	 IIJZUwDR+7WRsr2Aab0uMh1Hrn4/EW6XEaZRyDQ3oNEEX4H9SDfsQEuovqkJ1YKJuMfzI
	 YEWTR9MknlpTIB4t9eRdD8n6RmsUbgbi6Z7+Rcfwc8+xiHyLgzB+jNG6ID5dTIJfnwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kdaZoHnBIRTrfsyZERv1FmM60rEHcghBtFfUI3GXPE8=;
	b=JE/zFDs4AdNEvGF4/I1Am9eGlGRkZ5Sy95K3nOm459rIJPhP7dJnYIW2KCvV+kooBMpR
	 gO+6qTTaT3UBdC2xKr33tit2+wjXCSZ5AKeLA1ffzSwkZj8H5yM61c8eRPWmACPpHc8PR
	 qrmDbS958oXuYhzBcdVBpxPZPfRsLe8htbwi6DrTpl2AsGyZDBZlTtvDKg4AaDd15uzLy
	 IeiL5oRbuWz7eNVGNtcPvF/YzMoba/gpSGqyKqFCxgm9J00AWnFcmqjGQ8gE1wa60DmBQ
	 xMtIGZocPlkyjVY7HbXeLIKgS9b+r9/4jjklL+mnz4zX8wp7wCA3RNJE9YTDsnqTtwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbU6kyyX;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7091D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7091D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbU6kyyX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so5921945e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798669608; x=1799274408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kdaZoHnBIRTrfsyZERv1FmM60rEHcghBtFfUI3GXPE8=;
        b=XbU6kyyXMzjG1r0GGVVIqUs6WCBpAAhneUmPr1oswHyKsCKNmBEImvQt61ov+wxK7d
         2qoH045+wh3FSqTeybI8zmGksDySz7bVMiEuP5dKLEdlCaVV/shQzsrP5VJw25vs5Pj5
         ptHgiy71aDtT29yK/Wg5KVpXesp2xhJLGV55O10Lr/Ybggb/eDPbspa9Fwf/d9FNwBq4
         dc/3gXJk9zYsyitPslAPdLm9eccyh90lZ6JFfWdMoAG6cfBg7fLjBrschleA9PLbwZPE
         7xHfOjl+SiUan0CnOjAD5L0/2HObGSHFuAlY65fA994rRofTkY7fMcFTPSs08v36pz58
         eE+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669608; x=1799274408;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdaZoHnBIRTrfsyZERv1FmM60rEHcghBtFfUI3GXPE8=;
        b=lJBiyRsdvx4qwZa/HW8j4cId8D1rns+hTj5gaw1o2Ym+cjyHmWbNtpr4Nct6S7nmDv
         WhzE3IB18WjykPtTIhHKvt4M13lANNfP8t5waYK+cspMwy+tf9GqIXtr2Cfc1LvL0lZz
         g/lBNtzjBYldK79FCjy8OfA3ljNTxz9ugRtMESEjaCrk/P1inM3h8bGVotVVl83Giad+
         UlAqvLgCEGKF0l3jfyAIzVpTkCBn2IG37kqQVVkn3UGcQQJSgWNMuSpwee4wlT+7oaPT
         3x121XbkEAwSiNVdjy8MRHkgLxJAmp0tK7A9PNHRaW/jC+99saSvjA8Vj9ouDDepnq5E
         Gw0A==
X-Forwarded-Encrypted: i=1; AL+hErGbSbYqxaSwlloNa0c7KjFSo6zjU6UP+22RBwZyDS3lG0MXE+8+1L0dZS+GFOhareyEF/IzZKUAay69vpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhlwTkGBBS/a/Qx6qdNTir4NxETZTjF3U0UPMMMmIUUVu7t5qf
	U+xUwxTWgZlR3Akfk26sEJT5uQeln2oFPbDJF9FrIRmYIokR/FGeywFc
X-Gm-Gg: AZFdTZfUqKTOdfxr8HJg3lkeBOqie8jJXVEYQYhMHf3VpaoVGyufLmg1CEN+gkaDORf
	u06gBuUjisULyzJiZQH7q5/S90zAFkP9oGa9DlANQnb6JF/W+KfZO66E78bA2tlyPey/qPQHSqn
	owQD9JDmR3LCFJwcBQMmutAia5wyKM3k411ZR05RXvNGEorcor7wN3+wcN1tgVqy8Qp0S4istvQ
	Gh0DFXWvwTdNgwwbbJZfLi90lWd/oe/AvV5PCRAyHfbA7o4ZdpA/RleE3VKdvh2d30MlciW+2XB
	dPbxHO1iL35Rc00VrKQb57YDfDKT8JpKgHJQHRWyQNXK6fHDjyNQV6Hw8LS+RxmZlq5WL1pej//
	InO0vmIoP5NvMKkVJb5HMidj6Ah1HCbjLPlofZBEMGTER6OBCwUdadC4ToRzRhcrhu61UXJWUi3
	bDDVl8Ddzj626kz45/VNuO3oeErXQLfN+PMFOf65PrBnbKMf+tDFRBwkBM4ntOleH96iu+EXABk
	5dbn9y1RsSPf62LO22oNRfCrGjHZ5AAdWNIMpfq2xzb1iRsNRyStdUSr2LpuTBb4QXUnzLSIliQ
	LkbbfErhUO32Jn6ATFvqTmqcRXoblW10qJgsf6K83qj4S8Kea9KfhKd83RC8S0vfScC2PR4EVHI
	oB4J/Dk0/yFo=
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr402139795e9.4.1798669607566;
        Wed, 30 Dec 2026 14:26:47 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm876891175e9.14.2026.12.30.14.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:26:47 -0800 (PST)
Date: Wed, 30 Dec 2026 22:26:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Willy Tarreau <w@1wt.eu>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/5] tools/nolibc/strtox: finish the loop faster
 after an overflow
Message-ID: <20261230222646.7a5e3a43@pumpkin>
In-Reply-To: <20261230-nolibc-strtox-overflow-v2-5-5567bec69a72@weissschuh.net>
References: <20261230-nolibc-strtox-overflow-v2-0-5567bec69a72@weissschuh.net>
	<20261230-nolibc-strtox-overflow-v2-5-5567bec69a72@weissschuh.net>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 30 Dec 2026 17:35:30 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> After an overflow there is no point in doing further calculations and
> overflow checks.
>=20
> Skip the expensive part of the loop after overflows.

This seems pointless.
In effect you are optimising for the case when overflow happens by adding
extra code to the normal path.
If the performance of the overflow path actually mattered it would be
better use a separate scan through the valid digits.

David

>=20
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> ---
>  tools/include/nolibc/stdlib.h | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>=20
> diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
> index 2019093e38a3..6775d84dd962 100644
> --- a/tools/include/nolibc/stdlib.h
> +++ b/tools/include/nolibc/stdlib.h
> @@ -493,20 +493,28 @@ uintmax_t __strtox(const char *nptr, char **endptr,=
 int base, intmax_t lower_lim
>  			goto out;
> =20
>  		nptr++;
> +
> +		if (overflow)
> +			continue;
> +
>  		old_val =3D val;
> =20
>  		/*
>  		 * val * base >=3D 2^64 if the top 16 bits alone force it;
>  		 * the rest is caught by val < old_val
>  		 */
> -		if ((uint32_t)(val >> 48) * base >=3D (1U << 16))
> +		if ((uint32_t)(val >> 48) * base >=3D (1U << 16)) {
>  			overflow =3D 1;
> +			continue;
> +		}
> =20
>  		val *=3D base;
>  		val +=3D c;
> =20
> -		if (val > limit || val < old_val)
> +		if (val > limit || val < old_val) {
>  			overflow =3D 1;
> +			continue;
> +		}
>  	}
> =20
>  out:
>=20

