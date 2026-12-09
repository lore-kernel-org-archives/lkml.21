Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822376;
	b=hsn9bGqRpHWdTtm8nWA6eCRB/MHmDL/O/1yRdR6S+oHxEFzu99NtsSKMo6TWzhqBymYg
	 /6P9HsTVtz8ZZm8bLEbHQCfsxlnWGgAzRkD8vjrubhZAEhU632e5mEoeabJ74Q1zRCSSj
	 oIyUYr8TiJ5Hb9RYqFw4r/s/p255lkkf4HVWyGiP7vrZ0irf2d0n+td3whhRnlC73YXZP
	 1oBnv9JDvKoKmPp9wOM394Gtk40N+RNhZqAQIyI4MB8IAx2qiSdCUI5O5KQ5G0n5IpV/z
	 sJWOOeSvEv0RPvLc8o9q9J1JJipLIyTjxk+6vTX80TeZ0HfyjOqYN7Je3d37N//VxUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822376;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=83iQgXEro+RhXKQPgueUUO+rylOcX5Ru4KUnLLDk3Lw=;
	b=Ab1breUGSZD+VppDg3+F3aSVJjBUp5lH3e0stv316o4+LBZKoW+Ip336m48eQhFbkClB
	 3wT4Eg/2kHtcR74vimB+3xt+X9fu2KbQbANzKcH2AlCJsks74xY5WkwvG6Z1cWwzQC1Wp
	 5MiY6IsNouYNAnXMxHAjoyWOK24j1ez/OMBEqxumxfmPU+GqK/Imm/yhUOVhTJT2f1iV+
	 HEDkxKyAuUfi2NlYVD6LUx9AcVgcJAWb7+ahX6AEPAQx86q3kAsUb72x8y/naRqbHok8e
	 QlhsRij88pkJzepvdujZot8AqqLOrhaaBUSpbG9vmQBZJQ1YlFTa0DzStEm1YEIweQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FEYLUD3H;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7474606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7474606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FEYLUD3H
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 37F101A19C9
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:19:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E3FA3601DE;
	Wed,  9 Dec 2026 13:19:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9E8A011ED1661;
	Wed, 09 Dec 2026 14:19:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796822368; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=83iQgXEro+RhXKQPgueUUO+rylOcX5Ru4KUnLLDk3Lw=;
	b=FEYLUD3H68ATywXGofjL2cCRiXL42o7rbk2vL/jtPq8oii6HFzSRbpWh3g37uIvkRLRPuM
	F44ikkUkKeReI8Gczph01esfYUlEQcqBmC3vsL4Lia+8y0/zEB90KhRwJEG5R0Bd793y9b
	HLiGxWfS8ZcgpeDnkgw9Ko6PI+NWuAD7MzJzOgAzHwQp8mCtZ7FzcQXeZAAbT0U6bLW8Z7
	nXx8W54pcVoQhTCzREIOQB5tLHXgV7y4AVitU5jJGm4ZiM5SWrML5wGBrpap84Ai+2uJJ+
	YbuDN9S6TyyLpsWCSLAuKHNBQgqpVgy/vzdLAOy1O5JmsISWt5Fxn4PggFNzTw==
Message-ID: <e2c14d16-15fd-468f-8224-1a87c21c2cda@bootlin.com>
Date: Wed, 9 Dec 2026 14:19:22 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Harry Wentland <harry.wentland@amd.com>,
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261209090712.478143-1-oaroraetimis@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 09/12/2026 à 10:07, Oarora Etimis a écrit :
> drm_vblank_init() registers its drmm release before vkms_modeset_init()
> allocates the CRTCs, so the CRTCs are freed before the vblank timer is
> canceled. An in-flight commit can re-enable a CRTC after
> drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
> then runs on freed memory at the final drm_dev_put().
> 
> Call drm_vblank_init() after vkms_modeset_init().
> 
> Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/vkms_drv.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index 28b99511f186..6b44ad9cecad 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -192,6 +192,10 @@ int vkms_create(struct vkms_config *config)
>   		goto out_devres;
>   	}
>   
> +	ret = vkms_modeset_init(vkms_device);
> +	if (ret)
> +		goto out_devres;
> +
>   	ret = drm_vblank_init(&vkms_device->drm,
>   			      vkms_config_get_num_crtcs(config));
>   	if (ret) {
> @@ -199,10 +203,6 @@ int vkms_create(struct vkms_config *config)
>   		goto out_devres;
>   	}
>   
> -	ret = vkms_modeset_init(vkms_device);
> -	if (ret)
> -		goto out_devres;
> -
>   	vkms_config_register_debugfs(vkms_device);
>   
>   	ret = drm_dev_register(&vkms_device->drm, 0);

