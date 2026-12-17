Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505475;
	b=u0+x1TMjOivUiRQgPqqv7pzAyw63QUNpqu/Pl7mMvdSsFIDatJ0H+BBAEzIVErIfzZVP
	 OckpytfiPwwXkM7H3rOxm3TJAZpe5OxILl1U1LDg4Sc4nXb3hLXd5QMGRBnYWOj0dTqVl
	 e4JimHkk0oOh4v0AMcmCNU9c5ih1TDP7mJlLQ75J2tGMzIa7YSqB16oDyOTzQ2Y/zgKV+
	 JjUfZ8/J4Bd5wuqU2NPoS3BNMQ5+ZcVmPNhiCiNOAPwzbSHLQTONVY2EYGvh0dNlypodM
	 69vkVDQcZMsbnjLK60ZbG5iMtZy17Woqo7xXt0crkuR6gipi7zJJRVh/UCWo434ushw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505475;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
	b=ns9EaqijsdLGDb6AeSKIi6d3tesiEhR6CoAegztm4IVGKim/CJQ4zL/qmLqqR5IQjEDx
	 x/VY2BH81x8chCJHhUbZwkJtja+OC8gvYsu4CYG089jeiR6wPe7x8s0f8mw84RUqYAUn+
	 +rFUlR2bciyzAUcjNJCAiGDgIYx3MCLZl4hxakOOsSjyTJDkn/oTUWPZ/1fDs0KYAjGZA
	 TABX2uh0jtcmLagpTjbrxMgmVlO0JRyMLi7DkQ+E0Bav9jIdEozHEy/tVU8vKokWih7nZ
	 u0PX1UF/9MORTSEEe/7L5DptSh1000d0Nu6Buk2NrHv2buoO06DLk0ivT4u16D1nKgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="DdH/0WWe";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dfSt1W10;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3CD606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF3CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DdH/0WWe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dfSt1W10
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797505473;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
	b=DdH/0WWe1hS3zmev8rtb2VmzjjZm6oSwSeGQ9AmMy+4yL2Blj3+jD/Nq9LYjWX3Z9uH8MM
	h0eme6/2d1vxc8KlkPtx3xOqNTelH5ke3gHlCoFqdwKKMJrJsh5/Uak5QR/ntoBZSRi5KW
	SGb5zN8C7OpR2RDzEMEKYPpnSHbdkDA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-66-By4_FxMPPCejmGSyWliHAg-1; Thu, 17 Dec 2026 11:04:32 +0000
X-MC-Unique: By4_FxMPPCejmGSyWliHAg-1
X-Mimecast-MFC-AGG-ID: By4_FxMPPCejmGSyWliHAg_1797505471
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4deca7972c7so563913f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797505471; x=1798110271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
        b=dfSt1W10FVEbHcfAR/2I8VB80ONQh2FI/mLdEA5LPvDPd6h1tZVOcmLbzgZPdkxnrC
         otPrLIn6cGYCoZntv+UywQ3sxQTXG6ZfinWyTjUFP4bvMLQSQRAj2M+ESuy0c96gOgcP
         LgScihYuVGixw/Fq5z18PQdgn5tO1VAgmaP8GBgWs8XoACee8E92YOJ1zUYdQ1xOJjsn
         Vpx+aik/e9xNpOIaCmQf0JJ1aCX6jZiwfPHu3txvZQf43unhKB1mgG7Koh8Q5VdAEheF
         4SGNI3zz9o3DSfRUFZaguZRSOZKJi7QaJfltoF6Jf11T2Cso/7O2bAobf2ROl7i8hlln
         WMnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505471; x=1798110271;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kFjMzN3Z59m41J0Amlg1Lig9mvxnHCJqigC2Nuh6owc=;
        b=EcSe5y7YGiqtw5AVN3W9RAyHfvXmPgdrQ5uMnHD9ZU7cBZlOu4KJYzX2TpdG5syuaU
         y2mzVHmdS63I5avYvY7ecQpKh9IkFDuULAPfjB39+GzQr32PdRzmVkEgIJBWAQ3x68F0
         foUzi8UUZ6jpEPGQjI52QvNUxY4bBYIIr6CTAZe0SMCaNNqw3szxn1XGP5V8MsqpEER9
         +PKi3hHdo048TLnRtgu4VUYUpcFIEUcSxYSWEDV6jJ2MspCXho4+qFFOZSSSDF/j4/1/
         vDeQWnTSXGTa04mnmtTiLfhJWRrwpwJsD4p7XFMlxVe02RhE+71iflq6iOG+md1owXkj
         YiJA==
