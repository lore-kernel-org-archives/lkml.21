Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720147;
	b=LIoYZCpwWSENu55By0cwOiSLP2hLj6wPtL0hxgXkdvrCYWE51nQqMGeB35/qxBXF5oxK
	 kLrl0i0+TLyRtI4Cmss+dUUX3bfnLymx9vPAKNNbOP3DSRFSV49j/Wcu9h2PXtma1H6Co
	 qsXwEc0qIfnwJdQoPlpOTbkGkEAmPLqf2umEq83TIvlBR/8Fu9YJvPLekbJQQdDt1Fc2p
	 npMqgfxRh+qETu3fDCTzOkAioCa9lurSjEY7iBisS8BkFcfmQmXaJYIgdYPB4mI6LKy6a
	 prJyCK6R2JdcdQ1YTBv7N6a8sObMgawW87OZ9VBTuWJ2tAmyVs43juilksBqdBwlsIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
	b=ddxus3K3vfMx7yl46tLo6r4xNWfLu7gUsW0Hm5RIHY8qLQALjIKrEs/evoU7XBS6Fw8H
	 Lb5LNWShV4Zi+9M7NiWoVvQa3HnlOX5Z6lN7jI/L/HYGFdiXhyG+/oepTKHt+j7pHEkdh
	 S6iPTc3p4cvjBilmMCmJHsHAclb3hHLmdZn9kQy7GO934aYKSswDeNXU7InTpadY6fvFi
	 iin5s/Jkh2GOHAJ96fV5evcTz4KyxgPfx2Y8yOP1LmUZQYTSM+zVVJVA0vtO1dPpaFShW
	 0Bc2U2rytIrcpaOYCbetKJVH95SIZr0fIDWxVsOcOTCec+IQvpN2OHuGl+LGWbOs/tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="FkfE1/18";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56548606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56548606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FkfE1/18
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so4642733d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:55:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720146; cv=none;
        d=google.com; s=arc-20260327;
        b=IbzhrICsg8i24JwVzS3FtCLGWbrAcGQ2M/hlAIGc2OUTWyZGHZBGdA7tjVREaoFDTQ
         ddaOrGsjg2o/uxGDQ/3CUZ4IvHpnZQJ6dE0B4xHFUvFsduPIGh15SQSUw3ydozn+YHO4
         OFhw64/lfQumDzBVEda5uX9uAyh45cr5h0ZdwqsYvNUTez4DzVTbeqin1wPe/AcVMEY5
         bJcwssujBBlQcvNqg7l4KCOUyF02T5l+urN3yOY2vD7bShqvQreTUsXFDq6PLVkl4Y78
         fqWAiqtJjM/ehs3TPhVfiA9UTJCfLA5igaw8MlPfChGoGTrOxWOZ7/KEg6+BYz9tCfX6
         iLVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        fh=a+5ljUD6iC6n6Tm1zG3Dh3qSI/J7X6wfoIuXYhT4CPU=;
        b=Yzf79Sa6/uAxc/0Fy8NDmbLvjL8vJJcZwlNjjBipqDTH3tKJRW/ckvxlEKyzfhSwDH
         uurK/d/4DK8LeBdsp0NX28S0XR3VIY4TI0eGAiZ7oZmWhG+8JEZ20FaOBVvo6OFeefQL
         5FN+Cftmzb4NCI31/BKISYHSvXrO04jdQu0RX0/wFOmAagJ1bEwC0Bk6KNA6DcoeA1N/
         AsdKqKeCKL/m/olov/aDDHs7Tm4Gq/V4OVciNEaINeeqGWODFNO/3s3X8/uHHUWm41bU
         6xyigUkXLr/3DLuMwQPVxPNitmyKETi1qxGkOM0moYpZTpI7At0BSszJSi6OSKaqYcEV
         /ndg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796720146; x=1797324946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        b=FkfE1/18xhZkhljXFboroIIdTfr0QT+4qI8KRFXatOpiso6bHPsV3cVP60ORh3oMmV
         3D4G6bo1aNffz/qpW6/GbnW6rn5IBn1OZcKnO7qjNHxf3yBFhJxgB6znkjhbgbVrkWw9
         6cJhbfrxVs/B/Mt7Gx+A5Gw3XWQ7V0Aejt7tU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720146; x=1797324946;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYeceiPow2m15YZkAT++TjrfUVWvyknl22GHd+tV6v8=;
        b=gwBULFN5SxIocxxSVC8MrmhduL5dae3rZuw23l/dY/8hUfRi8TBqExmVDXQpAq3Eyp
         xbmNt6DjPROZOW9LVrF+pS7VwPZF85ImRMJRdfHYZvRD72tC9+boTGzawedD7tqPOYpE
         ewY3wevHKWd2sbrZVvqTjSrF7KYB2qmC1rGzO9yCke2X5t42gcwqrrF1hqbnTJxBcM3/
         JsLBds/eZl94MXGBC0B8feORuzMIXc3kXZnDnskA+2qcksVDXrUKznjE193kMU3Q/IYn
         nAGMi7d/Zbbyl1CWQ2IkrCjTi9XGZjDu3cr/d1sI3UwcfYgsr00SIiBOeok6+2p3A7p1
         OWJQ==
