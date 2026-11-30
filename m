Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062574;
	b=EKrJizkCwPMWzy0NLzzmhGsvL/kzFEih2DXRu9o+cx3EJVApKjNQZgAgu80sOM4H2DEy
	 CeJdUsmiKO0WIjcHzXDnyPjNswKLmmWWz1VgvtF2HPO/I47p+qcUX2qq8tEzOZD2doTum
	 7Z3vEhdt3IU9uKkIl6UnzLoyyCwReueMNI97e19MNt+Ld5O/1wQR//4J0PdRWvAxZFOLN
	 ABcQxxlS/XA/TOKTmJeA/ySrfx93BIAiJ9Vk1E2nRLNBbz44tZPG5z6O+hticKs4tvf3G
	 Ufe3RnXUnHzDLNNG4DA7BEGHzuTd03/OnOwf9P9LpmlOo7xQBg3rdK/t+GMRmjOMLAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
	b=fP5Mf1uFHuFSb3NOTqBMQXC9Bp3efgfAiTD17pnEYYNJ+VnwXfNoknBu9IHYqEIXqcA6
	 BfiWuW/6dhpWhbo6ZNJh4g+10BuNxIvrEK/PV3db+y7OZkWPAp0qyLwptiu070g3I5jZk
	 zqWxWwX/NMv3wQNYddRPZDT0MXRjiIHtVUrxraNqkpGNKK/iCIE1jPzqH/v3hh8xNBlzY
	 K265hhkO4ougqC04WbR1mHlb7m7O9X9YU5bc5dSp2cvw5zbEu1Rgu3h9DJ2A3E1YvkdgM
	 r6PAYvvmhjBy+OCbD5wky2pMqPewtmMeYqrNlNVgbdfZY4bgdClfBdgFFY20CJPn+cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bi5aKpJ+;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA65606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA65606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bi5aKpJ+
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so54215745e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062573; x=1796667373; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
        b=bi5aKpJ+ZiGJPceAuNVAyG3JVP3Ap2RML8Vet4cE26rHDJr9NbEN7D7H2flT75Q0fA
         T2Kp9TYskxbqKoktJRHmySpxv5h7epqaxl3WpJwrztP3+zGHYmUMmQB7dn8ITX1e4g4N
         daqpTW095bePVNLTzZkIIPeWygJwJ6aQ3ZoSVgnvXnZzS70Be1+Suv6Q7set+96Krsf9
         9Yk7l0cBePoHc0vG5SskpqLg9li2c2RQ9B8y/A11q5s4eqCJh2xnGf0wpVHblVKn13Q3
         fRfnnAsmiObkSoKbpoK3/xYRc1JwtkowbU6L7UZbG/edXyy4Mg6pIHNh0gz5oRq4yGL1
         9ZlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062573; x=1796667373;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKirzpfb+bnm7sypjrZ2tdHlflN1SCtV/UoHo8bBXwI=;
        b=a65jyzrrDfdSfJvtqny8XropTCnP9QKLdgUdcZbrYmwXfLQ1C2sfPD1gic9eO+HS6A
         hPGP1RHiU7sWGp9XUVxrV9LKAcdhEdIt/LSYV1MdU96v8upeoolKEMqZDuYVNbNJd0UQ
         OL/bX2KCc00poSEvanssvIXeIvvmX4HxUfRQv80Pr9Z0PmuY9jOFZB7PjUvjtO2igjWU
         siI4HlzMTWolJq1tpop2opkIqeafMSzxcXY+Z8LxI7NsjDAwISlfQ119MzYZ7s50HesA
         C9PXnJTmaw7pYDDC0xpFFFxhMHByc+zwY3QuByI4wWXD5YGXL4jnRJY/CeJu+Pimo5Cr
         qTeg==
X-Forwarded-Encrypted: i=1; AL+hErGrZgBIuNDnO+dPW/RydbTX1ZuYE8SEtrnNRg/EdHqEj8PKV85EJK7R0sTU3h9xZ+Rx7Fs7JbV52EylTYQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zn58m3GykN33ITDJ5YXS8zHOPiRVg+RpYykKDD7hbvhVJ4MbR
	rUah9AWBcP+/A8QaS8fSE8W8uU9A0taW2+4SSPKGw76mhdCQOZIphTN4
