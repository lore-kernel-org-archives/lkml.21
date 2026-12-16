Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411008;
	b=qkYxFYavTPAZTVtTD8Jr3pByOw2SH10OPkslHiup7D/vxIvnSCOS+58tzG0a+uAjTD+w
	 Iylv9OVqJurn8FRiQmsTafBnuN6+PQIZorKzvOzoPo/7kcpnwRlxwmado93DnOUjfX3zR
	 UKOn28RzXcbbw4MJRaBn79FbZtQ3qffeYdS71NTxroSaq9YE0cNQrbnK1xXREN13i0Wvw
	 6NiiUp4P45DGFNy05KMFFKls2lEXGDXjf/LBDLwRPUzF6y/wVuKYSQ5eH/h1LQay8vSBU
	 NRc+o2ViFjtEnQCAx3JEcZdOxNKOGgy2wKJajS2TKfWhnS2njUDwGmqh/CfdhRkQkug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
	b=mO9AzP7QPbnLiKspI5jUAWF5CdkIQmxnTw2fsRa2SwsaGZzzSug/fUjk+GcR5otUd8dI
	 aZzxL400RdxQrU6CK8pkoXJ8O0WVGmMWHl+6dAPXlwF8eKnrG3IZ9RuPWIah4kKomdFaS
	 WSWlQoxuQmZTFshGlTgpBV7wpsno/jw639ZLCOcTnmGKg6p8gky+vg6l++XcS4kJSuYhm
	 GDAA781On+LePtkZITZEXrto4j//LnJK+VdqST5zsspIXC6PBa3cKlCdK+qL7DHibGTBG
	 0U/6B2Qk8i5yN04wyAuTOSaeTHq78+2oV96iZhLZoIBbrkIiX0+yUzm1Xh7Xb018ksw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3gwVzaH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09155606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09155606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3gwVzaH
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ceef2408so250171366b.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:50:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411006; cv=none;
        d=google.com; s=arc-20260327;
        b=WrArwXXH0lIw+fWcreuelrt/d9pkIR/y2xnsOjzYosBQcFSEStL0COyZfGS/90MSU2
         gxWxHBzHlgGykR8u1/6G7al+v3Wx22hAf1VgtTbkNtQ5+UiBaJ9MKYLM47GpnE5zmCFz
         eatWYOLhZrfODmPz9kzHmo7ipLKs1+xx6NGMPmQoiDA4qmTnp6eJPxAuKIA0c99jfLtt
         5GIMQ0nB+LBJimIfkrBnGzcEgJxqmtS7cM45AwR1OX2Gw4x6UARMuAasH/tNMwd/OOGi
         WpZ2TACXutKJH/XJyqYZzSiEZT7QbpEYkhNGAtUUqjUNM7OnOJ7tn7++NepLFagkJvld
         PEHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        fh=WVxlOHN3+8tzDWU6P3mlCTBoTY7aajzJmRT1KkA4F9M=;
        b=r4vGTIAyMw0reuqo4iPfSAtoLjB1Sdk+RCee2b1/PaIDjq1qaJadsdQOA5f0EsVK10
         cVPxnytB3YbCDayiY8wwP7BM4B72Gdc+niZK1gin4804V5AozF97RVd3BUGY2AJDh+hb
         yVbrZC4BF7x24QrZqOC1g8gTvlaMFZGkO1WW3BWJD1CfUJ8240xThImFUfW0h6GEplVG
         wAYmzyUlf90UuVhEgdACyyB/QAxS7qQskQAkkzqteLT9wjHgXPr81nztshBiZj08xMpo
         6KI4h/zmHaogbrZw9Nue8p8JYrVWWjjxWPClUBeNyfl927z8H1sFLssLu8Wduy1+B7wp
         khog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411006; x=1798015806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        b=f3gwVzaH0m2RHuH1GRQoFb6yIQhd0AkYcmBvPlCDpQKnqnMatQpyFB6AKo0umQaplV
         csDiusExKRwdI24pAmzcxQzjYOJdhIC7prDnUOWRg+whZmgw5EHs4IizT84ggAcTJcN2
         n8ovH+KuyzVrz6kVyw+h0EjGTs25KzIPEsL1xvu0BjR9q0K3msTBrCP6S9I9ikectDdj
         mKKFl4Q9LRgDwPO746jQS+2x0miHUc4Sq3bks0pRXK+TijeW0K5GPFhP9kcOJJ0CPlTg
         p8E9Mk6/xpAbjyWSX6zHqLDPXtpXVmQpXqYuUUa0jNVBONRsRAT6sBuNraFJD8EHw8za
         yJcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411006; x=1798015806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pnE4DwrYR6UMzzI4NXflYASHJ2Lx8+yCfc6oYUqAMlA=;
        b=Hl2nbWVoUVYmTXsLgVGeOInFlUyPny0en92A9XKoPCq4Md3gfseOJwwJJSVwZIhMWl
         SSYIoXYiQr02IGCPPi86KwBCyivV/taWBGgnmxhguI9eUd2A/Ti2Q+A8LTmRYumbcpC3
         Hzxg1AELVgZAJwN46xl3a2OJCm9bdVaN5PS6bnZA/25f9mKhfnqJBDcYXh2aE4n/58AE
         tzUsJORlyFvNEWn1gMYYPGeIHgZYhDkG2zazeEKSNpGngnZUtDMUhkKVUAXHfL1EwCSF
         VXBwJamoNG0JSeTArwxqSjFN1irrj7jr1XIw4s/VPuJrXO2ohMVUftnKSvg0YpyEdQcN
         JW9g==
