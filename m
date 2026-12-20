Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797740867;
	b=IFP/Z146+H3YPecIlMk0dVYL9ny4ujGqkdVl4l5kA6gyu/IHRYCn32fNjjjv+irWD1hi
	 O8sUdzWKJJE1tPH5LeuqyXR1YPveQvEWoQjoVY/5CP+DaySR1AgKV2wbpY8rtbXcMCvs9
	 QrZg1u5cOopIZk3ffHbG0pfZkXWKmAtcsVZXnGs9Fq572kTyhDElJxQB53isnkjs0J5Wn
	 cHXsteVNbNSmDgoz0HXDule53zVCSZ+ZChF0UE3OiNkg6uM4lgLwGXPJ8c6iqn8oXcp5R
	 cFDjxpiKjN9MyZw9vnFWQgaUEo3189p/hOmVmUnprtgzgU6c4ciupWaKHeVBdmtbXfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
	b=xP/8T1SAcTBFJ120ZxTdN8jquc4IDT3hZy31eWVPlb/3smI6e861FWepm7q0g2KeLM5i
	 crH2IZdfL0qXOPFFaZP24xmRwsSRqEWEHOAEdBuf8Lort9w8zxNZMxRaCVPxs2DTlGIUD
	 /+/+NO8etUGPw22VnSmJVtzA45/iKW9m5yw32emciltTsUu1np/X0FSolwV0tuWCUplq3
	 ojBqUKniRprU7+N1r+awiB6HBE0tN7/Qw2DHWHTXljSE/QyA6Ofogl90CPCXI+cMbCRdB
	 SAifzRvFHfXHOwPOKF/yNjJD7f2n3f6pjhPvmv+HFtJQQPoMeed85FB/eBWDtkerNCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=d6olf97J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08788606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08788606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=d6olf97J
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598d65ffddso204590266b.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797740865; cv=none;
        d=google.com; s=arc-20260327;
        b=P3a+kgA8kL9zu2naRDt4TDY2OjpGWeH7XmZj66Ltpc/y4c5fH238bZkGbM9GPdS82G
         aSwWdPoKxUpXwAzEutJWrhNKjXpBESf9WliBtjsvEFbz+HNLivcNt8H6uKaK2B34UcHR
         GHPs1tTAUtExPN8whY+NACAQA9H4safQCgGPTb6jgWQex9MixRdgMXbGEekw7I8w6pos
         IEFqCEwOXaNq5NMjHTwtuqsYxqabrtNdg7zkH9q2yNZKV+rRBjQ+/YCInEGsqCEVlzn+
         QUdOGxOXKdzlNWLr7CFeavW+5CDBTtdwRIPtMhd5tNTPe9hXsQcDZSXdZKd2uY43BNQu
         iHKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        fh=okSy7RSjc+yu3nm7DiK+h92neyegvde7JmOG+BmzSyg=;
        b=Pedy91FmXIIpQDRiPDxjwScwxcT2hKV+/SDnItH/jx0QF4IQgGdhxeKknj1HpYkmIT
         4f1r0EP+inLypjMLdTxGmsYd+p0M6MI4mdemFmwWjkfGsOHumtJmBiOZDJnBSoULSRxd
         dhPY19Qg+IMGVe/Xn51JaemsI4+LgUgjom2xBrjrVaNrIpV+ELP2a0oJLHe93QFfkWw6
         rjybnPm24z0l7DjZHoVYz3+TYWbzdh5xT9Mr//SzDFKErcXgtkJZ7s3kq82FB8R6ZOEv
         VLjyawM0QRDhDC1fvfpAKiKpB3jVLxz5How34NXP2iQ52fMJT5jw4sRaFL23n5Owcv7D
         qg1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797740865; x=1798345665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        b=d6olf97J5RjlQ5ZAzqagPHr3/CbiNM3Xv4iJdyU3r5p5h6vH8onKwJa2oktzJpYdLd
         JZqBm+7QPcET6rKSrzAVEvCAOPI5NpySQ7AVB0gfDL/TlGSxRAvRfpXI1Ceamdx5O1z9
         AugBHXPHdx29aIRStuBTIKA9/qF9649BEtyTrwnV96FHG7kuo23xkQRHZvGne2gl/bD/
         pT5iI8N3eWVZV/+o0n9hISFAZnVTMRDGT4G06zEsCMgbWnwx2gRipj8eZl5gPYPP0yqP
         NDIpl3pfYqXhn+r0A4SokL3pP8bJLkL93pxaj9SMjCAAh4wxhmRqJjgJPYZ1X1rm1TFG
         1d0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740865; x=1798345665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R3gWw7q3ZMCMZZhgaUO3w+4GMqkXFehO6DrhQp7N3c0=;
        b=rhlc2G93O/kk1CWA4+NmtSjngGp0llZzX2yP5Qr3vskGThR2qFMhmVpIoo5tDGzDm1
         lBz9C2x6QBQ2rY5y9bu7j2A5ZZXKjCMulK4g9cRyzkKz/yqrE955/iXQcHu/sT1rOkKP
         IC1mH7TQnJu/Sxr0ZA+164KCfi0c2jZUjn+djKJhb2w2hfLGQzUPt9zGpehoClCtnliO
         XCF1NzqMfopHbrH3weL6Z48+fi4UYzX7okbNfVWK1S0CPjoh4J44TqgDCioAI7mJYf4e
         yJiNn5HVLc2iTyaOsGqCgSLp1mMAlZGYS+Db1OlwWp1FLmvD/h6vsPYwulkT+OHaukUW
         jyWg==
