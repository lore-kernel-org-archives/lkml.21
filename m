Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527700;
	b=xRWsKPocLUU2SkEsaah5rVfCcJqfkIthrsBspr84dUYuuORNaIx1LxGSvqDU1R+LhzXr
	 QuEm5MdZffAOZZf6MpMv+sFHFsETFaGI1i6OKU+9wOfrA9rCf3JOCM20xWrfvOTjNVt7Y
	 NTdvVgvk35wy93WEVa0EjY1OdWBz/MoZGZadEpGf3yYgadDqK0sOTdIp6/wVsN7Fb/M2r
	 2jjTG9RcGnlTrid6wR3egYayAJzZiqby6rm/qtLKP+jayJTs40KlgEqWYupocNQ3sxBFu
	 iNlRwvWwyfsCML5fGQUlgc4VRu0p3okn7cz9e74TE/Pyfua9v0FD1iQRm0iyJ3AZs/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527700;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=Ps/EqljAe3B7+TKE+tRPagP6KR4qp9uZWrDn4GLuZkU=;
	b=nyCqbANvQU7G/ViVZ3jqEsKfLSHp6tjoF82IIupKP2cj02nvP/d/Uq4J7u3qEKkwGCOP
	 CZL8a5kAjTV2G51jkK1DR9GH69LBOSeDokPjdLKYElwQqAtO5l1XAytTAMu/N1+Pfy07N
	 Yb2nTluw2kQyzo0A8/zkp2o8mMvcVHkyYGdZKh3eJQKSh4DPXr0w53mfGhZ9snIoa/4EY
	 0d3Cr4FQfBKvDWwFdUPD8d8ZmuE6PRogp2/3OVEhcmcWNHG9mJpaD2OFFv+vvFjnd74Zf
	 kzGIjlR8E9V4yDc4p4PMq6MFABqyokRDYwWXhYXCdpcsir7DbXwZGMN97oNA4gEUPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GYshxPd2;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46026606AB1E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46026606AB1E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GYshxPd2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E858E4E41A0E;
	Thu, 17 Dec 2026 17:14:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B9D5F60439;
	Thu, 17 Dec 2026 17:14:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A697F103C1FA4;
	Thu, 17 Dec 2026 18:14:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797527693; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ps/EqljAe3B7+TKE+tRPagP6KR4qp9uZWrDn4GLuZkU=;
	b=GYshxPd2UgHYxGY7WFtdEiStBi5Cv0YvuPhsuxpPRpN5XyzDw4g3fV88kVJL9HWgZdgeHy
	BBm0UK0+SjlPpGxAlz+MZ9vxznm+6xBUrIwgLsdJqatlVNukztYmHPfaz1GzrAzHJGlZMQ
	VnL5TNkv8RrUgz+mX+fzmcpqvtNaVQfGViLF87bXAkX3CDgqWXilJvjtjuFzeGHuZCYWaT
	GkvrRmEZb9JxphJ3yc5jCZrKj3T3wapN6ZHeXljaJc7gKOk0Eomn4O1UmtIPvI8Bbu8dp6
	KgGdgk8Z01dsryXXmMjki4zKh1Xhy/qfLuDiYhjinuE0yFxh1rp+KnNWyKOzDg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 11/11] drm/panel: remove the get_orientation()
 callback
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>, 
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
 Romain TISSERAND <romain.tisserand@gmail.com>
In-Reply-To: <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:13:59 +0100
Message-Id: <179752763942.808129.12832646226771535498.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 16 Dec 2026 16:47:47 +0200, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> wrote:
> All implementations were copies of the code that lives in the panel core
> now, and none is left.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Tested-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

