Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797741867;
	b=RWAWvX9V35WoFM9PJ4vloE2AliOigm+ZJCsdd20tXfF51lgI3ewOfyIpkq4wRhMz5z6b
	 02bkSKscXKN1O7r27x1ormgvNxoEg8tpCbelfzxCryX7SXUAn8BZ4Q5wy2OC78loxm479
	 knAvFJ2xXnnP7cdOlxnK8rEEUPMtG61Qx/IEPQ5iQE+9dLmZ48EMJrcGWQ2pvugYvhzO1
	 JZBIxqBv6uvicv7bn3BeJVBBzV08pnNWbf/37yk8kr2fYHSA4jVZVqAmvzaG84yrF/343
	 ZwTclvrMiggRfzgcSmEc5PmMETL1lxqj0TE30v5BBR5OsuVILjlgjKYJZ+kgLFdcxnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
	b=CTA91p13TdENDzFqXSCs+04bxArPNcTypz3LnT23QJRr205m0ZHRqiY66vJ5a7kfTgj0
	 hfUBJU64XDffxlxlJPvqPc5eP7kqrGsuNdTcoA+Uuzg6sbuXmWUuoIGYVOQ45jYR0bvQ7
	 gTvdcUZpRPfNan3u4DMYsdRyGgwgu5WkQesxRHXI/Pa3wDTV8BjS8ONzQF4MhYvhgRWZt
	 9y5dHFx/XTL0/oUmbDqDJRdox+BbcSRnhk5tT24CmGvoAwsRyD8y/+9Hk3Wpf4O6/7ZKg
	 41PGJjWGjU9QqfVMIN6O/JIOB9rcQ0hXQE0LyMHC4nIlP1Z2ulduWOXT8VZcy8DszWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=pUIj995S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FB1606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4FB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=pUIj995S
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56c646b924so243059266b.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:44:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797741865; cv=none;
        d=google.com; s=arc-20260327;
        b=RaeiAaQGb/xLZeoBGUm/lqyVasTOO3NSGaK0kD53Y1UJMZU9ylioGXC5Q6TyNDOCex
         LhzlNPDwF6ZIobFElMNmcn1Ao7P03kpEqKQRs2voysf3dVuvaf6KW9ue6fUqrqPcTQAT
         lIm7n4c3jsl7iu7sSfmnLH3IuqL1SlMHD/pbR4Atpv8kjnQcAjNZpfLNdQ+kCyqMfrDR
         mxz79QdyaAHxjfdBqOXd4J67jQ80U8iZi5jHe0kmO0G1A4Nd/lluKy0mKB54oo2j2LUX
         Oqnl8mMWiycOzshK3iIXDlJ/rol7sJsa6bHlAljt2zmQF+yIhRhSchScVItQQkT/yDjw
         Bk/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        fh=7CTw6eBm4XqRza7W8L4s7G4XvFQGACVTOKUAQpDXPJQ=;
        b=ntHFO49K5VuUfWb6FbQ/GinSi5U0Drq+4Z56qZt3b6WCykA2sGfNC0GP6V1iYBjvCW
         rUKH4nBjvHWkvErAVfawvcTsUbcp+UaQ+iFZimpkSO2x23xzsQ1kjT1Q+DATiiGuXiXg
         FxWEJFJ+UTbecpvVDjAQNi2lzRrtGhPBsWT9786GjQFxg2OWE2rDZwaWeFfeDQOml8+x
         7RbdnzM1SIMld3zU83s9tG6vqmDkISzK12PcN/+kQ5BROsT0yXvfvzt5jfHFeDhR34kC
         mJHYEsSCOBvViM8AsVdYh0af0WWZOWbFF59rSrSysvva1jlanVV68hh4wJE1zBZwlcjK
         lvww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797741865; x=1798346665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        b=pUIj995SPV8e9xZplZwXjqMvHi1Rl/dA/f2CjP8ELknvZNske4koJTS3HHU8ilaRqu
         kw7WBuWHlJ3jACTqt72BgYL4C50RzZrYXd0pg8W9alFU+/TDH4UnfMmo7lVVwkhKZjYJ
         boYnmprZf776RF5KGvaoYjewY4wWTFkHXMAZneBrOWO8Qo4SDapVn2x/3wPAi2BpewJ7
         8lmLXOHwv3zfajy2LNViKBelxj4aOxlI+ROVuOKIYwbvRBW06wBN+JWhuC3yBveRa8LP
         Dy56Os2ASxVsg7MkYRuDRuXK92YY1oNuTm6xkCUWmdzvip1rqy3rXHO5m6zNNLSMca0d
         P7aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741865; x=1798346665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjkWPpOXyA8rECRbRnKWUyM7q0nnT4rwhFSWrYyItww=;
        b=GMAlcdjTKtoHEuS+Lb46oGDK99SYQvA+xQ5nIY+TemTJilwwQ/SmzTCNQlPD4v+pEe
         hHNYUteGVh2TXFDO39cZ6ms2QvEXcZ8ZRZFiZUo4WF09AzwAz5rxNWDOHAstmRbs1u1o
         ViSqcFzma/NLgawjvm7ROO19bf48BHD+JvSBqyCVF3ytHRJcIb+v6V4ZY/kJReZ4VC+W
         u9wIUxMxU2/gNBPOtU8keabQlcGjxLR05nd4cQ9m10QxBxHba8n8oZoQmHOzKHIfxoZo
         ncg//ItbRtGoiICkXpZw107rxTo4VKWDTqhSGJvbrIDfpnSqioAUdhZ6Jc/FiCunK7NC
         Lxsg==
