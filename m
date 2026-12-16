Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409495;
	b=goRUiX0ViLMYx4iTv3QArSDCTbWTuwPULJou4OvWP+g5VWeSaMmR+aRiU7B8jDBWppSW
	 NHMTivfaUzQTQ9y1/u9Dmnmw4vLRVS13xF1no0H1FLIDgvlbBICbvwT8dFID4m5uoVBfW
	 EYm+HOOAli3+HXbq0KXw1TD3sg318Xy24nv7oVeCltFOOk4+aE2D0o7oyU3vF0X8q3eeh
	 c+CbXnrPOyWnMNQkLfMFx9rxCyOWKhmHwxFdcnKnHEfhNuJTxEm+YrXcrlfwjWwBhzd8H
	 TH4rgk4VOOl+oDTrk9LsPo5kqs97+AjipEkBnoobYXGh13D2h65SEDlV5XJdzj2V0yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
	b=wzjnaxmBYGmY0/wW2UkB2T4GWXQHDT1z6iPawL83DAfydqa4nzplH9dqAIo2uEh6CUZk
	 ZG2VYj2oynU8V3BOPdih63HETc8jdeScrtgDCiFqvHOpRrqEWb5GUcOdigQ2ChupHKeDT
	 ln3ulBL7E9jp0n+57yCkLQksduFSX9d1uZebrupJBIKjAYIdVDsGg2TotGyQ4dqFN4LU2
	 l5j/A97SogKHATdwgofeRHv3rC+qHcrsuzldw+7CGBTS5CFygeoUQU8VrfWwvFMlJVTlP
	 se+RE/hL4LFh7qRxBomhKzTzCsITFYGgoyFL+qvOWtOpTKT7b8JyJycZ2EhBlyZ+yPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=k1Jq8IP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05047606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05047606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=k1Jq8IP2
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so1768275a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409493; cv=none;
        d=google.com; s=arc-20260327;
        b=iwoI7sWKvK33vmGCfcduBQhhS2c9zxtv3actbLk23wW5i1A+BeiCu4Zu7yXczdMntO
         6xXz8BMcGRsNuxlDNgM7RAyVV7s2QqNK4lFgHOnBi6lPvlj673t5O/uzczQjPdLE0V8M
         OT1pB1/AtS/5IqBJ8I4kDIUsLK0tW1t9JbFuNRZY90muNvUfdCFLY3K2W3qWT8GxBowL
         kz/aoLia82HZUKAAhKD7wN5xniFb7+E2v3Y0vlaKFLXPo0yzVARJAmfHTBE27LqjfG4I
         YwyR06/6SeHQr3mm8fpajdyRJBjcC5KNm8HOHgBKU+OWfF310ZUtdW5yWtt8ymFxwkIa
         SEAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        fh=PHb4zHRBFwFd+4mk8GADoYRQgUvMDBCI8YCWX3lhFPo=;
        b=MhToQM67JyrtjZP0+DruKvKfVdhhYT9A2+YbvuF9XY1dx4H1cCPGwBO1KW6RTRjxD2
         F2zN/cU6J0KngIRSVgbNJaI/aWjn0RB1E3aVQNLWZAwEugWg3FHAVlYreMLQuov8I56C
         n7uNZnzKliVWpJonliW/ihdQUCCm872fcnBTrENaq2v/jf1TF6vdvlHuUCRyaRjOeIa3
         enRQ+8TvXGjF+zbDKt19TbFm9yWxnEUIACZZcn4hZKUNQRAHrOLOY13MIhRfwqjKGdsi
         yS6TWZKj/Tl0dkRapW0+nnSb5MFP7OgdChTm6MvfxFTGG8P6dWQcIYZ36pHpLWO35H3y
         8Edw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797409493; x=1798014293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        b=k1Jq8IP2G8GG3nj9h5zNPo/a7MEiWQmrJhPZ1Nz2qMydTktImlt2oSFnJ3wxPMoA8B
         EGfR/4gFHq9brrvy3KQY5WFStJOmTbPODbfir7wc9uCsAerikzyS7GowBeIV5MWqAnq+
         XkA1xo7UKpq9I6FjZeAj0JdnLeTC4id3Vd5P9sag6TUiMWuG30jx0inqk+3sV18TlUlK
         BoFFZoAnE+6+LAf1ZHOj7UTnPpFhsWgTJFVWdXF2b8kkd0JgN45xLMi52fsnBaOXTi/o
         n0NdLKPSMLzOrTA2B4H8o2EoUB610+nx7oKR0j81hF1XuHsqa0dFdm7m3DZVXO/enZsq
         8dJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409493; x=1798014293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qJCJItioa1Knu7qDfBcBrdgsY3uvYQOEOy6gSkN9uw=;
        b=iB3jaGFBUcWWrxx76gvQn7FA7Y6oRKNcjN+RZmOT1LJ9all29xYnpLrvA/1IWAdxqA
         gUiuqEp80vFOt1Imv+GluciE2OsmtCKhFQwiUmUnyQWZ9GgowsJDTzdhrR0PBiIhpH7Q
         1W7CScXHHe8zl5z/Kh1NVsPXMcvNTSUiDwX8Jp/aNTB1fao5ptuCWUExm1dOAFq6tqLN
         yAyQEqKoFVHT7bwpJ/YfyCBGm71GdejEmEiNtVSDQg6m5Y5P/dK7VUF0eJHL45mWQico
         m9yQsUPPQLiZOB+Sa/i7sIdWo5UMvvMr+UXLABpCnh++MsLEu97HIVg11Pke6S+BjvIw
         fbTQ==