X-Forwarded-Encrypted: i=1; AL+hErECKLno4iDCPTqAFHPBSkXfQlHww/t/GwUjM7GAKnSpcDWA17zGfAXJ8KUJt+qAvx8WD2umc2p0QhqTvNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgb7DCRgvqOz/HLU6EkIQunyUNXFP6KGPSITFgXvUVi5rQg9OL
	xAvj6iOIWmQsr/DjIL2nVqJoLBFJJIpPqYUWRkhDMx9+xAsxpJ5KdfsJ3RhusC+/T+KHAbs+TIe
	/MYwtAIWLJsZtda7Qe9H8TXtU9JTSK5DCfMExoryyEu5pcikF71r65f6BAxrk/TNW70hI+7ggFA
	==
X-Gm-Gg: AZFdTZeo/uyGz/70UA0R0HVtDkr9wAdHEhw7zEyWAdG3nbCsEY2ssY4BELkwetuOdNr
	btaLzIANfPkjPF9DP4R1cd+FKMFuSEnXE3y3FybdYA0PFwXrJeEcNlguT9vclGBn6S0kdUEYRJX
	2OoFK07erZUxb8MeVVgvRE2GV4hnAM8KIQt82O7teXiKEJc1ppjZcNhYNK/rskS/GqMBPGcRrSD
	FrB85v/F0S1O5CzGRx4+taWuD0ap9HLkCR3Y0iObVAe7R4vXC2k4JssgvtaOSAZiHD2/G3+gbqB
	FNDNSDXEZ/xViah6WFAhQZ7VkwE7hGzUdqzBirlWY7xjSAiN0kEnPqsQ1RzUFrt95QypTK5om+/
	q0VFi9n22yiJY/wUJDip3bgy7bjCi0XDOzejyqVZL+5OdYWmnWyo6Lp4av2hn3rXwuGe0amzT/f
	vru5qJGL/0vgkISlDSC+VsjG8tnmbZzlzaJ0qeRL/Etzn+8GvWlQ==
X-Received: by 2002:a5d:6f0b:0:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4ec1d79c43fmr2430762f8f.12.1797505470818;
        Thu, 17 Dec 2026 03:04:30 -0800 (PST)
X-Received: by 2002:a5d:6f0b:0:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4ec1d79c43fmr2430697f8f.12.1797505470154;
        Thu, 17 Dec 2026 03:04:30 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm11719282f8f.31.2026.12.17.03.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:04:29 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: =?utf-8?Q?Nicol=C3=A1s?= Antinori <nico.antinori.7@gmail.com>, Maarten
 Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?Q?Nicol=C3=A1s?= Antinori <nico.antinori.7@gmail.com>, Brigham
 Campbell
 <me@brighamcampbell.com>, Christophe JAILLET
 <christophe.jaillet@wanadoo.fr>, Jori Koolstra <jkoolstra@xs4all.nl>,
 Shuah Khan <skhan@linuxfoundation.org>, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 2/2] drm/ch1115: add support for Chipwealth CH1115
 OLED controller
In-Reply-To: <39277a7a51b0bc59e0aa6ec570e86076b6b64b4e.1795008752.git.nico.antinori.7@gmail.com>
References: <cover.1795008752.git.nico.antinori.7@gmail.com>
 <39277a7a51b0bc59e0aa6ec570e86076b6b64b4e.1795008752.git.nico.antinori.7@gmail.com>
Date: Thu, 17 Dec 2026 12:04:28 +0100
Message-ID: <xlv1fqvwnp6r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Nicol=C3=A1s Antinori <nico.antinori.7@gmail.com> writes:

Hello Nicol=C3=A1s,

> Chipwealth CH1115 is a controller for monochrome dot matrix OLED panels.
>
> Add DRM support for this chip using i2c bus and the MAINTAINERS entry
> for this driver.
>
> Signed-off-by: Nicol=C3=A1s Antinori <nico.antinori.7@gmail.com>
> ---

[...]

> +static void ch1115_prepare_buffer(struct ch1115_device *ch1115,
> +				  const struct iosys_map *vmap,
> +				  struct drm_framebuffer *fb,
> +				  struct drm_rect *rect,
> +				  struct drm_format_conv_state *fmtcnv_state)
> +{
> +	unsigned int dst_pitch;
> +	struct iosys_map dst;
> +
> +	dst_pitch =3D DIV_ROUND_UP(ch1115->width, 8);

I think this needs to be after you calculate the rect? And then do

        dst_pitch =3D DIV_ROUND_UP(drm_rect_width(rect), 8);
> +
> +	rect->y1 =3D round_down(rect->y1, CH1115_PAGE_HEIGHT);
> +	rect->y2 =3D min_t(unsigned int, round_up(rect->y2, CH1115_PAGE_HEIGHT)=
, ch1115->height);
> +
> +	rect->x1 =3D (rect->x1 / 8) * 8;
> +	rect->x2 =3D min_t(unsigned int, DIV_ROUND_UP(rect->x2, 8) * 8, ch1115-=
>width);
> +
> +	iosys_map_set_vaddr(&dst, ch1115->hwbuf + rect->y1 * dst_pitch + rect->=
x1 / 8);
> +	drm_fb_xrgb8888_to_mono(&dst, &dst_pitch, vmap, fb, rect, fmtcnv_state);
> +}
> +

