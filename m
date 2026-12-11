Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000377;
	b=4OLLMZA1Y6OjWt+uvKVvnIoxH/11bDnMGh6z0tHfqYwQ9ek2+0W+s0Lb4I58c+m4YgCM
	 j26WYqYY7NJWz9bdWBD/V0O+poP/YXgD58rhyf751bRVqTDECYA6Di3/IK7aID2K/FdgM
	 coZrpG2bq0n2VVu2HxOQv7ugftSglYIhuCXbj81giWvG+FRiZxBvpVFrodel2rAfykQm8
	 v3WkewNGUmz5J/gCUXdAVVqVHXcGY0nbuhTR8Q+1MkcKMIwLeLFMqjY/Yz2uSuh5trU8c
	 VA9XHAgqMrWXxSGAU2WuIv69VVGzNNoLn91IFDzhi03ReCxZEW6WV6tAwUavz1BaKYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AXfKd+GdPJZ5udNV/mBYviLcy9WXoTSNQFP9PGuhjBg=;
	b=VPM4frqbRpPgFD8qxiPuo01G6CYOD3r20S04iaJIJvSHkNw1fvQ9WtAjO9D5KMQ2qwv8
	 W4k1LKeMwFXoVuwf7NO5b0kFFO80ahb/UL1fZdVkGEKrNhe/DzaBYuHyr93/uGxO+gsDB
	 y5JFtqnnTncw+qj3KHwsqXU2EXwHPgBuNmM3lYcUrSrhFQv9x5flvCHpO31wTChSju2yk
	 6wZNZnNYG3frvvD2DWZXJaRPwpXFHzqjJBJvyBjgxOj/7oh4zk7S1HsD1TdCF1YUMGhta
	 MzxQLtK7OizUUQKeKsbWvTsjqOznsBlCD/K/Iwmd3LVFdBk5nH2AX5puIdTW6MaKQyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rxhmIZ4G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44642606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44642606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rxhmIZ4G
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b51871c5c4so5016647b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:46:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000376; cv=none;
        d=google.com; s=arc-20260327;
        b=hrD68L3wCwogdhDjYAqq6SI1YlxMdOVMl0OpP7eNmMZA/JRq0kLpXvvGSGgS7K2eNJ
         nKyDQKjQed9SbBuXHBVYofCGiM7zQft10Erkfu9+mYgJIn8ASIQge3qtWXhIqMxrlIa+
         FjsMf61qMLe2n6uweKrXG2gkWWwoYhqlhxuoBeLAb8QOtORNnVk2QGkh4QMIYN4hGffm
         13Bf8uZ4nuqTCLjYQo8BIBSH45tU0tL0RF09WOpmvNdeHmmFq7+cI1HXpX2d0++yadfx
         eMEPBDLdmgvQa2TcpK/SiiCJYMw6angwa9FdIY/+KvxNGrscPM1lfAc4QLwmfBtvfxR1
         yqLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AXfKd+GdPJZ5udNV/mBYviLcy9WXoTSNQFP9PGuhjBg=;
        fh=qJxUbxmWxeMlT+Eg+LcIfxyYCLvSEvyRhSwlpbd8KQE=;
        b=OOwfKh1kv8kaKSzXxILb7aauWgl9+Mh2UzRS1NNvC8yy9NgUzhiBjLILeIYr+ub/f+
         6TxY0cyOVCm3PIjsXaIrs6ZVvhL2Ap5ESDKZCRSl9Ristj2D6JbK60vJ7TTsIebC62lb
         5DLdBRz8j6rNxSMfQkaP+jeikVP7cBBUp/coT9sxffgB63V32CB9E/oSNYD+Pc7Ylu6h
         46wXNCV6vPyAILu2Onw/e4MDthUDIgh53OCuPsSJAMv+zdq24Z9wG9XJYimKdphQL7SM
         YxXulZDgWtszvHBy1cbhi26zW/b4pSGKccEwgNmaYSSiw7jGPre/CSzB3QmapRvjjffO
         /6Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797000376; x=1797605176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXfKd+GdPJZ5udNV/mBYviLcy9WXoTSNQFP9PGuhjBg=;
        b=rxhmIZ4G71lcDFQa4VRohCdTmWKDHhrk8Pvz23Iz1ThtynJJ1Uo+DcCmjUKLTCYJpf
         s6qzL9SztRTGkDj3ZSlEp+k1qB+sPdJOgKroWIkLI2ExDVccS5bjqIGrono5Rbw/2ixQ
         3AxZhLTkpvwHOItuA4YVaRID3hUnRDkx65LOw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000376; x=1797605176;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXfKd+GdPJZ5udNV/mBYviLcy9WXoTSNQFP9PGuhjBg=;
        b=gNKOVCJ4Pjg0xj8b8yOfR/V716hmjefJEfhhj9FTayRBARzdIsyIHTOLk1QjPlXzhj
         sn6N4gIjB/7M4urEKQothZhDS8JmvHd28q4T9iMfAlGR3znseI3rtxzfpsiV9sZytCJ4
         MA2qu1kI82AbdYXeayJI4CVf21S0WsYNaxme/I4If1XhvQOLKZqjJ+eZrZWHbsia9LL1
         X6UPNqp9ZmbdhLnSvKVoajKl9bbhvvWNZZZWmdT0OI/1KrXIWskUsk6N1h8erLca431o
         H1loJFPyrEYMZmZw4gR5RLhG4XPsxs6XIL2TvZqsrxPY3jOVyCjLFnAX7edJNxNdY+D/
         xOpA==
