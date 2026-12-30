Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621303;
	b=wEbYwUcgNuLYiyDua6jlO9ed1VlaSvlH51lzUslKg57UI+zynPv9HCg46zHGOtQQAXPR
	 iGt7WxtL1cfNHBv9b82CTSOOV2tEGFOB/chlAijgELmrnmHu4ZKt9NUMy/m9j/fzE7gMA
	 LYLMskuh1DXHCs39iwWc6A3rrgzYpGe/Cx2pe3Uin/dMYz1nmNlKrjGKeymKxE3pevOc1
	 xW/AYx4eyeWktIsl1aQ6A1xk+kJRCgrPdF1AS3n5bcT+iijD36q7GUrqIXjUqbxzzgyGh
	 k0Day5rddnQWQUh+MRyRhmR/pjD8fuj436ZBn6TuAhKiNyELi8sqowkWTPYWmNRFPyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621303;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=J55Msoq2jw25807LTEFezvwpDkiSzwaVsNO4ksrG5aU=;
	b=a8OklSRA7r1FAdTnUZLiqKl+pgg5Y6/YjIbAELO+BoOCkHvxqn4uMXsg4u6RaUdWedsm
	 K4BazI8KodClSwd/pGhaurWWtF8SkhE/p8NuLZPIIa5wcKQQueQFIzHXP/TqyAdUlHdcq
	 xDiglmvLN/3gFgEIWgDDmz36wwAqjp3pZLcNq/78sXNe2jtx78kgcALmf0R+wT2n48w3E
	 kTqb/qudTm+eYmMvPZ+w5Cr92+SmMCm/eEPKnciJU6yMfjow/JLddNCHY/86f2iPJt0aA
	 nu31bg5IK1bT6sbWapDlo3Ooy/kIKsNBkmehAQdgsWA6SMne245QfabApsFvUos4D9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GEAuu8ns;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FEB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GEAuu8ns
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B0CD8C16031;
	Wed, 30 Dec 2026 09:01:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 47E3B604C9;
	Wed, 30 Dec 2026 09:01:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B74ED11550051;
	Wed, 30 Dec 2026 10:01:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798621292; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=J55Msoq2jw25807LTEFezvwpDkiSzwaVsNO4ksrG5aU=;
	b=GEAuu8nsmH+yLaqu7j7+paRhTxdAhBOYK83a9r+8GX1yNzwNegpmQlTO70yaAXBclL31LE
	H5bZQ2qUh3QpS83rYHFhJp6yPcypVqYx9o1TCNNAY+oKFI+KujFB1kQgzSCEAOBx5BRNK+
	+KhzH8rGVhRvCfbqJ2ZwjTQXWt585XStD8hZGrjGsKs42bkuwxoZGiGr+ttLWy/D9E6znH
	sMbP/iYa7Ywer2VhhcFlFL4rriSwXP9zn+np5rhHrNxCnf/3HFykUgVkWQPNgdFz9x9/dS
	g6qDWTN+6NzPDnamJRhrslxg+xz34y+Ziro/eKo/Q3AyUkNf3S/q2jFKahOvLQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, 
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jan Kuliga <jan.kuliga@camlingroup.com>
Cc: Jugunu George <jugunu.george@camlingroup.com>
In-Reply-To: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
References: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
Subject: Re: [PATCH 1/1] drm: bridge: samsung-dsim: Add platform-specific
 data for the imx7d soc
Message-Id: <179862128435.463734.16315461013915590874.b4-ty@b4>
Date: Wed, 30 Dec 2026 10:01:24 +0100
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
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Mon, 21 Dec 2026 17:27:28 +0100, Jan Kuliga wrote:
> According to the NXP support, the D-PHY bridge residing in the imx7d soc
> is basically the same as the one in the imx8m{m/p} socs. Therefore, its
> driver can be properly reused for imx7d soc just by providing required
> imx7d-specific data and handling several, similar to the imx8mm platform,
> hardware configuration differences in the video source LCDIF IP block.
> 
> 
> [...]

Applied, thanks!

[1/1] drm: bridge: samsung-dsim: Add platform-specific data for the imx7d soc
      commit: f29e86608869f1f784b3572221dfd01fff8a64e8

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


