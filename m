Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283678;
	b=EiPHxMWZi3HeR6k5E/q5K6Q/EhYR+mW8pbEppU0Vid9Un4eWGbN0+RqnRr2w/ljevgq1
	 BzUPrglyxuTGbWpIiV7D1XMux6PI2aKiog8kcxDjwH9GBNNxHYtPGRN5XQgZ9tkNUKPXH
	 Il1UQqcdYLCxG6fs78vfqKjQauE2OngNAhpioTbnHiGqTHyC1p3yaBPv6oPIdzhjt4feG
	 IJ0meob2iS+kClAmfMeMYm5EhyM+Mbp2GBYWUnINr0+eo/vixkoSYgJ7HXKE6j4Gk8puS
	 SbyDpT1sNw6mJsjND5MZbN1phaIqLZikzR394vpQFNy7p9ozmT7Ii4t3zZrXsnuHzBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=83s1P3ZgbMUCi657fSHQXpNnu3yd6yHBmUiZPFeI2jE=;
	b=qHt2YnP5wW1lAOvtC5PLw2WrK0JLkubkvSkHuaTdF6HlnhwEeDsIm5GTlBvFOd5M+Mgs
	 7W3uItlIFE652N5q2vGp/eGC8cp5GMo3ovfzd+N5HNJIdjNJaVzS1hpMx97sjXmG+OlGF
	 YvwRinuB3ew8HyE8LZ9x+2ZVP1Q1i/g/aStjoUgrAUWhh/IEenskwVpltiJhI0Slz7Z3w
	 4Cou819JwyZ/+lsA+h6DkbGS0sy8J1muQCNZ+iC3/I4XHTpDDCLZbSJvV8LS47APL+C/Z
	 JcZdDc88RYMxz4QmgmXeyv5uCZR7vzidOEZIzmwoJIwIBOm6as1s9QoAsqvAc7EZsUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fBEXn1nf;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3460C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3460C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fBEXn1nf
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55d67e5a29so14806666b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797283674; x=1797888474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=83s1P3ZgbMUCi657fSHQXpNnu3yd6yHBmUiZPFeI2jE=;
        b=fBEXn1nf6gK2EMscGmuU+pDP5tns8dFfHP+09IyGRJooZ5VaZJPLGkyzwYRYHCOfjX
         LDtRcVFjj6OnLXQ+Co9hYrMkABcBb3MU0oFpFFLp7xPyRHVpmln81xPo1xHrmiPnPEEJ
         Gza0slynfNv2I6Xcv+Y7nPLSXlqlLmbiT5J5E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283674; x=1797888474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=83s1P3ZgbMUCi657fSHQXpNnu3yd6yHBmUiZPFeI2jE=;
        b=ORMe4TxekIpu3h0B4YHmzHuTjXvD7lr50P43SF17765qmtfwwlKUdqpglPys+vIJ4t
         RQ/JqiCQWvo67MgQ83gnw9+H5aOt6W+K6IaQYTbMrMAwSZf1i6Z9GOdPtI4idh2SsBy3
         PbFJw22Ft1WGPwLxVhIXevnPs9GQvgHDCK4BaE7lQEZVS79PrwhkHUm273GrrFo97miw
         SSqNp7bFJ5ThpfKgBVUj9+pvRTClSlaFJ/j/vy9/UY0Kn8eA+q8my//d0YhONZh/FoNs
         Zd5NbPSwnIcBf4y5zoWG1tBEQJZvvmamaw5XAaMFCcya9b+Axlox9au/EZsNBPuSI4nL
         e3tw==
X-Forwarded-Encrypted: i=1; AL+hErGDecnlYNY5lC7f6j0zj10w1zLzYrd6Z56Ih/ZLY0G7jHLQGMOR7GW0RtAbw6n9E3VRh3sbH+nQ6tp4IZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3pQPSNDGHPpBMh5jgpHqa+eqol+oCCE8l2xgzNlNDKwsFu+r6
	yfAJYRCnzOhnaO4jzzBfZXgf3bzSyfnwsaPLR7VA3/gM7XgKRNueQZlm5YfxVEiJHDVWdpzt0Rh
	3aGR/BGAE
