Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851470;
	b=2dIiMbHQRj5pV1eKZRFchgYGUlzijaBOWzndomi6iedKGYtpqxzwQktldljLXCvmiQ6H
	 f1cJnItvJQFLmEjaP/X3muTg9LU3+bjEcqxlh9fBor+V+p8uwavf93a5T0eX0p7uO7VcH
	 vNc39V7JuKoe5vycDziHtNrpdKitt2+3ZC2kA22/BPbzh6IdqXc5TlKDvbjiVwYe1I55U
	 1TjcN3Q8PQHPdjJ+k3QiDrjlo4KNBZSQjD9wn/WrHdDF+qGMWBMiLPNL8aIgOvLZRxDNN
	 jT23fiQeLFpoDqXtuOOXneHLi2jvRMMOUOZvF6SwHN4P/i7W+PCmbwQdXhTuMIuY9jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
	b=FWG20awRxKf4axRalFOnClVYBncWnttCx2g4Q7J+I4VZ1C4R23Dh/BSn6NoCHb4zeKia
	 AWBHlJtulQ8XxR7BMtWmaEHK+cgIUeCDpdfWy95d6FkA3AVHhFzcIqA7VhkNyb2PHhY7A
	 9XqeStwhaZRjb5K4XPKJBCNCm2/0XmrDUQp2koLmK8R/UW2cTZd4aK7EgrhzZueiOBHcv
	 5jXebmRu507kyDa3oqFTe6nLJJVl6cdte79Hpz8x0qH47t9pid6H2/G2NPPtw/abNLY0T
	 j8h0sna7eN0VDbhSnnzDuCnwgF9cRzomjj0ck3nKc/2zt6rGqPkE27JevCD06crUuXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=HW8W3I5G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CD2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2CD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=HW8W3I5G
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5690bc00e9so709874766b.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:11:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797851468; cv=none;
        d=google.com; s=arc-20260327;
        b=IM6z84bZqeKD2B0WzDJ4gsYImqHf57POV4pUo/afSeyvyQ1kbHNOrobrgEOpDWX9v7
         eIpSnR8klGzD9kQyzO+potUGskldxAs9PTEzNkMehHRhH2rB89hEkB79DdvCte4nE7h1
         jIMaIL6Txf3JMKqbM/pN4EzcKoTCkqMLTMs55YCz6R4quvG7H1ZoLkQ21OzbfM5U4Gdl
         7dJKYRZ5Z3BtYkDvHcIT17+7cahtri9kVv5TaLA6MxnrRSXQ3eLa4W3aU7tB5NPiJBtM
         yZOPv6u0lVEfX9gB+bh+58ttdqUd8Ty5p4YvmIKUYFlxkWx2fa28z/a8fULj+Wzsy0v2
         AKbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        fh=e26oMqaPV+zcDgokxoyx2dX8oQs3qMWq4gLg7+XR8Hk=;
        b=j6QdYkMa6QOzyRvMFV0jaKhZCSZXNqNWWDr9wgGeU/6Q7yZjPyjzzNxy1Xehq5AEi3
         iTrdtVdmHrBNJUAlQksjfQFbAUCHDlz9N5Vf660LiHteDAgnORj6VdCtzGS3K/vFKvjI
         iNM3v1zM6TPz4eC3xR/dZMrxGNybToABCpGVp3NeKhI9P/lPJQSq9hbtBhNXDtaDdB6T
         DoDXje6K5iMyN6U/bny9I68/uTxdt6aG86256bSX3MTX9AKCtE2M7TkPafSJpggT/z1o
         gUr76XENvoeOwkJtrY07bY+rvNfnjT+AqwNNbkDF5qsXLgHv06hK/dxXn41v2AVydCQz
         pYOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797851468; x=1798456268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        b=HW8W3I5GQPN7gl/cwM6In2o/CBD6Wc12TITZCjULMR0/zeGDZSWDKX8r1kLsfXOQLt
         bE+NiaPvNLjUmmB8ps8h5qSLZgKMhCItW8AMYYivjEGYBa/S7g9f5DzTfr8WjX2ncWqZ
         YL+FNfrSp0eMGC2ruiWxK0JWGyBXYCREVXBhA8ej/VnQTeSt2EzBszHpH/jqdRogD1pf
         1WEN4TP1lte5q39Qj9GHsTpa3JrzYldjln6EttctChTtkSAfxw8DO+F4OEixZxB6puzX
         Wn5N3HpOR8Z6ZNVdfGqvaf1WqXqxMp7/Rwm/EwYviDgsp0TXpc5OMLZ44JJ6x8i8sLYu
         Avew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851468; x=1798456268;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cnx5yprwUSDX2h1yXwAAFQx/wekVE60VPGeKZlrIcGE=;
        b=oX0HCTiLiL5bQz+WztHgH5Db5+hGgv9skSNakVBW2Vpko+QRyUCjP/y4T4yDuIC4HF
         gwuOCeAhRZcqsLr1YHzgpVABSIW/esFu44zKzCwXT6ZTpwInhTfxr0zR9mM+ssjssBsV
         PZX42+xMXtejtB+RrvAtlFxIF8JJzOD2gjQeA9u9coibsl5qVawuUbfxxqbhZoVvqUZV
         ptjhItsyhUFmw3BeE0JY377czM2KVvhy0evJRwwnpStd13N/CKQWebp4dH97W653ajJk
         ykKrquH3B1NsQdksz0d3W+GL9q4L83tz3fLMehRcNHEJwQBHbN/lqyQEP84Kp08FX6UQ
         To/Q==
