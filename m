Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304584;
	b=zC5q6dIGszHdOSvS8qHiv3jD7JAl3janF2JG8h7ZV2c5ghDs5l/5nPOPoHpJPEHR1/yM
	 MjUTOMIKf1J/E3Q5zH4hgv0BcC4tXwF8t42jiiyuPKKIrN7I58UOU0Qz/WDdeIkVHoBDI
	 P3HPiy6DgzbAig9KvIDRG5yMwq0PlExoDGbSYg9oBoL831wgLKI+PyH/xDrM2y/xdiP97
	 msmy1Rpau9mUw7STlc8ZOUF4V+pVAScud3+9+Z3vj8UlY+UVi3l5swKjApqPbRuqaMK81
	 tufM21+ZjdDyRQ0GcA2ZnguYlopvCNXJqiBdcRKcG1QZXaX0J/EAVws4DcAINb48E7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304584;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8lBmvY2YWRa9YLfUunZa5hS9riwQub5ZpqOj/YdSUKk=;
	b=xAQNw9dwdiE4w88+jzmRTZOrnLkmiiy2mNxGjJVLYGndx42Z6PNqbP0gnf5VEmzURqgo
	 RG0UoBgvPKml6bhM3mGeHqCvy4Sv4VstSlHby00IckzrkLJNqNMI0FZrg1YqiylnDXQdw
	 k3zfYpb61YH5MyL3h7kC9RHTWV4ocLgDyUgB2969IcR+UmWLLlNy1gsNquuf0m9/lUOas
	 7eGV4NvvQYkbp4lP8+iyuHkiKhg/itOtCBuf+dwkq1UHHRqVgV7xBYP26Nmuex9rWjMcJ
	 gI/QsrGM03954c6wN94g0jg0qf9HGBQfx2NNHOuFmgOLP5eetdePi6x7/W2ZS6Tzj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4uFjqwN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D544606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4uFjqwN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64481F00934
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304583;
	bh=8lBmvY2YWRa9YLfUunZa5hS9riwQub5ZpqOj/YdSUKk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=b4uFjqwNJKJPxYgfV4BJOJhoBMPHliEJP4TP4HawKzRuD9/1gfCeZAbbC89ZlhF4e
	 gP/m3l3sJdrJkVAK6MFtMK7jYJ99uq9VOm+K08y9l1G3TbZthKNRAQk+jrTSKySB3Z
	 vJIGP60vKw59Qr3QAC5Pc1kfKIGlm0PuIVbqRlxunvzdOk4uqzLLQn4ywXjrdn/flC
	 aLsS49xXpnTN6aGcETzPwx7v95lEO3MJHf3JVyAcawwVgQ6OD57eWU4wQRC44C33az
	 S1sm6tgy8RrVBgsjGIkZI6mM9FGdXu3OSRHIV+edLO3wW9HXvbgUQ2ElrmXEP7Kl1v
	 /whq7AU01O+tg==
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso6402808c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:29:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVnMs4l0Pru+6hVbyCcJwlqO0gNsLm/yREPGzcRc64A+gPWeEwzIvbh1fbpByNZV5XO+aQ2oRtR4pzL1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NmNj4WQh8cQMU5n2r9m+LtKlet4sQlNxicMgEM3fGUXtxy67k
	JGoXtn8/wV49pxEbgBalU7S4Sokc1xXtl93wfzPSkspxobaVqqJqpYQOTVKjIWLTQ3n0iaESg8l
	XkeL7R3BnXNgdFm2QwVt/NMZa1DMq5A==
X-Received: by 2002:a05:7022:1717:b0:1b5:b911:d048 with SMTP id
 a92af1059eb24-1b5b911d15fmr8935931c88.34.1796304582941; Thu, 03 Dec 2026
 05:29:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-rbrue-suez-mtk-ovl-coverage-v2-1-4149e2ed5fee@gmail.com>
In-Reply-To: <20261123-rbrue-suez-mtk-ovl-coverage-v2-1-4149e2ed5fee@gmail.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Thu, 3 Dec 2026 13:29:30 +0000
X-Gmail-Original-Message-ID: <CAAOTY_-NY1-he6M4Y3juxc2LEag8PFymRTFxhVpJWp4v8_ORAA@mail.gmail.com>
X-Gm-Features: Aa3M54o2d4L_hO41iCbT11Zsm0qwER3eP-LrJQAyYHfbJ9xH4fEBCjsIKsJ0hmw
Message-ID: <CAAOTY_-NY1-he6M4Y3juxc2LEag8PFymRTFxhVpJWp4v8_ORAA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/mediatek: ovl: Report coverage blending on older SoCs
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ryan Brue <ryanbrue.dev@gmail.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8824=E6=
=97=A5=E9=80=B1=E4=BA=8C =E4=B8=8A=E5=8D=8812:36=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Since commit 860e748bddcc ("drm: ensure blend mode supported if pixel
> format with alpha exposed"), every OVL plane on MT2701, MT8167, MT8173
> and MT8183 warns at boot:
>
>   [drm] [PLANE:37:plane-0] pixel format with alpha exposed but blend
>   mode not setup. Please fix.
>
> These OVLs expose ARGB formats but don't have blend_modes in their driver
> data, so no "pixel blend mode" property is created. They can't blend
> premultiplied pixels: mtk_ovl_fmt_convert() always selects the
> non-premultiplied color formats for them, which is the DRM "Coverage"
> equation. Since commit 9813e158d13d ("drm/drm_blend: allow blend mode
> property without PREMULTI") a coverage-only property is allowed, so
> advertise it and drop the comment saying it couldn't be created.
>
> The plane state then defaults to Coverage (1) instead of Pre-multiplied
> (0), and mtk_ovl_layer_config() enables alpha blending for any non-zero
> blend mode. On these SoCs that would set OVL_CON_AEN for XRGB formats
> too, which they can't ignore the pixel alpha of, the breakage fixed by
> commit 995d4d558eea ("drm/mediatek: ovl: Fix XRGB format breakage for
> blend_modes unsupported SoCs"). Only look at the blend mode on SoCs that
> support premultiplied blending, as mtk_ovl_fmt_convert() does, so these
> SoCs keep enabling alpha blending for formats with alpha only.
>
> Tested on MT8173 (Amazon Fire HD 10 2017). The warning is gone, every
> plane reports a "pixel blend mode" of Coverage, and the OVL0 layer
> registers are unchanged.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
