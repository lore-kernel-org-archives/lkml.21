Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000243;
	b=3lC+4uJli+WkdyvBcQnVR48xfdciSF12EPeTXRabVaD7hhSZFNAGvCs7qp+H7+v0HI+d
	 KfAlXyRHWUT32tCadw3A08dbVDPnmanAwNI735IIhD0PPySXEzfK44gM3UAbRqxFO464Y
	 AYiN+qATIcPplRjQJOO0TjaT/yvjGq6CZgVXZxZFPHonOY3rrsrVaXr/qzF7XhuH6DcTM
	 FZ3+qUn0YOiHez1ooAwqM4D1ZnnCfAAsnbVp/0MhOlQqU6Gmxpm+PPvsTm8g3+nnawoDm
	 43qJoB06rnR6C+o0/YYikBNLskNNZaDh9y3YIs9oDd96b0papnQoRnGPOreRPxSCK/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
	b=AGffACvMzH10OnNwgtF1vzjGI59UoHe0Jndj/i2PQcmgix3feXEmPbvdNhHpfF5lg/ST
	 x2FsDNJwf212VWy7G1sv76Lq4gK2bhwVIpxLx8YuzbdK6PYXaQkQcW/W3UWVvDqMcDFjG
	 9atOm2CsypOc8vcxFy6tB/pTNpkDt3yrMfsCJO5xDbsNFBYDWQGgF9jrVT3ody/ACY78E
	 oKMqCo1bZnMyMRwgHFjE+ZFxZRyzBOvITlNe1DqLzSUc7F9P6GYT05zJ+3BeaiksJc3ZM
	 mkwOum8ijmSTbRGBu5T9ZaUtiMvijJAcPzz8ZHM2EXiYKbBtwwMGhFUpeO6X8xmHiSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GEmDNDkX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48697606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48697606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GEmDNDkX
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e2fcc300so10345107b3.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:44:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000242; cv=none;
        d=google.com; s=arc-20260327;
        b=arNLti6maPJfkvHkfQLQWpbXxUhFF4W1OzbiBUPJSHGAQytaSelEE8tySFiNKRQoyl
         /ZzDlwdhvmNeJQTLJ9NrsGkCCM3oId2nPJXhQNDuBVPyTQHanV/Pi9o3UjYd1Paf+whu
         2bPUBWbrwqH3mhkcJkIhKgqqLeMY0tkV5LVQoI7ERSF4jJYRcO+K0lA108XXb3BnpF2a
         Cu5DDH/e5UN44fCgub8Iigw9WZk7lIxwms8JiPb9fcO6hCF8SWf0vFGYvNJMbC9QuhAK
         LOgE2okowCaVg4xIRIoWzQGthvb7zifnUo93VrBIfY215bJHxcqyyM8dW0fxgFykzW/W
         waWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        fh=bwGnP/IKvp9iC/ts9eWmXsCYZN+3ivWprBh13hE42Ys=;
        b=fqJSOwe/pZmjvRkcGw3kVasaue+9p3IXl8KVIIF2xo7B9MlA1BixHj9OxQ/JXpWQOi
         i5VNPYkXTazCNyuLazfTqrvZ/kR817tnQmipNzs2wdy4c4naRlmjDZW6PROLEl4VvRKn
         yfpVHZmyY1U8QSR3ySctwN1UD+3Jv1nBWjn8KCcP1vxuXV3KDAGl7x3HPPzlU2D68IqD
         l5sUaWA1hk6athm6t4cxdfvVYJOGvwKYEWYGhTyksL/OJGbQln35udPkQTtiQYEqsRdD
         otbm+gYQyjrVePTMJmcjsqc5TCQhWppETTyJeIE/Q+bDbDUo+MG0bY+WqrQAVVB+BNki
         0HRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797000242; x=1797605042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        b=GEmDNDkXbIdMctZq34iy7mf/m9JWaamNnh++enAeQf60VqaZi5FhZqRfhRbFc1Fec/
         4QI630e9T3nQ1KIcPwk1sOQo/+2IC7j+iE3Krg8pGwEDaTBHkAx2o5Rjx5E4cXL+68bd
         Loza/fwqUZmcYRK5RJifpPjuodzO5LQ0Fm1kY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000242; x=1797605042;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ke+c40SmxdfNwniUotHRP8hZ9AkzT+3Ac+zJpEmY3Y=;
        b=AGzcd2MixKMt7D65FMI0G6snfYMOVt7N3Zcrlq2VJu0Ezht6U2W7ltYeTNJ1hOjby9
         uEgFPOZoK74AIKm1n3hUEqype2RyCk7H+TUYr090+/LKd8WxsyjcpmuxgCAXTEIH0gBv
         8Q6BeRn+nTzMhRfGxxinfJaVQWLwrXMuf88VgD/EY2FpRhg1VbBKU2B3ZEqT3byeQaFX
         tiLUxIhRpJUrItmyBFzLqYRENKaMocNKn/1mePD3EeZRomYp7IY13aQPeM4B2AaScJ7g
         M5rVyJfvRWOEDMfAwDkInISU1pTRlkKDmbofnFIu/+zT6Rakz9V0JuD9J126qSD7JMET
         QkVQ==
