Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287702;
	b=FOWpElLM9D49na323uKZ4IhPWtqJf8hySQx6JrFLscM8FsWlYfiLbeQP5KJ25jskQZ+2
	 L1q06eW4HlR4sZOafUI+9z0+UizAWxAaasv27R/clKtHeGkZl+liBsz7f9VUfE92JUHre
	 hdJIL3fv4YPVZsa3uIYnGLOzfONghTrTPdiX+373VrVoOR+ATCw1AdsTNeMFe3pJqbpFl
	 +HA4MHCuKR9yP5AstuvfMxF2IhOTMHRRlxrDL3P1dodz1hCMoD0sKhk4Hjx8dvjHmP4D5
	 qISUwc/QUIV4uc8cMYeZwltf27G1rD+uDFBMFx5Ncee0Hb329ZlgCsAS1VogeT8iefw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287702;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IkLfL2ASezXPGqVt96K+rKzygrTyq/y5Bn/y49Dh3Kk=;
	b=Y8VhCihHBJMpKk7mtnGXGFOxL5qKdxnlH0tvB3bxGLYLGb8rap1Tmi2FYgqUMFgtwOKk
	 UCv17fCXUPvDmOuBvS/B2tLma02rc2DDMW+J2xq5mmiQc21EafnBIdnWeMr++1Egvq/q6
	 FgQRd14aoaaFPye5W/2GdQa5j2zQLpC2+BfpppgH340TzGhUCy9IqRlcBwF5OwTrDCrmY
	 KfJ5CvztAPFZciIfbfFUphx8rExj8McUF8FqFaj8LSTSinDRT58EDN0VRj5R8aGyC50V8
	 dVzhDJUcF/+SN6n9u2pvcYB3+ZKctqLIvgFuTG4l7Iw+O9se58g1O6pO2q3P9RXD2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="qZq/gWNk";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DF3606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DF3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=qZq/gWNk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:From:Reply-To;
	bh=IkLfL2ASezXPGqVt96K+rKzygrTyq/y5Bn/y49Dh3Kk=; t=1797287701; x=2112647701; 
	b=qZq/gWNkFYtB6BHrMdz3MLKgdbKBmLx4RY9hNAYK6vFK0X+lDo1JWWoqN9ZUR9XvbJLNxpDijAo
	Mvh0HT8ZzLtFWKLR7W7JOpL6KJG3cBeAqgjgKDHDZEtK0/W5uFkJNmqjUlrGZJA6cS6sqtOq1NNIO
	24vnXJTEftMgSgV+SE2zUSHRqD/1bFNCclSZP23DXTJhfNJbmv4HXYHXlGLlLa0wQmPDLHGl3Fvu1
	DmvOAHz1cmKEvJhz7ymkZ1UPrPvyatV2J6tdPEnD0We4d7XRZ0ftG3lT8Z5cx24vVoajkkDVK5PhG
	K9zDNIXYUQuQwAyugS6dxe1stlADPETIgMWA==;
Received: from [179.105.94.163] (helo=prince)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xdEdB-000000065vR-3uLB;
	Mon, 14 Dec 2026 23:34:54 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Frank.Li@oss.nxp.com
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	vkoul@kernel.org,
	imx@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 1/1] drm: use dmaengine API instead of raw function pointers
Date: Mon, 14 Dec 2026 19:32:37 -0300
Message-ID: <179728755179.1164624.2740498315325760488.b4-ty@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
References: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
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


On Fri, 02 Oct 2026 16:06:19 -0400, Frank.Li@oss.nxp.com wrote:
> Replace direct calls through dma_async_tx_descriptor and
> dma_device function pointers with the proper dmaengine API
> wrappers in vc4_dsi and omap_dmm_tiler.
> 
> 

Applied to drm-misc-next, thanks!

[1/1] drm: use dmaengine API instead of raw function pointers
      commit: 6f4d00fc3aba7be2f4dbb8fdbb03b8791844b66b

Best regards,
- Maíra