X-Forwarded-Encrypted: i=1; AL+hErHu2GM1F49AHJTMco+MyGOBI6A5E4hL3lq/RU08FwPRfVubnpl6P80QA4zlUU6Ln5S4lsc4J2BNDlL3wfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGagJytIzCqOTyCVZpeAymddDgIp9Ht2qmzkt98fdARUuoWN6MG
	MFGyqMcHxNWctHVT1drpNJSDbBVJRPZjRGqrIKjDENnFvVd6ysGMULGEeJge6M75k0BUV/YWy2d
	d7duMmK1vaBx4gJkAHJc2EXgOBI+337G/+ErgzK+v/g==
X-Gm-Gg: AZFdTZeAS3VNt+rmBs3a1eEhR5AM0e06uw/iEtg0xThDjHQtvrxjRQrf6rTsHJiPjGp
	sfawMQ+UmgWHRzXjn6IVYs3b9DmzwQs3uQTgIQWmcu0AH6MwRF83gi52ZnvE/CJ/L7w+VMb5AIF
	Zqnke9r8RN9QYzVsa5mWdr6y+jkF6To2Hq7co/QP7Fv2YRaFDZKX+izEXXW9DKZ7SZB30IgEA/2
	kTtjtZa+WNpwiWKYzpous1wzzfNzrT+BOls691rX1V7qO6XZl6AgCZ5XLMIOzhnmrer60dBdhcY
	URHuuitRqDVtHp+zbJGi88h2BZslxYtNQ5bUhTuLJuEUz8dESQr5yYfpwGvqFLUZyDRQuj8JN8p
	9KglFgsQYalpNtGZWcczwzpJ38ojcm6M84IDDqdxb6esUPMIvwIHg2Rz9x4JWQ4ReSFwNdtuuYw
	dnKZhr/gv0QSqIKw==
X-Received: by 2002:a17:907:3f1a:b0:c55:71c3:b7a0 with SMTP id
 a640c23a62f3a-c566e24b59cmr169895666b.6.1797409493394; Wed, 16 Dec 2026
 00:24:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
In-Reply-To: <20261215-vop2-check-dclk-v1-1-cf6c97d13d92@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:24:45 +0400
X-Gm-Features: Aa3M54rLVE78ndIVKSvXva_pfhalDGT1S_P0EQ-xbWG9L9ExO-Pu2rdgmBDl1Kg
Message-ID: <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
To: Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Andy Yan <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chaoyi,

On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.com> wro=
te:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> HDMI and DP generally require an accurate pixel clock, otherwise it
> may cause display glitches.
>
> Let's check it in vop2_crtc_atomic_check().
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++++++++=
++++++
>  1 file changed, 29 insertions(+)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52..16c0e4ae24d1 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct vop=
2_video_port *vp,
>         return 0;
>  }
>
> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> +                                       struct drm_crtc *crtc,
> +                                       struct drm_atomic_commit *state,
> +                                       struct drm_crtc_state *crtc_state=
)
> +{
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       unsigned long request_rate, round_rate;
> +
> +       if (crtc_state->active &&
> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_DisplayPort))=
 {
> +               request_rate =3D crtc_state->mode.clock;
> +               round_rate =3D clk_round_rate(vp->dclk, request_rate * 10=
00) / 1000;
> +               if (round_rate !=3D request_rate) {

This looks overly strict. I'm pretty sure the VESA spec allows for a
~0.5% tolerance around the requested rate, so this check will fail on
perfectly workable pixel clocks for weird display modes (i.e. not 594,
not 1188 but some obscure non-round rate - I've run into a lot of
those when sampling a dozen of different monitors my colleagues had
access to).

Should the check be on a range around the requested rate instead? In
my testing, up to ~0.2% deviation worked fine, but not necessarily
0.5%. This is important because we only use a table lookup for PLL
rates in Linux, lacking the automatic parameter calculation that the
vendor kernel and U-Boot use. We cannot realistically anticipate the
parameters for every single obscure dclk rate that every display
vendor decided to include in their EDID.

Best regards,
Alexey
