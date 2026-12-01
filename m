Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114865;
	b=UUsr1/KrAYfYBaXf6aJkdQn1UX2eRQQAqoXE98pLk8flsGi0gg7tcz90yZsh0ZuENGAi
	 FpO8cXVCsIgTTPoi4LHi1XS8Poovl4Duemfgz5Fc3+xjanM5DhDDd9xLsO8emhO47n0OM
	 agC7+sLNQL/MW185wr6GQjeOdUO1olacCwX3+MkSCGqyLTgMFlK3FN3CndIWpPzwPWNJF
	 viWKMWOctCnSAXYILl4vocd51aYlPC2NcFvY3oEjJicqf/AfiX3tZD+81HKXOvyRrWiCT
	 zvWKFj8DL7dH5ShPxHlaX+pHVYVNQ92O1Bg53uoJ3DNOswmjA0eps6645ju13G8bK3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114865;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=iuoJrxWV+CBdx3CgYvdw5jnn9RzfuQaubzWTpeg5g2k=;
	b=WmsnyG5qS5rSjPX/HgpJM5AZ96b6RVhn+ywjR/oVqMq6hJuhNrMnciixiZWTBMbqsqKC
	 Xce3YdP+SQYP3IiCobBPckmZZk7vsAET1xi55WigHKeNrGy3simKMoMvMS5x2QbOJC7C2
	 P4eXTLoG6kJh99LHJURi/IbBaFwTTHRGqRahiT9YCC86pWd5dAxrciLdP1GQ6eDsYh/FA
	 QSCwD8cFUowyb+EenUJ+j/qxy6pyuRCIfHyWYTnxVPqvg4hANuQYH1BWZjaKN6aK+5+Fv
	 wdwWiK9CJBX6h0DHfEh0b2uALxZ96JQUPg/qLAB8fp4LHjoi2+zE95wXMzZJeUh4SCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FUqduJ58;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78217606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78217606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FUqduJ58
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7185A4E41750;
	Tue,  1 Dec 2026 08:47:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 33839603CB;
	Tue,  1 Dec 2026 08:47:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4681C11EA02C7;
	Tue, 01 Dec 2026 09:47:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796114860; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=iuoJrxWV+CBdx3CgYvdw5jnn9RzfuQaubzWTpeg5g2k=;
	b=FUqduJ58Lif4cqoDsepK0Nm7xj9tO8WDqNRl1RFH0N7IgvMv8JYU2yAbyAICWyV0DtMOOX
	t2Nkke1QJIBylHhgLFcpEMg3E69tc5hJUFM29FPM9VfUq/ZvSQJyiFjqLUecVO/MGGbS/R
	VC8JLaIhlbFgI82lKWcFhHxH5qSCCq0S4ICL9CrClhqRUcQ0J9eXGVa+YGbnV8NujkRltL
	zOrLBd59lbO47NeU2Cb6XJhOoVp/aLadMpYYDyKMg+gdF++kBiSzF4DG0Hdikf3uQUnoMW
	BNDlJg4vcJulXlloIriPtnPbPUH90PuBR20a0Og7faM+UKTCkwfTsk5xeFjNWg==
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
Subject: Re: [PATCH v6 1/3] drm/komeda: Use drmm_mode_config_init()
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
In-Reply-To: <20261201032435.969586-2-Luo.Liu@cixtech.com>
References: <20261201032435.969586-1-Luo.Liu@cixtech.com>
 <20261201032435.969586-2-Luo.Liu@cixtech.com>
Date: Tue, 01 Dec 2026 09:47:27 +0100
Message-Id: <179611484743.647574.1178121810594387759.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 01 Dec 2026 11:24:33 +0800, Luo Liu <Luo.Liu@cixtech.com> wrote:
> A later change converts komeda to the bridge connector. The connector
> created by drm_bridge_connector_init() is allocated with
> drmm_connector_init() and has no ->destroy hook, so the explicit
> drm_mode_config_cleanup() would drop its last reference and make
> drm_connector_free() call a NULL ->destroy on the komeda_kms_attach()
> error paths and on unbind.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

