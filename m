Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059843;
	b=ha2RDdXn2kU56rovWKl08sjgHrLFilFyAD2FX/Zz51BSADgYnS6KgBYWdgBwi1TVzVRW
	 Sv5jlbXtzFbtAIduauUjVaXIVfZ+7Vvzm9dA6z7OYi/2c/dke87+ihbuO9pEoPEEmg3HY
	 rN5wzmMXzh47DDdcYwW7QJt4P6Mlxt8ARizSPlO9KoWLUYdCNAfDylrBtLjYzwvpQTuJB
	 hW9OdAlUkr4l3Z5vUNM4z7rSpGdUYX2Mk2ZXPNGm+aX6At+Ccg/CS+W7wQ1Bc1gtqRyIO
	 e+0LFKtPl4sbwoBG6F64iHgkQTYBUqqMCfzdtiIfX6Ws5TdhOegurvXJhSHqRzdC7nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059843;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=8ildEHKLk37jxdu4vVwe/0MNzTIJIzywbvPX9fZCG0A=;
	b=K14u9UUELA6Yq/GA4GyVu1G/f30dOrfos/fT9mi4aY3CMFRfWr/eQpF4YcIutmdHNWgq
	 cVSDV/Dr3ErzMTSQ2YNUAsCNq9D1agpaIhWYuaHW3XZYraPyr6ghnOZfaktids+Seb8sO
	 Uq32RbtJGdSTH2oAye0kF9frnjiFB8jnWRgBTbz/DrXkpRZBGuaF7sZw+E/pnzXUQTBsM
	 FmDgHZ3CooX5lnkg14FXyTBsO6x7/HM6Vn/fnuRxtHSakuVJ4jTm0/kqhObtC9qooZ9xg
	 XXp2nGZNkI4K6DbMkfUPKP4ZJ7rP1Rl6pWeLXUczFNzrqbMJUmhgXRswew0SVo2otXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zPHIxnHY;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40BC606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zPHIxnHY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4E9DFC2AC70;
	Mon, 30 Nov 2026 17:30:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 257C06007C;
	Mon, 30 Nov 2026 17:30:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A935311EA03E0;
	Mon, 30 Nov 2026 18:30:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796059835; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8ildEHKLk37jxdu4vVwe/0MNzTIJIzywbvPX9fZCG0A=;
	b=zPHIxnHYfj6lr39VmLYxqSsaDDfHSajAX3PuK20+/2+XYrLEG9j4u7xBZ3+NjHK3ltkW+d
	3eycpG7Q1vuXZV6QkipnLxA5oYXefwVJPvYRS2V5VCJvR+jt6XnIXCLzyluNfqDHyWQbeZ
	5q1X3qXAcUdAR2mWdDdsy/3GD+FzLJMhzfKKHKUNNsnRH1Q5VrR5lDYS45nkZ78MUb2QWg
	byHItUyyJscYZagt+y3lIzRunQbgh0526dmphuNHoRL8H3Muj6hqELy7xjWv0sRzivMlS2
	MK6i6Za8hwIsfKV7VixJ2HCncOxY86CjpWE+EMBx0GF5oVQT8ibIN84AbMRpIA==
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
Subject: Re: [PATCH v5 2/2] drm/komeda: Use drmm_mode_config_init()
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
In-Reply-To: <20261130115213.843515-3-Luo.Liu@cixtech.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-3-Luo.Liu@cixtech.com>
Date: Mon, 30 Nov 2026 18:30:14 +0100
Message-Id: <179605981489.15431.6597478078060426403.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

> drm_bridge_connector_init() creates the connector with
> drmm_connector_init(), which does not allow a ->destroy hook and registers
> its own cleanup action instead. Calling drm_mode_config_cleanup()
> explicitly drops the connector's last reference, so drm_connector_free()
> ends up calling a NULL ->destroy pointer. That happens on the
> komeda_kms_attach() error paths, and on unbind as soon as no other
> component holds a connector reference.
>
> Let DRM release the mode configuration: switch to drmm_mode_config_init()
> and drop the explicit drm_mode_config_cleanup() calls. The managed cleanup
> is registered before the connectors are created, so it runs after the
> connector cleanup actions and finds an empty connector list.
>
> The mode configuration teardown now happens after komeda_kms_detach() has
> returned, so komeda can no longer rely on drm_mode_config_cleanup()
> detaching the encoders' bridges before komeda_kms_cleanup_private_objs()
> walks mode_config.privobj_list - the bridges are private objects there as
> well, and finalizing them a second time when the encoders are cleaned up
> would corrupt the list and free their state twice. Since the komeda
> private objects belong to the pipeline components, finalize them by
> walking the pipelines instead of the shared list.
>
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>

Based on your description, it looks like patch 1 breaks something and this
patch fixes it. Shouldn't the two patches be swapped, with this one first
as a preparation step before switching to the bridge connector?

Also, this patch does not apply due to a trivial conflict. Please ensure
you rebase on top of drm-misc/drm-misc-next before sending feature patches.

Otherwise looks OK.

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

