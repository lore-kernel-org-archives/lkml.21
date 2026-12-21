Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850829;
	b=nDio54Vn7LjNN/KXfABOfzF2LoOeOVumTjhMxs7ALRtcTDO46gInXlI3SQ2DGCqsK8mb
	 q1L847CwA12RYe01qOmcZ7GwRx/CcpcLb4xuDyfPJtVkMc95f78cXsg5o5ZjRnpl2C22W
	 +c2bf4kyx9aSQYSeKt72Oo4c7eMcRI3hcTq2+NAnTUoZV0vHa5LWivIm2f0HtU6UOBm3J
	 C/+Pz4xbCvAlc2+fxUQm03pvFPiGWLMJqd8N6LQ0AIbiUawUITg5UaGmJ3lo85mSrvfba
	 EhxhA7aoKs3nuk7XnBauZlg/feTsyg2CA7w6MFmRW1hPg+ajvz+WwYxmORiQzIPrPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850829;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=NH5T72aU9ur7vjqx4KwHxDH5vtTfAshNMHGyRZhif1k=;
	b=VEGXlWAx8krscClX1Ns+jG4W7jpAFUfsz5ha+05SYj2O5XwVQ+pQgEOrdInf2USEKOqK
	 OvSkQty6tWUKbBqAulDEXOmTRwzEF4grNW1UoHpUGok5iwD9s1NvVHcqsHK4dvCxXJ+lS
	 00Te0DlTatVBIC/ofhQ/qb9WxR35rl86+r0GNf46vXECFYoL28PR/R62oI/G/ai1k+3pb
	 VruldPPLe1VDC+zX59SLLtpVOcbnESN07qUBssyP2yOQkvX3KIc4l/hG1Z2L48X8IdJnm
	 kZjTizHi8DIQWC00kcKeihsE93+z45pukreLWhbnmkg7/F0bRs9inglGDLV9xYJVmNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HUbFFrAN;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99415606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99415606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HUbFFrAN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 16F6FC10B72;
	Mon, 21 Dec 2026 11:00:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE8C460360;
	Mon, 21 Dec 2026 11:00:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F19E5103C1824;
	Mon, 21 Dec 2026 12:00:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797850824; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NH5T72aU9ur7vjqx4KwHxDH5vtTfAshNMHGyRZhif1k=;
	b=HUbFFrANzHXjLSqMgiUjtevvFu8xEaFfgsuMbypl9B2n3iouG34ky5enFF1V+MmlpujbYl
	94oc1zyMtsSBeQxlLh6d5AcdzimiyO1S+1aj29AmsFJmO1H2rShWrlzLQAF7fVlO5b4mZR
	DCpPmCi66oecwKi/Vrd6NVeie+FsbxR1eh/g9abo5xBbcFyimfxJbzoRidYklQSLVl6BaL
	tl7rTA2sA69Oqezy6nmfcFmsT0pJRLUxEwiuAWPKJW3GoQ/eKmYAWl5puhJdQb2P2NHIKN
	/gW7hggZtqYh8okS2c4DAGcvB74ITcpOlPa0zD0IVT3T3LClfE0HkHlNtUKfnQ==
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
Subject: Re: [PATCH] drm/tests: bridge: check the bridge chain callback
 order
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Daniel Stone <daniel@fooishbar.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261114-bridge-order-v1-1-4f11d1c21937@gmail.com>
References: <20261114-bridge-order-v1-1-4f11d1c21937@gmail.com>
Date: Mon, 21 Dec 2026 12:00:16 +0100
Message-Id: <179785081686.13337.481693083408829197.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Sat, 14 Nov 2026 20:32:02 +0100, Oarora Etimis <oaroraetimis@gmail.com> wrote:
> drm_atomic_bridge_chain_pre_enable() and
> drm_atomic_bridge_chain_post_disable() document the order in which a
> chain's bridges get their callback called, but nothing tests it. That
> order has been wrong before: commit e18aeeda0b69 had to fix both
> directions at once.
> 
> Add a KUnit test for the example those comments give, and for the chain
> where no bridge sets @pre_enable_prev_first.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

