Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959779;
	b=YHA3KpNpp/5pEMTfOvobYNNmY9uyNf9pLvCJ0Offtbj3Kh3QmGNCVudf0x2r8A0q9+W5
	 uy1AnwGsReIccfc6V7fSgUFDyr4pKHeQJhJY0dbsThl8nqR396jw1EFitGni5N1/Z/BKg
	 mpKI2pDG0h1wTQ/aNctcGSgbZ2dwteEOrLC8MhGqf4OqQZCvpxrtpFIOSlcz/vQFtqMu6
	 zwUZTPKd20TFb3w55ZQSdFe4QuEuz+KkKhmijUWe01GfV1BuFGDt71lMNwPKoEsCvSq8m
	 GfFSL48WTQRgpRahB9/Wuy1/cNSEnifXo1K+QS2G1rnW3v/c4awOmAiDGAKAR2E0kHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959779;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=uF8VPh6TlKKjGAVJhEZmrKntnftvmS6puj+3BWGDQ4o=;
	b=ny+nBYyrjQGT6aip1ILoNgayjVeIoa8jj2CeGSaQJFxQRsc7pIXSmrzrdW9Jx8byZ0mJ
	 Sn/Wt77qe+Yon8lJ9sLT90+edqPi+Wv4a+WrajOiUaHACB0Kwu8+Ec78WWXAjYtnpW/e0
	 WsCIvu1IYCDKb4J0n2KfdPc5NFZddyM1z4KByq9Ymsf2JghQR33BuY6fRDNnpHwqwmjbJ
	 na73lu0EmB3wchh1W77kM4bsQ3W5XP+bt28YFsQdUR193zQxcKvBh/HCGMhrsEH598qhU
	 DaHyW/GjoW0rJH85Aj4URxAnkkoOL/A/TU34OYWYdMPIlq7sWQZxaP14f4oVQmB4sMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U65oveBZ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25678606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25678606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U65oveBZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 64A9C4E41A00;
	Tue, 22 Dec 2026 17:16:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 38045602E5;
	Tue, 22 Dec 2026 17:16:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 747D5103C18BB;
	Tue, 22 Dec 2026 18:16:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797959775; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uF8VPh6TlKKjGAVJhEZmrKntnftvmS6puj+3BWGDQ4o=;
	b=U65oveBZ1oUPwj4bOHW+qljReaiTZVJq3rRXtkbBBUrt8Zl2YGemHB09XmpkoVFbYIh+qM
	filATwqPvlc8CVj1lQuWMHaJTypg8ruahZEZyB3f1qxym8cmEe/BcHNzft+EKZlWGZCi+5
	W3hCFucw1ncLrfU54k3nbjC/ZamddYoDul7gqLZLOA6NZxkZemEJsldvY0aV0aKfj+HaP6
	oX49diRj7+boWrgjvTxMmIcU1u/DNJRLAJlDAcurta25Su7XUem8r6IqzLoNtt6aw0bpcI
	dCO+J1CBuumphP4in0syFG//LJ52RqZFFY3wlrNHcmuic/sduWhClCBoLekVLQ==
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
Subject: Re: [PATCH 3/3] drm/bridge: inno-hdmi: Don't give the DDC adapter
 an OF node
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Yakir Yang <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maud Spierings <maud_spierings@murena.io>, 
 Byron Stanoszek <gandalf@winds.org>, Dominique Belhachemi <db@domibel.de>, 
 Owen O'Hehir <oo.hehir@gmail.com>
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-3-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
 <CGME20261127161908eucas1p2fae4a07f1d72df6f675b1e4015727f13@eucas1p2.samsung.com>
 <20261127-inno-hdmi-ddc-of-node-v1-3-465622e1b7ad@samsung.com>
Date: Tue, 22 Dec 2026 18:15:35 +0100
Message-Id: <179795973570.362218.8589516864963480715.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 27 Nov 2026 17:19:01 +0100, Michal Wilczynski <m.wilczynski@samsung.com> wrote:
> inno_hdmi_i2c_adapter() sets the DDC adapter's of_node to the HDMI
> controller's node. When the adapter is registered, the I2C core then
> tries to create an I2C client for every child of that node. On RK3036,
> RK3128 and the JH7110 the only child is the OF graph 'ports' node, which
> is not an I2C device, so each boot logs, here on the JH7110:
> 
>   i2c i2c-7: of_i2c: modalias failure on .../controller/ports
>   i2c i2c-7: Failed to create I2C device for .../controller/ports
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

