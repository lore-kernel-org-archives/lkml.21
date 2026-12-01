Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102181;
	b=mskLjXyHlSYHZJCkqnqE4t/uK0L46xt1fjhcMuXDWwkO6/jfbevvTGdL+SYhonp03EER
	 nc+t0o1xEApRknvjQKIrBjivjtgzFCgGTozf6xTDijsgDjuLglj3oFp14yaalPq7UjFHB
	 2d74gT/CUQmOJSpjeXLm+XX6veQttB4T9Y29yA5+87AA16VGsNz9h/GUspwRZbV4u6stJ
	 +04giT5i2MYlV1Q/BwbzVQgefaJXBFT7nu8B7Af/p/VqEr84ttLY3B/qZiu5TwMMREhs3
	 n8cqP6tocK4A+/lHVp37WJ32VX/3WAvaKOSTQ/2wVGg7+V499By8iQNNxOwA8CSibVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
	b=ek06xEYd99TgUYzATCAKJBIej1xJVs/c8uoLBOH3qaolFJF3NzQUYH8EkPr7B6OBMZn+
	 bRHds2UqLuctEM8ak7G3ROT9QYYClsZDeV9b0rEHJ/cur5VAHUkIo81uVwcWbeZtv+VEk
	 dEwAE9pVfkdXt83WbX3Mm9xFQ2SmHya7sqjkhq5m4+VutWAlzKxUHvPmuKYobuQeSUn9v
	 NmFRECFQAOw2kGKaYN+1nyZ710GxY1TMv+pDFe2QuznlmXgayASAUuKbjNlnJqt1ssCEz
	 h2KimuGjLZoEocscVsgPuQnKtAjzwR9reGtzOeIickFUxygVAXhXUxwFtQ5HyMDX9cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgEr1qW2;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2070B606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2070B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgEr1qW2
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6901005f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102178; x=1796706978; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
        b=TgEr1qW2888vvlckoUVeHfk+uGLTlt/wZsbaH7YiOIMpMPQwsTF2bXwl+JdIR5391J
         kQ2q6TAaUnwy5AmVYLoKT5EiKFc189ilOxZizsVlFsqDP55bD2dqa+U7YbSPfJUAiztp
         pIDD3ufKzjrySbKCTm7fgqt+XHr40/YOpFZJ9NnAf4866p0XMsq+OmcfdYqKfLej94y8
         wLXswzg37aZTHthzzK3hF5Iw4fJ7yOiN8uZfW8g5gdCZNqRNCQpZe9ucuZ01XeYlBDft
         X7yc/YokcusvMQYhdH/NJXW+ExR35hmxDn9ehd38O1lNuP0mGof0kHqLkJ+h6LL271rK
         lptw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102178; x=1796706978;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BY8G9j0e7aD+Mg1FQG7+SqCAdOcXZYWPgrtPsADdaHE=;
        b=BsQACY4cqGyoSOAWkpy4CCDx/A3FsuisHF2r0ZOqgBJQDq/YK5VDlRGhpIKEj9NnRh
         HIAMki/u3Cfdy00agyIgN/y3GDChVD5BusMOshZb6BfItpX3/wxIpBHZi82iuqz0JI/l
         qbQQMqj04R+HOWWaFFYUjXkaHz6LFumNAH055ZjkJnUK4LG163QtyIIYhqBiAZc29+if
         4ACiBhtnUUIOaPXTxFpGFJe/M8BstDYWYnkmmDz/K201yG+tifa6h2BghkxW8dFpUU8K
         pWn3u9ViM+/8NeSA5pIborj4Jclqe3H5xVuvBaYF7m48naht6VsnfS3E8uAkQ5+jmgLF
         s/mQ==
X-Forwarded-Encrypted: i=1; AL+hErHMNGt3rXfyh0NpCNYctNogKqRiy417V/MrX2pmShsnHpBXUHL74X5E1mWfW1hwRh0OFOJ5IHuY/4tzCTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZEp60MFKXDz+rLHJQFvSOCuGGdi+MWW1tGGiv/AA+RtC8HzYK
	8cbdVDzg4FrWoW9cP5VJHQGnkhg6RAyrLQyZCcSNDIsTbhSuDU7G/b5s
