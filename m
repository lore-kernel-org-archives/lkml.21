Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008899;
	b=uHHMjMbIFz/STIdJmoHVDFSwR9ing3hHYE7BzpDAHiGorqsuMxMxsKV0ochTpY0iOPb9
	 KJpwBHv2zBbGif1FsVKrpuo86KuO+LWjYxDM2SM6iRmZ8Eflnrnhuh8blskYIDZ4gt7y+
	 u+ieNIieoKu33gprzmJY8w6ibKzeP15m+u7kUVKNrl9x8bu0GUDPsDzWTZRBAd7NeOXyv
	 4FQpxRe/OHcv+T0LgeRSsqdx2NcJrxBg0m0JJ9/LrbeklimySX+DAbT4fs3Rl4PjFgdGN
	 AYXam6qa4uQVrsnCJns9JX7rBUO58C/HQpl51TLFpHNkxtkSz96vcfG3nTallgZzHpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
	b=ChDuJXMKQpudW+BrV8YJSkubjAEg7H408ZSlyziDgaBkitpRcGVCOc+/Hl7OEd1gltPw
	 2x0qWEryPHwO6XdTihKnAf0RNTZHwRm2GdALwk4Ux0wmMU/RQKheS4CnD2+T4LXk0pWBg
	 UOuRzbTr8+lMiSTh7Yzz+dY33+0zxLs5pJyKvq3PQ0OFh7eqlH2RnL/y7cqfozVcZtv+0
	 Rh/NCMHyoGn6S8obtP0kV/bcxNr7mFKWyCbD8gFKq2zzzZlC0js3mxhJEQJOPJ1NdYR+H
	 xAc1RZKHkrckLpbQS4w3viumW3XvGpkNKo3TuCH+bYyh9hBPOS6gDBkBBO+cv+TCQKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUN7tE8J;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F95606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUN7tE8J
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so836902f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008897; x=1797613697; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
        b=kUN7tE8J1TaZF4O6ktxhcP5Bll5NWDc5dCOuO0LYOaO7vVidUeBHkU7E9Z4KnsH6yt
         kcZuyFgcOWxbeUoygrzwivD4mgN2PxjELkQdxIeHL/n68IiEeO6WSNMWDPElxpWUnOCK
         DeifHfHchN1MGfQq0mefo+mz6KZyeKzOoIxLNgBk/wTfHAKyiB/PAqtCz8Yw5RQJchvA
         o0lioNtcMk2YJNABseeRzfvo8RalIwtEV91kEcPgnhr7OIvzqUgsZXwz6e62APxwgMxG
         D8XAILOmRCcIQJwhWySXoWmC1B44vkJJCVKto2Xtgxy0B7R2vKNxhrN8f+4TjJ9Y+3t6
         fJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008897; x=1797613697;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RlZDWnDN30PnvyGHZVM9jFt+OjryI2TAOsPETrCEnig=;
        b=IlAwGJxzyLsJVg3VyJXVFoh/CkCxJoebTMZWZSzvRx72S6bWQh0quKlSq12qjyYb9t
         F4euBHdb18ssEl6+KDXmbMAWePKGXxheJJdBSj7CJD59EmXSF0f1F1ThXIh8PBP2mSKl
         A5ipJzLnKmxB9ikHSys2+bWDkmEDwczEwgP+79XGDA3kzJBFbs9nXRisGi3sPMM36M4K
         ldryySVwxAxu3/1cDU9r4aZIH3si7Y26oEHgyfA7I8f+B2p7ZtaaMIHY4ygP0mZKp2zf
         rMNOyqCOu4eeNQws7phk8KmD+E5nt1oNP6gGjzt2L6GHuKyR4Tr3AzOWph6IX+947VQt
         OGfg==
X-Forwarded-Encrypted: i=1; AL+hErFJVLCckHdRjMagFuODeErWQdt7OCOB5MiST+5+ZXiU5Nc+QkWgJU3bnGRwmK3gkIXqMcRjUvXcM5YWKNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQTW0bNPHiBSxYwmpbbIT4xfOPWLsEPD/UA9kF0zRmURDQjyhz
	lXlCmD4frZsdxFy+mXUi17406pNHJMbb0oTv0+OKlFv4JnlXR2AOsPBrF6GMWrpwGbs=
