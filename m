Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797415860;
	b=Olj65fTUhywfYUQ0f1HJ0Ynk9Fhalv8SyerPDdmwPxjXQyfj9g5NV8vggcjl2P1NbokE
	 rvsy6mRRl9Fd8pvDuT4y+pkTml0tQ0dyrIMCHREHLthv2LqA3ot14PP808b9vE9jmWaBi
	 FC35vYoeFJV5EJWIC21doaAgdeGBvdl/PtE0oGMgYZwQYZtvsI5zPeigQQkcj1HiQ66Kh
	 8gbcVF38VU58h+G01XOOMqJnaQeU+2/T6va1afNQs9/Ta7fdO/8mTTzMzI13l8vbdewo3
	 t30DHWcajgak3JMNIAmQvWm3I32NF1AIaJ4Tl3DS1ZgjV2a9pkD/b6u/LFnu/0CfLgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
	b=U+Fr/cZivSCEL6AaoJPwxowfMacCWFer2S95bV5Wzai8Sc1Ol/5z8Kv6O9f06NDqfOMs
	 Rw0rm77+kpds2uuBuFxf7nBV4nrEIo3LQeoMAbciJDYDbfTzrtbmCsacaTTboxJ18iYPF
	 sVJCLQvOlP3NB2dDh1I0wxTdtLdJj2f1qYLrAy7SelqWWw5uUKTTViOfp3h7UMfJdki1l
	 VtbjwWOxQGIcbeB1A/fgQtyc9xmr6WWUY5eknPFyVzKDF2s5gnCl7QpkZR22IMm+fyaNc
	 bTa5zgUW0Fs7BntNZtyYCuSqvDApXmf98Lv/VVh7vSnyUZoiwi/uiLaFQHlO8fiEtVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=0w6OfDiF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA1E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=0w6OfDiF
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566b9e2899so143946166b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415858; cv=none;
        d=google.com; s=arc-20260327;
        b=DC22m4ZqTESN/UIlyjS34gkFi6MbdGwVewag/vxb/lInV0AiHn60E7sLvY2hVg/LPC
         /zLk+2V0Lk8Wap51wU0Hd9gvgPFEu42M0z9lZhFwmg/b0K/59bN2P5uWB+brLBSqjmZz
         PioauIcfHwwFaw6ZLWb3bSIg1ZRzUhCNK8LogGH8zfAEIwilo1W+bt9+QSXtkXb51Byg
         a6oI4bH82trscRivpf456EGtrCDQYMYobv70waspO9Q1zFJTBJ2WoVo6/vh4hhY/9IYs
         ZpJLM6ePdjK6KDCtZlm408KGQO52RLvXh5wV7FwZeYDlrdaayn1pN8FlV3u71IcbL3PL
         5f3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        fh=YOAFb2QrgL8PwVgNDbF5I7hxQU9jvUJj2db//sARXjM=;
        b=V9lDKKq8xYCY57fi1sswLfAMT1JXbWDZJLWbxfdfKqC4jfKw/dGUucmU5XZPS5WPMm
         i+Jg2NO0enNX16j4oGIjBU3nHumLQFQFqG/C3LovhWEQ2tls96PoQX9BeWsDbZ87lnGv
         C9E5Bg1NyAAh+cLPXvidE4R/PFx4lUi8dThbbRWY2OXT4hEOx7wrdJpkiBzkV8Q86cnz
         7vYT+TSE6lupp5Uicfks2JGnuQcHEtdP9xNcZ3CFkBuw+oVMAQNiGr+HU4o5l6EBgYl3
         WJ7/c0wp2gc1lPTxpTXTsGhhpFSBvyggFnJHB/mbxpJ0Lfb8weI6X5FaET5+Da2d26zH
         qO9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797415858; x=1798020658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        b=0w6OfDiF8HFIqArFlf6oxstT6EfX5zo8Z2pou5rxhys4OKQOXj+OFzUeOLhK4St1S/
         GReHZN/XiW2x4UgS6TYC+ZFvbwKUCy5Gau3PiVeed1IpaAA/sQhwtiZpfDIeyew9UM7R
         Ja4b9uUnjc229U5ijj3Po6Tr1QXWWPrrJPpirKo/8R+fp/NnZSs8zXWg3Zq9aKEcXpOO
         xTK7EmmjOal3/YexmNwQH3ZF5e3oThrmnby4l6YqLO4MAAJTBnCqPG1Mcov/ygKhnzxz
         UlBJjlzMyvok1bCfpYbeHn0nPRPYWFzPd2FWZzcAAflnJoqp2NBaQZhHlCphkdYumPiV
         JX3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415858; x=1798020658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkSKsC1RiG115sa/8dGqM/oOLOfgrlqca55v88MBVuY=;
        b=WY6htKixYwa6HAnK87M4Q4+STRSuo/KDbJWDZyNpJA970REPyw//upzAnnL1BsZBmz
         Wxiexx4Kd4egaoiS4Xf78MEkDqDl30c+/LYFF4eLJ6VtNv8hAKZQ9fbdaLxMmT6sK1iu
         +qKR86BO3kkXPzu5dKEaf7JVXgT17KVksETCdav/lRnI/HOQQmH8CYnEbhP4MfjlIxbv
         lLezp+c4SYk6PQwXawghFGDaPbyUpW58IZ+lfyzuqzDnGIvd0QCgV8Vqy7sBPeeRTeSO
         Ep1pcUzkAujfpjDFRKLrtlFbzAvSMKXXk4Ji6u7x1fx2rVChLUo01mWTzL16WgcXPJhj
         SnZg==
