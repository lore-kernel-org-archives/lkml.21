Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410522;
	b=UhAbwVy7/4vifr7LgKRHGUe/6EyZmWpxRlSu+c6+89ufJfoZbXvO5ki1wnddB1vBY4XG
	 Xhuwtg+OEzaG2F1RMg4kob1QFH09H9kCsj249ZKrmKdzyTNd2eSRuQ2C4mAPf31frKQJK
	 Oe1dsceEE9rB8W+bmTGhKUjwehj2xkEcxTlb4sCD6x9y2/r4GaJhZNVhd11xbh7Oo4WXp
	 O3rpZ/HxMFfFxQk9OG5SXWKlWOVyQyZPd4ppyrUOKSvo7f5aqror+Nao5FIOqwl8vgcWe
	 nYUWWmvMSga/FFRgWUZGGTr+w+SKemExAUvjGAu9bekE/SkwXVSgAtHJZyK04D6jhXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
	b=qEenJd6DxkSc7aRXAvYUKiBG5nAuTmSODR94l934GgtmmTLBA/AM+d/KnisswVCNnHZZ
	 AuLIYoObp5ZTQ72bMPxLDgK8/2oBFcQ5t1COKYG1lNFjv1cpFojuHRTbItCakB/uk5ITT
	 DmWe3yErpMMvwv98Qx2B6nk1Q517LgkvVSMaMlmsFCfwLon2X4tGyTwAj9RABQRo5T+ro
	 Cdb0WhEJ9IAPduJ/QaxveQNkZldKKGM58/qtFMaWHHBL+DJ/PvVZx92aLUfd/2+Hy8nal
	 sabJYcw0mbPxwFHX4GdNAjlURWYBBjcZnDVtBhjKBrSh0TBw8QxOEb3DG44LD4JzpuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=bhbq8qCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEED606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=bhbq8qCV
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5588e01920so362452066b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:42:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797410520; cv=none;
        d=google.com; s=arc-20260327;
        b=GBDxf0xl3sFIcSUOQ01r/Rf21qiIX7VynXuujFachu6B10gaE3kdSN98gxalytJCVW
         tHyZlP2VARUsVON9RGnB25YnQLQ7bOdGsq8oGWDede3QdFoOaM7i0fwfDphFGTUFCONd
         wzUr9/8IhabIyGNK57HLCmscWoCwy+7nGmUfr4/rx7D8EZusnnvk2ThDmUtnyMbVTPGU
         O7OVWfkPeHH4SJb3pLh+tYuqZeA5quSokdKIslYiBFXuaizE0GCEaO2KN0bteSnN7xJM
         H25vftVeTrZONM7bGfQ+o0rjcZHDFXP1NEgrqGfYjKb/0pGARumhXiOUV+vmnyvYodTz
         pqfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        fh=XZ+9mWpo+gGTh/ZgV5UKxajwnzRn8SwlX2QNuhUmurA=;
        b=STfABcQgvRjillMNlnHURyxYp12zhkZA19EiVyTqMQOttiFBCt+qwIDqgPk7zs17Zv
         EZFSFno2gUMmtJlSv80q7JG5qxF4JXtu6CswOwUgJI/nTGGL22AFAfz1OpwVtqtxI2q/
         W5HV+ReOSO50u2kxVwN+NTns6iUWdQnHbKysZkntEXMID7d6yj0x6bvNNc/k3v104TUk
         fij3BFyur/ujv++6K580T0lPGTpYI3AR7xevA/RDrZNJSTub3kfbFbMPLxnJx6C+gnSb
         JOhpqUpvukqryqUIq+bWRb74kfkIBn8Z6/MEG4mdGksHt5SwHNQV3vDNtdOV1TRurV90
         DQyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797410520; x=1798015320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        b=bhbq8qCV1Yw1Gcy8Bl68qPILyI7LzFFzb+XMVHSTcCr+IPqLtbNy5XUX77qADlnm8V
         ZXl/mFof3enUBkN1kiXRbNmIfDglVlCALHmqvBxZ5DtTDpcHf1VdBTK771vDpv7AhUUT
         1mmMmndHxLJKrnbhT9I1wA0rLsQfTcm39oQ3lbDdHV0S844mv7QWh6u3xCq+HE2M2k+z
         qov+Ns7EL3w1IGlk3pGb/NpoEYbFwEmlI5BCUEBY3eDB/dV0vaqE+IP0UOROtesFXMTy
         shGPkL4UbAXIKlYWU7Mdd16734MLx3+yz99HskrReU5kiHN8z7MJ+25ypZ66r6xtnVHg
         Vv5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410520; x=1798015320;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOhiH5Xoa7VY7Sq4L5+WJ46h5afhA2BW60h8mzx0o5U=;
        b=pSc/mXVxLPvwq0tvYWe6Ttq/QBGo4qM/npENSgnI5Lo/L5h9/IJ+Czq/bUW/6xoypn
         5wsQckiLiW6VfF5szVybGOyh8FR/G7stIHwUlZFc//qL+xa+TBA6KFgo0evtOXTfMhtS
         5uj5adiE5d6S0eAiWVD90Pv2Pc0FLijTddwRGu+xJ7vr/18Vr1Pk6VJQwdHDSBYRmsO2
         ecbS+JGh/+CjPCeRQU1x2/3lI/jkA+AQjkYyc4wlaJMN3qgkHQYqS0jf0UdH0k1HhVTR
         SQlBJcKVhM6hHwFld/+HBh05dyqpnRyd3zcRvo0exQtjnAHxk3lGUiTBP6auswncccIp
         2oLQ==
