Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530583;
	b=l2W+pL3Q78PBaDG2KifWiJsP+1aZkUdnfgY2Pri9cOKrsNyOKlkBnTwU7Onk8Z1dmwcW
	 UGUSYsTMnHRdQpZVDF31vV5Hffpi/ZKoCINK6AUgE7MtHpncIR/OzIc/OHmlcntLDf4gn
	 KUn2kUpaF0vcDYWAJNG23AShoNXXgBNJHJBWwsI+dTK1DPemqEVknuQm+jOxjJcb6CKZR
	 iA73cwmPk9+CRuT81RrZLQqpd1agLj5X4jFmi9nXLZ8/FiYh8Yvi1dYr8ho8NEs2dRMuP
	 lu6s8UqZeFT6K7kcZ+2bFZ7rFPoYQYljVKl/hkuoj+cFMmDRLJcrYdOUoCeGGEgzsbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530583;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=dfbuqvHAwrig2yPwH8cLZsL5TwEDy6RUiq4bON8hrFE=;
	b=3L1RY3brKCZGoh1BrOrbR6fdM+o593vC8F18Dl26/JqsAUOW9lgq4SxIqmNH7BSJ5GzL
	 cgOJZqtUoRESz8gkGq2oWRLtFkd0TK8e3Fa5n1yfLJpkv1NgCZ2naXM9dDWU1J5GRZDb5
	 AAnmQ0v3w9m9+bXigz/T3M7hwrbdfM67NpPecwCCdKrqPUwBSuzqLSOJhR277V7MB0xzO
	 7hZyNwG0PsOVuF9miBCE6bgCFb6OSCdVtbe/u2JhtDnCK3YljTGRPYfv7a6/JbZhPDDEE
	 6A4JbVRhmuI0y+KXayMfLIrqPSL+v35h8gWNloUtcPTkzpdms556PNspc55lT0EIuJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GMlZFme2;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67EE606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GMlZFme2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5B0884E419FA;
	Thu, 17 Dec 2026 18:03:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 312C560439;
	Thu, 17 Dec 2026 18:03:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 66D47103C125F;
	Thu, 17 Dec 2026 19:02:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530576; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dfbuqvHAwrig2yPwH8cLZsL5TwEDy6RUiq4bON8hrFE=;
	b=GMlZFme2ELToF0AoWO+1zKmP46Y0uLuUU4Z/tgT0oz/6dGKRznc0epigmBeACrSxck9Mwt
	G25UwzH0IxafJMekzpwS2cSTyOuwKyTFxnXvkI+at6jXaxvGtRf5noPNT38MJzX2Fo4TRo
	NvueC+7OicNJoHEP4+3dMBOUvKSrkXPBqepouH0ywP6ETX/wFObtqH/SggzdhqAx/7cjnX
	ULxqOdDYxNLXytxOQGA+k0nt3j++n/UsVjloJxqFu9MDmt0lZzyQDRJ7bJD8ObLXVpYqZf
	0qeDYUeubdh1qxqPXb02GXLXM1OS4p+V8mhK0bUcEXLT1XQMHDaJ8n4UzKSpnw==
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
Subject: Re: [PATCH v3 04/24] drm/tests: connector: Convert to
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
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-4-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-4-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056170.816964.7356774326886306110.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:37 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> Switch tests over to the new drmm_connector_hdmi_init() signature, where
> the vendor, product, supported_formats and max_bpc values previously
> passed as arguments are now provided through struct
> drm_connector_hdmi_funcs.
> 
> As a consequence, the tests exercising those values can no longer share
> the static dummy_hdmi_funcs and need a modified copy of their own.
> Since the connector retains a pointer to it, such a copy must not be
> placed on the stack, which is gone by the time the DRM-managed actions
> release the connector.  Keep it in struct drm_connector_init_priv
> instead: it embeds the DRM device and is only freed via
> managed.final_kfree, i.e. once drm_dev_release() has run all DRM-managed
> actions.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