X-Gm-Gg: AZFdTZe49OeMLZ/z6ztTfvD3DY7pswkG2TJC5MnFYMaGXzYKMzrHvHlMWOx90X0fYSe
	xNLhQXJLo4S43MKd5sowas8d4c5wX9BZhlsOpxAhg52qQR41JM1Sv6A2WDPfXcuMPTD4r7zBuYz
	nCAVfzMNblE0hXwZOyV1aqXuTcZwiiKnWn2q4Kg202tJFNOtmjRKd58iViQnxI+wi/VMV5SLy1q
	UR7LDL/51FKceQodRfEajEJ4dLBL+SwrKz+1SBkNDKZwGf3s6tnUG6Nu10tTs5Nj4Kmr6s1RNbJ
	Nn5TdEU01/dRRbuq63Cd8Jfp7FUzTT2fywRcaGzlBWlkm+rc+oIPSVEmpTDdlQmmsvGdkUHCF2f
	NGjJs4apqTM/1+WnPXZp7hp4h7WYMkIDOw8scmfbUjRtiZZZNM0g8Zn3MSdKk5cTsfByWkqoMkL
	nHyxsRdZZOCSjXawCWHD3yu+zGCKYinZqN11e93DKclE7Ncx+gH3gDHQ7BYpTs1M1oS3YYIZtMj
	YNMvqGbdl0ODVXejsRXbNYIh2Ba/uJCYspMvHMcbK9DcQQY1Q0BoVq3EO0N94i43T/RWVzJ8657
	AaF3cF7jI6W1qBN3Me2OfEAoBOCW0FYeYeiF42dVKdRWYdQhBkMTWJ5A1ukFwE0jPmZgXykQ+BJ
	oO3bFaoXT8HQGBpowm0IwYeIo2Iv3c496ViFgiRkVBmFIIhPJq+QdGtyAh5x8NwAk9xyG0WOXDd
	Q7fhFN2/K4HcbDBJ0dPS3EIdBt1Ci0StghZ2Dcu+o7+26PifPLSQZaammuE0OuQWLd8cXKGVMKU
	1N56DhmzxNRaOjENTs8sVvda6P7dG6L9Kv+Qkswfkv8cS7dS/U3m1G8f+FjwzY=
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr251198815e9.8.1796102178454;
        Mon, 30 Nov 2026 21:16:18 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1094824835e9.3.2026.11.30.21.16.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:16:18 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ian Rogers <irogers@google.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Paul Kocialkowski <paul.kocialkowski@bootlin.com>,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject:
 Re: [PATCH 01/10] phy: allwinner: phy-sun6i-mipi-dphy: Set .owner =
 THIS_MODULE
Date: Tue, 01 Dec 2026 06:16:16 +0100
Message-ID: <sPybf0hCTDqm7P1-tlu10w@gmail.com>
In-Reply-To: <20261130225428.99361-2-irogers@google.com>
References:
 <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-2-irogers@google.com>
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

Dne ponedeljek, 30. november 2026 ob 23:54:17 Srednjeevropski standardni =
=C4=8Das je Ian Rogers napisal(a):
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>=20
> Set .owner =3D THIS_MODULE in sun6i_dphy_ops, found with Clang's
> require_explicit_initialization attribute.
>=20
> Fixes: bb3b6fcb6849 ("sun6i: dsi: Convert to generic phy handling")
> Signed-off-by: Ian Rogers <irogers@google.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/phy/allwinner/phy-sun6i-mipi-dphy.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c b/drivers/phy/al=
lwinner/phy-sun6i-mipi-dphy.c
> index e5a9aa3f4aac..663b3d4d295b 100644
> --- a/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c
> +++ b/drivers/phy/allwinner/phy-sun6i-mipi-dphy.c
> @@ -535,6 +535,7 @@ static const struct phy_ops sun6i_dphy_ops =3D {
>  	.power_off	=3D sun6i_dphy_power_off,
>  	.init		=3D sun6i_dphy_init,
>  	.exit		=3D sun6i_dphy_exit,
> +	.owner		=3D THIS_MODULE,
>  };
> =20
>  static const struct regmap_config sun6i_dphy_regmap_config =3D {
>=20




