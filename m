Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255015;
	b=J4C9VOREeArqgwXfVfBgoh35Ht9TeYX85OaWUgHoAUD/oa8PE01Xcd04lv4GotbZn791
	 rltni5uyP8Uaj55P+v2CoT4lFMscfjWgA18dQDpnz4NedXpFyqtuDrkDGl0FLX2FyCO3j
	 C0qj7YOOqjqDETavuHyVb+6vZ8cFWt3ECDSEevOj4rFLyTy2ZH/QlZmCzWmurB6wsQge0
	 zy2QT0SzUyvuEhm65WuIsbm9F/Dlj5RqyrbhVy8UKDpcwWU3tbMmm8YLjUllpQZgKjb2M
	 b89Mdo78GJwrkvw4pZ/D51ROVnQsHFdd7J7pQoOwBMpGKmYnzDL6MuNe9TALityNWNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255015;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0hk7GYO51rrEKwUlRVsYQMxpiq8YiuTxtkeXRZ+Z4EI=;
	b=hPus2ioSbBoviIFLCmBOYjw7joO2iuRrBzdAd/PHHyVWxkNYWNPRWZqT7PnzBUIRMJnx
	 oz8+N50lwaZ6l4xK2SHl8w2FGHBqEByyifewMcJyOuW+Gw6hBm0qohV05s6lAOphkOe3/
	 yULbmamcaCozc/2f9IyI/6AnJyq0OtHWssP6ntDvrJswKNuMg+qQZbfqb21YydRnORxAf
	 gh49DMbLd9H6ilXoQ1DZfueXUQWTzn8jlGd1ofGXOqt+JSF7vNJjl+bgXGSnCIg255+4/
	 9OxvyxqibWHzPzdXij7m9oFFoPCrIUEafl3MGUe4T+xOI1zMQmf6iSdxneyCKYMuAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpOklHmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB05606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpOklHmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC261F000C1
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255015;
	bh=0hk7GYO51rrEKwUlRVsYQMxpiq8YiuTxtkeXRZ+Z4EI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QpOklHmVNvbeGI76Tr8Kvz2MabV9A1S6AqLocZ3C28UYUuG+BwvY+gMqqefFIy93v
	 Q7JjNTXJikcV8Wn4ZZnLZhziRdPSzwUy6B6BkB72vCAsdCnzoYV3qSE6JIUxZxgbLb
	 WLrPdPY2eWdffthHQ3bs7nC/sAiTSHIFKC5frz31He3S4yY60DGqmQ/DFVqhAlfiv7
	 CPJ/7UUwcHqyoYP9F7UL0VKlY1aSD6Wr+A/DzBjSoTF8j7yE7+ZaLa5E1WZd2RFX6+
	 jlBz91Z6wc7kBzEbCD0f+3kLE/Tt9KlQavIdwAB3hzdIRN05OtX+NkKevPDqHSOblt
	 Yf486DwOlRndw==
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3564581c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:43:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFuDZH7SV/001YOnqzMQ8hGPDBe3Zs7INvD6UEIdLu8Pjbz59eyYoPvcjy5eckdeoX5eF/sGfMv5YBmJ+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b+8CuAzc+NlUSu1DMxFpGS/I2tb1Gk43I902GtvL8zNijowCM
	Hdt+9rrqsCMwhf0aCf5pIwn/wsbesEV0WM0LSc7urO77hjQpcfpXiT8MeKLNTURPpyiWL3Zhya/
	mYVmSN7ECmrFMVvCjvy3Jc8DPdN6C/w==
X-Received: by 2002:a05:701b:4555:20b0:1a2:2da2:b278 with SMTP id
 a92af1059eb24-1b556894b6emr45050081c88.14.1796255014976; Wed, 02 Dec 2026
 15:43:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119022523.2767735-1-haoxiang_li2024@163.com>
In-Reply-To: <20261119022523.2767735-1-haoxiang_li2024@163.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:43:21 +0000
X-Gmail-Original-Message-ID: <CAAOTY_80=7vY9Xy_s5VKnqmmXLSqok+RJB=5Ejn2Wtq=oe7aow@mail.gmail.com>
X-Gm-Features: Aa3M54pL7pcEHPIsXjY94MFlUMWAz8Hq2qoxO3nkUHEzO1cmdWn7JO-m2Taa30s
Message-ID: <CAAOTY_80=7vY9Xy_s5VKnqmmXLSqok+RJB=5Ejn2Wtq=oe7aow@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: dp: Unregister child devices on probe failure
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, airlied@gmail.com, 
	simona@ffwll.ch, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, granquet@baylibre.com, 
	dmitry.osipenko@collabora.com, rex-bc.chen@mediatek.com, 
	amergnat@baylibre.com, ck.hu@mediatek.com, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Haoxiang Li <haoxiang_li2024@163.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=882:25=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> If PHY initialization fails after the audio codec device has been
> registered, mtk_dp_probe() returns without unregistering the audio
> device. Later failures during eDP AUX bus setup, panel linking or
> bridge registration also leave the PHY device registered.
>
> Add error labels to unregister successfully registered child devices
> in reverse order before returning the probe error.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: e71a8ebbe086 ("drm/mediatek: dp: Audio support for MT8195")
> Fixes: 214a0944e664 ("drm/mediatek: dp: Use devm variant of drm_bridge_ad=
d()")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
