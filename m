Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000169;
	b=e/BhngQSrA/2/dutJQZcG1l39skgCTTF/9nO2VyDmFGbFnGXmSLow0dX331mU2bLSJbz
	 m/N3m93yDsgd6YafvrdjQ6kBoAG7L8SxkgaucaUBpyNiegSuTsf/RntqX9zT/pLTFISVe
	 pXBqd2FnAukiS2cqALUAJHoRlLqSTb9lB6It0orl3KxDr20HKayztf/1RaArIQtMCd+wc
	 FvJYDDtFXeKxytfOrhQ3O4GuoG+Hy9cTdJ06tWHrOaPagkljRAAwAI3eK+ZY8nMz7TLnh
	 RUzXdKoEoiIek/tf3Ho6Cs75c/NHFj4k3jD7JOqtQ4yOUvUjSPzKVV37kaRMYB8kufA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r1m1GorY/w0wSMr3+FkpmbvTNfm0PScTyFg7RFlx5B0=;
	b=Q9MQZ8/en/CgzeF8btj7olj0qesMRve4hlWxrlRbNz3Q8waP/v0Q5xUBs2yR2LyLPVKZ
	 WxBoGvcR2Zs34gfIQRbFxABMuaFDUTufNqxHOMKI4sdvKnCgDhv5cKOFfIvgufj63HLUY
	 b4/s3T6AYlovgwzBpC48TY/wOOp0eekpZtW9MOy+6cGeDobc3kXnbB1wepmqWlOdYBqbq
	 MFYAdvST8J3pezoIAYcK+EPV+mu9V9VjNe9PaYwbK59Bo/UzquHTLPRK3MOYZhY/Y7wO+
	 Xa9IT7tQBqppw76b1EvxvpucGwZCeVCbpqJY835MUHLmpXr7wJfx1p6nUUySkDVx1tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fsKQK4yM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705BD606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 705BD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fsKQK4yM
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dabd38cdfso807517d50.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:42:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000168; cv=none;
        d=google.com; s=arc-20260327;
        b=YqncFnjj5c9azZeM8Y+kvmsTCaojrzyXi94g0MKxfgC+TbFbo8uEmyYCwus6zBNMQ8
         oaDinPGY7oU/uebvL9GPpxrVRH2Qx7DyX/yz1z1j1HewpBuP+6d7jYcVygEYjTqIZYML
         S3bc6iS4AyJ8zW6qjZupH7kVzLxPlT2/iou51pGSQg2p9uqCpwtDJbUp9nYpYLny2QaF
         gSImLCZ6XRWK0E6HBKYokhIBJ9V2bkXXUf8rqbDRvLJZbc+niRJkpyZ1o1Rz+LgBH6Gf
         p5cxcPOgnBeCcrFkLLZ2htVPiNrO3As63/EwUk5ASyBUC7pxTb5v+faR+3qidAKYi87d
         XtMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r1m1GorY/w0wSMr3+FkpmbvTNfm0PScTyFg7RFlx5B0=;
        fh=Da840UPBAXE2yvhwHr8pap7LEY/6xvhpC7DJmW+DC0Y=;
        b=Y+gyWSa35A/3M3aMLsGc6rB1pRwcqlyjYO9XMim9t483bUpMJoMETj1rCg9xksnwgT
         hYuWq35vrot6L0GJ0NNYM46vrKwAfGKgpR2Dr++XIFDz/POcQPxc7e7bNtfF9apFTjs+
         aXJaZABO8HF7zahiO2rIiqQKeo/rM9CGMoqUlU9tDMpqyNUl9tPEUErinF7dclCU0MPs
         sSYF8RWmIDiPCve8B+CoUcI14bziFdfsIJyKaLAkRUQ11sxEbOInICm3VdgzyLfCaERb
         4Yl8IZ2n5AJOb00IoDnVtTnMZTF8J99ab9Uy+AcIyb1/6AJ2/iwN+HoUSDmrjNd8agXN
         DoFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797000168; x=1797604968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r1m1GorY/w0wSMr3+FkpmbvTNfm0PScTyFg7RFlx5B0=;
        b=fsKQK4yMFDwMTsP5oNFdiYw9ZFlqlQhhy5/RYYIidQNHSMxdWlhD2qjv3zOMRcUoce
         kmgL6WrZdkkc6+VCP7EXuS+8HyHuh4fD7f+ZUroWgrx33tNjvTofBddq/ePos77MvGTp
         tiP617Mo0ty7weymNPhf/5ylzqo9VZT9S0e9E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000168; x=1797604968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1m1GorY/w0wSMr3+FkpmbvTNfm0PScTyFg7RFlx5B0=;
        b=hIj7BSezqyr1zLnbkaLpZcloi1AEh7ePcAh+2Ic7Bv/SqJLCfRgxdKaYDckyS4qVF1
         chFlPCcSQ+hNWrpy0HuxZ+OVnGneNo9G18xL5CPugHpByflR+xyGDttHx+vOH6LrWp5W
         oBrgPo7Zcqgggpr4fYiaLu9dT4ivxknaV1zG3ysiBFKlnbrx0NgKYwt+umDcAibmMpv6
         tudyNW5StbYLihX50Fz80Wuoyysg51/ddMOsegXnDc3M6id0JzyMv+RB7QQhCVyJEGXz
         7By4e2iTXxoQ7mBwaPNPDEoDRmNVRicP+rIvH2d9vQlX5gu2QAb3YGJRiLVYgEx9/SfX
         g3+w==
