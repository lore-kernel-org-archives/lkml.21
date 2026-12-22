Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930559;
	b=aLdTmL8EScWhSgkcWHzRVqQxAfaP7yLmu9TtvemOYV7t47v4lQWj07ejlFDOjK8t+/65
	 Pap4j2jTufwOtih+Y9EFv+GMjeiWNkoj4cBFGBrCJxy+rQAX2CgaMHFFBatro/z7mqHjt
	 Tk35jK8XIhsR/WTOEDqk9Q22Kjs2jyFuFZaL5GHaInVw3B93li4zdWy9qgPnRLxNF7v5a
	 I8UhmP4FbZk7PIyvU47TQmgmDk4Cv4O3KRZuNnmTZ9it9GWlH/1Eu1Gz9i/qgcy23aVBo
	 AgKvDRW1dkXyc48iyh0Rnd0ryiLHfU+9gZccYsh1Ntq83TDbKzJ+EncohAMlUHMf3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930559;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=te38pLEyneUzH8z+0Dr5FEnSABKB66ArRui0i/+vcxM=;
	b=sKU8Z0cuxGSf+GCh3k5AVC0J21D+SzzKQ7lYHjjDLHu6cEHFFVWmPcuumB2O2PcDcGli
	 6WaLLes6aqytq80OpiVvjYDtgAUN9CQmFboUIOrVx6iarvieabew6n1IbGxFELxOSu+TC
	 VK+4EYX+5NFJKoXXNph2+PF/cT76NVSr6VUHcqFXOvDb0v3lJSDxYcj00DgLgnYg5NEGu
	 BlSEqmYrJOIEa1e0KUdNoPK7C3ToBQQ4gRHujUxfSrnOcxmCxv1TakmsdW/Nd6XkFHCyD
	 mR2frunubaQO8EqkPlaVGG61llh82gaC4M+afuBhuZRbs1cq0yw89qBe1GQ6h1HKAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2W7XweQP;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BD4606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BD4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2W7XweQP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9FBCD1A1BA7;
	Tue, 22 Dec 2026 09:09:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70289602E5;
	Tue, 22 Dec 2026 09:09:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CC52E103C2048;
	Tue, 22 Dec 2026 10:09:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797930555; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=te38pLEyneUzH8z+0Dr5FEnSABKB66ArRui0i/+vcxM=;
	b=2W7XweQPEwVh/5cizOPJ91tKjEj/KVf4/NN/u+0JRU4vhp3re80AHazngeLCMqLGdWkM87
	lZ7O8wbDFfpV1fHelahhg7VVinN4GzB3p1wixbjJpoa+Nk71PZR+Db3/VdO0f3gB6nvvHm
	0uAOs6F8RWSHorbIFjfPrZlEPizCEqK9avCTUVuFEmzmf5qwz+p1DuHEBaduyc35ENURoz
	5LrtrFf9qi4ZJZoRj7tUj09bumIJQ0cO8lCQkypWTijWgRE7eapkhiQv2JXVGNdGcsp4ev
	wS7n6nCEcnBwMlzqmVuu6PXXn2OeM51mbR3wA1AXki4I5vGsSosOfJmtsV4ccA==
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
Subject: Re: [PATCH 1/1] drm: bridge: samsung-dsim: Add platform-specific
 data for the imx7d soc
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Jan Kuliga <jan.kuliga@camlingroup.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, 
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jugunu George <jugunu.george@camlingroup.com>
In-Reply-To: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
References: <20261221162728.916533-1-jan.kuliga@camlingroup.com>
 <20261221162728.916533-2-jan.kuliga@camlingroup.com>
Date: Tue, 22 Dec 2026 10:09:03 +0100
Message-Id: <179793054351.362218.17167319402517637515.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 21 Dec 2026 17:27:28 +0100, Jan Kuliga <jan.kuliga@camlingroup.com> wrote:
> According to the NXP support, the D-PHY bridge residing in the imx7d soc
> is basically the same as the one in the imx8m{m/p} socs. Therefore, its
> driver can be properly reused for imx7d soc just by providing required
> imx7d-specific data and handling several, similar to the imx8mm platform,
> hardware configuration differences in the video source LCDIF IP block.
> 
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

