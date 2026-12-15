Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356561;
	b=xbSF8TAjimlilv2ugfHe4isGp+jsjAtNba0U7ziHLmOHGn+acjVj1GTNWrP++IJIYXuR
	 w2QBJfKmQwsWvkAD0nEOdRSds2DIjAX4z7lA/RW6M+f03b91rxkmtYSxuI/w+rIwiRpsY
	 C/nVwWGneHrOUlMP6dLMpGnBkX7ItzfTdc48JecmHcbF+Ly6kqGFfVDbD5ZNUw2cYR6mu
	 2w7M01MqQW8k2dFgfa1rwmakOfJFE957VGvNCRo1yMxZGgowsftP/UeqrfYrXQzHXiy6r
	 IEK8XrA47+JKNB3Glezi9btO9HeEAxU9qEW0dlNLiBGrZn6ilzzfQUP9Dg4tkiI8CPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356561;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=wsxvpPPgxg0F78lTnVNeXfr1XFo/VWeSPIyGftmlEzA=;
	b=v3/dOcHzKN/caJYTOJN0jfNfBbXQo4MSyV3EZTOd4KpWghfu+1jEUOSViUTcAHdtIPYm
	 aD2M+JS9lGOUgltjPrUxI1/tSKvFfF2xjmSOpUUj3FbL9uYlFiHuUuC0WrZW8EYf08cPS
	 10gWd5Rg77A4bFk1bsC6SlVNt0kwWmok8QgNhN16qzhhD93uHWyEriSpn4/QeliFlsCvn
	 xsAc0eU+eJ0/MLCvQq7/uBbFVQBreAeNisC9vh+JpauZ0DrSmR61fdco9GPbtwieMk7C4
	 1/7FuuJolBw/Io+blwyJBBVXPBCr/OwVdM5P1VyXNo/CGJ3cdcnxXJ0nFKc5P8FrgCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MTRmRORi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D11606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D11606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MTRmRORi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CD086C08CBF;
	Tue, 15 Dec 2026 17:42:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E23BD60498;
	Tue, 15 Dec 2026 17:42:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A5E3103C14C7;
	Tue, 15 Dec 2026 18:42:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797356551; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wsxvpPPgxg0F78lTnVNeXfr1XFo/VWeSPIyGftmlEzA=;
	b=MTRmRORizcikacphz3yhSzShcHCEOP8Av4S0lMXe9ABrwvfGOpjqQHJ+S3l16ma6ho5E+4
	PlQo5Vw/C94Ysoe3sMhVN0mhiYbR5p8jJVnvvHOJKL7CJ+pMn5CoMhUXiHn/KvWIMjVJnu
	drOmiZFV+t9wNHPWqGBINBOU3iw8fOxSSpMo/18lltmPvNyIHZM3TMzlEdZ1xSQCYdAf6/
	0YwREdE7f2fvs3bgJ0sQAUAGfngj4x2iFKJt9q3YA/WFXtelU3JnRvmdXNdFx2/zV9bEeV
	aUWPqvxy5CuRzKs78l+LPpMYffgz2HrfoMF6xx5gtF09+nmwW65bHefyrs57iw==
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
Date: Tue, 15 Dec 2026 18:42:19 +0100
Message-Id: <DNLHPVJY2A5F.1E5YNZ8Q504KF@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 16/32] drm/probe-helper: add per-connector polling
 enable/disable
Cc: <dri-devel@lists.freedesktop.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 "Andrzej Hajda" <andrzej.hajda@intel.com>, "David Airlie"
 <airlied@gmail.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Douglas Anderson"
 <dianders@chromium.org>, "Fabio Estevam" <festevam@gmail.com>, "Frank Li"
 <Frank.Li@nxp.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>, "Ian Ray"
 <ian.ray@gehealthcare.com>, "Inki Dae" <inki.dae@samsung.com>, "Jagan Teki"
 <jagan@amarulasolutions.com>, "Javier Martinez Canillas"
 <javierm@redhat.com>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Jessica
 Zhang" <jesszhan0024@gmail.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Marek Szyprowski"
 <m.szyprowski@samsung.com>, "Marek Vasut" <marex@denx.de>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Pengutronix Kernel Team"
 <kernel@pengutronix.de>, "Robert Foss" <rfoss@kernel.org>, "Sascha Hauer"
 <s.hauer@pengutronix.de>, "Simona Vetter" <simona@ffwll.ch>, "Stefan Agner"
 <stefan@agner.ch>, "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 "Thomas Zimmermann" <tzimmermann@suse.de>
To: "Maxime Ripard" <mripard@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-16-822722850492@bootlin.com>
 <7aba37598d4850a088d008768f78ae46@kernel.org>
In-Reply-To: <7aba37598d4850a088d008768f78ae46@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hi Maxime,

On Tue Dec 1, 2026 at 11:32 AM CET, Maxime Ripard wrote:
> On Wed, 25 Nov 2026 18:50:29 +0100, Luca Ceresoli wrote:
>> With the upcoming DRM bridge hotplug support, drm_connectors will be add=
ed
>> and removed at any time after initial card probing.
>>
>> This means the existing calls to drm_kms_helper_poll_init() at probe tim=
e
>> will not enable HPD on connectors added later on (and potentially not st=
art
>>
>> [ ... ]
>
> Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks! Sadly I'll have to drop your A-by in v5: fixing the nasty issues
reported by sashiko required a relevant rework of this patch, adding flags
and reworking existing functions to avoid enable/disable_hpd imbalance and
potential spurious polls on disabled connectors.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
