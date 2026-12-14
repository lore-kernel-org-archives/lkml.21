Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269152;
	b=xafgKbqqdJQOTH7KN0I987zRgLh0QJRGshu3rwcIm+mIzLV8TZaLNVcSAIMoUIQHETnQ
	 0+tlyhdzB6T/jxFVANzbca7eMoSTVY8aFnGOH1nnily24U8PKXaYOSfrLQcvE6+YuBWBL
	 5FUX+7O2E+pX7BT+lvM85Dd5xAUfoVqFtM6U6ef6Bto2cCWjYDAboF8ez3m2y2n7FgNyw
	 wSxK1I7ZabgALAd95R7t3MitSOP7aG8d2aj2wk3bpoALQ3cqr6jiqxpuel/Fqp89JNjh8
	 lVerdwhlYv65LINUYP2HJNmDNonntN08/h5Uc+E/XCLweK/QlVEvhZpjqgwOc9BNuVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269152;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=Zzh+0a2hCHP2BoA/nZfx8J0/ewsFLek5P+vZr71EVC8=;
	b=rwt62I4p+vUmzAXZdjT7u3J3/9gpxF1C/DcJW30GoJ4sO1gPNfk5/1VbaXSBBkfk+tj2
	 nPAEBut2TzycQHF8ZZiVzmXRK2tm/F5bMdR0wnST/uPhAWWkmrIF1huIUQRwUJxpJv3fF
	 l0YQhJrOFa/WE9nwmlt1uFcdzmiy3IliugQe9PYPFna+CaGpbIl2sN+N5eaKFYszr0Tml
	 rQkwS9/FSVsCCGQbsTP3pAi76npvJw42HQn/VbYHkP4Lp63UNxTt8dyS3wLW8AMN9L4RC
	 qnhyoE3haTfXcD9mn7nbi+f7g+MVWy5k6KPOad5/4jPrW3Gw+EnsMP+xbNJI9Rzac+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RHbUMtmp;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8759C606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8759C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RHbUMtmp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2BDBD4E419B3;
	Mon, 14 Dec 2026 17:25:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id ECB2760223;
	Mon, 14 Dec 2026 17:25:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C212A103C1B35;
	Mon, 14 Dec 2026 18:25:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797269148; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zzh+0a2hCHP2BoA/nZfx8J0/ewsFLek5P+vZr71EVC8=;
	b=RHbUMtmp8VfgcNwDE/eqPqSKS3WPCxi6vtY+5Fz76ca2Qbe0gvNySVg19H0binFjHeTcsJ
	tfjlmqu5ejuovx6OGyTydXbRFSF9ZX+cIm2rEqGcyMuE2AiRuwdagoXy50EApHsqOeYncL
	YFwuMv5iYMw5PmHcas6pl7KOCC/78LNXmMDgssg8IuIXEfJ8T5NXpvu1VWHCN9jP0exgBM
	MLzcY15lgiwhFl6y/B9UC0xOn8WLXa8KXTQixZ+5k4nnwIeF3lr1Lp4/soW+soUCDNGoQg
	vhAqg5HU/bzP6tp1t3YSa1UHeifi43+XUEaamL/TeCndb6UKrTlVZdjWHshwvw==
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
Subject: Re: [PATCH v4 3/3] drm/panel: ilitek-ili9881c: Add Saef SFTO340XC
 LCD panel
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261208-feature_sfto340xc-v4-3-f1d2d843788f@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-3-f1d2d843788f@bootlin.com>
Date: Mon, 14 Dec 2026 18:25:38 +0100
Message-Id: <179726913803.265576.10384971560866059376.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 08 Dec 2026 16:22:42 +0100, Kory Maincent <kory.maincent@bootlin.com> wrote:
> Add support for the Saef Technology Limited SFTO340XC LCD panel.
> 
> The initialization sequence of this panel requires a delay after
> programming, so add a per-panel delay field and apply it in the
> prepare path.
> 
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

