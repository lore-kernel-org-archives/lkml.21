Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120587;
	b=tKxdPRW+IZ75O9+RP2QZhpo019AX5D7V8EbELXTST6R2KU9ugyj6LHxCKobmDLereU8+
	 +ciKcfLTjaMSE0GEuru4LmhuiTId1t0sMqra3iCbMfAFz5lwgj/WYgZOFN6Ai88k6Dn/B
	 eB92Tg3+onTjronkRx7vxL5G8SrohyHbJwvm+78PEoVgqLdtAwJ4jbXPzmpZQYAvXSTKk
	 p961eAURKk7yLpr1Ytg6nDbzASdKOrC0eeR4GfrRApv9/i29hQGK49EwLbVjrBXpnhktR
	 pUe86q1rR5AaCIg3I/58Z9blVNUpUnGOOe2bx4VDqfV8eVHbcnVTvysveBZCHsUkD4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120587;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=TlMu5Pc3nYhSxE8h2lqa1+GNOBe9Izn4S505SG/Tg/Q=;
	b=q6vJ/BnLjwUc0VXQ1MzPURdsTXri9k6pKg0Rj7Q3Rl/WQbeALklGNzBgCv76ZbCPd0Ub
	 YeENcOMpfyBGsppk6R5pye1N+YAy7Q4CUOdddsNs+cMeGLb8FuemkRJ7+9pPHkC9XGniY
	 49WlYUp7MZggtXMUoOJ3W5EL4r7WJQnYAH6QGJdMrjwCKBOrSKx/D4+lm/y5knl9dxn2N
	 dq2HO3RLd/8l0RoVsAgro+bZNMg4b7Z5kIBp0xd+NetFCubNq6zvLwc2hsUcXSBIS7xlZ
	 hA2SFsSbpt56YH8BEoZmjglUzQAtQB/rfhQaGE142tni0p833prFImiCsikLveQY+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VNgA38UT;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230FF606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VNgA38UT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 062B54E41766;
	Tue,  1 Dec 2026 10:23:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BD284603CB;
	Tue,  1 Dec 2026 10:23:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D963211EA1315;
	Tue, 01 Dec 2026 11:22:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796120567; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=TlMu5Pc3nYhSxE8h2lqa1+GNOBe9Izn4S505SG/Tg/Q=;
	b=VNgA38UTLrZCQQrIAb5lk9VGk/L1A+vvLI5rVtBptm65FZdjdyyen8221i1T+zCj8x8tNh
	av8LI3Rkulkm4p2yNg+a6tZii2FiPMt2A6QfFSUlX3NuIYzI5+j5kbrbidaSg+pwNSEZQm
	yYTlbiSpYBnBlcvqeit+mo93SWucOk78j5w3MNM7THWSjUBLoi5HuuDba9ZmgAUUdHM1E5
	PgOOVdfowFLDh+Y/PbZFOcOtua27bQSXKR/4XOb7GRgI/RvNkke9kaugPW3sSALSVPuKZv
	GAHeVHLB++EXiXgnXaanJTu22DubSKKTEVKbWt0maEJNLwWAfmzuVtsSj2NkBg==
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
Subject: Re: [PATCH v7 0/4] drm/komeda: use the bridge connector
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Liviu Dudau <liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>, 
 dri-devel@lists.freedesktop.org, Ayan Halder <Ayan.Halder@arm.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, 
 cix-kernel-upstream@cixtech.com, Wuyi.Shen@cixtech.com
In-Reply-To: <20261201092432.387696-1-Luo.Liu@cixtech.com>
References: <20261201092432.387696-1-Luo.Liu@cixtech.com>
Date: Tue, 01 Dec 2026 11:22:34 +0100
Message-Id: <179612055483.656687.10087000345101395982.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 01 Dec 2026 17:24:28 +0800, Luo Liu <Luo.Liu@cixtech.com> wrote:
> drm/komeda: use the bridge connector
> 
> Bridges following the new DRM bridge model no longer create a connector
> themselves: the display driver has to attach them with
> DRM_BRIDGE_ATTACH_NO_CONNECTOR and create one connector for the whole
> chain with drm_bridge_connector_init().
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

