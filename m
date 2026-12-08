Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758594;
	b=iC4Jup0+Id/DNhLpaSUnn2HH/VI/dNL9zRsWfO4ELSOVIQfrAFjccMdO9NssVyJAiV1y
	 4+YyBQPUgewKmGK+1TlxRj5UhbausaLzlVLugqisdUGHkSxxGdXUPvM43+KpG4pcpjIVY
	 fi9RY76GjYQXCJaUeDgaDFwCYw2oHHwd+AecbGUVOWLfYwbMpTq3jHURUpN3v5wNaFNGG
	 qb0GYAyReqjn/may/5QSMACQGL2lfYgWO4dw6j/JJmxXzClkF/W00VuQh2taZ6bKNvjws
	 2TP6z19Yy1RSIvfj5dAEBOQSxp0C2bTPQ4D5iEIhhTQ4tzgTlNkuDYESKzB9SUxrWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
	b=NaJgxQvi097Qs1DEHE3ZUjv+r+4/1ijmBamcRGKeEkD6xCWI0dAD32m7z7zzdvYSf9GH
	 G+hZgECDNHFTJgBj2seCRUETlPtprdQ0SKJNHbzrO+/+rkZPPwCstiHAd2S4cBo0pEq/8
	 1rpBsdw9DomcCCp5mWGrkDaboEG6wAR1wnd7ABQjyblL7uKU0y399xlVT7QIyqmfJofgI
	 0HzeuILZYoAKD+FkTdmPf0wPq1t3e2GlR+VA4IzCuU+q8jDNFR+wwe+O9t8cfy4ZpUN+e
	 NCnhntLp3/fAOxS4L+tScunoUfFncDpKef23HSZQLBkO4/908GVR5/Xmfdo9fiaqzfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M6kxizdt;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B143606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B143606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M6kxizdt
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so11880066b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796758592; x=1797363392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
        b=M6kxizdtpqN9564kEZQFpBY40dbTTM4CFpPfZrG2LkUW4EoxgJrGrkR0bgH+ZDf2hB
         YAVxIvy70/d81G5CEU2vuq9ss/WsVhj3e+5Gy18d36DAv1nroHuqyB7b8YvVQAiweF9O
         +UlMpRtOh4FcvPMyDgvhfbAHOSXujyGdeaLM4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758592; x=1797363392;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
        b=c7Dg9RdOvzWINj+mHbF0rQBgsRJuKRjFfl8GbcFxp8PK/CjWIg+Ogfm+HWwdVPCItb
         AFkzR+nTb0gmNAIrEDxRS8S7EaRte1JQ7W1Bhitb+Pyo0DFfEzCHQM6Oe/Z/gkUNBabF
         0kYaoK7RBpGLfe0/urcVnK+wGk5SmpZxFAKmg6DmMOQ91Nq2LRaS/v8wCAGgiSGA+uiA
         b2xIPF9SxkJpKn/2h9RPDEE/bPpMHq8FoQ5skz/mLU/lW1uJixyS72ynIS+BjGUDm9qU
         p10if/7q4Xg9R8w+nptukZ8q2nALjGnaEB0HgJCv8z/JjYhHzUqvczzew9zRnHQ9+R5z
         uwFw==
X-Forwarded-Encrypted: i=1; AL+hErFbjZm9bzb0IpJpC4cupJLzLhu4bNqOCrXoM/tyeY7LI0sl5slnDo+HsC6W6NLAacC7PXBZCDSGo/s3+8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fhWRPds2tr92EBgcfkoxrgL+dLtiLeo6Pv4PxH9y8PrcOG9Vu
	X+Oc9YXx0Zu+MaunZC8Vca7o+hAB+XPH8ZQu+1ewL5NGz0Uf/xXLF8bFH1g/+ccNZM81bP1EQAg
	HRGPjNONu
