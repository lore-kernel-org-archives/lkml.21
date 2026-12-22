Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959773;
	b=uWgrLLT1wtlqTdS/3ApQWkih74pDmKetFdvnSgrQqvMcGhyq/H6NTOrsWhTVKcrSQSiI
	 dR5b+pPZ+kwNP0K7dm9jBjgPzRCoWIcUYHApkOBjK58Hh1Zb2fBjNShx8MImW72170T0y
	 z2gqbE6QDPhzI/Jk9TZjEU61rWD+W+ZOXebTGxomBHby0xtIBH7Vjt30JCq0QF7MQiwUX
	 1tXYmWeve0B1tePR1YzD619EfE6wJSNpyO3AFDVzkbF+YPZiEJBKOM8U99F20VF+upvus
	 pAIG3yud6oXM97Vy2E1yJusYUk5mobeZrSeX7ZynCqEIbZK7fnNC7K2BJ1izKkcUodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959773;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=covh9wh6FSZMCDsZH8rOm92Ha1WAiZYeYYwjv4+KVeU=;
	b=ceJNohgy085GJ1vhBu6VIRIu5rqqPM9LOlMEEwqF2XnrFbCuZn/HY0Notb2cYCs1X7GF
	 UJt6QAIWIKcY5dll5ltIfOgrdlZRFenqamp7bD9o+CVFKOJqJNr0Fc4Dv8k5chXv+Kt1A
	 kOamNOLwKU1yQLZXpBeB9OId6LP4Iqphn0uN0QDK+IyyaYfJPharjkOjQSVBWoytC4+Yb
	 NpE3I8pfl3T+KdSYl9JXJPB+acY3JOdDYgN6MsIpGkS3XhWWJldwaQMkrVJk3L7MlIK1Y
	 kIWsw1UX8kgr7RphvKMrl5Ovn9KvWdpiHd9ddEms2Xa7PsjawD/WliYBLXx/RtLdoIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=viwbqnxL;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0F2606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0F2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=viwbqnxL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EB607C026E3;
	Tue, 22 Dec 2026 17:16:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 91D0B602E5;
	Tue, 22 Dec 2026 17:16:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4388D103C1016;
	Tue, 22 Dec 2026 18:15:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797959765; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=covh9wh6FSZMCDsZH8rOm92Ha1WAiZYeYYwjv4+KVeU=;
	b=viwbqnxL28NDx1fNiUGzoO5UjPczAKVwzpM+vN9hL/VyaJsVGdtLP+FDHb915896auqf6S
	Jl0geI9h6hJOUBYa79MEq+7709D/73l3XC4An6Iji4Hh/l1e1WDmRChIA1o33Ualzs/Ws6
	HcXLuG+CvYqLI/hTOKxEIcCZiNn/6badqUOCW7IV4HoPpih9EB8Cm5UZRF4ekcK3MpiNB4
	/ri9wX1xUMHDUjByAKzC9xCoi43QPfHCiDinSNofWp90PqN9hBdd9SxnBEYn0V9PxyLwpo
	R1By0Vq3KmK6zJoajyn9czc3IRxmtARhpNI07XyuNPsR9K5N0M0eqGg2szGL5w==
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
Subject: Re: [PATCH 2/3] drm/bridge: inno-hdmi: Report hotplug through
 drm_bridge_hpd_notify()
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
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-2-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
 <CGME20261127161907eucas1p1686924e9c6528a60f5a0f030b39c8436@eucas1p1.samsung.com>
 <20261127-inno-hdmi-ddc-of-node-v1-2-465622e1b7ad@samsung.com>
Date: Tue, 22 Dec 2026 18:15:35 +0100
Message-Id: <179795973569.362218.9008216946341760711.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 27 Nov 2026 17:19:00 +0100, Michal Wilczynski <m.wilczynski@samsung.com> wrote:
> inno_hdmi_irq() passes hdmi->bridge.dev to drm_helper_hpd_irq_event(),
> which dereferences it in its first statement:
> 
> 	if (!dev->mode_config.poll_enabled)
> 
> bridge.dev is assigned only by drm_bridge_attach(), but inno_hdmi_bind()
> unmutes the hotplug interrupt in inno_hdmi_init_hw() and installs the
> handler well before it attaches the bridge:
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

