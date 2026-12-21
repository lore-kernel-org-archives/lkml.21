Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858349;
	b=Vvqz300LglKgtQ0AZGdyFcOz17Wh/f1HoVYdUXN3XNpfbb6HkkFxKtqvhZP6uSEPK9wo
	 4zjzY4fEVua1qt7mT58NOgL3/4i9ASTZZekihhCjiXMdWMetiShor5+5Pm8canxSqJdHq
	 NK/cxmoLGkf5N3PoCB1yCQHzCGE5fYX7VTrunkNrepsDSulDfVfhr65kYVNajTR0DSjvb
	 Af616CelkdOQwX/FqixtOvwNAN3h+jDjGRoeZI4z5+kY1V1HHMGf9QcB97tvcA64No+U6
	 gV1RYy9lvwAz093eOdyoiysD+advTAW8ZLOLLExUWJrRIkHf2uCIPyw6IyTRnXep24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858349;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=wKmXRB/6A40Izpv4OfliqmEL+0enjRs9sER7wSDm7Xg=;
	b=HnJlp6rSjAQgkX+yNQtEB5Jz/Kp+b+WWDwpdITsWRqAIILIo5PjwQMZOEhLJLtaYC+ul
	 xQUsiNN9zr4Uhw8uDk4MPBKtbav0JPHSDq4Lno0E87XsCCf6syAZmOeR1Bxvq1ryp+5Ed
	 qIsN+wawvalkuDyDQAgoI9OkEcSPmxFjBExA8DnV3hRGEA1qDwJaO844D5+jSAZSY4ezv
	 ROJbR+1ziPolTBVYhkGwbAGzVMOYPoNV56vrU38BM6H1ylasN7f4qpdBXbD/BYm9endyO
	 L/GGu97Op/KVJGekb6mpszXTcXclsE3xFdurv0WOEWJQCJ9WnwqlgnW+hrw8uSldWJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MNPnCm0t;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D4D606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D4D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MNPnCm0t
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 539EEC10B73;
	Mon, 21 Dec 2026 13:06:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0D3CD60360;
	Mon, 21 Dec 2026 13:05:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42C0E103C0FB2;
	Mon, 21 Dec 2026 14:05:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858346; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wKmXRB/6A40Izpv4OfliqmEL+0enjRs9sER7wSDm7Xg=;
	b=MNPnCm0t1xmBouT06MV1NaPSB6DafiqCdhYqXbh8uY81vDn2PqpwXiK7bvKVpJX2dq4xQn
	hqK9Rrq9awKKCpKSkVmJcJDbitW9D6jx85/6BqleW9FLUbmpqLfcFrAw+UonYIc+w31Hyv
	tB0xcl4FC3gzp7+TdHiPbwAdj1oaxFtLLPOWYoQXQLaZvad6NT8pz+kE/BfKLlCzmYMEm2
	k5dIwI3SYsX6vP0nkWuTEmUuaotnczNTn49qYpu89xPN8H/FiA1bllEXvYoDCvCeWyNrI7
	Xct3xUiTmnMQ2dIWE4h52dKszve2WZ7Q2S268sblgHgNafJFeqGRCSAQCyjE5Q==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Phong LE <ple@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Julien Chauveau <chauveau.julien@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
Subject: Re: [PATCH v3 0/4] drm/bridge: ite-it66121: use bulk read, improve
 probe logging
Message-Id: <179785834315.209239.3179504301223727107.b4-ty@b4>
Date: Mon, 21 Dec 2026 14:05:43 +0100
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


On Thu, 10 Dec 2026 22:48:30 +0100, Luca Ceresoli wrote:
> This small series improves it66121_probe() in various ways:
> 
>  * use a bulk read for reading the vendor and device ID registers
>  * log errors in ID reading and matching instead of failing silently
>  * on successful probe be quiet on !DEBUG, more informative on DEBUG
> 
> Note there is a separate series fixing probing on the BeagleBone Black
> rev.D [0]. That is orthogonal and they overall improve probing of this
> chip.
> 
> [...]

Applied, thanks!

[1/4] drm/bridge: ite-it66121: check for read errors reading IDs
      commit: e8ba66fbfb8c25935b7635f2065e5d21690e3116
[2/4] drm/bridge: ite-it66121: simplify getting the chip IDs
      commit: 9b394c4d72ba06ecb23cf3c47b91b3f7a73cd676
[3/4] drm/bridge: ite-it66121: log an error if the IDs do not match
      commit: 4e425e2fdce87f3e573fdbc3c407c7fb135913b5
[4/4] drm/bridge: ite-it66121: make successful probe quiet
      commit: 69c77d089100a3016a24a3c58e3ec6accc5f5ba1

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


