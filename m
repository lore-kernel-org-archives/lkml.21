Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959765;
	b=bQ/7tFOoC8ablpNpkmNno10MNwRYAD1jpOJJZtRdCNddkWF8nH3NHzEt+OoZI/0kBgbL
	 QRDYPDetxP2mULQjz7Zok+HASnl5C7wXahTRWNpfHXBABBc7gup+mrtGeu0jbdy+jt4eh
	 69lyjTVZQJozeyaZpwL6oeAV7+cnU5dx88KH74tc60dfoftpDcSfBzFlg7uxDGsZYIxYU
	 PFSsuOGwFHWJQR1LhS8Ch+wBlUgAlb26fOymWRfPWYFPxk5ap1RCyYvr/n5zciHmBSIgu
	 JjkABWwbiVMO7Uekzy2p19dXBx9nST4olRG4vZqzRDO/GPuOYSpHy/cNA51h5JYC+sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959765;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=AlJcctML5dX7CXzJvDN2DsPXgjGwwtpekmQnwiPFRYc=;
	b=274tJH/liLA4O2SwpAI12NH1y9eF3gpY3Jd3BDQa28T4lMUfJbmcE0eQkYjr0Eb6nESL
	 3cy6F56QeGaMwdG/psYxCePpYxw9y+m4l9fhlobYW6jny1oHtxr4IqvlhnV/MPYa5lDL2
	 HHyNvotucPyPIuUdDPGg0oqHUYT7vn6q48BFWy985nLpEaTr+XAn5sRP68lGGcqtcm0uo
	 8lZqbe5SlDP1Q+Yf66pvAQinP2/7qUT+pbvALemZNIeY8I09xiCdJVCwr7b3O11fzCo/7
	 mS3agsaPzvYDPdlMJBfmcLofigss5zAdspPzVi2zrrG/923EJ6O37ecoTkH25TvKLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MTj+0MdZ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDC6606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MTj+0MdZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1FFB2C072B7;
	Tue, 22 Dec 2026 17:16:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5B6A602E5;
	Tue, 22 Dec 2026 17:16:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0FE6C103C1595;
	Tue, 22 Dec 2026 18:15:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797959755; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AlJcctML5dX7CXzJvDN2DsPXgjGwwtpekmQnwiPFRYc=;
	b=MTj+0MdZmiKT3ouGLj5O9UL2/zYJQgL+swjbBgQoJtVubGfkE1uPuPSec1rAZd+AYtg+9w
	3S6Ljjk2rVRG43vnRyALWEiwRV1WPPsQzjMbXiWS/2lETBKbGe4cFlqUpkngGPHsUs7dzw
	If8dYhgyoX61Fcj/ksCbnlNskdxZ0ewVlje+8/kg9arfek+UZNaLyC0mCFuZ5uIyxZw0wO
	8xNcHl37SwoZ7Bnymhtnvz5o2YsXQD1BNvqPpsid2Vyg+terk2HZ9StXyevrRax/Z2VRHX
	MNsSH0lKReigRD6lHpjuYbTpvIji07kbuHBvktaWJ9aVcJ80V+5TRfHbNLSh7w==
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
Subject: Re: [PATCH 1/3] drm/bridge: inno-hdmi: fix swapped HSYNC and VSYNC
 polarity
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Yakir Yang <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maud Spierings <maud_spierings@murena.io>, 
 Byron Stanoszek <gandalf@winds.org>, Dominique Belhachemi <db@domibel.de>, 
 Owen O'Hehir <oo.hehir@gmail.com>
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-1-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
 <CGME20261127161906eucas1p10d26e6dbbfd4a93fe8976cedfc8c1267@eucas1p1.samsung.com>
 <20261127-inno-hdmi-ddc-of-node-v1-1-465622e1b7ad@samsung.com>
Date: Tue, 22 Dec 2026 18:15:35 +0100
Message-Id: <179795973567.362218.11546629216929335478.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 27 Nov 2026 17:18:59 +0100, Michal Wilczynski <m.wilczynski@samsung.com> wrote:
> v_HSYNC_POLARITY() and v_VSYNC_POLARITY() write the wrong bits: the
> hardware puts HSYNC in bit 2 and VSYNC in bit 3, the macros do the
> opposite. Most CEA modes drive both syncs with the same polarity so it
> goes unnoticed; it only shows up on modes where the two differ.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

