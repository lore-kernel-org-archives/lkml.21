Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051609;
	b=CEcs6xgjyDtTRmeqR30mWWqWzh+MCS0iPlwyHnSOgHQEy1YwcpOFJqSEPtz6Y197Irxc
	 0WwteCP6+uk5izggfcONnDoL2HfRl1SNN7rnq4MM9+QKFBdcMIPTrirAOTdpqXuVQ4apP
	 Vxf9SODXlk9JXMEqSPTbPCRa1MkOvGbCvKzWQn7sTfS5FH8htmwj0r2+HiHnJnxE/sowa
	 N+JCKUxnPUwCtW6s2D/tY7LxZ0PHygkms7FfphmlhOOp3XkBeIC6fWRQ966l3WYPDHZTO
	 SV+fsZz+gAKGD4yGRbGzI7jIAfXADqph/6bE8FSJp4UM01VGUWZDM3fnKDdPJR67qSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=RgGQ1WlC9w0lPXYXip0YoZ0f3VlvRKR8qtDcJbmH1Fg=;
	b=4bmfHL9VfTWjOzLSJL4yyBMe0UxDg1+Ay5CK83NPs9+xT4ohPsW2mXvkARcnP3zca485
	 5Y6FEnXSn5hNWUBNVpoxN3AvSi5/e7d5v1b1L8CJFURBHSoKwOpVVCY56zkPfbkosd8mn
	 5XvKogvO6OlntyMSy2pHeJO8MDh8idtqN2WANARYvo22WGtPyxyxSq2JaEqFTR71WNXU5
	 2R6gTFdrXf3WJLzE4t8YdEd2ruXNAiVvRGW1mP6Pg+u/qBldiDoIxqYImXVCccS8ZIq8B
	 VPPFdpwKDgWs0KPi6C4B9W7tmJuZyhRzFsZeztkAUcTbt/G2qb7lgx8LKARaF/JHarg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qqky2nHi;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D5D606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D5D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qqky2nHi
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso81416875e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051608; x=1796656408; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RgGQ1WlC9w0lPXYXip0YoZ0f3VlvRKR8qtDcJbmH1Fg=;
        b=Qqky2nHitikAiR7L5b0tyVHZUcjg6tVQLg63ip9PyZz6KhIJDRlm9hDA3oKr9xFstl
         /pcQOalLwDM8dSOkquvx0eKvgmd0D3O5HpeQYQHYoBz+ZtkTVtx0Hr4HfCi24H8Q+P7V
         gMj7KF5U6wISxnN0tgesdJ1aG0ioJzTWINlfg5Rpt8ggtRdzywbgQ8ign7pvTNXlvD4o
         6DkBwmSHd+CHy5guwasMsiDtTzn3K62gd/pHT4Z7WQpv+WZ11SIWoeDza5CDWIqh5gRj
         xxO4QHCAHqHAaZqYyBmyD6mDHKQn1jKBqiaWyvMVMw64Co8r9/a1yKJJpKwg91FmHnFc
         Ytyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051608; x=1796656408;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RgGQ1WlC9w0lPXYXip0YoZ0f3VlvRKR8qtDcJbmH1Fg=;
        b=HfMbSMkg+D/vQs1qm1KdTaY5DYcC/B0qvniLltlseOsH4JR1dRWN4TnPbU6r9doqIi
         cg0vLV1QxaYwuhyAwR4srAkGIrZBV/FWOQ50nfFcZfH1Ct2zlny+QwBG6nm1jDz2m0jg
         Y9Zx42S0VIbamXlpw1e2R1FQv4k325sbc/K1lJRZ4+4E7uLYORJtH8AUKBHyYCXizlt2
         eHAvb87UC+lIQ0/afHldaWNjX6uFEA0amhEluljHG6c/SToSn8W2w+zVQ2az6MjzhhNO
         sfeZILK5DRN/vevbYzmX8dQqH8D+lTp+2vaYARGjx92QGTeVgyAb5cYWYKD04ng/nxur
         nSAQ==
X-Forwarded-Encrypted: i=1; AL+hErHKWcLf/lVC0b99EphX0EivSp8/g3EAI6Quazyj6qvZNQ/HfOvAyQ7bEzE/t62lVWw3rYMP3phFoZbWaVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CnxPtpqUR4pfcne0KB4ZLXtlwKw5jPy9KsfpzTqnwimm0M1nZ
	POsjMkXenu9Kx+A4VRsVFjNMiMRHmBlp0bLJyj1rJpBNUe/mPhJXqJe/