X-Forwarded-Encrypted: i=1; AL+hErEMIPFqmK6uTzpcKbUOL4DCloHWKg6JdGZcl7rksIy0K0B5U+oFLoERbMMrHE69M0Od7EsA7toocBk6YyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFJ3zTkpxud7XjGFqgYaN5f+Mkah0IC9n5IsAQVVpQGvdqMjoD
	UE7hAdiTXuYewh5uFR136RbfXVr1CkvtoTcxb/W2vf8Xh8ypZRgN2Klfzx+u61iHYYmTJEtdOvI
	u0vyBGdMFn/MY5Noge6/SbPTmvHh43i78NItpcqwx/MlKXs/Ddwdv
X-Gm-Gg: AZFdTZc6VY1nUAbGbpxq3FR9mD3aIYybWg4L6yUfYYBtpqJEGXMwwPIBjsi1Q18Xx9u
	B2gi+XRvUifoR1rkjDeaKRRiDtJH8+hAE2r5PYJtiI3JKCwwTX4nvnm+C42F26KquR/vdBzOLj+
	wG3ooyJHB1JMRGpQ0kaKf8abv2oyHtCLraeeJV71pa2J26vbwu7uUhiYfUsCXlH3IBBVrlRimNU
	fjvoB/gZeftDZryN/0FBbHaFBTC/ccInIcYQS1NC0NUx95V42q3KBM0gQrhUCyEbblGhMGsWmfP
	8v80K0EJdghkN3hr61yaOGdpSo6zQ1N+FXt4XSZ7E9fpUvDNvNrjuOFwd/XDdYVDrJFogcRovcC
	pgWsUF5RECYCDhOQuR7g5pLqBrR1t9pieeYaMchznPk/JSrfP5ZtJkA+vlozX+2NigtU/QEgaja
	zlmbGg+aNGV8Xq3w==
X-Received: by 2002:a17:906:b356:b0:c55:8953:a755 with SMTP id
 a640c23a62f3a-c566e6080a0mr148309266b.44.1797415857973; Wed, 16 Dec 2026
 02:10:57 -0800 (PST)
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
 <CAKTNdwFVUN7qdCGsLJwrnAwE4dZV4mwDDE+0iV2WZ=Yn9Fsg_Q@mail.gmail.com>
 <c79c7b72-0f20-4954-9e22-d00a0d807458@rock-chips.com> <CAKTNdwFvrrYvgkdETmgS96Vf42Pmp0+tFbo6hsJ2fPR50U1BgQ@mail.gmail.com>
 <45b34d23-c108-4653-a2b4-5636a75f6284@rock-chips.com> <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