X-Forwarded-Encrypted: i=1; AL+hErHvJ3rw9Y3Ro8C3qLKZEwYLg9WbSam/JM8G9micGV6ltvxLDOfu6NY3aZz/AvpQ26cLsUV0zXJNhO3K3H0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwF/L/vYQkwm1EZoDwSg2zC6UmFUzW6HnbPdOanOrg36kdh+ns
	xKwakiQr3+7hzaivTuT5xTYAGGXtlpiqkI+oKvwvRkmr4YhqmA9U59uWeDgpx/xqVNTKHHORYER
	ifr5hiV3BYWR9OOsm5nWeDREabtYMhD//OmX+fFToyg==
X-Gm-Gg: AZFdTZcvvvFEHeCfe0AUNNAN/4mtJlS63T9unnj8nt8pz8GqXNJZEzX2V+hR2zWMGlF
	mYkp53e+YTBZKtqknEKtTuySOU3NpAArlgLe2AR+cfQrjb3v3zbvFxGiKA264ZYDm8Ot/tkSr8w
	58+eXfUgv4qeBQC0HM7vn0ib7GtXo2MR6zGU7ryWkiVWUuja5/jCNBVdq2/QqYBkE55j4BZewlX
	dsyz93KSckzf3PK+rF3tvlhLUgiyhWZACcKYDZBhj4OIudvvefQvIusMq1ig9rqfSSfuqKcIr9O
	z+pdRRUq65XAj0rZ1bjcjJ0/1fzXf4HEJE3v/EmA3V9ulVy3UjWQHRBDZ0JOX0vkhPXCfmcS8aw
	Af/DsUOLU8ck8Oz0+7TVF6DPsTAEqBv7t/347X+2981T0FniicA56cT68XUqELKHQNmeEjN6dH+
	CwwrRvj94hL+Fn
X-Received: by 2002:a05:690c:4cae:b0:8b4:d2c9:6e31 with SMTP id
 00721157ae682-8b75eb76669mr12523287b3.109.1797000242350; Fri, 11 Dec 2026
 06:44:02 -0800 (PST)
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
 <20261202103901.577431-5-dario.binacchi@amarulasolutions.com> <axlyHTzqvNwrLoRA@houat>
In-Reply-To: <axlyHTzqvNwrLoRA@houat>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 15:43:49 +0100
X-Gm-Features: Aa3M54oSvkWA0qlDwpCtrX4xZTki97himKy7AMpWjSjAdFJ_KHx8NKmS-vY_TYU
Message-ID: <CABGWkvqoSV6c+Jc1jMxyLyGrW+DLw-3Nrm0xO8JXL_Y8y00svg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> Hi,
>
> On Wed, Dec 02, 2026 at 11:38:52AM +0100, Dario Binacchi wrote:
> > +     /* The clock rate is rounded and may not match the one of the mod=
e */
> > +     if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mxsf=
b->clk,
> > +                                                      mode->htotal,
> > +                                                      mode->vtotal,
> > +                                                      &pixel_clock))
> > +             return -EINVAL;
> > +
> > +     mode->clock =3D DIV_ROUND_CLOSEST(pixel_clock, 1000);
> > +
>
> Why do you need to round things down here? the helper above should make
> that unnecessary?

You are right, a plain division is enough. Dropped in v3.

Thanks and regards,
Dario

>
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
