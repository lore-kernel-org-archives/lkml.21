Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530614;
	b=iTiQZlCmcmlpw4Oek2V+otmqfPcJCFNd4VaphK966cpEEUeaNyjyKcjnyF/W/8SYLjrk
	 AQKgNw9S1niLkdFySHO3nQcbP7FqyS0LyJHYrN2uLshgwmWeKEh0/hLpf8lX6P61lNxuQ
	 DgaUFQlent+J1UkkBQrW/vKaE+ZzI6zTFDqejQRQOG03sBXZH0atKuqwLRYb6mmnrnca3
	 7T9Y6HdWoY8dHeU/KEzyp0E0aVyA82kSlsuHeWYhwZwqoAIJ6w3btwB68pOBR9iKXkeaA
	 2/g7lhf/9E69yJq70SGUYpR/iLRYgztMvHOwUtom+AU0jGTu2Cs3EiSDSZaSECATQQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530614;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=7P1OxhlmFGvZRMt2/2KDlBf2KYLOI3GulI+U5Iv9YzU=;
	b=NdZvogK0tST3Z4mY/VMi7R1JChKOaXiRIftdenXlIhtulysil3FVtivxbEGPDGH7PDSm
	 ZpKG30ZhJoj3tD4kAw5hPTGFvZgHkQ7tuT+dIIGgyVRDlCsFNDAql/Q3dagxo2T4pjb+n
	 OMT3s49HMriznMUSkoxh41WyDHBwtAJlDhMNLVw+kHYiTKrWE8gLYivDg0p8m9Ailiv+x
	 /WuMwaWcEzmMlsnmF3+hmZPMbJUunRQmJE3HtVWj4AvLbAnHfSuWEJfAM76RQ4hy+zsrp
	 3Yxbub1RSowRdkUqswm9XxHeQSjI9GX1pqKrktbkZpOX5frurWWKBPyFoDxfDyuPHaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ot1d5ydf;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0AC606A6B9
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0AC606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ot1d5ydf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AB8AB1A1B0F;
	Thu, 17 Dec 2026 18:03:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B7AC60439;
	Thu, 17 Dec 2026 18:03:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 32BB0103C1285;
	Thu, 17 Dec 2026 19:03:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530611; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7P1OxhlmFGvZRMt2/2KDlBf2KYLOI3GulI+U5Iv9YzU=;
	b=Ot1d5ydfOVOGFXfUDE0AeNiqJkaH/Gf4Nh3fxTI8+sfMd8SHDMjg+pQOSxuNUe9N7nmaw3
	5GcfOuKAfuEUQCMvjkF5YQ+oz+4Q9Dxua1spQJmNKhR5QuSFQpsBYU/uZcTaMlqbjo6g5j
	H7lxDzeo9EbbQ0SWKuPuCdc6X18pccqd0H+01Id7AETTdlKFiUqhDj0xJDocbaO56zRc59
	ZkOC1EtBR/sAbYG5pFd9CRJcrlG+rB0q8sCBAnhI2XLsqQ5HK7fciOQKCeqiIUJiiGAXNG
	IStrr5XDxZrlyY7wBXG1UjcFwDuWNdqT/OTg0iVsPkedxInUT6yn0BnFG3yVxQ==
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
Subject: Re: [PATCH v3 11/24] drm/connector: Fix comment in
 drmm_connector_hdmi_init()
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-11-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-11-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056176.816964.2875101421285055443.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:44 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> The comment related to the computation of maximum TMDS character rate
> refers to a non-existent caps->max_tmds_char_rate, a left-over from the
> early stages of development.
> 
> Update the statement to reference hdmi_funcs->supported_tmds_char_rate.
> While at it, replace the incorrect "determinate" with "determine" in the
> same comment block.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