X-Gm-Gg: AZFdTZfy3G5HeN+lw8u2joUUgf0W5+bR98GHkpuJAt3oBYrG3YjBzRcJo4INhMw0R9u
	VjQza21dFa3IL35gGLOdMs6c/OHrASrToe0NTOlOx7rtq+gxjZ6iGqYFNOskt0gwsnuON1NHrf0
	9z6W7M3tqgeEQ6IiO9y96id6HYH+kCjrEpv4+9kL7IRdNUGqgKftN9q95D2sMPHx5x9BbSGEUlY
	PGJ4UklHEOvG+uZZS4F9sRJOdQwOcSz2quo4lw6K9Zr4q32lsQFYhlRRySKU0ey35KLASw1Jdoh
	TswOmfOC8a0YG3cVE9aR4pYvIRj4SVQlLs0OcOzdj5tWpvVXzYh+2o12+rjhW9/gE7IOGjt/qS6
	u3IiJcUS37f+Qbidk+0rKz3ldlJEwRBpRpmAZjS5yQxsuCy4vJN+o8YT1UZSu5FAmwqncEA/nSb
	Ey4yrDoO8vkchUiPG2U1WtGLMiN9/4gvagwQXCKBp1gRajJawY9C6jve5Ns7P9F0yqBBH3vYKlZ
	BW4et22BTUROu6bZtqwq8oS18m/Lyi1D2nk/+eXiXSdugEPSq7+6oZIQGxJXph+Z+xa3Ds8+oK0
	1qtzsZO5QsYzXh9uVez2BdG7cHkl2lbvPNqThIXLlnECYx8ZA+t7YZaUOAX+ybyFqyLv314QBTb
	S1RJGcHLyRpDVpE+e3+0QWvmB3KWHxDj1psFdlWjdX0qlnAklg6/lLihQrIi54lbfdZCgO0mSTl
	wgFigsIUMI5Pc306muRS2cybJSHuq3/Xs6oSV0s2aXcvI3+0E4lOEwsis4xC4ZxnpY2NxX2K2uD
	gUq0eCHuWvUwpaMB2azwVWgMTKCCM4KbbRHF2LY0N2F2LXdqtvjnA==
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bb888097b0mr708062025e9.9.1796051607473;
        Mon, 30 Nov 2026 07:13:27 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm62344830f8f.26.2026.11.30.07.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:13:26 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Maxime Ripard <mripard@kernel.org>, Daniel Golle <daniel@makrotopia.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject:
 Re: [RFC PATCH 00/13] drm/sun4i: Add Allwinner A733 DE3.5 and DW-HDMI 2.0
 support
Date: Mon, 30 Nov 2026 16:13:25 +0100
Message-ID: <GqsRZPNfSYSCQ0c3lKWUbQ@gmail.com>
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 30. november 2026 ob 03:07:45 Srednjeevropski standardni =
=C4=8Das je Alastair D'Silva napisal(a):
> This RFC series adds Allwinner A733 (sun60i-a733) HDMI display support:
> - DE3.5 RCQ DMA commit helper, planes, and mixer support
> - TCON TOP1 and TCON TV0 support with runtime PM
> - DW-HDMI 2.0 and TOP PHY support with system-control RESCAL calibration
> - Device tree bindings, SoC pipeline, and board HDMI enablement for
>   Xunlong OrangePi 4 Pro, Radxa Cubie A7A, and Radxa Cubie A7Z
>=20
> I am posting this early as an RFC because Daniel Golle expressed
> interest in collaborating on A733 display support, and we want to do
> that work in the open. There is no rush for maintainer review while the
> existing A733 patch queue clears.

Stop. Just stop for a moment. This is getting ridiculous, with all the
patches you sent in a few days. Some of them v2, with possibly no human
reviewer saying any word. This is a good way to become ignored.

sun4i-drm driver for DE2 and onwards needs architecture fix in order to
clear up technical debt accumulated over the years, when we didn't know
better.

Throwing AI task to add support for newer hardware only adds technical
debt. It just adds new code while keeping original as-is as much as
possible. Such approach just makes spaghetti code which is getting worse
and worse.

I actually have patches prepared, but of course, wide testing needs a lot
of time. Every detail have to be checked, on DE2, DE3 and DE33 devices.
It's comming close to the end. And of course, it will be splitted into 4
series. Main fix is to program registers at the right time, avoiding all
glitches which can be triggered in some cases. With that in, you'll see
that RCQ support becomes just opmitization, not a requirement.

When this series become relevant, e.g. when all prerequisite patches are
actually merged, my arch fix will be long posted. At that time, you will ha=
ve to
do just minor adjustments and new compatibles.

Jernej

