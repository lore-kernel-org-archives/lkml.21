Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796001837;
	b=yasa4bGvxuAJSS4/hVkt7djflzzYkYhxsHLZJS+bX0WmwwkysygR5XylVadA1f5IoTEZ
	 J5miaxRI9/nwUw7MyCt4Bxj08aSGIvF+nul+92RzYsMJwdb3Cniglpl+pvsVUJKkXNEoo
	 5tFJpB6/fSltvTo9npfMhtLBsMfPei0GsPRwW005Vvr7khdbjb9t09+w1jz28eMuZ9zv4
	 EHC2QjqBWAFaUUf7/usX9WeUfnZXPlyHUzjB7CeqcRMtfLSMAfjwMZZPYJjZNYT1Ex/av
	 VqjFEHgmUIbGQER4jQJsne+XMAgg6WuwzQkTcGEexFE2hUyi60vkcptKQR8mwvLb7aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hIhahw+B+xcrHclWGex0lHAw9Wtwu1Nt0m3rW1fvJ7U=;
	b=cJQ4uKah6+6bR48Vf4Uy5lZfEH6fTdkdgAPsU7xYng6NC3re9Exsd7Btj9jVItEtlOeo
	 Zt68j0D8jUyQJWZGjf4JnhCqeqYzPKS60yxIK9xGZTCYXnfyoccdb0NOzH0f56eap3v+m
	 BNoMzr12V3JrpM06BFhrQ7pB7PqZtzIm7h+up14jc48/eH6TlWTj3xcG9rp/K91MOZKdz
	 wIPp/UHJqeYZYqlTvEYD5NQAF/DQHIvvAVpQwm6ZXgqx/46sZwaYVP74sOOYjpQu2VKul
	 1iOJ40hwQc5e468/J1pU1o1awhweFPqVAeZeaDD8sHKcKWzAxVRMi0s5esGYXbxGW5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JD/tcQsz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C8D606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C8D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JD/tcQsz
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae6a0ffb55so95134541fa.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796001835; cv=none;
        d=google.com; s=arc-20260327;
        b=G9glhEL5zZU1P99COLdA2zAOXV2x426dQWqysG36x0ijKva1yTUrZwLHEt7aUztWek
         SFRsKsZrwDi9tIzOFXVnVtE7zKgbwhB9Wpecnj/DYrbrwBQk29pgXXNxUacsoMNb+7r3
         +VSlna/Etk3t50TqWabSh8nPBlihQ8bwAaliENhPvqXnpRkzPbEKeSttq2QF/fBf/9VE
         trFI0l0LvabEs7nYb2D8uDKmd7F0/yhpRLIC1GGC4BTkk23eEiqCR0KCA0w/onb9BHvV
         hIbMEJ0XKIftD8Zmyb0cGUYmsoWGGsl1/iN1Ie+A0zdWUezqXXTWerwLU3mR9muHI+g6
         cSXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hIhahw+B+xcrHclWGex0lHAw9Wtwu1Nt0m3rW1fvJ7U=;
        fh=Q97diJKXuzhEz/jmvc2I1mle4NoaxRx0KKp6mZUpBH0=;
        b=cw4xjGqvsuf0k2zQT0tM7EpxCjeqkoob+uPSzAfrGufxGa5gMB8+9JAk7UmUtSQSOS
         TNa7FIDaqFlOBbc9t1Sn6ojyqGiwJgZ9jdd+Y+EzKZpw1eIlp6H06G+ii4rEUcZ3zd60
         /HEKYA5vw5Hfwl40Qy2bWC9tSWFmjQV7ulzlej2zZOutziM0699J3fpo2DTZgNcKTfDf
         z60G77CUO+64GVo+lEJbApk1eU+7TSNPqePDl4ro/X0OTJ5c4ejqDnglY7e7dr1mUAvv
         L9ijG2UEYpTkXQCbnktChMNjr3MTKHhtbz8hK+oIXTstd6hOJxlwo9Im47+V4m3GGXn6
         EBEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001835; x=1796606635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hIhahw+B+xcrHclWGex0lHAw9Wtwu1Nt0m3rW1fvJ7U=;
        b=JD/tcQszOZr0kb/ZAnVghv4CKD4YPSpGuycrO8xiFlKi/OKuRWeUwb86IA06y3nE+R
         N7mj0tQu54LINh/cuJFT/w1bfUDiLJeIg9zTsOKCxcblZbPkUNE4y+cSJhsZjVy83MTR
         bnU3199N8691VtNrMRgx2zrEETlcPKqtfl974QOxjYJnD9Wbd2nQ61xVvvcvo0WkEOxs
         azdn4PuAGHUpitv3KLeQ9XffXhxW/btnrX9AJmCt7roKom6sjP2todCegSRWpCt6d0jA
         smIY8hKmbKUrxlEfFt5CYMVQuqfkvn4fjv6QFGtZVnymtkXd6UokhlKTA2w9RwqKm0wP
         csqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001835; x=1796606635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hIhahw+B+xcrHclWGex0lHAw9Wtwu1Nt0m3rW1fvJ7U=;
        b=cXWxDqFZ7FAbWf4PE0VretUtizvOG7nGLdBS3M9IIdLc6bOXtqj3cVSpP4oexSwtSi
         OSAOu5R/n/AYOEWzvO/9Hg20BvIHZCV3SZOHjUB4KzW5C0drWhZwIPG1KJ75fqidD0qx
         SF3Qa89D62HlNf9h8jO5X28Mz4r6YAWBqbpurXVr7KqCTE3Fs7HBxO/TVQMk53YoC8cL
         08mDB3CI4owBY9cXF+30o3j061VuzDZzvZc1DWTFulOE92i1/aU8QC+CiEY451RgL/mf
         bmQTrVirpqzroqdNMk5yPkru+SjzMlu4zhaotGCKGDVWqUPslXUN3OTTy4uCZkk2S77V
         GeBQ==