X-Forwarded-Encrypted: i=1; AL+hErGy7V0SZZ7j6QORuHx00MhDN4Dp4hGdVvLVzZeovi8gGr1qTpK4uGslZifZZLOAHtN2cATBXY3L61Bun5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEAFaJdfBIdKeseclPSvbpOq9A0J4/vJF4gdTsVchFAc17S1/T
	aLJKgPk600B6Lwa9Sz0xEd76sTKTLsgcOac3VJboNWiAO/4PDIqrXwtZepzT/DqPH3IaRBm3OvR
	57fzESeJk2mHVFP9OaiBHnjoRw4c63gU=
X-Gm-Gg: AZFdTZfaNx34i2tFYm/sjIIdSC2YSQeK6LzkoVlLHmAok8DBtlG0yefJCzAaVLOax1y
	wOBA+gWR+BktLyrXh6Q/IVHqkxKt7XgCOniq06h0YhLehcFDTcR5/zo2ZTAd9u+lYnJUp9LyHnE
	67EnppsiVKx8Z2ep8/ebhLeM/S/LAXC8DO/zEGhPaTeUL+zmQDpP5K0tkQY8rUun0aIhnLn2ZEx
	c+wei8o8IiDagLAHUXglKor9hm85+Q1KzHsMKiRrBix4HI4o0M/LGUb2eUMFRRoJjOFgl9EJGnU
	VUZLlIiSGKQZbBVUiPIN/ge34H+EFMuAtNHQCa0lfOCx/U4RF1DzuW6coz9abKEHtccRwAAW8cr
	JbakXevHNmEWQ8Hw4rZYNCuyyFZSWvi0Yrnljk9jDjMIhBDXO0dUYlGaFYRXeKUCYeESfXi/WKI
	AzUiFDM5hU6sdGyw==
X-Received: by 2002:a17:907:e98b:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c5674ff9e4cmr97096466b.13.1797411006317; Wed, 16 Dec 2026
 00:50:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215072415.2975393-1-wenst@chromium.org> <20261215072415.2975393-2-wenst@chromium.org>
In-Reply-To: <20261215072415.2975393-2-wenst@chromium.org>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 16 Dec 2026 17:49:26 +0900
X-Gm-Features: Aa3M54ouXAvwPUDbZECSchlSMxyoj1B7N_CCXT3R-EJiNJ9CXpT-8Hy5cCSBXfo
Message-ID: <CAAQKjZOwYXDZBnDju9D_kdqJEdaFfH5ARbfTuPOtL5MWvx-bSg@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>, Kyungmin Park <kyungmin.park@samsung.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen-Yu Tsai,

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 4:24, =
Chen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> hdmi_mode_fixup() currently scans all connectors looking for one whose
> legacy connector->encoder matches the HDMI encoder, and runs on every
> atomic commit that includes the connector.
>
> This causes two issues under atomic modesetting:
> - On an initial enable from a disabled CRTC, legacy connector->encoder
>   is still NULL during atomic check, so hdmi_mode_fixup() skips mode
>   adjustment on the first modeset.
> - drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
>   ->mode_fixup() even when neither mode_changed nor connectors_changed
>   is set. On a subsequent non-modeset commit that includes the
>   connector, connector->encoder now matches and hdmi_mode_fixup() can
>   silently replace crtc_state->adjusted_mode with a fallback mode from
>   connector->modes without triggering a modeset, leaving hardware state
>   (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode and
>   skipping drm_atomic_add_affected_planes().
>
> Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
> directly instead of scanning legacy connector->encoder pointers, and
> return early when neither mode_changed nor connectors_changed is set so
> adjusted_mode is only modified during actual modesets. Also call
> drm_mode_set_crtcinfo() after copying a fallback mode into
> adjusted_mode.
>
> This bug was identified and the fix and commit message were drafted with
> an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
> arm64 with LLVM=3D1 W=3D1; not runtime-tested on Exynos hardware.
>
> Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config =
helper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
>  1 file changed, 14 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exyno=
s/exynos_hdmi.c
> index ad36446c6bbb..a961bf3718e3 100644
> --- a/drivers/gpu/drm/exynos/exynos_hdmi.c
> +++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
> @@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder=
 *encoder)
