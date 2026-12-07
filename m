Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680310;
	b=JP5JRbckTzK+9e1ndFhNl4J6VevLBRsjowqBMTjkb03xyMV1MSk9uCEjjDZPDEEBMLtU
	 dx4ZGfpju1lyGOdboH/ez5i2EgAQsMf9CZxx32tc4RTIsQoz9SvhkXeCOl98rv4Qib4Yo
	 zOpH6mQkx8loQLPjuML1SZf9DKUEltB1CFP9CNZ7yADNZ1kR7JTRhKcKdqeYmv3V6MaIx
	 R17PD9iRdWnT3PK1Fg24n/p6m7Zj+VGVlHJyY0iYnBCi5x1vsBHj+kcPIzuC8f0L2fPyC
	 rCo6E4uemQZ5ixgNTgigm73tH0xrewokB2gcw8jf82HKoWvGp+pFqekF0h7BAigNOkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3u7JXD3spocRjrJ9mMcyMTRlTvfl2LaAb17kRZXzFGo=;
	b=Ao1Eqad0Ic5EafMxxGlRkXJOivqZ+PulLCx7EGLRHtNcyORYW2B21+899p1sUvaXS/tN
	 WK6HOO2D7kZlNWeXGyXxiNzIuobLO8Pz3iOZsuRDnL72m9d63OhGddJFNvZrxhKX5G4eO
	 wK0poZEKfld/j08Y/Tsh/ap5a8k6c1vlspbyeiN1QajkdiHJv2kqPWcZaY0M9t+G9etZz
	 iu+0Lp7ruL2Z+jf358MOCjMfV56mijl9IBjTRzpsgL6/OOQgMdJd7XdSpEvZpGKMey8iV
	 8g4wxNhS58XTBw+9Tu64D3HeZBisORKRL5Q24VXrncBOmBfNwH00MvOnYF0UJzbGFvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ConUTYO5;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05376606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05376606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ConUTYO5
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c554563b826so56694166b.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796680308; x=1797285108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3u7JXD3spocRjrJ9mMcyMTRlTvfl2LaAb17kRZXzFGo=;
        b=ConUTYO5ppM6MLWkpU2GQbn5YfvZLdgEQ01XBuDzT8uLjN61pHZpmGamA3EMffvCXK
         q3mau1OfJK1VNetKHDtVVwRZjbMvBzGnH+vd+axrY8HhkuUfxoh5Jd5M4YVng6p6vh/3
         nj5mWYr4csU9L3UKJV0whjwK8eDgtgzZc+cUU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680308; x=1797285108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3u7JXD3spocRjrJ9mMcyMTRlTvfl2LaAb17kRZXzFGo=;
        b=tWSkrFGnC/saF1ZRoIPjHiwBcKrHqpGbwVjP+mnBMHOusw0wbinSfUxKDOdpbaTVA7
         Epjj3Gs0x2L7p9JzFJr44NJG3QVSNOuKjb9IgoUQU5zvHeqIFCs+lvP8mlE4uvwxSyRK
         3ne4hQOWOgO4e2XTbtoIK7pfNajfgpuO5wMk3+T6Ivq2PeW6geGE3zqSrE4JKJNNRdBC
         r9saj/hM5mJB5sYVsVWsINoFcYSynbJdhs8sSf19XjPK4+4gnqkWoxCK8A/5GjQm2rqh
         pNkYoojr6TxEg9uN5FGuv36dCfSzOdpRLMZA1+sh056/Jb0pl17Uw1n1WAG2KW60tVmq
         j0mQ==
X-Forwarded-Encrypted: i=1; AL+hErG7SPAqGEwryCqXbLHsGdJjyg8dsDTYopXGmBl3vCZTGCWHOXQPnbZBNM4qIKt5R/i4mJz+qwSEvfWX8rg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dS/b4kj0Xp3ZlP9ndM/OAM8CfrMSQjk97rzye1cxCsoUO5wwh
	tED5TGVuA1VA1R40PcqYIFzDK/P6FHVR0WCEzOLgJQnVIXqq9aHgkH0In/Sv4q7/wtTCGNeojWn
	N7Rpd8Q==
