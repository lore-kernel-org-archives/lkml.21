Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145870;
	b=quUNg83vpfiACbtUl3nksG0SBisFskTRqrms/S5Coim4Q25cZ/iAkFM+Fzz2hph7QYYv
	 pueryXvzYHKzmHwxFpbfB7f5xrYUbk2d50D5jPJsSv3aLNJ/kd3R2aCSh7/tPsnqx6ZKw
	 RPyQIhMGqPGGTSZjRPGYJm4ruYZ62gjtw7X38iiRu+fd3/EUyRxlp5x64tKIZ3POM/QRa
	 8Er4YNfrekm5EhIVOz7lA6FYgXEminA77WPx/7Z7BVwiuGJnrnmJag3PpvAsIZJECh0tm
	 96wZKbNnCbKetO4ZhnoA4M3Zlosx40ISs/BqUQseJod101f779t5yKEYGWaS29Zu5HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145870;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=2lTTW55AZwn5qzO48m5Oxv4ocH+tJyqKNFzvLa66Twg=;
	b=gVqf781vIXYqkY6+i9aLENQrLc1VKqT9n8qlRZ00h9eZOXW6shVeEIhHSyAKv2z2Ff9Q
	 gvvZweqGbVa9umkDtFEtyR7dQGNqictwIgf5I0fCoksyQzXAOfv09kZuqg5RkPv1Z+mCB
	 h6U7+Spw9lOVg1CHqCnPN3EWGS5MljuoOe79hD6PcTBbQ2Xr7c7X3HxH1/5cAW+nF6t0H
	 8DT7HLYJpfZnkaEfQVq+ccs6uucFrYZAGTBdJJdckGYjgvjJlq+3XhHxpGGRf0JKhU1aA
	 R+oa28KmaFCwSCpy4XN3WURdYNX2NRaSMOpjNKqTpvFLxCngFgnzcrtHa1VmNGPn3Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tWlJmAC0;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7F6606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tWlJmAC0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id ED6274E4181E;
	Tue,  1 Dec 2026 17:24:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BE38F607FC;
	Tue,  1 Dec 2026 17:24:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 89CBE11EA27B9;
	Tue, 01 Dec 2026 18:24:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796145859; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2lTTW55AZwn5qzO48m5Oxv4ocH+tJyqKNFzvLa66Twg=;
	b=tWlJmAC0zNgxb2O/OBZt21OCjr0goOQmWRnI8VTtaVCqdaLycESs7GWLi/eBD6siDjt0Fx
	p1tFv78EguL356CsaN5HTVwBLKDl693TS79AVfBHJEOhEtIqwxV1r5PeGMgWXk0ELT2/8p
	sGnqwspQq8EUqIL9hZK4uQ4TRnjt5xCfUVGDA/W5EiGPko1F/n2iRISafw1Qq21iGozdIC
	irmb4vmcxgnfpjez4b2el/HJbMrtWkpHgJVqEdwRoWf8VBtrmPuUNErkBiOc0c/ci+F9nC
	FSw4qIt6oRipFCUys335zMfpCobFzTUXIsrwWxlVsRruVagXdC0ReyYIHEQ4VA==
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
Date: Tue, 01 Dec 2026 18:24:05 +0100
Message-Id: <DN9KKAHI2OOA.3U08E3R4PJ4UW@bootlin.com>
To: "Damon Ding" <damon.ding@rock-chips.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Heiko Stuebner"
 <heiko@sntech.de>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v1] drm/bridge: analogix_dp: Drop the redundant
 plat_data NULL checks
Cc: "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Marek Szyprowski"
 <m.szyprowski@samsung.com>, "Sebastian Reichel"
 <sebastian.reichel@collabora.com>, "Sandy Huang" <hjc@rock-chips.com>,
 "Chaoyi Chen" <chaoyi.chen@rock-chips.com>, "Andy Yan" <andyshrk@163.com>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <linux-rockchip@lists.infradead.org>, "kernel test robot" <lkp@intel.com>,
 "Dan Carpenter" <error27@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261130094346.1776736-1-damon.ding@rock-chips.com>
In-Reply-To: <20261130094346.1776736-1-damon.ding@rock-chips.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon Nov 30, 2026 at 10:43 AM CET, Damon Ding wrote:
> The &analogix_dp_device.plat_data is always set by analogix_dp_probe(),
> which rejects a NULL pointer, and both platform drivers pass a pointer
> to an embedded struct member. The checks are therefore redundant.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Reported-by: Dan Carpenter <error27@gmail.com>
> Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