X-Gm-Gg: AZFdTZe5W+XxzfqBYKPtQ1jk8ZM0fBnlOYu5vY39/oVqV2+zdRwnAUMK3c288GlutnQ
	H88kxqG86O/V7/6UzhhIYIIdFZJyG+4MLuANWCbiWWtT2fwmne0wnGiaqJ1ZN4a2hM5S/FeI7cr
	a7nnscyt+izyQPJgiOlfiDUSt/Mnynan3HdzVsvIt4471eNLaiAZ37cUWCeIzvJTO10pJ1XriPE
	tqH9K8GP9O4vreWk/nxIzUaC3llACQZr5C/2M/LDNikRwam/MK8FpnFBxs+DbphmQJA7ughZPLc
	bdhx6+mJRCE+8Ed9S1/VjICrV6a24lvQY4mdOJDeBGFyDu0oyX5Q9ETR0rZ/lPUwY84tWtHz31P
	Dmp9Dwet900Z4shrV3iB/TAi02RtTZw45znC3MHXuYXZfqm+Cx9dfiaOJVPRvU/OmlmV5EPOEWw
	Yz8t6xLs0Me9vEO5bK3dtgPukNrcRLnjyKD2Y+Qh5vJugbqFfInRt+aRu3vnXgnlkAGsPus8iGd
	L54vv3JC+fupBQ2rPLB2ZN9LctIxaqopoYOOOI6oKO0bxATGs9JHXPOHg4TiutCziV+Ot2eSX8h
	hgYr71HRIVfIV4FewvQXw6gu0hi3M7eyUeME2Iubsg1Ore+jA++12AkJ24gVeerS9Wk=
X-Received: by 2002:a17:907:8511:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c55960f34aamr42062866b.1.1796758591771;
        Tue, 08 Dec 2026 11:36:31 -0800 (PST)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com. [209.85.218.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55979839d2sm7604966b.4.2026.12.08.11.36.31
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:36:31 -0800 (PST)
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so11100366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:36:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGlUs+F6Xb3Dwflh4Fds0MnM132y76vhLnrvnzz/w8E9Uz5gMD6+6vURyHUFj2/kAFuyTe7LgmMqiESa9Y=@vger.kernel.org
X-Received: by 2002:a05:6000:2887:b0:4a7:557:fc0 with SMTP id
 ffacd0b85a97d-4e048983425mr649227f8f.32.1796758168999; Tue, 08 Dec 2026
 11:29:28 -0800 (PST)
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
 <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:29:17 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VqpMBJQ2H-TTxAuwA-VKHEa+0fH6PBoKspPP29rh_7fQ@mail.gmail.com>
X-Gm-Features: Aa3M54ohTpmCZAkg2TiKYWBWeaM_UVxBr-x1dLYpqSa2Plrx4pUZSnJ3QPXxUjI
Message-ID: <CAD=FV=VqpMBJQ2H-TTxAuwA-VKHEa+0fH6PBoKspPP29rh_7fQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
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
> Add an entry for the eDP SEC LTL101DL02-002 panel used in
> google-manta.
>
> Delays were matched from the code of the downstream kernel that shipped
> with the device, which waits:
>  - at least 500ms before toggling the power-on GPIO: matched to
>    .unprepare.
>  - 200ms after toggling the power-on GPIO: matched to .hpd_absent.
>  - 97ms before toggling the backlight power-on GPIO: matched to .enable.
>
> Raw EDID dump:
>
> 00 ff ff ff ff ff ff 00 4c a3 0f 9c 00 00 00 00
> 05 0e 01 03 80 21 19 78 0a 87 fe 98 57 51 8c 27
> 21 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 14 69 00 a0 a0 40 2e 60 30 20
> 36 00 1e d6 10 00 00 19 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 9e
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 8 ++++++++
>  1 file changed, 8 insertions(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
      commit: 2e9292a0e30062868b1caaa8335a8d3991a3a631