X-Forwarded-Encrypted: i=1; AL+hErGSLhcRij4EVrEzbLjQP7hkitxBTqaNlQxxK1btQW8EDUApEeiNmo4RzX5daxgVdAFXejXNtekeQDAKw1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjyFtvwqdMt5FGtq+27jNCQ3OH00UAOOBixl4nvRNxIePe20Ox
	RyDwF928fpniZOfDvhcs2YErUDU0/guI50/XEfVIb1Su9Q9QYa1rT5w5EVtKtA5W6jXc5nvHjOW
	Q/1tdvRpz4IC8rdkzop5/03n6gSvCs6M83CznJ9EUGw==
X-Gm-Gg: AZFdTZekz69pI3Q25VlrF4TQvPhM+mZ+0jshNE/iAi1Th6rWXjDs0LfJouSt6mOyj0v
	ExWI0G9CKtxKNSIcpnyA32CkSH8uwC99VT4UDEVMFoEHAPjkaN5r+O24qwtx26yxgZQRXSP3+OU
	vXxhRp/k0YkyIq3Hl3VzjjTTXGI2Hi8+OlX9Pl5Tt+5GcYOaVJyAAAWxM8DqmJoLP6AhI6O/ZVn
	pCmMWk+dchOxDjyH0JQdbR3Z4KHwHcoEzZSUMtOxk00R+NBkqw6SqUlCl8oRhxMX83xYR80fMJW
	dBPYGuY+oa+o1rh8+3w/Zcqq8Td8NkxF+6zH7r+uNFmryGMRNncIjOmrVB29JdtWF3ZAoZRTw0x
	0BMbS0FQ2r3YNgyiV6CA+/hb1ioVUEJop3+vnLAMeB3clFRSt2t0zJxXJsVveiRnDbEY=
X-Received: by 2002:a05:690e:4086:b0:67d:c045:d0bb with SMTP id
 956f58d0204a3-68054dd21d7mr993389d50.5.1797000376296; Fri, 11 Dec 2026
 06:46:16 -0800 (PST)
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
 <20261202103901.577431-7-dario.binacchi@amarulasolutions.com> <axly1SB9AOMERduQ@houat>
In-Reply-To: <axly1SB9AOMERduQ@houat>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 15:46:05 +0100
X-Gm-Features: Aa3M54o7nGm1dyHSvuO-7LG33W6YVm2aTBrRoPC-5xeUFlfPdG4H5rqyPonnhgo
Message-ID: <CABGWkvpa3skAuJykMBOWEPh9-8Gp0u3UoA2vmS4uB79e41dtcg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 6/6] drm/panel: synaptics-r63353: Support hw state readout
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

On Wed, Dec 9, 2026 at 4:29=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> On Wed, Dec 02, 2026 at 11:38:54AM +0100, Dario Binacchi wrote:
> >  static int r63353_panel_probe(struct mipi_dsi_device *dsi)
> > @@ -261,7 +291,8 @@ static int r63353_panel_probe(struct mipi_dsi_devic=
e *dsi)
> >       if (IS_ERR(panel->avdd))
> >               return PTR_ERR(panel->avdd);
> >
> > -     panel->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW)=
;
> > +     /* The line is driven when the panel is powered on */
> > +     panel->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_ASIS);
> >       if (IS_ERR(panel->reset_gpio)) {
> >               dev_err(dev, "failed to get RESET GPIO\n");
> >               return PTR_ERR(panel->reset_gpio);
>
> I'm a bit confused here. It was starting as 0, asserting the reset GPIO
> to 1 in power_on, and 0 in power_off.
>
> Given that it's a logical state, not the physical one, I'd expect it a
> low reset GPIO to not interfere with SRO, but also I wonder how the
> device can possibly work if it's reset all the time after being powered
> on.
>
> I think someone forgot to set the GPIO polarity flags in the DT and the
> reset GPIO should have been active low all this time.

You are right, fixed in [1].

[1] https://lore.kernel.org/r/20261211135659.1610084-1-dario.binacchi@amaru=
lasolutions.com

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