>=20
> Tested on Xunlong OrangePi 4 Pro:
> - Cold-boot HDMI console (1920x1080)
> - X11 modesetting driver (/dev/dri/card0)
> - 60 Hz VSync page-flipping (modetest -v)
> - Multi-plane hardware overlays, alpha, zpos, and 10-bit RGB (AR30)
> - Dynamic mode switching (1920x1080, 1280x720, 1024x768)
>=20
> Radxa Cubie A7A and Cubie A7Z HDMI enablement is schema- and
> compile-tested only.
>=20
> Prerequisites (not yet merged in linux-next):
>   [PATCH 0/3] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
>   https://lore.kernel.org/r/20261125124407.4098345-1-alastair@d-silva.org
>=20
>   [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
>   https://lore.kernel.org/r/20261127080625.1982574-1-alastair@d-silva.org
>=20
>   [PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain=
 controller
>   https://lore.kernel.org/r/20261130005242.3366676-1-alastair@d-silva.org
>=20
> Alastair D'Silva (13):
>   dt-bindings: sram: sunxi: Add A733 system-control compatible
>   dt-bindings: display: sun4i: Document A733 DE3.5 display pipeline
>   dt-bindings: display: sun4i: Document A733 TCON TOP, TCON TV, and HDMI
>   soc: sunxi: sram: Add A733 system-control RESCAL support
>   drm/sun4i: Add A733 TCON TOP1 and TCON TV0 support
>   drm/bridge: dw-hdmi: Export dw_hdmi_phy_enable_svsret()
>   drm/sun4i: Add A733 DW-HDMI 2.0 and TOP PHY support
>   drm/sun4i: Add A733 DE3.5 RCQ helper
>   drm/sun4i: Add A733 DE3.5 planes and mixer support
>   arm64: dts: allwinner: sun60i-a733: Add DE3.5 and HDMI display
>     pipeline
>   arm64: dts: allwinner: orangepi-4-pro: Enable HDMI output
>   arm64: dts: allwinner: cubie-a7a: Enable HDMI output
>   arm64: dts: allwinner: cubie-a7z: Enable HDMI output
>=20
>  .../allwinner,sun4i-a10-display-engine.yaml   |   1 +
>  .../display/allwinner,sun4i-a10-tcon.yaml     |  19 +
>  .../allwinner,sun50i-h616-de33-planes.yaml    |  13 +-
>  .../allwinner,sun8i-a83t-de2-mixer.yaml       |  46 ++-
>  .../display/allwinner,sun8i-a83t-dw-hdmi.yaml | 142 +++++---
>  .../allwinner,sun8i-a83t-hdmi-phy.yaml        | 148 +++++---
>  .../display/allwinner,sun8i-r40-tcon-top.yaml |  44 ++-
>  .../allwinner,sun4i-a10-system-control.yaml   |   1 +
>  .../dts/allwinner/sun60i-a733-cubie-a7a.dts   |  26 ++
>  .../dts/allwinner/sun60i-a733-cubie-a7z.dts   |  26 ++
>  .../allwinner/sun60i-a733-orangepi-4-pro.dts  |  32 ++
>  .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 186 ++++++++++
>  drivers/gpu/drm/bridge/synopsys/dw-hdmi.c     |   3 +-
>  drivers/gpu/drm/sun4i/Makefile                |   2 +-
>  drivers/gpu/drm/sun4i/sun4i_drv.c             |  10 +-
>  drivers/gpu/drm/sun4i/sun4i_tcon.c            |  74 +++-
>  drivers/gpu/drm/sun4i/sun4i_tcon.h            |   8 +
>  drivers/gpu/drm/sun4i/sun50i_planes.c         |  98 ++++--
>  drivers/gpu/drm/sun4i/sun50i_planes.h         |   5 +
>  drivers/gpu/drm/sun4i/sun60i_de35_rcq.c       | 220 ++++++++++++
>  drivers/gpu/drm/sun4i/sun60i_de35_rcq.h       |  44 +++
>  drivers/gpu/drm/sun4i/sun8i_csc.c             |   3 +-
>  drivers/gpu/drm/sun4i/sun8i_dw_hdmi.c         | 114 +++++-
>  drivers/gpu/drm/sun4i/sun8i_dw_hdmi.h         |   7 +
>  drivers/gpu/drm/sun4i/sun8i_hdmi_phy.c        | 333 ++++++++++++++++++
>  drivers/gpu/drm/sun4i/sun8i_mixer.c           | 200 +++++++++--
>  drivers/gpu/drm/sun4i/sun8i_mixer.h           |  31 +-
>  drivers/gpu/drm/sun4i/sun8i_tcon_top.c        |  61 +++-
>  drivers/gpu/drm/sun4i/sun8i_tcon_top.h        |   3 +
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c        |  12 +-
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c        |   6 +
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.h        |   2 +
>  drivers/gpu/drm/sun4i/sun8i_vi_scaler.c       |   3 +-
>  drivers/soc/sunxi/sunxi_sram.c                |  18 +-
>  include/drm/bridge/dw_hdmi.h                  |   2 +
>  35 files changed, 1736 insertions(+), 207 deletions(-)
>  create mode 100644 drivers/gpu/drm/sun4i/sun60i_de35_rcq.c
>  create mode 100644 drivers/gpu/drm/sun4i/sun60i_de35_rcq.h
>=20
>=20
> base-commit: 3ce19e522a53b81f208b340b30534515f7f12b9c
> prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
> prerequisite-patch-id: 55e543b9854c7ae2fa86969233d05ccadd3792e9
> prerequisite-patch-id: 4a4aed175e3d69b1962a9225cd0eb47cdad600fc
> prerequisite-patch-id: b302709123a938272f5ddc8f88e269c0ef3e7cf3
>=20