X-Forwarded-Encrypted: i=1; AL+hErE7N3lKclGzf1eDWUSQakphackE7sBEHuxNsl0GVe7wLP4FN52OmgBwhfqoy6eEAntFOf0Xbb/z2Qjff/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGffdhpIyciAfdWJN6uDBPwQLAefHOEl2hAWPGjBHVHXiaYDpuT
	j1v7kKYFI484JL3yoQGEV0AFI3cw8zP1YyY9AeeAZKuwZeW3OT1O92qPsoxU8gIaoycavYu7wAO
	q3/Mqq+1iX+gANzGewq4sUgrYAMiEROVKF739ihlMs0yQ9FVJt62W79w=
X-Gm-Gg: AZFdTZe1cLk1+tYIbwIsUPsmiPJnonI5atOjtS/rNqvVo76NkEy4mONpMT+aMNxJMh5
	kFm+lCBP9I2xwkVNj2qYxSAJ5IusVR+JYujkj9LYBc1F9auhK4wuX9bNfXMaMCv+FexuRLu4thx
	0A+HWPDClN3/sVO1WlCYDnUu+qnbkVfTj/2kwqDmUbX4woPUAdBrBLJ3JKRxyLQA64Xir2ATmgE
	RsUttMfCgP2zmoTSroBZGIhgQeAfpA3icYz2X5Sgp9942xi0KhxxkDsRk9cht6YONXkXSl/KMT3
	nd1Oh5co+Jkvs1ATQlMBv9hUtFOGoRLHZ0w2XWhvX6ZLMDazJx+UJUMBm977bKtefshMnjUKbtU
	sBkC8PTf8ZmjL25vjiMtTkOt3xuGQ1b0rrDO/BmzecfXrkXE2lLILo0XKqyZt4xSD0CilNiQLzo
	s2+uieW02uxoDV
X-Received: by 2002:a17:907:2d23:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c599c684babmr378661266b.11.1797851468133; Mon, 21 Dec 2026
 03:11:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-1-9b60655e3cd6@rock-chips.com>
 <CAKTNdwF2homhdaYdq85713LKsj2aDy0GyOp+61p2rj0UR_xkSg@mail.gmail.com> <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
