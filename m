Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758523;
	b=NZ+IfKbMAWfneSW8xmv2nPueNdxvi2R/6cFUZEyC0j+Za3bR459CNCUikuxh2+l7FL0e
	 jbzbQUtGh8wAPKkn1bYwR/5MqvczD3qTCkZLRq67hXDHTMWu/yAPfhEsCjhceILqQDrrP
	 XHYm2M7cPGz8qLhtOUR5Ap7kqRRKy4HWXOhaFFMG6eCuWPt/HfSUwAORPMAnlclup7Wnh
	 OCZwjSu3ghRRMy1PEK7yNsWQKAfoY1riiZq3MaftH3SfYJpGu9L/7vTfkk/kOYqoig1wH
	 eqzQgJ+fzC/DIenAxfJjU3o9c9cM4qMQQZahA7bYpB9Z9zwan9xY4mEBMk1M9ajpyBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
	b=aaaTLZsZQsJ4MF2T/4ktUuUuK1cz/WJEumLpK5m724KM0fCgGAJW6xZEKYYuSWneAEaW
	 WoqipFV5Z5Ewwcmihg/LxNwMsi0zvpmqmytaokiX1g/pcBGzuJk9cK4d1Ned3hu4gyHdg
	 KAk9No3c8ichPREKhEo/gELsOFYny0+Hzlw4JvBUleK5zvSciWA+9CCsrXF5Gt7ubFB9k
	 n8sQ1St/bblJPrtgUUVAntU1Tj3aISY5SO0Y3fuGME6v/N64cZfudK++8G9xCYFiD2LpW
	 AarXziaRBRXxn2F+1+EhJMbUVJuGItM5ktN1feEFr4Ul2r0vQ4boAOXzg0pnvhF7Fyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Fv4jeSaJ;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C00606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Fv4jeSaJ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552e47aaaso12881866b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796758521; x=1797363321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
        b=Fv4jeSaJoGwpJtgxm7auvb16viP+AV2/SAv9KEW9Cw3N59W8FO5Em2VvCdZI1r+ywb
         pjsOhVd0xNUwaqw+g//jofSKT1X/E5wDmKL3Sno5ftO71KaJHybKiNHW19ML73gFZE9r
         i81OcjKAHkT7SFXIjpCcuMLhR0QotQBh+x5Jo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758521; x=1797363321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyG7wZR3PDOH7LSsLVDaMTbpjHDP4q5JPFguLJgF6Pw=;
        b=Zq3iH78N77kRPJNyyB6dZCWUHWt+hLHsiDWvzZ9uTmY6vwCwy603YEh4qKDDeb7iNx
         MWRhr79V/Rswrc2YA40w/R5Ym1vCIYkyIm7y9vradw8v0gz4b4vgUpYXQ043GhgA8nJe
         l/3l70ogJj9h4JKvSQDzuVd7y71lselVy+n64J7lWZD10wGKDaOL4KQljIMszyCbau+v
         Dr0hrxiIECoQpldVg196m4YYfcZOp4sfkfUVKE9v+NYXszVc9hYRmkUuoTR2bfUDRkOc
         YOTqSATcxu6u+zu4vt0lWjh2rZbsAF6FD0quNKA1ej4jSjalA7zpkATXXo7MyuKYaQZZ
         bEjw==
X-Forwarded-Encrypted: i=1; AL+hErFS+PJyKpwFR7/ewQYBnT9VeP1cfHurw2JvC0nSO6jXh4HuyOd18whcR9CyjEvwLktPAdLg48F6hlKj6i8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P6vta3lY6RtzoHZRoO5NlpJDbLfj1oPP5DKpGjniyBqCbwZR5
	G0kkuwyX9Eur5BkIcF/Z7N2NUxoI4+HH/X2sKLi9SgzwMXCBqmGBpWpW2FrpkH340xnFwU0Ex0D
	EZddDjndR
X-Gm-Gg: AZFdTZfBGLI3ep7empJkUB/Jf44FpXILH7FJ5Bd2uBfqtV+/88AdSAjGELO96fing6U
	UOvVjFNFBbQip/5+gbN5qpwavxyB7t6sgyrtu0CX12m54vZ+qXaVLd5V8ld93u0oX6T0osu8AYg
	t4s7WGqAmY8GNCRAn7NPeDLPVYZ5KhDXHXKg2OV4/xMkjdMzEA9RpNUi+HCc4fQTXJVt8+R/8wG
	piQLHDqOFSADsLrVLDePn9RI3sl2kHsso61VpMIKQs2cegul7wf51jltaAbX9xMhi4f282duqan
	6S42FpAt+2EfvC6rqcDGyYsHT+TDol+NsXeVfKmQpsBTlg9TVxCvOluIqkngnBWgWZUrevCQT8q
	rPX3rMLHEFzpNG1orNfxAvwP0vJZimosrl1zVKHqVSyw17bErePUEAolca0gZThavFoX5ay1bhJ
	M76w2Q67lW2HlyELJG+goYmTl2WSp30ipyNscmQFhqeiMb7HSQNXAnoJXhPVFktSFsdc9+39Sk6
	6IxXu24GWKmwTc668ggCPtPcc3gu5hGlm9EWeGOjvAbiW4w3DOX2hYhSC8UVtEjBwEH6SD3XCrI
	+DEJbtdkkwA7sCPzYzfI8jFUMhDffYmbxliT8KEwYlAYy5rNVQAhFOgW96NeMqwWS9RrAKtPDMG
	BnIE9SD6myWZI
X-Received: by 2002:a17:906:e08c:b0:c51:ab6:1c73 with SMTP id a640c23a62f3a-c5596134c90mr36844166b.23.1796758521217;
        Tue, 08 Dec 2026 11:35:21 -0800 (PST)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com. [209.85.221.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c6eab0sm5823766b.64.2026.12.08.11.35.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:35:21 -0800 (PST)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso156171f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:35:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqq+hQMl4iJhyy07Rywt3wGCE3ggDHgFTWsFsHFj7b6a1DGebol8EVkjdfjHYrLruc0uKjfMM5US4tG84=@vger.kernel.org
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bc0ed3d1e2mr6885765e9.23.1796758203262; Tue, 08 Dec 2026
 11:30:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-3-390b739ce0db@a-marquet.fr>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:29:51 -0800
X-Gmail-Original-Message-ID: <CAD=FV=X+Yra26iOocqzDUZhR=zkHWBesR9EPwx4qw1VeVmJtdw@mail.gmail.com>
X-Gm-Features: Aa3M54rKpr41ADhx1EPdlNg5f1MuofJ7uHMIBoml3_0FOBm61NIHlL3xI2mySZE
Message-ID: <CAD=FV=X+Yra26iOocqzDUZhR=zkHWBesR9EPwx4qw1VeVmJtdw@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] drm/panel-edp: put panel delays in lexical order
To: tb@a-marquet.fr
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
	Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Lukas Timmermann <linux@timmermann.space>, 
	Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
	Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat, Dec 5, 2026 at 3:44=E2=80=AFPM Alexandre Marquet via B4 Relay
<devnull+tb.a-marquet.fr@kernel.org> wrote:
>
> From: Alexandre Marquet <tb@a-marquet.fr>
>
> No functional change. Ordering is actually pseudo-lexical, as numbers
> are compared as a whole (to get 1-2-10-20 rather than 1-10-2-20).
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 136 +++++++++++++++++++-------------=
------
>  1 file changed, 68 insertions(+), 68 deletions(-)

Thanks for doing this!

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[3/4] drm/panel-edp: put panel delays in lexical order
      commit: 570d9191b150d6bafe1c85ba9b36d01990c88179
