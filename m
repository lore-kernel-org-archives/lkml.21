Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063166;
	b=Kl5EpyoGfXuCRTMg7nQIsiApIv6B/VfLXgzgah7gskJYu/1sMXVA5Q3XPp38wZFPcWnq
	 AVq0kIEG2mdmBb/VSQOU7kEImr/3WJSOdGC1biJpyfAemGe0CbvEuZqvs71wncl1n4ZdS
	 AzWhp6DsOE+ut1/wgYUSZCqH1jFsUxhGglLcJa+IBwB2TDa5P6Jmmm9i9PtvYERs/x+WP
	 Iqjl88KL0RL7YzX08l12NgxIdUiB7So1ZpFcdWJmAbr5EuFKhgKmfXS7fWp/cNGXRu+Xd
	 eDL/f4p7MUoTaqoeeiF5aQAuADarX2+JbkD7pEWFZu5LWsVamybYI+Q2IE44sSD2owQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=6R6R6zekbe23E6uKZULVLeYcvWJKjGX9GiXxnkYTUvs=;
	b=bUFOonuUUPclRqKbW88x/WvTIEJFgL1/+GyBT9mp7fzbct7Gb3JAyAmqKWTeUmb4TeHi
	 K5HPr3XYN6ud/3ajU3h/meqQbbH5+E6HNoCmbUVTFdwXy2WZsEJunNZ3DbfLCBbMr1ISo
	 Hfp17lnnnGpatMmSG3RHdnFrgMcNVDGcyj8Jr4ZYajWRq6Ua4oIcT4UqdJmycpGUqst3a
	 B9oMCEkugQn0VSrG/7FBu1fQbotLoYud7ytU0q7YFufB1xBcP7wtkI69ICb8eTfCVlcFy
	 X/wl/evDRpr1s8g1pdBGFdWm+bC5P7FN8gE25ITOBS/k4qpVdbhTSRJyJlG+izGrT4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjMXJwKB;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F5B606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F5B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjMXJwKB
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so105631195e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063164; x=1796667964; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6R6R6zekbe23E6uKZULVLeYcvWJKjGX9GiXxnkYTUvs=;
        b=DjMXJwKBNa927azWb6ogpZ8L5T0/No9Ky5ARUvIqwVE/EzNIUduqQKpE+bR/SSaub6
         CmSxKmNxbOIArZAJkqa9KUgoobLiTAigvxbzPd5/xaQ/aJ7adOgprY0SSduv4jMsGu//
         YraKNgadbK3ypQtVL4uZLcJQFvlOMdALtKevxSZ2VuZlIKrixW/P64Fu4WohWuczvOPT
         IBuGDob+0ExeKDLAlw09WioPWifx9p8Vou5rQ6C7t5LX8lfjndQ3biVmV23TKeM0Cdvd
         V+VkJsuEZAN+Fn12RLjXwN4O2XMJGsoelfSdpzWzbuwzm1QGhNmt1TJxbKZujTSw2HME
         wHgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063164; x=1796667964;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R6R6zekbe23E6uKZULVLeYcvWJKjGX9GiXxnkYTUvs=;
        b=dJmvU3ICsC0LwSCPz7Y4GhM6Mn6jhpfo5x0AuKfyygA1bkHuLvRvVSRIVDvNIxVMU1
         QybWfXRKxVyfMLuzNm7FpnvjezOVzSMct7C1UZH/CzjhMyAdcRsr/8EA90360pfFWIdj
         1PQIA2mqJ9bc15N49utwVLZTczixiLdxwXWi6LWzQCuLd2y9VEXL5SGXD7Hxsj+EXlXZ
         s7bZcw2yCBsqN+DEBFch6ItseqGK2Ubsoiv3Fk7nU5e7MmV56zSktT7+frk8J9UhZShj
         ruCs709Bme2XDNvt5WVxMK6r+XVpFgWG1CSJOqOXvsepop54/4eJkoKp23SD18JtgJYX
         qYFg==
X-Forwarded-Encrypted: i=1; AL+hErHf/WdHJvF2JDlV8a8RasxD/ikqzPph5f7O99bfl876PoFYOSXcDeE9D68JzllR88BeOLZ33ywwuI91lX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zKqcf2FQpaA6NxNN8J6ThnBWBlRTEXOlA23bz8MQ/kUcTInIb
	8rpdchoq4U8YFsg5seCtsfuDfMvkhYrfTQt65mCND/WlPok+FTf4YL6x
