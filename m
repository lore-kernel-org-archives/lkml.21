Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852937;
	b=fn+ZALZ3mhL+/8nmKTX84iMirtIMIz8OmrMmDhNRl8+swmDZomMludNumTzdogrCDcZh
	 2C5rGVL+Bwnl3LRgiYc2ZcOfzfMAZrPv9YmKjHTqOPgy5Q7JfQ9cs9baE7i20qAKrifmq
	 jailQZt3F0l0BBpb5tue8/3Sqg9TiRju5ykNJjX41mKAsyveXSPRvDs5MHY1uIVuTQ4wx
	 kfCvLKa663FmGZeKmd3BD1OniI5y/MLudClYoouMbJt4YED1QVt2WOmsnpeijppKqGFCz
	 t08Dc+8L2Lzi6REOg2buzjaxYZ/RPw7CkybDnMIIuE7dITyDMjhiuTJlgcKm0eQuDWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852937;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=6LTOQo6InoTzT+hM9jNckBBbDTjyfBY+J+0wRQw0uZU=;
	b=UhMtBRX0lXihuC0jn4S7e832wuwZALwBw5Sq3rCHHybfkOSLcCVd+9Q0HnwPYvpYV5q1
	 czPSj4tMKDDDrqmFJwkY/hi6V39KgcdK9LQeAEcfTKbLWq6eTjxohnyGOfwqapOGEppj9
	 RZF08nOLx/BUR1SjfrY0Ty9PxZZbVwP6tX8LTnku15xtV5Ge2pSvezuEr6ekEavBpWWL8
	 L6LQZPMttUcCma2t7BSTOJy4wq93bmysaXJCupwxGQPfasLU1kb7gfTSi8dhZbvQtncHx
	 VruSp65hs4SURYj5BorYDvwsGc+s8zphsUdyuSlPWKOtV8VUtURUYtC2QeOssYWUfxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HwvbLKGy;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D975D606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D975D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HwvbLKGy
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B4C624E41A73;
	Mon, 21 Dec 2026 11:35:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 73C7E60360;
	Mon, 21 Dec 2026 11:35:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F4EE103C196E;
	Mon, 21 Dec 2026 12:35:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797852933; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6LTOQo6InoTzT+hM9jNckBBbDTjyfBY+J+0wRQw0uZU=;
	b=HwvbLKGyitm8xURrHcV9uzTFO/99BLL712VB1/W4P7DcEEpL300OQ9bStcf/aUC8JECaXl
	nxxtQE2OVUAjlDPoFQ4sQSyFGzP7c5d9ftkVMii0CrWdNuju/zfdorpZYBeBgP1j2NVqWu
	3e7HdnMGZH8mK1yqtzzZ8JlNDkwFdAQBU9VI9UntKZEinbKfyNLCgRmeD1jc8T9oz2TEZ/
	+s2FbcmMeQcjMKp25hrDVwcgllEauNfLWxgxEyB7465u8Q4w/LZkGE3vwAvtmPVNDQd5Hs
	FVUM0X3QkDEqjbS5+SVxLHvMfgFiAQNzvASHjxI7bA2hEKZZoANKda091CZpxA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Kory Maincent <kory.maincent@bootlin.com>
Cc: thomas.petazzoni@bootlin.com, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
In-Reply-To: <20261208150657.357452-1-kory.maincent@bootlin.com>
References: <20261208150657.357452-1-kory.maincent@bootlin.com>
Subject: Re: [PATCH] drm: of: Fix drm_of_get_data_lanes_count_remote()
 return value documentation
Message-Id: <179785292924.107986.14413595413518664688.b4-ty@b4>
Date: Mon, 21 Dec 2026 12:35:29 +0100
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


On Tue, 08 Dec 2026 16:06:56 +0100, Kory Maincent wrote:
> Update drm_of_get_data_lanes_count_remote() return value documentation
> to match the drm_of_get_data_lanes_count() return value documentation.
> The drm_of_get_data_lanes_count_remote() is only a wrapper around the
> drm_of_get_data_lanes_count() and therefore returns the same error
> codes.
> 
> 
> [...]

Applied, thanks!

[1/1] drm: of: Fix drm_of_get_data_lanes_count_remote() return value documentation
      commit: 262cdc0d60f0f12083f457a639e25d89cd1e2409

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