X-Forwarded-Encrypted: i=1; AL+hErFH2IVXNf2a8Cpjii+m5i4NOu0lNtESvkzJr17WOn8vUeaD/SrpUQeScQWVHdnahbyHdS9OTYxr0UAPKrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0RC0fzE19pvoZtg0fVcFh2G/W2CkCxi5o1ShFopeuwj+N+muS
	g7Ahde8P+EiLfTWETC0DhqcczMp1dMgoDFOVqLWLCqrdKTD8HYvspBRjZmOGb+2b10lDPlsC/bN
	I+RkMGptueB8nJc90Y9PcXcR1iEX4rYNDXqn8ILn9
X-Gm-Gg: AZFdTZdE2Bgy5twI9zmCS7VlxPwjomw0fPKx9K4XoAYPp8B1Hg+IMSHJj9u+Lp2klTu
	h1h8VTXp2AtJ3pWuTjfPZS1t2OhQjDZuXBCaTDgTKgTDbHiFwC44JonLCHoER1IzZx5Dwlx7HN1
	yt/gSmAo9sPpkQeUZZN9u5xTFRuQ2ja69br7lHz18Z1aTMQ5Y0+K4n0OU7wHfy2QObvXYk0ZZNm
	alOIwaBeo2n64//1Ps2x5nlwofTxKoc8vsoD0/wBB218102QiGsWKZFzWcx/A+YVIzW21MPAxva
	Yd63KNdaQaHp70y958ym7ommho6hTigJ1fN16qkLU4lWMJEayIulaurGc/EAqQPdwxRCfpcSEdA
	T2USz1I6jziYP4Hg9tdXyYz9sznwtCbA+P+sqng==
X-Received: by 2002:a05:690e:bc6:b0:679:a438:f0b1 with SMTP id
 956f58d0204a3-67f6ec8a1e6mr5498446d50.38.1796720146556; Tue, 08 Dec 2026
 00:55:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123072455.2221408-1-wenst@chromium.org>
In-Reply-To: <20261123072455.2221408-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 17:55:35 +0900
X-Gm-Features: Aa3M54onox1o4vLiXzUPiIlPbPb0BocQnjVWOCOL1lLdsoJj1kHe8yjJUQTGoHE
Message-ID: <CAGXv+5G_jAva0eAC2gJ6ggj9NR-ZWPib1oXrExq6pjOHpBm+AA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/exynos: Set supported modifiers during plane init
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Inki,

Ping?

