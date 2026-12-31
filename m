Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734347;
	b=mn0lD2mFHeylR+Bpu2Mnl/YRHWCq4PIhA9F4KUKiCE6WveCKVvwfytzeuKZdMbBajWrR
	 fjo+l/JHlKaCzSumdKJxaPI47uV3RY7HPbpp8fChDFVS26nOlrlGR1Sra2qsNBsgtsNmG
	 79Nnx1Aj9WOOnCo/+1hOMdbR86nb7ZMTdlD3BDYbe1KZ8D+T6DFFRgPyk3UEn9wCEJiup
	 USUsBkyAk0t0jlyq6Ya9z6hOLRLqcElC6ivABGBPYaKbbVVU/iEiBQGiUXBWWCINbYra8
	 jo2JBpf01IaN7tt4OIa3Pmg6bgMIdiVACWLlrDOHmanrVJQVQplFl/y22Qh92sfNX7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734347;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=pC++ORFBpYgE8LFCl13oJ+Tw44wIZtbyPAPWcTKErfY=;
	b=30ytENRqL4x2RSsvTWVX4K7Hsm1rOnZRUvyeiNO7LE7vJYQF9/p5ocLORd6vvYJjVAr0
	 24/J3m2I8huOnZMZgpJrDGNFQLXkveamfc9hy4bCmnByFjKnZgZRjCjYS+zHTF5A44UJe
	 Cxa3lA2mpfasZAqJMNXtmzs1uDK+ZB5ps++XOLlP75AMPi6EtqZQme6Yh/lf+5PyQK+CL
	 r7UfIny0BE7ACyg6dt36hCtRv8nZpSuSmS1KeYCk7mc6HLbCpcGLsATtNU78tSQ/tDm2L
	 fPoLIUhSxT/He5LZvT8GznzVxn74dpKFg7JkqCRMjQlwF7mpHTHnlyYKn4tJiCgXlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yMdljwnJ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B98E606A31F;
	Thu, 31 Dec 2026 16:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B98E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yMdljwnJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 92918C653E5;
	Thu, 31 Dec 2026 16:25:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 51A33608A6;
	Thu, 31 Dec 2026 16:25:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B3F6811550051;
	Thu, 31 Dec 2026 17:25:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798734332; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pC++ORFBpYgE8LFCl13oJ+Tw44wIZtbyPAPWcTKErfY=;
	b=yMdljwnJrtq1vOwKPcsSpYMc9wO0tAq5YUtgiaki4Nrt15uvYHhQkfMXswDMUC2lwVezZa
	Wc6Mu9lX0WiZW1hHfOLip4gC5rWPgD8XZ0QiKZrWMBrvvdF3fVlpu5H7DaxZFNgGx4sfZd
	40/kNi6RNz08Kk0vtrR83h/xU0vgAIaGF4IzxwIdicNtFmIXLdCtaHMIpo0HBtK4YN3iM8
	oHvqpYjD/o2zM9i/GjBL85Cj+5b2fu05fydVAAWRAen233vc/ytm2ZXj/A3j/vPsAD+6i0
	iEDSrf5XUm7ozAsWNlWkRUn1xWsMRJs1uTkYw+WUqiULS2RbhsPP2mokyj1A9g==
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
Subject: Re: [PATCH v3 2/4] drm/bridge: Add THine THC63LVD827 LVDS encoder
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-bsp@toradex.com
In-Reply-To: <20261223164437.382072-3-francesco@dolcini.it>
References: <20261223164437.382072-1-francesco@dolcini.it>
 <20261223164437.382072-3-francesco@dolcini.it>
Date: Thu, 31 Dec 2026 17:25:20 +0100
Message-Id: <179873432090.741037.4316501106842749011.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

> Add THC63LVD827 DPI to LVDS bridge driver. The driver supports
> configuring the LVDS data mapping. As of now only single link LVDS is
> supported, dual link support can be added if/when needed.
>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

However this v3 does not apply to drm-misc-next. Can you please send a v4
updated to apply?

Thanks,
Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

