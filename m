Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114872;
	b=HYomDBzDF9Wg9SE83YZ2l0NXYitJHt701KwkHbC7TgxhjQeZS7BFIT8pITMVjwO+Fn9+
	 tjDeOJj4rCtKBo26k4wjSdrj8/BRyghp/9sdFCEki5wHswfhG6Bv5kYeagothHDzqX5cI
	 9nIWNUaLuxL0UyJOVM6qbLJp0rNAHEZVsSCYo0MF5QBsvRg7MWHOqcdDPnBctIyOBmuhx
	 txk4AsPjR3755lP6pJ++m8A8OsCe1nMmtxGc+j48n5suiUGklHuQnmflJtnikyd3SUIZ1
	 O0BLWe96fA3hODiVIKEohTR7uoChAk6eA64JzN7TK1N/7i8sGr/vanN/7ja6qkRb9jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114872;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=84PMuPUx68jfsZPiLAHJ9peq1JKSeAH2A4pPYQINlvQ=;
	b=WefE+NDzvd/HcuMzV+p8Nkv4XnkBIaKQvRQnP5jp/MWNAZ6DRbjkHwhUz0eNbNHwa18E
	 i5VcvwUksT6zVOZCCxIGHhwVhGOzaO8855zwpCaU+sxiHwlRN8pe4UdLe8YdQnS3fCZ/h
	 ujP28aCXkfTM+R5b63vwmyB19/46pqfyBdTyxmeWShk48sNNUVP8mCNi4gVVm5qzaITcr
	 kVxF09i8vylGzLLuN9mLWW+vVOMSKYHbcWvpaeieTZOB7pmBZ+xyjudqNj/gYbHcsfvkt
	 npbHsFMCxkQmE285ufLxJUJIVtl02sMi3Yv+HJEOdHTuw6MXfWfDf7bcJW20HJpjodA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z3hjP0S+;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AC8606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24AC8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z3hjP0S+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C352F4E41750;
	Tue,  1 Dec 2026 08:47:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 97BF8603CB;
	Tue,  1 Dec 2026 08:47:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 67D0611EA0A3A;
	Tue, 01 Dec 2026 09:47:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796114868; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=84PMuPUx68jfsZPiLAHJ9peq1JKSeAH2A4pPYQINlvQ=;
	b=z3hjP0S+h5do92sor1RObGGHqubDaSuhYPnYh146KUzCk2Vc804OyyskNK/Utjc1X43YNb
	xKLVEGYumjWrioQrLll1JSkXNTw8/XsbGVvQ2EPTNNKm+EbnD2CyeltP82rC+Misq1+Ghx
	mL1Nzkdvjz5AiAQr2q2UUA0b2TYO0Tcn9CoUd02csWtSYi3L6jdYDixElLV7Yza8JXqT2F
	wENUQ8Pvo9tTnC9dtOJGvq9BMZUi2ElvX3dVMqY0wDyLT4dvIupGi08JsExOmARtvoZm07
	SrwYJluLQi0UFhxb8OrS5hBQ99fGNixRhwEtBI3v7sh7FYIxAAoPQzUjKN/V6Q==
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v6 3/3] drm/komeda: Free the IRQ before clearing
 dev_private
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
In-Reply-To: <20261201032435.969586-4-Luo.Liu@cixtech.com>
References: <20261201032435.969586-1-Luo.Liu@cixtech.com>
 <20261201032435.969586-4-Luo.Liu@cixtech.com>
Date: Tue, 01 Dec 2026 09:47:27 +0100
Message-Id: <179611484744.647574.2802243177232479190.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

> The interrupt is requested with devm_request_irq(), so it remains
> registered until the device is removed and its devres resources are
> released. komeda_kms_detach(), and the komeda_kms_attach() error path
> taken when drm_dev_register() fails, clear drm->dev_private before that,
> while komeda_kms_irq_handler() still reads mdev from it. The interrupt
> line is shared, so another device can raise it in that window and make
> the handler dereference a NULL pointer.
>
> Free the interrupt explicitly with devm_free_irq() before dropping
> drm->dev_private. free_irq() removes the action and synchronizes with
> any handler in flight, so the handler cannot run afterwards.
>
> Fixes: 2cfb1981dd0d ("drm/komeda: Make Komeda interrupts shareable")
> Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
> Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
>
> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> index f55770511276..ebf4459eb209 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
> @@ -336,6 +336,7 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
>
>  free_interrupts:
>  	drm_kms_helper_poll_fini(drm);
> +	devm_free_irq(drm->dev, mdev->irq, drm);
>  cleanup_private_objs:
>  	komeda_kms_cleanup_private_objs(mdev);
>  	drm->dev_private = NULL;
> @@ -350,6 +351,8 @@ void komeda_kms_detach(struct komeda_kms_dev *kms)
>  	drm_dev_unregister(drm);
>  	drm_kms_helper_poll_fini(drm);
>  	drm_atomic_helper_shutdown(drm);
> +	/* The handler dereferences drm->dev_private, which is about to go. */
> +	devm_free_irq(drm->dev, mdev->irq, drm);
>  	komeda_kms_cleanup_private_objs(mdev);
>  	drm->dev_private = NULL;
>  }

The patch looks ok:

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

However it's better if you send fixes in a separate series as suggested by
Köry in v4. But if you send them in the same series, at least have fixes
before features. This is because in DRM fixes are applied to a different
branch, so a fix after a feature patch might just fail to apply.

This was a suggestion for future series. For this series, I'd not add more
noise by splitting this patch into yet another sub-series. oving it as the
first patch should be enough.

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