X-Forwarded-Encrypted: i=1; AL+hErFlS5lMD7CpZOi7JwQR2oWlg3Dl+ptBxuDF+o4pQovYbuJP9TDs0+7o8rATNolz4Cp3IkOz82AcmNYlnZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx4r+tStXvDJJypW88iXnfwaVUBOCQLaTFeUv3LAk9wRRLOkoA
	2Y9VKJ5gtovCNSC53kfAWrjzubGCpXCzYcujhPQkxIB7OElRYCyJdcAhRPtuAG4WjI1/b1uw/2F
	XNI6dosBOLdsIL69+WoGVpGfNSwDnYOL/dFxcgxHARw==
X-Gm-Gg: AZFdTZdWnOT1oNqQdV5qbOzgroXE3fUHA6/Lv7fGdvO8YATPj8tiITRcNYolLwRGuex
	TmmEhv2KLQdDrasAL6o1bQxcqDcSZgUhcfhe77e7nCcTT1niXR6BtE3EFXAzUyi5GQpX85C9gkR
	o6fqzzX0ySrGGNQ0DWHGDK1WgG0lGfwnYgLnAPTO4tzt571NbavPHl7gZO9SnE85m6sr0hV+tyS
	ihXrVE983vxg1qjORFEPLAkfeImSuaGcDaplBYE5eJ6JbO/QBGl4MJKFTcymHPsX0O50kupGvra
	Fur7vxj9KEqty4/J2UkI92tdlKIUTOlBON1kgk27vv+2uIqlqJwSsMLmeHQeQaKg2SWAz/1ZjeW
	XJd8C8iJ0nHw1eOXL0ZJDPDEhraHL9g75sGgLA6nXF93ZZS7LzSCb3UHbn+gz9Uz606k=
X-Received: by 2002:a05:690e:47cd:10b0:67e:cfcb:ec83 with SMTP id
 956f58d0204a3-680501f7edbmr1080288d50.69.1797000168455; Fri, 11 Dec 2026
 06:42:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-2-dario.binacchi@amarulasolutions.com> <axlwUu4wWb7VESkd@houat>
In-Reply-To: <axlwUu4wWb7VESkd@houat>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 15:42:36 +0100
X-Gm-Features: Aa3M54pwYAr_Kg6d1aizq3vSet3FnGMK8tYnTgPK6li8u-j2uO2BvGOWZHlRRSA
Message-ID: <CABGWkvpvkSa-gvkWAj-aQMn1P+ypjbH6HEE-nZduZQ2kxVLgWA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/6] drm/panel: Add sro_enable_resources hook
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Wed, Dec 9, 2026 at 4:16=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> On Wed, Dec 02, 2026 at 11:38:49AM +0100, Dario Binacchi wrote:
> > When a panel is read out as active, the panel bridge prepares and
> > enables it, so that its driver holds the resources it releases when
> > the panel is unprepared. Doing so also resets and initializes a panel
> > that is already displaying an image.
> >
> > Add the sro_enable_resources hook, for a panel driver to acquire its
> > resources without touching the hardware. On success the panel is
> > marked as prepared and enabled.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> >
> > ---
> >
> > Changes in v2:
> > - Rename the hook to sro_enable_resources
> > - Call the hook from the panel bridge install state added by the
> >   state readout series
> >
> >  drivers/gpu/drm/drm_panel.c |  8 ++++++++
> >  include/drm/drm_panel.h     | 10 ++++++++++
> >  2 files changed, 18 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> > index ad521b6894ca..0286934de676 100644
> > --- a/drivers/gpu/drm/drm_panel.c
> > +++ b/drivers/gpu/drm/drm_panel.c
> > @@ -360,6 +360,14 @@ panel_bridge_install_state(struct drm_bridge *brid=
ge,
> >  {
> >       struct drm_panel *panel =3D drm_bridge_to_panel(bridge);
> >
> > +     /* Take over the running panel without reprogramming it */
> > +     if (panel->funcs && panel->funcs->sro_enable_resources &&
> > +         !panel->funcs->sro_enable_resources(panel)) {
> > +             panel->prepared =3D true;
> > +             panel->enabled =3D true;
> > +             return;
> > +     }
> > +
> >       if (!panel->prepared)
> >               drm_panel_prepare(panel);
>
> I assume this is based on my previous patch?

Yes.

>
> I think we should make this one standalone and merge it instead, the

Done in v3. A panel without the hook is left untouched.

> other one will never be merged because it's obviously wrong, but this
> one is what we should be doing.
>
> > diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> > index d9059a9606fc..f64b4771a54a 100644
> > --- a/include/drm/drm_panel.h
> > +++ b/include/drm/drm_panel.h
> > @@ -136,6 +136,16 @@ struct drm_panel_funcs {
> >        * Allows panels to create panels-specific debugfs files.
> >        */
> >       void (*debugfs_init)(struct drm_panel *panel, struct dentry *root=
);
> > +
> > +     /**
> > +      * @sro_enable_resources:
> > +      *
> > +      * Acquire the resources of a panel found enabled when the hardwa=
re
> > +      * state was read out, without touching the hardware.
> > +      *
> > +      * This function is optional.
> > +      */
> > +     int (*sro_enable_resources)(struct drm_panel *panel);
>
> It's a nit, but I'd rather stick with the atomic_sro prefix here.

Renamed to atomic_sro_enable_resources in v3.

Thanks and regards,
Dario

>
> Thanks
> Maxime



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