X-Gm-Gg: AZFdTZen59thpsTdnODQABCmsA5jZRrQrc5kwuIi2m/2gnj391Jw3MJZd3hIvYXrP/j
	/vUIh1uLbNhfJphWKDnM1n0STvJKpSsNA6Xq2mVSeWSJ4qwnKhmVbgZ4ajri/Op5BNuiS26qE7j
	rElok5sS55D4R0W5v5IqVbd/G2yrR2f8jVFQfw2bm+un081bxZk1YYlJUQV68UlCrnvppWME+PR
	eMuz6WEc73ldX/IXXtvDCh/VWT1qRURFAnmtB6Rq8tpqFOoWKiXLY8oJZ/OJYGUwG5VEKSY6h4C
	48BasfYVvGBjHCMe48J8ZBDm5Iv7d5TJ37bcvweY15VeDdQehJxVmAuiWyTz/8go5L1qGV8tgW3
	r9tWBKn/Gvr0J0lUgW99hQtmw1oKdzCBm8VCT4MdqqZF87XlE1K63SzSQRNS2jfX0bvmZIRjwQl
	hSxh5kdWFGJktxEg0zZn+WRbY54jyrgEC8dxNBjPr6a4fjA0ziOSDauK8wGxIwoQGafZP/q8Vni
	3lt+yYnb+wWXXAolGT15Cns9Zo0605RkVZwzM9yn+ytfkJuuYXWqwUFabKyKuWoLrW1uEkQmMe3
	hj1nz2t+dFUfIUgc3mWvddyRel8+u8Eigl5++5ispORRLcEFRibf2Iz4IMhmFNIzDtNCZBSPhCp
	YNFUX1NnHXqkGdswHLn4z6FE6tYSUESMnz1z83xd0XZv2mEU07z3jQj44l6uH226cJuwxN9Iejc
	IdNgikhDG1zScq93wKS7QLpDGlJ/QBK/mGNQwLP5ag8kiux8qQbQA13qCUt5RfB7tLKTysHxOsE
	LQEqCu6HRdBQun+Y4xtCWL9pqlNmJG3NITiC1q5VLzz8ICmqVYfsw==
X-Received: by 2002:a05:600c:4e87:b0:4a7:6bc7:f778 with SMTP id 5b1f17b1804b1-4bb88938d38mr707215925e9.30.1796063164259;
        Mon, 30 Nov 2026 10:26:04 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm64685485f8f.30.2026.11.30.10.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:26:03 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Samuel Holland <samuel@sholland.org>, Jiawen Liu <1298662399@qq.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH 2/2] drm/sun4i: layer: stop frontend programming after resume
 failure
Date: Mon, 30 Nov 2026 19:26:02 +0100
Message-ID: <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
In-Reply-To: <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
References:
 <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>
 <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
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

Dne nedelja, 29. november 2026 ob 14:05:07 Srednjeevropski standardni =C4=
=8Das je Jiawen Liu napisal(a):
> sun4i_backend_layer_atomic_update() ignores a failed
> sun4i_frontend_init() and still programs the frontend through MMIO. Now
> that the runtime resume callback can report clock and reset failures,
> stop the update before touching the frontend.
>=20
> pm_runtime_get_sync() returns 1 when the device is already active, so
> only a negative result is an error. On failure it retains the usage
> reference, which the existing deferred-vblank path releases when the
> plane is disabled.
>=20
> Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/gpu/drm/sun4i/sun4i_layer.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/=
sun4i_layer.c
> index cdfefbeee7b88..384e210d78503 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
> @@ -84,11 +84,17 @@ static void sun4i_backend_layer_atomic_update(struct =
drm_plane *plane,
>  	struct sun4i_layer *layer =3D plane_to_sun4i_layer(plane);
>  	struct sun4i_backend *backend =3D layer->backend;
>  	struct sun4i_frontend *frontend =3D backend->frontend;
> +	int ret;
> =20
>  	sun4i_backend_cleanup_layer(backend, layer->id);
> =20
>  	if (layer_state->uses_frontend) {
> -		sun4i_frontend_init(frontend);
> +		ret =3D sun4i_frontend_init(frontend);
> +		if (ret < 0) {
> +			dev_err(frontend->dev, "failed to resume frontend: %d\n",
> +				ret);
> +			return;
> +		}

sun4i_backend_cleanup_layer() above has already cleared LAY_VDOEN, but
returning here skips sun4i_backend_layer_enable(), so if the layer was
enabled in the previous state it stays enabled and the backend starts
fetching directly from whatever the layer framebuffer address registers
still point at, which may be a buffer that's already been released.
Please disable the layer explicitly on this path:

	sun4i_backend_layer_enable(backend, layer->id, false);

Also, atomic_update runs on every commit, and once runtime resume has
failed, subsequent pm_runtime_get_sync() calls keep failing, so this
will print on every frame. Please use dev_err_ratelimited() or
dev_err_once().

Side note, not for this patch: frontend runtime PM refcounting is
unbalanced already (get on every update, put only once on disable), so
the frontend never suspends once used. That deserves a separate fix.

Best regards,
Jernej

>  		sun4i_frontend_update_coord(frontend, plane);
>  		sun4i_frontend_update_buffer(frontend, plane);
>  		sun4i_frontend_update_formats(frontend, plane,
>=20




