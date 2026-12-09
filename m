Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822910;
	b=NWW5PV+llGqibMVrUaUaUvvaN6Y2iArzJGIUYBV+NadPWFh2C2coyGMyjzwTKA+ojIzF
	 ofmtnhpaosq2y4Yc/Cb9cbUKkIygfsHzrcypg9lk/RIOrIxEPqpVFo7irW18Dr7/pHs53
	 wK/41woCZDkcUtVBobuEy1pxV6Fnnis88ENRmn+t5hDxzocsvLMKk8/uJnjhL6p3w0wsL
	 GRi2zVDjA+e++3uaJJFNZ4AN6+HMUxMJ5OvnBIo6yf6AkHtENURUlhBMn9+kwPEa9jO5c
	 Lw/9YQhyN6deWZaVEKCjfMYwLUSZmdLcK3JpFEzKAdbre2fdMEW9+SA7yF1gTWEguXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822910;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=U25yEiNij0lfuhVglGKeJZXWJpcRypzb0piOWdpKaxQ=;
	b=hoEUUV2cJbYHB3mZ1p9A2iIZhmGVHmJX74GiJa6FNMy9izZJydMXwmTgk/SReaNJXOjY
	 +h3DKkmlzEI4ylkIpfnDlDygXxf7/UwNwL/GI3klqYq89tfhY/6I+9cIWU1Tj6PCKgeP0
	 hvb2wgJBOUlNFfIqMsr5FzCYZZFKls8xJOUnHbkhCeWXjIZjG7vDZaTLl1wB5tq3KPHSM
	 pPiTxzszbJq7s9DyVrP+dxjDVeX9o1uZYcxX/T3XlWnDXM47wK8JkTFDSYHlP0OOCGrWf
	 3E+GjJNeciMlzYhqLrhbEB3jbxeFzhXiqhi4DdXmRciApCUjPNUREW51k2zWiOjEEgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KA7SLxQR;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CED2606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CED2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KA7SLxQR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 433E6C08CA0;
	Wed,  9 Dec 2026 13:28:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1634B601DE;
	Wed,  9 Dec 2026 13:28:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5827C11ED1754;
	Wed, 09 Dec 2026 14:28:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796822902; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=U25yEiNij0lfuhVglGKeJZXWJpcRypzb0piOWdpKaxQ=;
	b=KA7SLxQR6xqccWAFe4vHXT5Y8Imh92iDq5eld63poVaX1QTb0vyekdE1iRwbi0MFXch9lJ
	99ACUwg6pI5AkwvT5A2fpLGUebGfBShMZpKff7VMGvweRcYTayoKaWU9tdrk/s6xb8Tezq
	94Pu6H5U2IYsL9+vFJt+TIiAkHbddVBTUXdM1fwp8MFxRvDId5kovG/8bg0QcJQY5eAg58
	/pzgwb29EhqJZuMM2/iBWkp7OvXLfXKCkyuNQPTkgenY/hPXBccMty6+3XptWKoO8hKFWo
	1yU2stQysxnfwnp9MK7FbHBTYJ9gcg5+6R+s9Dv8uO0eFg+PSzPoj7YNBj5Scg==
From: Louis Chauvet <louis.chauvet@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209090712.478143-1-oaroraetimis@gmail.com>
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
Message-Id: <179682289807.2752957.14542667601623158033.b4-ty@b4>
Date: Wed, 09 Dec 2026 14:28:18 +0100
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
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3


On Wed, 09 Dec 2026 10:07:11 +0100, Oarora Etimis wrote:
> drm_vblank_init() registers its drmm release before vkms_modeset_init()
> allocates the CRTCs, so the CRTCs are freed before the vblank timer is
> canceled. An in-flight commit can re-enable a CRTC after
> drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
> then runs on freed memory at the final drm_dev_put().
> 
> Call drm_vblank_init() after vkms_modeset_init().
> 
> [...]

Applied, thanks!

[1/1] drm/vkms: init vblank after modeset
      commit: 45fbe4a3df446c5beebba91b5c4cd2c377e8c7ed

Best regards,
-- 
Louis Chauvet <louis.chauvet@bootlin.com>