In-Reply-To: <76c21597-ddf8-4b0f-bd97-1d2d3d662c07@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 16 Dec 2026 14:10:50 +0400
X-Gm-Features: Aa3M54qclheJgG9-Dt0P2ba8sukzopI1T1zaAk5cg5dlAI551v4EgmkAZ-PWf0M
Message-ID: <CAKTNdwGOCTWej3BOZ_Qgi+L3xWwdfRaY5QmxcfZm2NX0nN0tAA@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 1:18=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips=
.com> wrote:
>
> On 12/16/2026 4:55 PM, Chaoyi Chen wrote:
> > On 12/16/2026 4:41 PM, Alexey Charkov wrote:
> >> On Wed, Dec 16, 2026 at 12:32=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock=
-chips.com> wrote:
> >>>
> >>> Hi Alexey,
> >>>
> >>> On 12/16/2026 4:24 PM, Alexey Charkov wrote:
> >>>> Hi Chaoyi,
> >>>>
> >>>> On Tue, Dec 15, 2026 at 3:44=E2=80=AFPM Chaoyi Chen <kernel@airkyi.c=
om> wrote:
> >>>>>
> >>>>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>>>>
> >>>>> HDMI and DP generally require an accurate pixel clock, otherwise it
> >>>>> may cause display glitches.
> >>>>>
> >>>>> Let's check it in vop2_crtc_atomic_check().
> >>>>>
> >>>>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> >>>>> ---
> >>>>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 29 ++++++++++++++++=
++++++++++++
> >>>>>  1 file changed, 29 insertions(+)
> >>>>>
> >>>>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers=
/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> index 76d151b8bc52..16c0e4ae24d1 100644
> >>>>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> >>>>> @@ -2053,6 +2053,31 @@ static int vop2_crtc_atomic_check_gamma(stru=
ct vop2_video_port *vp,
> >>>>>         return 0;
> >>>>>  }
> >>>>>
> >>>>> +static int vop2_crtc_atomic_check_dclk(struct vop2_video_port *vp,
> >>>>> +                                       struct drm_crtc *crtc,
> >>>>> +                                       struct drm_atomic_commit *s=
tate,
> >>>>> +                                       struct drm_crtc_state *crtc=
_state)
> >>>>> +{
> >>>>> +       struct rockchip_crtc_state *vcstate =3D to_rockchip_crtc_st=
ate(crtc_state);
> >>>>> +       unsigned long request_rate, round_rate;
> >>>>> +
> >>>>> +       if (crtc_state->active &&
> >>>>> +           drm_atomic_crtc_needs_modeset(crtc_state) &&
> >>>>> +           (vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_HDMIA |=
|
> >>>>> +            vcstate->output_type =3D=3D DRM_MODE_CONNECTOR_Display=
Port)) {
> >>>>> +               request_rate =3D crtc_state->mode.clock;
> >>>>> +               round_rate =3D clk_round_rate(vp->dclk, request_rat=
e * 1000) / 1000;
> >>>>> +               if (round_rate !=3D request_rate) {
> >>>>
> >>>> This looks overly strict. I'm pretty sure the VESA spec allows for a
> >>>> ~0.5% tolerance around the requested rate, so this check will fail o=
n
> >>>> perfectly workable pixel clocks for weird display modes (i.e. not 59=
4,
> >>>> not 1188 but some obscure non-round rate - I've run into a lot of
> >>>> those when sampling a dozen of different monitors my colleagues had
> >>>> access to).
> >>>>
> >>>> Should the check be on a range around the requested rate instead? In
> >>>> my testing, up to ~0.2% deviation worked fine, but not necessarily
> >>>> 0.5%. This is important because we only use a table lookup for PLL
> >>>> rates in Linux, lacking the automatic parameter calculation that the
> >>>> vendor kernel and U-Boot use. We cannot realistically anticipate the
> >>>> parameters for every single obscure dclk rate that every display
> >>>> vendor decided to include in their EDID.
> >>>>
> >>>
> >>> Yes, the current implementation is still quite rough. The main reason
> >>> I did this is that the HDMI PLL can basically generate any frequencie=
s
> >>> we want . I will relax the requirements in the next version.
> >>
> >> HDMI yes, but DP less so, as it relies on a system PLL for its dclk
> >> sourcing. Furthermore, our current defaults leave the dclk parents at
> >> a shared system PLL rather than a dedicated fractional PLL, which
> >> further complicates things for DP. In my local Flipper tree I'm
> >> reparenting RK3576 VP0/VP1 dclks onto VPLL. This has been working fine
> >> for some months in our testing, so I'll probably send patches for that
> >> after the merge window (though I can't vouch for other SoCs).
> >>
> >
> > What patch are you referring to? Do you mean adding some special
> > frequency points to the PLL table?

Reparenting dclk onto VPLL, allowing dclk to set parent rate, and
adding extra PLL table entries for the display modes I ran into which
were not handled by the existing table.

> >> For HDMI I would expect that this check always passes anyway - doesn't=
 it?
> >>
> >
> > Basically yes. More generally, it depends on whether the parent clock c=
an be
> > assigned to the HDMI PLL.
> >
>
> And no.. If pixel clock > 600MHz=EF=BC=8Cthe HDMI PLL will be used by FRL=
,
> so in that case we have to use the CRU like VPLL.

Right, I almost forgot. Although in my experience FRL has been very
forgiving of display clocks: for a while my monitor was running at
"160Hz" over HDMI from RK3576, while in fact the pixel clock provided
only 129Hz. Same monitor over DP refused to display anything back
then.

Best regards,
Alexey