X-Forwarded-Encrypted: i=1; AL+hErHmmI6j7CUPAauAtGLmLrMl5VBOAcenHPneY4eaJiWdYZFTrys7IrOL/TAs9Mth4IoMMc5HPEl9Y3Blp3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/agqnr0bcytrkQm0sAXYQBJCeM6JN+nE3JN8nPXE5mkdEwXdt
	CTgLeBx335RALQCObSs+522ar/tr5SFnYhI8MisVwTy8pxhxdKvJL4oW++tFPSk46NfZyhaMhsh
	wzMSfcntybaCE3vT1D1j9Ci0F4x+qlUk=
X-Gm-Gg: AZFdTZfVzvGI33DgmDAVsmTUKZ/G0AUsspr91NWrsOw6n87uGvgF9bZMuWP8dsMVpj6
	oKuip9K0Gm/YgLXr/W9mNkYJujI1fSdYGjz6xYOr3eIt/nC8XCfUgL/5A94kUyvFsiHI83WOKtg
	EKoJnkgjRLDIMZHaLWv+JsrNNckBg/n70aD4zjeocUoS/zgyE6FflBQAHGUIG9AoXRUDUUjpixy
	LpJ0uc5hj5CtJDYwCowH4sfHmMqL15w33V/pnczqqMic5aAiGl9cwodH3pUL/qxu0dguW6UsGoQ
	aCfTWXXQ9HUth/vaXQwVHk7ZSkXg2Mf9XhPdqZqFuHey/jmYNlgKzKNmhsOPlBl7bBEvO/68EEi
	MrPCc0/kQUKjY1ZSKyhCrGGa4fOA42bH7qZmJARKcg8+b6YPaYZvz6shxro1LmMYnIquqXjHrKn
	IRwmZ1Lu+iI2TmrNdd5KagUG+M
X-Received: by 2002:a05:651c:1604:b0:3a9:bb20:27ca with SMTP id
 38308e7fff4ca-3ae7fa71a20mr98581791fa.27.1796001835039; Sun, 29 Nov 2026
 17:23:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260727-icna35xx-pps-v1-1-691d79d13ee4@gmail.com>
 <36c73363-faa0-458b-92f3-31096ebc6139@linaro.org> <CALHNRZ9CJAY3cfVqcujG+LW91DXQe4UDdXMp=r3+fBMDB3rS4w@mail.gmail.com>