On Mon, Nov 23, 2026 at 4:25=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org> w=
rote:
>
> The exynos driver currently checks the modifier in a helper called by
> the plane atomic check helper callback. This check only concerns whether
> the selected plane supports the tiled format or not. This is tied to
> the plane's hardware capability.
>
> Turns out the tiled support was added around the same time modifiers
> were being plumbed through DRM planes. The latter provided a way to
> describe per-plane modifier support.
>
> Add a field to the hardware plane capability struct to allow adding
> an optional list of supported modifiers. This is passed to
> drm_universal_plane_init(). This also allows the core to generate
> and pass to userspace a list of supported modifiers for each plane.
>
> Also provide a .format_mod_supported callback to restrict
> DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12, matching
> framebuffer_check() so the mixer VP plane does not advertise the tiled
> modifier for DRM_FORMAT_NV21, and validate modifiers against the plane's
> modifier list.
>
> EXYNOS_DRM_PLANE_CAP_TILE and the existing helper are removed, as the
> check is now done by the DRM atomic check.
>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> Changes since v1:
> - Add .format_mod_supported callback to restrict
>   DRM_FORMAT_MOD_SAMSUNG_64_32_TILE to DRM_FORMAT_NV12 (Inki)
> - Fix typo in commit message ("down" -> "done")
> ---
>  drivers/gpu/drm/exynos/exynos_drm_drv.h   |  2 +-
>  drivers/gpu/drm/exynos/exynos_drm_plane.c | 49 +++++++++--------------
>  drivers/gpu/drm/exynos/exynos_mixer.c     |  8 +++-
>  3 files changed, 28 insertions(+), 31 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_drv.h b/drivers/gpu/drm/ex=
ynos/exynos_drm_drv.h
> index b126cd129944..ab0edb826261 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_drv.h
> +++ b/drivers/gpu/drm/exynos/exynos_drm_drv.h
> @@ -92,7 +92,6 @@ struct exynos_drm_plane {
>  #define EXYNOS_DRM_PLANE_CAP_DOUBLE    (1 << 0)
>  #define EXYNOS_DRM_PLANE_CAP_SCALE     (1 << 1)
>  #define EXYNOS_DRM_PLANE_CAP_ZPOS      (1 << 2)
> -#define EXYNOS_DRM_PLANE_CAP_TILE      (1 << 3)
>  #define EXYNOS_DRM_PLANE_CAP_PIX_BLEND (1 << 4)
>  #define EXYNOS_DRM_PLANE_CAP_WIN_BLEND (1 << 5)
>
> @@ -112,6 +111,7 @@ struct exynos_drm_plane_config {
>         const uint32_t *pixel_formats;
>         unsigned int num_pixel_formats;
>         unsigned int capabilities;
> +       const uint64_t *modifiers;
>  };
>
>  /*
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/=
exynos/exynos_drm_plane.c
> index 020e8c9cf7de..92ed00e2b6f9 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
> @@ -8,6 +8,7 @@
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_blend.h>
> +#include <drm/drm_fourcc.h>
>  #include <drm/drm_framebuffer.h>
>  #include <drm/drm_print.h>
>  #include <drm/exynos_drm.h>
> @@ -161,6 +162,23 @@ static void exynos_drm_plane_destroy_state(struct dr=
m_plane *plane,
>         kfree(old_exynos_state);
>  }
>
> +static bool exynos_plane_format_mod_supported(struct drm_plane *plane,
> +                                             u32 format, u64 modifier)
> +{
> +       unsigned int i;
> +
> +       if (modifier =3D=3D DRM_FORMAT_MOD_SAMSUNG_64_32_TILE &&
> +           format !=3D DRM_FORMAT_NV12)
> +               return false;
> +
> +       for (i =3D 0; i < plane->modifier_count; i++) {
> +               if (plane->modifiers[i] =3D=3D modifier)
> +                       return true;
> +       }
> +
> +       return false;
> +}
> +
>  static struct drm_plane_funcs exynos_plane_funcs =3D {
>         .update_plane   =3D drm_atomic_helper_update_plane,
>         .disable_plane  =3D drm_atomic_helper_disable_plane,
> @@ -168,32 +186,9 @@ static struct drm_plane_funcs exynos_plane_funcs =3D=
 {
>         .atomic_create_state =3D exynos_drm_plane_create_state,
>         .atomic_duplicate_state =3D exynos_drm_plane_duplicate_state,
>         .atomic_destroy_state =3D exynos_drm_plane_destroy_state,
> +       .format_mod_supported =3D exynos_plane_format_mod_supported,
>  };
>
> -static int
> -exynos_drm_plane_check_format(const struct exynos_drm_plane_config *conf=
ig,
> -                             struct exynos_drm_plane_state *state)
> -{
> -       struct drm_framebuffer *fb =3D state->base.fb;
> -       struct drm_device *dev =3D fb->dev;
> -
> -       switch (fb->modifier) {
> -       case DRM_FORMAT_MOD_SAMSUNG_64_32_TILE:
> -               if (!(config->capabilities & EXYNOS_DRM_PLANE_CAP_TILE))
> -                       return -ENOTSUPP;
> -               break;
> -
> -       case DRM_FORMAT_MOD_LINEAR:
> -               break;
> -
> -       default:
> -               DRM_DEV_ERROR(dev->dev, "unsupported pixel format modifie=
r");
> -               return -ENOTSUPP;
> -       }
> -
> -       return 0;
> -}
> -
>  static int
>  exynos_drm_plane_check_size(const struct exynos_drm_plane_config *config=
,
>                             struct exynos_drm_plane_state *state)
> @@ -241,10 +236,6 @@ static int exynos_plane_atomic_check(struct drm_plan=
e *plane,
>         /* translate state into exynos_state */
>         exynos_plane_mode_set(exynos_state);
>
> -       ret =3D exynos_drm_plane_check_format(exynos_plane->config, exyno=
s_state);
> -       if (ret)
> -               return ret;
> -
>         ret =3D exynos_drm_plane_check_size(exynos_plane->config, exynos_=
state);
>         return ret;
>  }
> @@ -308,7 +299,7 @@ int exynos_plane_init(struct drm_device *dev,
>                                        &exynos_plane_funcs,
>                                        config->pixel_formats,
>                                        config->num_pixel_formats,
> -                                      NULL, config->type, NULL);
> +                                      config->modifiers, config->type, N=
ULL);
>         if (err) {
>                 DRM_DEV_ERROR(dev->dev, "failed to initialize plane\n");
>                 return err;
> diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exyn=
os/exynos_mixer.c
> index 9b210ff7449f..5da871e5ac9c 100644
> --- a/drivers/gpu/drm/exynos/exynos_mixer.c
> +++ b/drivers/gpu/drm/exynos/exynos_mixer.c
> @@ -93,6 +93,12 @@ static const uint32_t vp_formats[] =3D {
>         DRM_FORMAT_NV21,
>  };
>
> +static const uint64_t vp_modifiers[] =3D {
> +       DRM_FORMAT_MOD_LINEAR,
> +       DRM_FORMAT_MOD_SAMSUNG_64_32_TILE,
> +       DRM_FORMAT_MOD_INVALID
> +};
> +
>  struct mixer_context {
>         struct platform_device *pdev;
>         struct device           *dev;
> @@ -148,8 +154,8 @@ static const struct exynos_drm_plane_config plane_con=
figs[MIXER_WIN_NR] =3D {
>                 .num_pixel_formats =3D ARRAY_SIZE(vp_formats),
>                 .capabilities =3D EXYNOS_DRM_PLANE_CAP_SCALE |
>                                 EXYNOS_DRM_PLANE_CAP_ZPOS |
> -                               EXYNOS_DRM_PLANE_CAP_TILE |
>                                 EXYNOS_DRM_PLANE_CAP_WIN_BLEND,
> +               .modifiers =3D vp_modifiers,
>         },
>  };
>
> --
> 2.56.1.831.g720f3f5937-goog
>
