Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835758;
	b=wvrS8Sc64IcI2g9LyCGib3mSJffOvZ36Sg0FHJQZNjJRUczDXc45d8NzFePtBwwO3XA7
	 MIK3WD3R/bvls32s0hke7Glhw2I7bSbooekUBNHC0Cp+P48oogmpnx/JjxQomLsCAO6tq
	 GrSNoB3zrRwkpOJXbGVFe0hykaRoF7dgbW6OvStcNyuGwRO1iugV1cJSAoAWrS/OjTPbs
	 Wu/alTmWgOQzf0P2E/Tj+4aipnUXYTcbijZnQtTYYSm6UJgiFIA9oTpcRGdD+I25eKqWw
	 eMJd/aozf52P2JilG55rIuTHDlca/Fm/J7PbyDzuYtSFeobw5JiFqvs5oJyM5q869Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835758;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=x39kxbJAwtl5DGHKY3MzGuC9yifFskwNabrG6GgjM78=;
	b=TE3FGKq9G+cORY4ko0JVPuI9s93GKZ93fmXHhPdFM/JYLUuZJSl6XccMmkNANEwPgvxf
	 rcG7OBt/wju87TmpdBbb8oe/FzKhUF4oHoWs4QbltJkbkteuYdrFTcSlpbgyMs9u8hTa1
	 DkzAzqaSjyXXOSH5cOBrho7qVD7uE2XM23UC4xgnkG1chjY2/HoYhZ2rye3ug9tAW8ts7
	 2Om7TJe4tr0spf36+vX7FnFaQBkvlQ3i3jZA42pfeGbopMpvHN70l71ekIlenCmqquzYE
	 GAFokzHvFH2gFGQ36Y711AEOkqCXUa14YqiEUjETaWOaKp9mKObQk6ewlqb9Us5IfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKVzWeyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33739606A31D;
	Wed,  9 Dec 2026 17:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKVzWeyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792ED1F00936;
	Wed,  9 Dec 2026 17:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835758;
	bh=x39kxbJAwtl5DGHKY3MzGuC9yifFskwNabrG6GgjM78=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JKVzWeyOurjCVh2klPeU9hdrI6P+osjxBxY52RNEXP2Bxhm0ExBHKBMNZeiHO2Uv0
	 DHPTA2RwRRhS6jSbIZw7tU6EFJklwxQ1Yk5xP60KI1O3J/uxOa8Lp61p29EYJ1g82n
	 /bEBXHem5i96+++bjT/VwJfYc//I4eQ8RRaq22N6oDenbMk0hgLFJ2edO0A1X2cI4I
	 A3qjddoWZM3JhuihbS2+nVfwb84xGHQhr0qYRSz1McXAr92eM1jOELGrOnrUmLqP7w
	 jGLtKX82mpQCljcTIJ7r+milpssWqnAFwNEk6HPREZgy/K8qVIc5KO+Wv0fCgj+oCX
	 hGvexHvtL8PEg==
Date: Wed, 9 Dec 2026 17:02:33 +0000
From: Lee Jones <lee@kernel.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: cw00.choi@samsung.com, krzk@kernel.org, beomho.seo@samsung.com,
	jaewon02.kim@samsung.com, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: max77843: Unregister the charger client on probe
 failure
Message-ID: <179622730939.84330.17505455492381120763@kernel.org>
References: <20261129134416.1727318-1-haoxiang_li2024@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129134416.1727318-1-haoxiang_li2024@163.com>
X-AI-Review-Draft: <20261129134416.1727318-1-haoxiang_li2024@163.com>

On Sun, 29 Nov 2026, Haoxiang Li wrote:

> max77843_chg_init() allocates a new i2c device but this
> device is not unregistered if something fails later.
> Add a goto label to unregister this device to prevent
> a potential resource leak.
>
> Fixes: c7f585fe46d8 ("mfd: max77843: Add max77843 MFD driver core driver")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
>  drivers/mfd/max77843.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mfd/max77843.c b/drivers/mfd/max77843.c
> index d38f1da5e080..781b374ab736 100644
> --- a/drivers/mfd/max77843.c
> +++ b/drivers/mfd/max77843.c
> @@ -143,20 +143,22 @@ static int max77843_probe(struct i2c_client *i2c)
>  				 (unsigned int)~MAX77843_INTSRC_MASK_MASK);
>  	if (ret < 0) {
>  		dev_err(&i2c->dev, "Failed to unmask interrupt source\n");
> -		goto err_pmic_id;
> +		goto err_chg_i2c;
>  	}
>
>  	ret = mfd_add_devices(max77843->dev, -1, max77843_devs,
>  			      ARRAY_SIZE(max77843_devs), NULL, 0, NULL);
>  	if (ret < 0) {
>  		dev_err(&i2c->dev, "Failed to add mfd device\n");
> -		goto err_pmic_id;
> +		goto err_chg_i2c;
>  	}
>
>  	device_init_wakeup(max77843->dev, true);
>
>  	return 0;
>
> +err_chg_i2c:
> +	i2c_unregister_device(max77843->i2c_chg);

Does max77843_chg_init() also call regmap_add_irq_chip() for
'irq_data_chg'?  Wouldn't that need regmap_del_irq_chip() here too, just
as max77843_remove() does?  Alternatively, could max77843_chg_init() use
devm_i2c_new_dummy_device() and devm_regmap_add_irq_chip()?

>  err_pmic_id:
>  	regmap_del_irq_chip(max77843->irq, max77843->irq_data_topsys);
>
> -- 
> 2.25.1
>

-- 
Lee Jones