X-Gm-Gg: AZFdTZcONBFSQIwJgDY1Lhg97do32RHAcbl2wsB6OeZpZDWHayLcRjuevYUfXTtawHY
	pLHWKjmePjy5VxoDfE7bbVo7DID9AiByrHE9PTqfCWZ21CgzoVlv2bywLQr2T+XbTpjBvoXzW93
	PP6uGLWKJdzqoax69D80m/SpA7sh4B9EdmD5S3BOWd0vYE6hTNQJzfCHj7Pn/t9uWFKinTSWy6z
	VKsORA+5pcnBl5GJZqrtUnH5YDpo8r7/T5UyNbA/HLaOn1qkp00BaiZGebhLtMP9EV6A8KoAfmX
	D8P46Rr5mPHLyNIE7idytYnvZUtuWCjhI/3wrIxnZCJulKiAyUtW1L2FaZFXYBnrcF0RKGmvLgq
	TkQPlFsFOvfkDRgyM46pn9kGs2NmytBcGcUbDSdnzIy8I0387aKo99BojPGcFL/64fAQ/ZufyVx
	c3In9TBJeNsupQg+29TWFrYl9z+Dkfm3OYrjr9SSknjYnyuzUW1281CBlLkKOHmRFwcWKXj0Wqf
	zhTZxE/VB+roMbrsFHHLep4yFSUMuoLVVv7a1joGwKRqhdbx4++cAm5Titux74MHhWaFaxYN5yB
	SFWz6ScfTehkC11F6H8SSowebeY/5onxkLHS0nq6BuYv9fPawnKuTdk5X8F8sLNec0J4CdxJmkr
	8UxvQugY1SAVKPOBjI+/ZTJrAFai7z52YJApLvF2BPNb1LN4Z+CF01Vfk0mtP4qHwChUmiAdUxE
	wpfWkUeSyAVO1oQOUEHHYWRX9mjnF391PMilvJisjOfgqrWP5/7xlzfjMZBXCWFX1k/kP9mgyVe
	9IYt3IzDOL2AxI6iXKjXcaWWqnnnrPb4FZd7qafRyaQAAc89x02F8NDXHQvAyE=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr692324365e9.33.1796062572598;
        Mon, 30 Nov 2026 10:16:12 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1488645825e9.14.2026.11.30.10.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:16:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, Jiawen Liu <1298662399@qq.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/sun4i: frontend: handle runtime resume failures
Date: Mon, 30 Nov 2026 19:16:10 +0100
Message-ID: <o7QP7Z6sRwW0iBK9CTni_g@gmail.com>
In-Reply-To: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
References: <tencent_FE8075BF4F9599F5D94535907EBA2C4E6708@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne nedelja, 29. november 2026 ob 13:58:00 Srednjeevropski standardni =C4=
=8Das je Jiawen Liu napisal(a):
> sun4i_frontend_runtime_resume() ignores failures from all three clock
> enables. It can then touch the frontend registers and report a successful
> resume without establishing the clocks required by the hardware. A reset
> failure also returns without releasing clocks enabled during that resume.
>=20
> Check each clock enable in order, unwind only the clocks already enabled,
> and use the same unwind path for reset failure.
>=20
> Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Unrelated to the patch content: this series isn't threaded on lore.
Your 2/2 has In-Reply-To pointing to the X-OQ-MSGID of this patch, so
it looks like QQ mail rewrites Message-ID on the way out and breaks the
chain git send-email generates. For v2, consider sending through the
b4 web submission endpoint (b4 send) or another SMTP provider, and
please include a cover letter.

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun4i_frontend.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.c b/drivers/gpu/drm/sun=
4i/sun4i_frontend.c
> index 7dc0a09bb3c54..13cad3a498b36 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_frontend.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_frontend.c
> @@ -647,14 +647,22 @@ static int sun4i_frontend_runtime_resume(struct dev=
ice *dev)
> =20
>  	clk_set_rate(frontend->mod_clk, 300000000);
> =20
> -	clk_prepare_enable(frontend->bus_clk);
> -	clk_prepare_enable(frontend->mod_clk);
> -	clk_prepare_enable(frontend->ram_clk);
> +	ret =3D clk_prepare_enable(frontend->bus_clk);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D clk_prepare_enable(frontend->mod_clk);
> +	if (ret)
> +		goto err_bus;
> +
> +	ret =3D clk_prepare_enable(frontend->ram_clk);
> +	if (ret)
> +		goto err_mod;
> =20
>  	ret =3D reset_control_reset(frontend->reset);
>  	if (ret) {
>  		dev_err(dev, "Couldn't reset our device\n");
> -		return ret;
> +		goto err_ram;
>  	}
> =20
>  	regmap_update_bits(frontend->regs, SUN4I_FRONTEND_EN_REG,
> @@ -664,6 +672,14 @@ static int sun4i_frontend_runtime_resume(struct devi=
ce *dev)
>  	sun4i_frontend_scaler_init(frontend);
> =20
>  	return 0;
> +
> +err_ram:
> +	clk_disable_unprepare(frontend->ram_clk);
> +err_mod:
> +	clk_disable_unprepare(frontend->mod_clk);
> +err_bus:
> +	clk_disable_unprepare(frontend->bus_clk);
> +	return ret;
>  }
> =20
>  static int sun4i_frontend_runtime_suspend(struct device *dev)
>=20