X-Forwarded-Encrypted: i=1; AL+hErEgqyyq8bj93XDtjUJZ5lAHZscDK50g0JJvZxUqivu84BXjc34J1od+J96ky3FMguifG9YQWvBxn6SQUt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLdo0EAtG4ZKs7gwDZ4hXJ4BhUVYtYvaJe1UIFObrFe1nYYhxp
	cly1BD9ltGt5dhJpGjahEX3ZPmj5/EhEEpi1Gc545HVEvrNnkoEfL02Pj1oZLt3WDvob1/YJOOU
	D1jodHrOT4QaFNcrRAWB2ciBaAQCyImbQ1q/yzpu8eg==
X-Gm-Gg: AZFdTZfJ3/cg5Ok3EnViUmxptEx3Y0AYcHqlZkMz/xQmb5nwZdxyKx+whdgz8ic3ASG
	hxY32xQe4IFGlMs+HiUDw7fCFWSIJaT6KufTCxZ2HiisWr4T1QMJGPNST1OJbEKijUFUcE/sGkj
	4V21cfSw3INFKqi2BzXxxrI8u+r9Wj3aBK0UH5w+XSi4p3zou80kvo/KLdPB4JEfXtuGQJN35Rg
	WaI0Oq94QNNlw9sxhGYfIkjQmyPwjjBMO9QZRgFAdaWzbGLvYVpkabWQ1EucKY2Yl34Q1jIp3zf
	UIsrXZbDX4moygegc2EJfr1NQZw+9/JoLMSxI8aFnXESpGEf4UHSe+EmW0Un/xTnaLS6iQjG4E+
	si4T3/sOSPHwPd0qdvx/A9tSjz4pO1Zjf6XSO2qgYC3jqTGPBj3x8V5ejGBQU8YKu9tYvqJQBsP
	c8exEXM6yqw+KV1Q==
X-Received: by 2002:a17:907:3f96:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c5675416419mr111372066b.21.1797410519913; Wed, 16 Dec 2026
 00:41:59 -0800 (PST)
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
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com> <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
In-Reply-To: <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 12:41:49 +0400
X-Gm-Features: Aa3M54qKrqUBqQUXD5wwANSRPvnSuyLbcrfc8zQQkhQb74pWHf9qSgk4ftOXxKk
Message-ID: <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
Subject: Re: [PATCH] drm/rockchip: vop2: Check dclk rate in vop2_crtc_atomic_check()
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

On Wed, Dec 16, 2026 at 12:32=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chip=
s.com> wrote:
>
> Hi Alexey,
>
> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
> > Hi Chaoyi,
> >
> > On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.com>=
 wrote:
> >>
> >> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>
> >> HDMI and DP generally require an accurate pixel clock, otherwise it
> >> may cause display glitches.
> >>
> >> Let's check it in vop2_crtc_atomic_check().
> >>
> >> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >> ---
> >>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 +++++++++++++++++++=
+++++++++
> >>  1 file changed, 29 insertions(+)
> >>
> >> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gp=
u/drm/rockchip/rockchip_drm_vop2.c
> >> index 76d151b8bc52..16c0e4ae24d1 100644
> >> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(struct =
vop2_video_port *vp,
> >>         return 0;
> >>  }
> >>
> >> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> >> +                                       struct drm_crtc *crtc,
> >> +                                       struct drm_atomic_commit *stat=
e,
> >> +                                       struct drm_crtc_state *crtc_st=
ate)
> >> +{
> >> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_state=
(crtc_state);
> >> +       unsigned long request_rate, round_rate;
> >> +
> >> +       if (crtc_state->active &&
> >> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> >> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA ||
> >> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_DisplayPor=
t)) {
> >> +               request_rate =3D crtc_state->mode.clock;
> >> +               round_rate =3D clk_round_rate(vp->dclk, request_rate *=
 1000) / 1000;
> >> +               if (round_rate !=3D request_rate) {
> >
> > This looks overly strict. I'm pretty sure the VESA spec allows for a
> > ~0.5% tolerance around the requested rate, so this check will fail on
> > perfectly workable pixel clocks for weird display modes (i.e. not 594,
> > not 1188 but some obscure non-round rate - I've run into a lot of
> > those when sampling a dozen of different monitors my colleagues had
> > access to).
> >
> > Should the check be on a range around the requested rate instead? In
> > my testing, up to ~0.2% deviation worked fine, but not necessarily
> > 0.5%. This is important because we only use a table lookup for PLL
> > rates in Linux, lacking the automatic parameter calculation that the
> > vendor kernel and U-Boot use. We cannot realistically anticipate the
> > parameters for every single obscure dclk rate that every display
> > vendor decided to include in their EDID.
> >
>
> Yes, the current implementation is still quite rough. The main reason
> I did this is that the HDMI PLL can basically generate any frequencies
> we want . I will relax the requirements in the next version.

HDMI yes, but DP less so, as it relies on a system PLL for its dclk
sourcing. Furthermore, our current defaults leave the dclk parents at
a shared system PLL rather than a dedicated fractional PLL, which
further complicates things for DP. In my local Flipper tree I'm
reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
for some months in our testing, so I'll probably send patches for that
after the merge window (though I can't vouch for other SoCs).

For HDMI I would expect that this check always passes anyway - doesn't it?

Best regards,
Alexey