X-Gm-Gg: AZFdTZcyqhikYOyDwOtw8QwxatD9A931zXLz7WbRx86Wfhh7kUbWBVVlDaBegxze1u3
	46IM6xURpfV43r0LD2jJFoQbuDYzVtLjTJGiODQCyFLNSQByBDBX4lrciFvoKYDbmI2STcomcIL
	Nf6UGxU+UWO4tIhYeO0fO/JJUBrNvRs63OG2w2kFpGb+xm77CRach56u0iT67xcnlqvQN+02fXl
	BW/95OSE5sBAqgWzteYkQizYJZzEWDZHeBqs84JDtqGAhzriuZlEiSy/Gh27T82lmosT+0iuYEI
	CGIeNpCWRHyIXsyi1eTkGpfRlBDEDfTQzA7NtwmMVvyeHpZUTOO80bl3exJvBfxGggidBAMDW/V
	UlzOUgpPOGo8O+TC1xmHgC+so+r8KGSSRUirzjhdoGkNESvCwEtmDAuGB5pTKCCoWWv6+SmqBKq
	ffHoOyyEsm9wpCMBM3aDoz4pBR0Jgq0SN3HMRL1GOkAciR+jrsWf7KJn4UafXFMXz3+k1BOmqsF
	uS7ewl1jcp++pEoPwGY9Nvjq+yQLqc9JAsKXYzF+Q0I8Kz8WfReR++qJ8RwygZTpUkOUx/HymH4
	KjMPsltPfEaWeBOBZUeWsTlbWFmkmnZWcdkowKlDtVeDLHrNEAsUfYeZmVA8tdOJACyOF0kN3Lm
	x1kYL1kIl284j
X-Received: by 2002:a17:907:a784:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c55767961acmr59493166b.9.1796680308335;
        Mon, 07 Dec 2026 13:51:48 -0800 (PST)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com. [209.85.221.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b438430sm463055066b.70.2026.12.07.13.51.45
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:51:47 -0800 (PST)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo224460f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:51:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7uoxl0w5o0NRqsZ3P0veXb3qDUpP7oaG+AD5tYBDta9Z1e0WfTCqpBDn0XwrXuqo5a/5EXwz+mfB3cEs=@vger.kernel.org
X-Received: by 2002:a05:6000:45c1:b0:4a6:4ac6:d94f with SMTP id
 ffacd0b85a97d-4dd7c9a2d73mr890014f8f.19.1796680304661; Mon, 07 Dec 2026
 13:51:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
In-Reply-To: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 7 Dec 2026 13:51:33 -0800
X-Gmail-Original-Message-ID: <CAD=FV=UPzChLatM7-H1mdK=vuaHrcA621wWNQpH4ZTJ7at5tYQ@mail.gmail.com>
X-Gm-Features: Aa3M54pi_L7ACsZMjKHCFySGXPgmhwyIyvIUK7GNn-eDIHdLdvDssIwsSBOJHlU
Message-ID: <CAD=FV=UPzChLatM7-H1mdK=vuaHrcA621wWNQpH4ZTJ7at5tYQ@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM
 setup fails
To: Jiawen Liu <1298662399@qq.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Nov 29, 2026 at 5:44=E2=80=AFAM Jiawen Liu <1298662399@qq.com> wrot=
e:
>
> ti_sn_pwm_probe() ignored a failure from devm_pm_runtime_enable(). The
> helper rolls runtime PM back when action registration fails, but the
> probe could then successfully register the PWM chip. A later PWM apply
> operation would be unable to resume the auxiliary device.
>
> Propagate the runtime PM setup error before registering the PWM chip.
>
> Fixes: eb3f7cbee294 ("drm/bridge: ti-sn65dsi86: Associate PWM device to a=
uxiliary device")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/gpu/drm/bridge/ti-sn65dsi86.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Pushed to drm-misc-next:

[1/1] drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM setup fails
      commit: ad2031a12d3e6027c5bd1c1cd7804ec48822e10c