>         return ret;
>  }
>
> -static bool hdmi_mode_fixup(struct drm_encoder *encoder,
> -                           const struct drm_display_mode *mode,
> -                           struct drm_display_mode *adjusted_mode)
> +static int hdmi_atomic_check(struct drm_encoder *encoder,
> +                            struct drm_crtc_state *crtc_state,
> +                            struct drm_connector_state *conn_state)
>  {
> -       struct drm_device *dev =3D encoder->dev;
> -       struct drm_connector *connector;
> +       struct hdmi_context *hdata =3D encoder_to_hdmi(encoder);
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct drm_connector *connector =3D &hdata->connector;

Using the HDMI connector directly fixes the first enable, when the
legacy connector->encoder pointer may still be NULL.

>         struct drm_display_mode *m;
> -       struct drm_connector_list_iter conn_iter;
>         int mode_ok;
>
> -       drm_mode_set_crtcinfo(adjusted_mode, 0);
> -
> -       drm_connector_list_iter_begin(dev, &conn_iter);
> -       drm_for_each_connector_iter(connector, &conn_iter) {
> -               if (connector->encoder =3D=3D encoder)
> -                       break;
> -       }
> -       if (connector)
> -               drm_connector_get(connector);
> -       drm_connector_list_iter_end(&conn_iter);
> +       if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
> +               return 0;

This early return preserves adjusted_mode on commits that leave the
mode and connector configuration unchanged.

>
> -       if (!connector)
> -               return true;
> +       drm_mode_set_crtcinfo(adjusted_mode, 0);
>
>         mode_ok =3D hdmi_mode_valid(connector, adjusted_mode);
> -
>         if (mode_ok =3D=3D MODE_OK)
> -               goto cleanup;
> +               return 0;
>
>         /*
>          * Find the most suitable mode and copy it to adjusted_mode.

The fallback below walks connector->modes. That list is protected by
mode_config.mutex, which the encoder atomic check need not hold.
Connector probing can sort the list after dropping the connection
lock. If we keep the fallback, how do we protect this walk against
reprobe?

> @@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *e=
ncoder,
>                         DRM_INFO("desired mode doesn't exist so\n");
>                         DRM_INFO("use the most suitable mode among modes.=
\n");
>
> -                       DRM_DEV_DEBUG_KMS(dev->dev,
> +                       DRM_DEV_DEBUG_KMS(hdata->dev,
>                                           "Adjusted Mode: [%d]x[%d] [%d]H=
z\n",
>                                           m->hdisplay, m->vdisplay,
>                                           drm_mode_vrefresh(m));
>
>                         drm_mode_copy(adjusted_mode, m);
> +                       drm_mode_set_crtcinfo(adjusted_mode, 0);

This updates adjusted_mode, but hdmiphy_conf_apply() still looks up
state->mode.clock. The check can therefore pass with a fallback mode
and fail to find a PHY configuration at enable time. Could v2 validate
the clock the PHY will use and return -EINVAL if it is unsupported?

That would also let us drop the fallback walk. If we keep it, the PHY
and HDMI timings both need to use the selected mode.

>                         break;
>                 }
>         }
>
> -cleanup:
> -       drm_connector_put(connector);
> -
> -       return true;
> +       return 0;

If the fallback stays, please return an error when the loop finds no
usable mode. This return currently reports success in that case too.

>  }
>
>  static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
> @@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi_e=
ncoder_funcs =3D {
>  };
>
>  static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_=
funcs =3D {
> -       .mode_fixup     =3D hdmi_mode_fixup,
> +       .atomic_check   =3D hdmi_atomic_check,
>         .enable         =3D hdmi_enable,
>         .disable        =3D hdmi_disable,
>  };
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>