In-Reply-To: <CALHNRZ9CJAY3cfVqcujG+LW91DXQe4UDdXMp=r3+fBMDB3rS4w@mail.gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Sun, 29 Nov 2026 19:23:43 -0600
X-Gm-Features: Aa3M54ps9En02ZTO4Glyr-XeoIQ4Bm330jkuyHWs6qhPik52A2JpZnoq_zpfLD4
Message-ID: <CALHNRZ-WkBYhxco7VGz52YMA38gLap-sBLWL1UFJqU5Jcau6iQ@mail.gmail.com>
Subject: Re: [PATCH] drm/panel: chipone-icna35xx: Fix picture parameter set
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Jul 29, 2026 at 12:26=E2=80=AFAM Aaron Kling <webgeek1234@gmail.com=
> wrote:
>
> On Tue, Jul 28, 2026 at 10:33=E2=80=AFAM Neil Armstrong
> <neil.armstrong@linaro.org> wrote:
> >
> > On 7/28/26 03:02, Aaron Kling via B4 Relay wrote:
> > > From: Aaron Kling <webgeek1234@gmail.com>
> > >
> > > These ddic's do not handle the standard mipi dsi command for pps.
> > > Instead, there are per chip vendor commands to write the packed struc=
t
> > > directly to manufacturer registers.
> > >
> > > Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> >
> > Any Fixes tag ?
>
> Ah oops, I did forget that.
>
> Fixes: f747473a838ec ("drm/panel: Add panel driver for Chipone
> ICNA35XX based panels")

Do I need to send a new revision to add the fixes tag? Or is there
another reason this hasn't been picked up yet?

Aaron

> >
> > > ---
> > > This patch results in no change at runtime because the ddic defaults =
to
> > > the config being set by the existing mode. The issue was found while
> > > doing testing running the panel in a 10-bit mode. But since it is a r=
eal
> > > problem, better to fix it early.
> > > ---
> > >   drivers/gpu/drm/panel/panel-chipone-icna35xx.c | 20 +++++++++++++++=
+++--
> > >   1 file changed, 18 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c b/drivers=
/gpu/drm/panel/panel-chipone-icna35xx.c
> > > index 2cc16494a4cef..b2422ffc1d1c5 100644
> > > --- a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> > > +++ b/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> > > @@ -69,6 +69,7 @@ static int icna3512_init_sequence(struct panel_info=
 *pinfo)
> > >   {
> > >       struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D pinfo->dsi=
 };
> > >       struct drm_dsc_picture_parameter_set pps;
> > > +     u8 *pps_ptr =3D (u8 *)&pps;
> > >
> > >       pinfo->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
> > >
> > > @@ -91,7 +92,14 @@ static int icna3512_init_sequence(struct panel_inf=
o *pinfo)
> > >       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x48, 0x20);
> > >
> > >       drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> > > -     mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC6, 0x11, 0x88);
> > > +
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC7, pps_ptr, 32);
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC8, pps_ptr + 32, 32);
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC9, pps_ptr + 64, 24);
> > > +
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
> > >
> > >       mipi_dsi_msleep(&dsi_ctx, 20);
> > >
> > > @@ -104,6 +112,7 @@ static int icna3520_init_sequence(struct panel_in=
fo *pinfo)
> > >   {
> > >       struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D pinfo->dsi=
 };
> > >       struct drm_dsc_picture_parameter_set pps;
> > > +     u8 *pps_ptr =3D (u8 *)&pps;
> > >
> > >       pinfo->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
> > >
> > > @@ -133,7 +142,14 @@ static int icna3520_init_sequence(struct panel_i=
nfo *pinfo)
> > >       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xB2, 0x24);
> > >
> > >       drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> > > -     mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC0, 0x1A, 0x71);
> > > +
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC1, pps_ptr, 32);
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC2, pps_ptr + 32, 32);
> > > +     mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC3, pps_ptr + 64, 24);
> > > +
> > > +     mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
> > >
> > >       mipi_dsi_msleep(&dsi_ctx, 20);
> > >
> >
> > Otherwise it looks good.
> >
> > Thanks,
> > Neil
> >
> > >
> > > ---
> > > base-commit: 0d33d21e47d9dc66f91e44da3fc9220c74d93df7
> > > change-id: 20260727-icna35xx-pps-bdd353e188cc
> > >
> > > Best regards,
> >
>
> Aaron