[...]

> +static int ch1115_mode_config_init(struct ch1115_device *ch1115)
> +{
> +	struct drm_device *dev =3D &ch1115->dev;
> +	int ret;
> +
> +	ret =3D drmm_mode_config_init(dev);
> +	if (ret)
> +		return ret;
> +

Since you are using shawod-plane helpers (DRM_GEM_SHADOW_PLANE_FUNCS), I
think you need to allow the max width/height to be bigger. Otherwise the
framebuffer can't be bigger than the panel size. I suspect things like
console scrolling with fbcon to not work in this case.

So you need something like the following:

        dev->mode_config.max_width =3D max_t(unsigned long, ch1115->width, =
DRM_SHADOW_PLANE_MAX_WIDTH);
        dev->mode_config.max_height =3D max_t(unsigned long, ch1115->height=
, DRM_SHADOW_PLANE_MAX_HEIGHT);

> +	dev->mode_config.min_width =3D ch1115->width;
> +	dev->mode_config.max_width =3D ch1115->width;
> +	dev->mode_config.min_height =3D ch1115->height;
> +	dev->mode_config.max_height =3D ch1115->height;
> +	dev->mode_config.preferred_depth =3D 24;
> +	dev->mode_config.funcs =3D &ch1115_mode_config_funcs;
> +
> +	return 0;
> +}

> +static int ch1115_primary_plane_helper_atomic_check(struct drm_plane *pl=
ane,
> +						    struct drm_atomic_commit *state)
> +{
> +	struct drm_plane_state *new_plane_state =3D drm_atomic_get_new_plane_st=
ate(state, plane);
> +	struct drm_crtc *new_crtc =3D new_plane_state->crtc;
> +	struct drm_crtc_state *new_crtc_state =3D NULL;
> +
> +	if (new_crtc)
> +		new_crtc_state =3D drm_atomic_get_new_crtc_state(state, new_crtc);
> +
> +	return drm_atomic_helper_check_plane_state(new_plane_state, new_crtc_st=
ate,
> +						   DRM_PLANE_NO_SCALING,
> +						   DRM_PLANE_NO_SCALING,
> +						   false, false);

Most drivers that use a shadow-buffer also do:


	ret =3D drm_atomic_helper_check_plane_state(plane_state, crtc_state,
						  DRM_PLANE_NO_SCALING,
						  DRM_PLANE_NO_SCALING,
						  false, false);
	if (ret)
		return ret;
	else if (!plane_state->visible)
		return 0;

and I think you should add the same guard.

> +}
> +
> +static void ch1115_primary_plane_helper_atomic_update(struct drm_plane *=
plane,
> +						      struct drm_atomic_commit *state)
> +{
> +	struct drm_plane_state *old_plane_state =3D drm_atomic_get_old_plane_st=
ate(state, plane);
> +	struct drm_plane_state *plane_state =3D drm_atomic_get_new_plane_state(=
state, plane);
> +	struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_pla=
ne_state(plane_state);
> +	struct drm_framebuffer *fb =3D plane_state->fb;
> +	struct drm_atomic_helper_damage_iter iter;
> +	struct drm_device *dev =3D plane->dev;
> +	struct drm_rect damage;
> +	struct ch1115_device *ch1115 =3D drm_to_ch1115(plane->dev);
> +	int idx;
> +
> +	if (!fb)
> +		return;
> +
> +	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE))
> +		return;
> +
> +	if (!drm_dev_enter(dev, &idx))
> +		goto out_drm_gem_fb_end_cpu_access;
> +
> +	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
> +	drm_atomic_for_each_plane_damage(&iter, &damage) {
> +		ch1115_prepare_buffer(ch1115,
> +				      &shadow_plane_state->data[0],
> +				      fb, &damage,
> +				      &shadow_plane_state->fmtcnv_state);
> +
> +		ch1115_fb_update_rect(fb, &damage);
> +	}
> +
> +	drm_dev_exit(idx);
> +
> +out_drm_gem_fb_end_cpu_access:
> +	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
> +}

I think the drm_dev_enter() should happen before the drm_gem_fb_begin_cpu_a=
ccess().
And same for _exit(), should happen after the _end_cpu_access().

> +
> +static void ch1115_primary_plane_helper_atomic_disable(struct drm_plane =
*plane,
> +						       struct drm_atomic_commit *state)
> +{
> +	struct drm_device *dev =3D plane->dev;
> +	struct ch1115_device *ch1115 =3D drm_to_ch1115(plane->dev);

why not just use dev since you already have plane->dev in that variable?

Other than the things I pointed out, the driver looks good to me.
So if you fix them in a new revision, feel free to add:

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