X-Gm-Gg: AZFdTZcqBC4MNLt27REnDYLzG7ee3zZ6pkoQilniQjedeTvDX6c3Sug/037tvgjwUr7
	8dndIY2vCPzZJJZRG6SBLdFu++bB544HstA2nwkQNtF09mC7RVdilH1LGVydP8Zv7O8zckmg+Pt
	Ot++PgGYNifcOXDxsffjQc1R/Y+/bVOJn6/QDuvD8q8EVnL3KCafXJ4WYtLGw6IE+kQ4JQIAv8/
	5SItamsePceuCjZagVy5nx1eulJ6vdrwjKgqjOArXSys0nXDPmCPLFpfxskrBuo/B+qF63Znq3R
	fwGYPpI5hXo/zeoTfUGCwhc/o6HHrPkYrH4JYWg0yt1DsU+RjwgkjlHJuGq6vQCPE/tqOzbZXv3
	YmCARvzSsj+Y/MpAbTTvuEZtDf+QpB3/wWSOwulefjUFTdFgs4WfgPZH6bdbUY9YD4dOrvEoMJC
	VgPJCv/GWx4EN4SCdzCXo75VPsNB/+3SmCo8+2dtG7r4LlqhcGUv7XJhY9STMmKtYWC5GuC7kWT
	c+cctjhGoGQEV3Ut7nwHiLBPrg9XbnOZxpW3kElVpxqtLA0sFoPCIEWFJ9d/Q1EaGivWL/1PJxP
	O5YX08uQbO9vEH6Pe1qeXHRNqcHDOLLoAxmiX+4+ELGiufndDSwQD8YdTm8j/mMMrabOorZJH2t
	rsBW7uhkcKTeSoDQDvMR1PBFgglHFV3yY1xRP6ZAIwFjhopER4Obg3HalQJ79yoNYTk07mAnw4j
	VrvwXtERCQrzADWftxxERfoktZtDPOTUiFB3hZWm76ZzwHTPoi7Y4iKYisvlI7PI9X4eegHgKAV
	M6sS4kuBILtD+D279Q9On1xYOTK5Hq4J4iGmOIcVU449TqmCWhtkBDFx9SlIhpG3hoE9TB69TS7
	+g==
X-Received: by 2002:a05:6000:2483:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4e33f40c2b7mr5680096f8f.39.1797008897066;
        Fri, 11 Dec 2026 09:08:17 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm8021533f8f.36.2026.12.11.09.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:08:16 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Yang Siyuan <hsyysy@163.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RESEND v2 1/2] drm/sun4i: mixer: report coverage blending for
 alpha-capable planes
Date: Fri, 11 Dec 2026 18:08:15 +0100
Message-ID: <9CfTnV8tQoyAUuo1t3o_cg@gmail.com>
In-Reply-To: <20261210132216.1032735-2-hsyysy@163.com>
References:
 <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-2-hsyysy@163.com>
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

Dne =C4=8Detrtek, 10. december 2026 ob 14:22:15 Srednjeevropski standardni =
=C4=8Das je Yang Siyuan napisal(a):
> Linux 7.3 added validate_blend_mode_for_alpha_formats(), which warns once
> per plane that exposes a pixel format with an alpha channel but has no
> blend mode property:
>=20
>   sun4i-drm display-engine: [drm] [PLANE:35:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>=20
> The mixer blends a layer using its own alpha channel: ALPHA_MODE is set
> to PIXEL when plane alpha is opaque and to COMBINED otherwise, while
> BLEND_PREMULTIPLY keeps its reset value.  That is straight alpha, i.e. the
> DRM "coverage" blending equation.
>=20
> Advertise exactly DRM_MODE_BLEND_COVERAGE on every mixer layer that can
> expose an alpha format (UI always, VI on DE3 and later).  This matches the
> existing register programming, keeps userspace behaviour unchanged and
> satisfies the validation.  Premultiplied blending would require driving
> BLEND_PREMULTIPLY and is left as a follow-up.
>=20
> The DE1 backend planes are handled by the next patch.
>=20
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c | 7 +++++++
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c | 9 +++++++++
>  2 files changed, 16 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_ui_layer.c
> index 00756ab..57bc603 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_ui_layer.c
> @@ -283,6 +283,13 @@ struct sun8i_layer *sun8i_ui_layer_init_one(struct d=
rm_device *drm,
>  		return ERR_PTR(ret);
>  	}
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}
> +
>  	ret =3D drm_plane_create_zpos_property(&layer->plane, index,
>  					     0, plane_cnt - 1);
>  	if (ret) {
> diff --git a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c b/drivers/gpu/drm/sun=
4i/sun8i_vi_layer.c
> index 09f668c..ab95c55 100644
> --- a/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun8i_vi_layer.c
> @@ -436,6 +436,15 @@ struct sun8i_layer *sun8i_vi_layer_init_one(struct d=
rm_device *drm,
>  		}
>  	}
> =20
> +	if (layer->cfg->de_type >=3D SUN8I_MIXER_DE3) {
> +		ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +							   BIT(DRM_MODE_BLEND_COVERAGE));
> +		if (ret) {
> +			dev_err(drm->dev, "Couldn't add blend mode property\n");
> +			return ERR_PTR(ret);
> +		}
> +	}
> +
>  	ret =3D drm_plane_create_zpos_property(&layer->plane, index,
>  					     0, plane_cnt - 1);
>  	if (ret) {
>=20