X-Gm-Gg: AZFdTZeqgFayMEV3M6tje9bsN0OeNpPGnoLNSDdy1UBi26F5/SEvGz90xRSFFeuTbwj
	YTh6OPO4S9Ls+4dr+OWjW4JjF+XBnELh2G5l5mIqj9lKuXFsTC6nmhSzLyqtN4SwwUsa0yU3rr/
	Wu5/x+q7CTT18EXO1hM7y3w85Dfg167+MdaY7hYmTO81RsSxJ+uqI5nrk8eQ2CFT+5Um2hGXQ62
	2ua2r+AfBX6liimYPW2beCeyNhzbW10cIWOp+c8JJbd/fXxKQ6hElRMQVBcPN2GwoyBm/K3uBeF
	KVQ+27iJ/ZOcC3sNPSjIStz2ty/Ph5I8By2EDiN2/L+yv+TZFl+XiOh/cv7ETKbWi4jQciwPVo4
	iVwgzuPa1yNEUg0rF8fa+S66aF4tnWcN8+VLCzThEZxIZIvbsLbwO4w9qFLSn7+YngLs5iif1o6
	Q70JpMiWoNlv7rT4YqUp/WSnbW7piMPMcMUaVwe4R8b9CTzoAWQrQ5oew6j2MJrb1oyirQY5cZx
	I3vrKhtp95RfLXTXw/F6MkONaqt/JIXjBB7M3n5PtuA4vItJdL/sUXFKXA9zKuTY1K6YNRRPDoC
	xwLu1+16vBmIQNMp+LX0xs/QcIKC/5mljLkWdhM4uddyUtApx/J0vF16YjqLyFTQkolbEhdSJ2N
	jzT26iLLjpyqX07w=
X-Received: by 2002:a17:907:da1:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c564b323187mr19285866b.10.1797283674472;
        Mon, 14 Dec 2026 13:27:54 -0800 (PST)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com. [209.85.128.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181adaasm226116466b.84.2026.12.14.13.27.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 13:27:53 -0800 (PST)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so641545e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:27:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGXjR6ePKXc3Om+krlbM+F3E2RMkPVw22whQ7zjNBvoce4Rs/4gzewRKz1VxX10OfLrCaOizWamtPT7mjc=@vger.kernel.org
X-Received: by 2002:a05:600c:468a:b0:4bd:81b8:d7dd with SMTP id
 5b1f17b1804b1-4bd81b8d85emr90595505e9.21.1797283672509; Mon, 14 Dec 2026
 13:27:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206052355.259501-1-hungen3108@gmail.com>
In-Reply-To: <20261206052355.259501-1-hungen3108@gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 13:27:41 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Xbs6apujOediXGkYEbJwoycc+pZOYu9PGGgDYia+5XHg@mail.gmail.com>
X-Gm-Features: Aa3M54oiXJvhIReUBIR-3PL5GTRs9i5K7Ece1dhpAE00dmUVYCd24yN1_AaC14Q
Message-ID: <CAD=FV=Xbs6apujOediXGkYEbJwoycc+pZOYu9PGGgDYia+5XHg@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] drm/panel: Convert nt37705 and rm69220 prepare()
 to _multi()
To: Hsieh Hung-En <hungen3108@gmail.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, akoskovich@pm.me, 
	luca.weiss@fairphone.com, dmitry.baryshkov@oss.qualcomm.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
	airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat, Dec 5, 2026 at 9:24=E2=80=AFPM Hsieh Hung-En <hungen3108@gmail.com>=
 wrote:
>
> Both the Novatek NT37705 and Raydium RM69220 panel drivers already use
> the mipi_dsi_*_multi() helpers in their *_on() and *_off() routines,
> but still use the non-_multi DSC helpers in prepare(). This series
> fixes a prepare() error cleanup bug in NT37705 and finishes converting
> the remaining prepare() DSC setup sequence in both drivers:
>
> - Patch 1 fixes nt37705_prepare() so that failures in
>   mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode()
>   assert reset_gpio and disable the regulators instead of leaking
>   their enable counts.
> - Patch 2 converts the DSC setup sequence in nt37705_prepare() to
>   mipi_dsi_picture_parameter_set_multi(),
>   mipi_dsi_compression_mode_multi(), and mipi_dsi_msleep().
> - Patch 3 applies the same conversion to raydium_rm69220_prepare().
>
> The existing *_on() helpers already use their own
> mipi_dsi_multi_context and are left untouched to keep the diffs
> minimal.
>
> Compile-tested on arm64 with W=3D1, building each patch individually;
> not tested on hardware.
>
> Changes in v2:
> - Patch 1: Collect Reviewed-by from Neil Armstrong.
> - Patches 2-3: Return early when dsi_ctx.accum_err is clear and fall
>   through to the err label on failure, as suggested by Neil Armstrong.
> - Link to v1: https://lore.kernel.org/r/20261203051011.447841-1-hungen310=
8@gmail.com
>
> Hsieh Hung-En (3):
>   drm/panel: novatek-nt37705: Fix prepare error cleanup
>   drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
>   drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()
>
>  drivers/gpu/drm/panel/panel-novatek-nt37705.c | 28 ++++++++-----------
>  drivers/gpu/drm/panel/panel-raydium-rm69220.c | 21 +++++---------
>  2 files changed, 19 insertions(+), 30 deletions(-)

For the series:

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[1/3] drm/panel: novatek-nt37705: Fix prepare error cleanup
      commit: ea27dabc93b709e13c4bbf8092ad1b29db9062e2
[2/3] drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
      commit: 7f1f87bfe343c0e5be4916781297a5432ba9262d
[3/3] drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()
      commit: df982f14a83fa54d6e0a92099689e8e03296ab95
