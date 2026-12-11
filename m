Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999487;
	b=VS0fT5fHyCW8BtYvMc7WYkNWw9ITPzkzP15/TnME2g6nbawd7XSnywL9zHBP7sWpwmTu
	 h87x8ev83hY3fqtjSmV6bUJXdFE0FREaUqxupnIlZJ9lRk6qPMpWNbRLb2hdf4FPgqy50
	 olAaIV2w/X5Ujy0kk0anIS+LP+qKKofJErdTeNBzi+W0nvcWr15YQkO8ibMxBpNtNmUWi
	 yRno3+OW8Ln2vBXRPMHLZYe3/5m/XRtR6q/Pz2V3Za7r59T23uz2GFjrUq+SXwgK24w+/
	 nugah5h83mQi+MCA5nGjlPMgg47Bv18vagBCtRnvSs3cxl3fHxzw+KKu09gpQAQHwGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999487;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=PM4iIP08VPPuc4BcHXInofd3DuSJ2QL//fcS3u5gD5E=;
	b=zR4o5+UqCLxkbFdMkiEJejUu9f22A1mwVzAVORZvxUC+H3Smllz6j3v18Fxp5kqfwn9C
	 0xCRZyn7JMRB0TpQxwkPpQ1LNN1KECeB0MezMzyblwNqfrfrU4lUHhJmtUmpAWbO5oT9z
	 um5D5IiUxPFfDBntI5TP2yko7z9nM6ufqyGHg9OLo5qmXoc/zz65BxC9ZAY7xOL40cJtp
	 wD0Aw8KRyy1AqW5T0PQ7gOgKK3nf8O6uTVhEw7Ij7LQ39hONDrjJ/ETzryryfDHwu1V+W
	 Pz3zbO42day4rjwdNI6QqP9juaePNe6FIgDK4dQjZVPF9Zrt9qoKVZvBWNrh1Og6gMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="GNG4L9/Y";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFAA606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFAA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GNG4L9/Y
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E1887C000A4;
	Fri, 11 Dec 2026 14:31:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7BCAE60223;
	Fri, 11 Dec 2026 14:31:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 27F0411ED0B09;
	Fri, 11 Dec 2026 15:30:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796999471; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PM4iIP08VPPuc4BcHXInofd3DuSJ2QL//fcS3u5gD5E=;
	b=GNG4L9/Y71tB9KI74EzZJS5K1QE1d5aN5AGDvqsHjRdBsJpitcxBEU7rM6lvDa4aG1Unj8
	1CqgdLZxYEy0Yez+ynHeGbCKLlIJ+t+JstuezOchltczQcIDObZDOmgV991GbpTLtMzova
	zXrBULrxEHYX5QFwsYFH5xYY14TdjT1N7RY2SZNCn39DuECUWZU/8pFHMUaN0td+IkuvSZ
	oyZzHkx++aun+bEOfmEbME4jeRPePrinteIuTpG+svzPjAjA/Zv93sI5iTod1nq/sslXoT
	jbldR2lfJrWupid20jzlY+wtPI8oyo5i2aPoLZSljYhLGnmrhrUGJtJabtHgRQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:30:56 +0100
Message-Id: <DNHZ55MGHEJT.63GMUGXRKY9H@bootlin.com>
Subject: Re: [PATCH v11 68/74] drm/connector: Remove
 drmm_connector_hdmi_ini2()
Cc: <kernel@collabora.com>, <linux-kernel@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-sunxi@lists.linux.dev>, <linux-rockchip@lists.infradead.org>,
 <linux-fbdev@vger.kernel.org>, "Diederik de Haas" <diederik@cknow-tech.com>
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Dave
 Stevenson" <dave.stevenson@raspberrypi.com>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Chen-Yu Tsai" <wens@kernel.org>,
 "Samuel Holland" <samuel@sholland.org>, =?utf-8?q?Ma=C3=ADra_Canal?=
 <mcanal@igalia.com>, "Raspberry Pi Kernel Maintenance"
 <kernel-list@raspberrypi.com>, "Raphael Gallais-Pou"
 <rgallaispou@gmail.com>, "Sandy Huang" <hjc@rock-chips.com>,
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, "Andy Yan"
 <andy.yan@rock-chips.com>, "Algea Cao" <algea.cao@rock-chips.com>, "Daniel
 Stone" <daniels@collabora.com>, "Liu Ying" <victor.liu@nxp.com>, "Phong LE"
 <ple@baylibre.com>, "Helge Deller" <deller@gmx.de>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com>
 <20260901-dw-hdmi-qp-scramb-v11-68-bc12954a0688@collabora.com>
In-Reply-To: <20260901-dw-hdmi-qp-scramb-v11-68-bc12954a0688@collabora.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Cristian,

On Tue Sep 1, 2026 at 8:51 PM CEST, Cristian Ciocaltea wrote:
> All callers have been converted to the new drmm_connector_hdmi_init()
> signature.  Remove the transitional drmm_connector_hdmi_ini2() function,
> its declaration, its EXPORT_SYMBOL() and its kernel-doc.
>
> Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPC-T6 LTS, R=
ock 5B
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

Any news about removing the old drmm_connector_hdmi_ini2()?

As of current drm-misc-next it is used only by tests, so I guess the test
need to be converted to the new _init() API first. After all, testing a
function that is unused outside of testing is pretty useless, isn't it? :)

So I was wondering whether you have a specific series to do that.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