X-Forwarded-Encrypted: i=1; AL+hErEVHFLz4QG8pbgDloeSedRqzgxlFSsrdb0fhvbdyLQPJ/ygRDwxN10Syyz2jXyO+oIL3i8mI6H+NLD5E04=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwSXtj4SW/YDR77vfwguHtjRYY+sylZBvP6yHhBUjXUAlrNaUK
	Ib3G5zUyBkk9OJ2/FZfdMqYgEJSbRvs8S8L27Snx2iKQ3ousKrbyt5XLsNgx8Md6zkj2Np2xfIp
	LpU+pnq7QhaJhdjHDu+bwXJ55eTEWEpz/aQhDWnf2AA==
X-Gm-Gg: AZFdTZcVPcSMCs2g1kNnKR4gvHh3oEeTSeYko2FUq0i+71QAQK4/9fSqEnNy9Q7qzpW
	6kslGn8hv2jvxBHUlj+fSLxITTIp71gwJ6EoMSsWPp1p7DUaYm/kxm/iS+Vib8o79j1AvkR6xrZ
	/mwiORQQRzP/1O9GYFDRDvrvKZuZVYVxqFjarBQIgzwAcPkPtKkwKK68JNG0ocPebCjAE+EDk3O
	hfy6/YtpMvJgjvdO1IQOq+X0NbCfrKIMNRtakmysZrAyfWO3rhZURXaYyquBL89oirtuQ2xLv9j
	HwC2DZLHZ8w7bVQx/iLOMr/sYhDvncpbpiTOWVz/0DwAg1RoyJ0lcwz82i9Vjv/fade322kiRSu
	kPfiXoVIrNQIfQlM4VMsBdmNXGPgFLEbluez3B3YdF1VeWpGq78kyy81YenjYjCJUocY2zRUaFg
	e9ByWYMZKBTncx
X-Received: by 2002:a17:907:e8e:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c599c725361mr177332166b.43.1797741865101; Sat, 19 Dec 2026
 20:44:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-3-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:44:13 +0400
X-Gm-Features: Aa3M54rinowF4g49XruMOBJ6P-cRWqhdqrp2Od4U56JbnsBgICNi2WmSxJyNheY
Message-ID: <CAKTNdwFENnVV7BH7Dsnz+s3GSq-OSgXTU-_11x9pHdYY+9pJRQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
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

On Sat, Dec 19, 2026 at 11:34=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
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
> Changes in v2:
> - Relax the frequency tolerance to 0.5%(Alexey).
> - Try to get real frequency of dclk(sashiko).
> - Use drm_dbg() instead of drm_warn()(sashiko).
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 59 ++++++++++++++++++++++=
++++++
>  1 file changed, 59 insertions(+)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index c7e68981707d..75389b190af5 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> @@ -2065,6 +2065,61 @@ static int vop2_crtc_atomic_check_gamma(struct vop=
2_video_port *vp,
>         return 0;
>  }
>
> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> +                                      struct drm_crtc *crtc,
> +                                      struct drm_atomic_commit *state,
> +                                      struct drm_crtc_state *crtc_state)
> +{
> +       struct vop2 *vop2 =3D vp->vop2;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       struct drm_encoder *encoder;
> +       long request_rate =3D 0, round_rate;
> +
> +       if (!crtc_state->enable || !drm_atomic_crtc_needs_modeset(crtc_st=
ate))
> +               return 0;
> +
> +       if (vcstate->output_type !=3D DRM_MODE_CONNECTOR_HDMIA &&
> +           vcstate->output_type !=3D DRM_MODE_CONNECTOR_DisplayPort)
> +               return 0;

Does the same logic apply to eDP, too, especially given that it can
drive a regular DP connector via an onboard adapter, as I believe some
Cherry carrier board does?

> +       /*
> +        * When the HDMI PLL is available, we assumed that any frequencie=
s can be obtained.
> +        * Otherwise, use the system CRU and check if the frequency is av=
ailable.
> +        */
> +       if (vop2->pll_hdmiphy0 || vop2->pll_hdmiphy1) {

Can we also check the link type, so that the logic doesn't break once
FRL is introduced, which uses the PHY PLL for the link clock instead
of the pixel clock?

> +               struct clk *pll_hdmiphy;
> +
> +               pll_hdmiphy =3D vop2_hdmi_phy_get_parent(vop2, crtc, stat=
e, crtc_state);
> +               if (pll_hdmiphy)
> +                       return 0;
> +       }
> +
> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder=
_mask) {
> +               struct rockchip_encoder *rkencoder =3D to_rockchip_encode=
r(encoder);
> +
> +               request_rate =3D vop2->ops->get_dclk_rate(vp, rkencoder->=
crtc_endpoint_id,
> +                                                       crtc_state);
> +       }
> +
> +       if (crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_DBLCLK)
> +               request_rate *=3D 2;
> +
> +       if (!request_rate)
> +               return -EINVAL;
> +
> +       round_rate =3D clk_round_rate(vp->dclk, request_rate);
> +       if (round_rate < 0)
> +               return -EINVAL;
> +       if (abs(round_rate - request_rate) > request_rate / 200) {

Can this truncating division misfire for any non-round rates? It's
perhaps unlikely, but swapping the expression around to make the 200 a
multiplier instead of a divisor might be good regardless, given that
this only runs on AArch64 and thus won't overflow the long type.

Best regards,
Alexey