In-Reply-To: <47583e7a-1f62-4dd0-9b5c-987d510ef45a@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 15:10:59 +0400
X-Gm-Features: Aa3M54rVfkq2oASlsvVRIL7f7EMjE2kfxU0zVrZTcQ6xO0sEc3AR1A8SA11Z7CY
Message-ID: <CAKTNdwHCM+xQ885XHnayRF1hm=J79migUtbrAb_PEVNFuKncDA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/rockchip: vop2: Add get_dclk_rate callback
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Chaoyi Chen <kernel@airkyi.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 11:41=E2=80=AFAM Chaoyi Chen <chaoyi.chen@rock-chip=
s.com> wrote:
>
> Hi Alexy,
>
> On 12/20/2026 12:27 PM, Alexey Charkov wrote:
> > Hi Chaoyi,
> >
> > On Sat, Dec 19, 2026 at 11:33=E2=80=AFAM Chaoyi Chen <kernel@airkyi.com=
> wrote:
> >>
> >> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>
> >> Add a get_dclk_rate() operation so each VOP2 variant can calculate
> >> its dclk rate separately from setup_intf_mux().
> >>
> >> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >> ---
> >>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.h |  2 ++
> >>  drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 44 +++++++++++++++++++=
+++++----
> >>  2 files changed, 41 insertions(+), 5 deletions(-)
> >>
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h b/drivers/gp=
u/drm/rockchip/rockchip_drm_vop2.h
> >> index 1c2d7d97a6c2..a2909896ab28 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.h
> >> @@ -270,6 +270,8 @@ struct vop2_video_port {
> >>   * implement the proper behaviour of different variants.
> >>   */
> >>  struct vop2_ops {
> >> +       unsigned long (*get_dclk_rate)(struct vop2_video_port *vp, int=
 ep_id,
> >> +                                      struct drm_crtc_state *crtc_sta=
te);
> >>         unsigned long (*setup_intf_mux)(struct vop2_video_port *vp, in=
t ep_id, u32 polflags);
> >>         void (*setup_bg_dly)(struct vop2_video_port *vp);
> >>         void (*setup_overlay)(struct vop2_video_port *vp);
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gp=
u/drm/rockchip/rockchip_vop2_reg.c
> >> index c44648e1bc0d..d17bfa54b516 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> >> @@ -1564,13 +1564,13 @@ static unsigned long rk3588_calc_dclk(unsigned=
 long child_clk, unsigned long max
> >>   * DSI: mipi_pixclk <=3D dclk_out <=3D dclk_core
> >>   */
> >>  static unsigned long rk3588_calc_cru_cfg(struct vop2_video_port *vp, =
int id,
> >> +                                        struct drm_crtc_state *crtc_s=
tate,
> >>                                          int *dclk_core_div, int *dclk=
_out_div,
> >>                                          int *if_pixclk_div, int *if_d=
clk_div)
> >>  {
> >>         struct vop2 *vop2 =3D vp->vop2;
> >> -       struct drm_crtc *crtc =3D &vp->crtc;
> >> -       struct drm_display_mode *adjusted_mode =3D &crtc->state->adjus=
ted_mode;
> >> -       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc->state);
> >> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjust=
ed_mode;
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >>         int output_mode =3D vcstate->output_mode;
> >>         unsigned long v_pixclk =3D adjusted_mode->crtc_clock * 1000LL;=
 /* video timing pixclk */
> >>         unsigned long dclk_core_rate =3D v_pixclk >> 2;
> >> @@ -1692,8 +1692,8 @@ static unsigned long rk3588_set_intf_mux(struct =
vop2_video_port *vp, int id, u32
> >>         unsigned long clock;
> >>         u32 die, dip, div, vp_clk_div, val;
> >>
> >> -       clock =3D rk3588_calc_cru_cfg(vp, id, &dclk_core_div, &dclk_ou=
t_div,
> >> -                                   &if_pixclk_div, &if_dclk_div);
> >> +       clock =3D rk3588_calc_cru_cfg(vp, id, vp->crtc.state, &dclk_co=
re_div,
> >> +                                   &dclk_out_div, &if_pixclk_div, &if=
_dclk_div);
> >>         if (!clock)
> >>                 return 0;
> >>
> >> @@ -2483,19 +2483,53 @@ static void rk3576_vop2_setup_bg_dly(struct vo=
p2_video_port *vp)
> >>         vop2_vp_write(vp, RK3568_VP_PRE_SCAN_HTIMING, pre_scan_dly);
> >>  }
> >>
> >> +static unsigned long rk3568_get_dclk_rate(struct vop2_video_port *vp,=
 int ep_id,
> >> +                                         struct drm_crtc_state *crtc_=
state)
> >> +{
> >> +       return crtc_state->adjusted_mode.crtc_clock * 1000LL;
> >> +}
> >> +
> >> +static unsigned long rk3576_get_dclk_rate(struct vop2_video_port *vp,=
 int ep_id,
> >> +                                         struct drm_crtc_state *crtc_=
state)
> >> +{
> >> +       struct drm_display_mode *adjusted_mode =3D &crtc_state->adjust=
ed_mode;
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >> +       int dclk_div;
> >> +
> >> +       if (vcstate->output_mode =3D=3D ROCKCHIP_OUT_MODE_YUV420 ||
> >> +           adjusted_mode->crtc_clock > 600000)
> >> +               dclk_div =3D 2;
> >> +       else
> >> +               dclk_div =3D 1;
> >
> > This looks like a behavior change on RK3576 - should it be a separate
> > patch, so that this one can stay as a pure refactor?
> >
>
> Oh really? I just copy these code from rk3576_set_intf_mux(), could you
> please point out where the difference is?

Sorry, my bad, it's purely additive, so no behavior difference in the
existing function. It might be worth reusing the new helper in
rk3576_set_intf_mux though, to ensure that the two identical checks
don't drift apart.

Best regards,
Alexey
