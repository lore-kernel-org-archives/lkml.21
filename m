Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928158;
	b=qBbuJmsYyVJBJawivthr9tTpOL7YL/LKnSD+e+ilaT7pUPBOWO1JSb5ZPPQtMIA8BXhv
	 jCH3c9duGdY6Op4ZanvFaAFWp4IRlRuRVRiP8ilvlSJeVL6D24VD4+jDvJuR6vV4LjWnO
	 Kbv4nrSeyGxvoUuh+4WG+fyUKZvovEwUyZMdE2gs3/NRhZKpiGMX8Ev4OYEQgGJmRVX+c
	 u461VZFroF0F/PwrLYBvEM4KrnXWM1sRi5xojsJnx58oHCLUIMGxiZyJPRqkD4+q5e9ow
	 OW8ErV0QQ2zllP4T4U2HZIYo29xMB2lZVJ4P1SHSC7Kop7CBR30DaL931zKxs17EG0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
	b=3iO9bvApSeE718zeAT6Y9bIdmD6fi93Mq/5lMYqUVQA2hmUUUsjhxSQvalLp8ixPE3YA
	 dbYFUvnMXhobQtaqaSaiAfk6XzgZ8CRJEczNqAHA1/Hv0AG8ZIRyOgn1Plp8piiJZc5i2
	 3/CTYXFJpi31pUDXCJXLpqGjmik5noogasTPrpu44uyIyVQxQq6/QLZWyt/gO1usn9R7H
	 z1xA3JuYNT04keTRUlDKf7p79cD1lnPl/dDzDHmXd5R8Wp0a2RZoR0RPjdfLkuUG7d5PC
	 RXD9pzY8etatKmuWAQIlWjDhc15Z+lrzdpPaicvlnH9pafgc/rYmS1XrpTKQJ80S1MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cf2oF3pu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7391606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7391606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cf2oF3pu
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso1089737eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:29:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928157; cv=none;
        d=google.com; s=arc-20260327;
        b=XjQKGNRWXG1iyylRGhXbN6Jydf+uKGHdyNbrrj2Bx0+QkVwYUV6DxbDe+RqvQkaZC5
         RaJAeMWcX6b9sE97t365rgxm7ah6nlrefgNec2q+4/MxwCtm5OQINfotvTstDSjpGs0f
         /ViYvKKGPAwF857aCBSj6XA25NlNb4mZ/bWbGUXDf9pA/7gzQ5nFKebCjHeM2EO3aj+r
         iBPXGB+pyKvjWo9A29VXvJH/c4tv/FwZ88JxI3dmx/zXqxsu7flUfDj+sykRqK5eONgq
         ePQHokuIH/f07G3Km/FY97HE5vjJHknYtRoUruS/C01LZQ5qlBhTB6lBVJCZRujaAEdW
         nKCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        fh=dq2u8Dmx9CB7tn7zsnreQMKnwCW12n3+wEPghl/gk80=;
        b=qZrJfohyux3gUkYqIY4arKaisJcSpxZBBerjDlGLIkZTZF9gLb/i7kZNeVfKvJW+aW
         2xT8W0xt1BLr3hbN9/DqmXOQB7WD2xyUv0/naZ6pMHnZfMJ77ZidkWs5LxFtbf89N1lq
         QRGMpUiGULKQTb9ImvZsensiq9Ex98vlH6jqEpGO9v6p/+BP979IRBE9yWyIdnGOXXZ5
         ynduqEOXEf12DWxFhwNb5z6LGF26qqaf4FFt4lqkXumAXz6KUhnkXaMWotzOj7Kbk1yg
         Z6NfDu+Z555E+zKro13z4XJY28WTHDh8v+RwCQ5jvTnUGZJsUJzbIvTgte0WY6unPQy0
         bxKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797928157; x=1798532957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        b=cf2oF3pudY+FsFP88i7q+22qE8KDnWRqntQAfPbSR1xfXLp716qXJ40OfLodT6C/lR
         LPagGgwhdGJTk6xbmQskyn6sN8qEw7/hi11dcHv8InV3cawkxccK9Pmn1Tc+DIQ2KeVG
         Or5ta1HmF40xYh1fZvHr+5dWj9cAG6h0/7bi1YaQt93BQxrMo2pzApEH0ptun7oes4S8
         W/z6gnvtEaywFUX0kTyvg1TE7id2x3CcKhCJym0zvGOo2Vg/y+6GpNP2PYWF5RQNseRV
         sWuy1uigl/vnFp+5bzE8SNJhNK3Qnff5rKt+0D4Q9gzXJWVsiWLoz5LOsWsFuoeIevBY
         rYig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928157; x=1798532957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5nnEO5RitmiD3R5sBHWDGf6fuxtxOpsRpWWKIJaSm8=;
        b=p1PyAFDpmrxKDMAiCQYLTi4HYbmWGiCsGy8HQVQrMFMo+RqYt29XQdQ03Obv3cQhcj
         2ZgR0Ll/mNcOKZ+SRDOpBKoNszDONzrdLFxfvUBUPJiBj20gTfZ42KmFpnHE0Sb8eA0X
         D3LPoiWcbAP5qGffyBtLac9JIZL4ZZj1Gmk7y5zIUPCqBoykktNyz/93NSmTc1IbkMVg
         11afQn5m8NM7zDCXXFfalEGK5i59loX9g3loqN81ty+ZpnAgqb2xwSlQkQFa9pB7yBrL
         3Uqlgc8r+j8uBplaUIETB+iWIRw9dxPxsb3QLVbue6T96Aw5q+My59FymzUF36w1ArBb
         GQRA==