X-Forwarded-Encrypted: i=1; AL+hErGhM9Pr4i/R/16t7WYeCVLvoDQmTvk18DOk1L9/VKJB+59mv1wTm2Ib/FlTwVAZ6zA/WYaC348FtNaAb+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi8+hRoI16xsMsRHW7ADIw1kONPvQ7TWjSs6TLiU/5CXlPloOj
	sHwvtPrR8+9AzLmy//btlzySpFD4VvMrrTOYQHCfqnP+jRUx5GaAdYmtsf/6r/xisBpRKAFQFLZ
	/2qtJsW0Vf4XakB2mPczeE4zi7tazVYlc/x29QQHQzQ==
X-Gm-Gg: AZFdTZcMdf+HaHYmZ/AWdJJKnhRjwczcmjTtHrEkBv4q+59JQO4Mj1MMe3vLbtUuhYj
	GHYwZyFY9e3kcJNKoORpbE0MgSyMESDKkRjIsXj3Ie2RCW6w6+Yq6z4igVMTZfj83Pxtx6KaNh5
	ayovp0znDc77/ke9zr6aKGsei+YBfVzJuP9d0UhgYZFn3TvMfvTofpI2YXZAo8UNYEbVJ22ESL3
	1PFpeJwwKh3ALI2Muk0U26K+uYDJScnhAuow9v2UUjQuP1pjLHP6TxSupBdS0m1YM0+EVmYXQvs
	CWhKSna1/2IBH2EuESlYEGDe2lEHjwIecl3EtVjhIMKL97Mvnb1tBn8dScZVTY930ac7oJEkKJq
	mTu43K8j504I4dgOm5nF1+u43LsMaaPHMCV3Ww/4fDsc1VMCBuwegvQXeARr9l/BOiZ1OoVqzvQ
	ixue+/+SUr8iHj
X-Received: by 2002:a17:907:3d88:b0:c55:f4e3:8485 with SMTP id
 a640c23a62f3a-c599c6d9aa5mr145210066b.24.1797740865150; Sat, 19 Dec 2026
 20:27:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com> <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
In-Reply-To: <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Sun, 20 Dec 2026 08:27:34 +0400
X-Gm-Features: Aa3M54o7ppAPojOfurmZG_gv1W74jKcpKS8wTWXrTyTq8jdvkZx_ZdUF_Eze3TI
Message-ID: <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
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

On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com> wr=
ote:
>
> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>
> Add a get_dclk_rate() operation so each VOP2 variant can calculate
> its dclk rate separately from setup_intf_mux().
>
> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 ++++++++++++++++++++++=
++----
>  2 files changed, 41 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.h
> index 1c2d7d97a6c2..a2909896ab28 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> @@ -270,6 +270,8 @@ struct vop2_video_port {
>   * implement the proper behaviour of different variants.
>   */
>  struct vop2_ops {
> +       unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int ep=
_id,
> +                                      struct drm_crtc_state *crtc_state)=
;
>         unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, int e=
p_id, u32 polflags);
>         void (*setup_bg_dly)(struct vop2_video_port *vp);
>         void (*setup_overlay)(struct vop2_video_port *vp);
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/d=
rm/rockchip/rockchip_vop2_reg.c
> index c44648e1bc0d..d17bfa54b516 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> @@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned lo=
ng child_clk, unsigned long max
>   * DSI: mipi_pixclk <=3D dclk_out <=3D dclk_core
>   */
>  static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, int=
 id,
> +                                        struct drm_crtc_state *crtc_stat=
e,
>                                          int *dclk_core_div, int *dclk_ou=
t_div,
>                                          int *if_pixclk_div, int *if_dclk=
_div)
>  {
>         struct vop2 *vop2 =3D vp->vop2;
> -       struct drm_crtc *crtc =3D &vp->crtc;
> -       struct drm_display_mode *adjusted_mode =3D &crtc->state->adjusted=
_mode;
> -       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc->state);
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
>         int output_mode =3D vcstate->output_mode;
>         unsigned long v_pixclk =3D adjusted_mode->crtc_clock * 1000LL; /*=
 video timing pixclk */
>         unsigned long dclk_core_rate =3D v_pixclk >> 2;
> @@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct vop=
2_video_port *vp, int id, u32
>         unsigned long clock;
>         u32 die, dip, div, vp_clk_div, val;
>
> -       clock =3D rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_out_d=
iv,
> -                                   &if_pixclk_div, &if_dclk_div);
> +       clock =3D rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_core_=
div,
> +                                   &dclk_out_div, &if_pixclk_div, &if_dc=
lk_div);
>         if (!clock)
>                 return 0;
>
> @@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vop2_=
video_port *vp)
>         vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
>  }
>
> +static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       return crtc_state->adjusted_mode.crtc_clock * 1000LL;
> +}
> +
> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state(cr=
tc_state);
> +       int dclk_div;
> +
> +       if (vcstate->output_mode =3D=3D ROCKCHIP_OUT_MODE_YUV420 ||
> +           adjusted_mode->crtc_clock > 600000)
> +               dclk_div =3D 2;
> +       else
> +               dclk_div =3D 1;

This looks like a behavior change on RK3576 - should it be a separate
patch, so that this one can stay as a pure refactor?

> +       return adjusted_mode->crtc_clock / dclk_div * 1000LL;
> +}
> +
> +static unsigned long rk3588_get_dclk_rate(struct vop2_video_port *vp, in=
t ep_id,
> +                                         struct drm_crtc_state *crtc_sta=
te)
> +{
> +       int dclk_core_div, dclk_out_div, if_pixclk_div, if_dclk_div;
> +
> +       return rk3588_calc_cru_cfg(vp, ep_id, crtc_state, &dclk_core_div,
> +                                  &dclk_out_div, &if_pixclk_div, &if_dcl=
k_div);
> +}
> +

Best regards,
Alexey