X-Forwarded-Encrypted: i=1; AL+hErEvMcQj6QQhQmyM3PWmQDr5VJ/smBAURdzF5xnl11mYqFGjH0UeN//o5r3Y5y2QwAcQp00LEgzp4d+G5Mg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+oq6CXG6bgXNrvvxkaU0oDQ6ZWz2vVo/4iLgVjqT6oyE2GTjR
	yQtE0lV7i9uQauzUzbDWkb1TL/SFGg+o2G5t9+jSuD//REPU3E6pbFwLwHJIseFh8cwtFIAYhF9
	DrFJ1n+QDj2cSYV+A3zRZYKFKf4+486M=
X-Gm-Gg: AZFdTZcX2pabMD00kJtTi+W3J7quVOflKzYLIAwPmmWu/9Hp44RFINKr+jR4FMe5N3t
	P8F3qfOVUSFOhhShlnxv5WG8rj3EO94rilujyFf49tW+MyGy82iZwHBDJstQUBq2d/Sdy26B6ZY
	96djbZ/RqO69O9oc+a1y0gGlz7pFWSEnoowg89nZlkHCipRuiQObSAWWiAGVNeBunb2HRgfM+iJ
	g+YwX+mXhn2sFeZnKEPat9SI1nsU44zUX6Eq+7pBw0eGFtTtLH/ClJQSoZ8aJ0ksbKjgxDNFQfG
	3p/6nRkvLNljxHf3j9t8T/ji4vdI0SDQhGbiqjZFoe86kXHkK3dy/pJz36YJ4fQjvboiOca6Gpi
	cIUC4m4Sq1EpDmldBdEaEiWkxov9n23QMnEC0Fp5Whwed/d0D2rR27uRtrW/Rb9TV4bTxUtKwWx
	f/7PM1iLriHW137vfYH+OmdnJ2jKeGXxpTcU6aG2XsEcyleH8MvMM=
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id
 5a478bee46e88-38b180cdf07mr2003139eec.3.1797928156813; Tue, 22 Dec 2026
 00:29:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com> <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:29:04 +0200
X-Gm-Features: Aa3M54pPA7b-kP_av5gsT_WkkQeHHUESKTbJUd1MF4ZuERwa5biNs4cHlPAPxZM
Message-ID: <CAPVz0n0PNq6jQHxR0YtrpspwRAw610m__GkrTF0N7-225o07GQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] ARM: tegra: roth: Add panel reset GPIO and power supplies
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
4 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> Update the LG LH500WX1-SD03 panel node for the dedicated driver: describe
> the PH3 reset line from the NVIDIA downstream board file, hook up both
> vcc (1.8 V) and vdd (2.8 V) supplies, and drop regulator-always-on from
> vdd-2v8-display so it powers down with the panel.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index f48d5c37e848..dcae5bc66911 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -43,8 +43,11 @@ panel@0 {
>                                 compatible =3D "lg,lh500wx1-sd03";
>                                 reg =3D <0>;
>
> -                               power-supply =3D <&vdd_lcd>;
> +                               vcc-supply =3D <&vdd_lcd>;
> +                               vdd-supply =3D <&vdd_2v8_display>;
> +
>                                 backlight =3D <&backlight>;
> +                               reset-gpios =3D <&gpio TEGRA_GPIO(H, 3) G=
PIO_ACTIVE_LOW>;
>                         };
>                 };
>         };
> @@ -876,12 +879,10 @@ smps10_out2 {
>                                                 regulator-boot-on;
>                                         };
>
> -                                       ldo2 {
> +                                       vdd_2v8_display: ldo2 {
>                                                 regulator-name =3D "vdd-2=
v8-display";
>                                                 regulator-min-microvolt =
=3D <2800000>;
>                                                 regulator-max-microvolt =
=3D <2800000>;
> -                                               regulator-always-on;
> -                                               regulator-boot-on;
>                                         };
>
>                                         vdd_1v2_ap: ldo3 {
>
> --
> 2.56.1
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
