Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619112;
	b=ZX/osKyS4GC0aim+qr9FA++LSZQwXiYVOMe3dPt4SUJx+ezNEL6ETr5srQkV7Kc20s/n
	 O4V0PWvzNDIwfOqLE62GDRMROBxcCTQ1v2aygX2rHz0hBMwdfqKw3xWCaG1gGDAz577Lb
	 /5K5Tbce1Tt8j4fRNcMlE1FjfPOWEQtm0ByDuu+P68p/CKjPlMgn75Plxr6BSpbYTH8i3
	 5V5V6n00ezZEschY/TdaasgTNppoHUPUQ4/17qQke+UowGd84rTplkeGhwrt/WlSs+AcH
	 1fLtPdDiYXgvbZaLMLOYJqci1QPa9iv7rHn9mF2iZKcHxNhuiggy0GpppBfIIFEsTMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619112;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Gfc2XC5EsMV+nNecLxUAcUnZhdZRFe3aKlN5uPtOqAE=;
	b=FLmKXx1AlszcYjAF2f3CO6HHMciHSn/Do7z6Xgr2tXwX18kpZBJxSznYmxM2CrQ4BPrW
	 XCr85QvEqJKmO4owtuuY5/K8EWCk2LrwArfyR03ljBbIDa5A31sb/afK/prmXLNK2z1FA
	 X5EE28fTOuuRcM27m3E2JOiGmcE2hTWU863AX944dqzy3uxVdK8d4YMyjbaYrugn5mFuf
	 6ND7rKBOh11CTGl0x8VGe3ZzwO3qBSoXRDHpDLPuejqeiHFUpa6R9oB4PpCXhdc3IZx1E
	 1i1XyiPxeVVxck0fuDN6xpJ7BFkNEdvNrkyLaM8sA862GZOI5e5tse1WSt2QuJLWojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UBIzNlcI;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C142606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C142606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UBIzNlcI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 01F761A1C8D;
	Wed, 30 Dec 2026 08:25:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B6623604C9;
	Wed, 30 Dec 2026 08:25:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 399C211550051;
	Wed, 30 Dec 2026 09:24:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798619101; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Gfc2XC5EsMV+nNecLxUAcUnZhdZRFe3aKlN5uPtOqAE=;
	b=UBIzNlcIVSR/kdqWD04mw0y++LUyXoZfLpKCwyjT7I9MhZz+4Lqyk7CzrF/5usK4hUllOM
	3bSBGAz+3jYd0tIUY2bi0w4SxLM8tobKCgbiRcCJ4mmzNh+APXoBPtlTGUBjszjGkmcmzY
	OGvyUnW3gBT1Q7MgTOBglPNue+e3Tsx0fe8n2ym5j3xN5WASjn1gzACJrkslTo0TkYSy2b
	RkWs/Pm3xj5Yb8oorDbKwZn5humYnARuTkY9vfZcGJp0CwcGu/qmN9tlqcIeaf60g44ogq
	p/Ek7WHWhbfUMI3Xx1MvT5qzd1+4MsmKLys34LxFFGJ8780W+KpZI7Bn1SJ6Sg==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Yakir Yang <kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Michal Wilczynski <m.wilczynski@samsung.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maud Spierings <maud_spierings@murena.io>, 
 Byron Stanoszek <gandalf@winds.org>, Dominique Belhachemi <db@domibel.de>, 
 Owen O'Hehir <oo.hehir@gmail.com>
In-Reply-To: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
References: <20261127-inno-hdmi-ddc-of-node-v1-0-465622e1b7ad@samsung.com>
Subject: Re: [PATCH 0/3] drm/bridge: inno-hdmi: Fix sync polarity, hotplug
 and DDC adapter
Message-Id: <179861908786.304062.15533933002602203608.b4-ty@b4>
Date: Wed, 30 Dec 2026 09:24:47 +0100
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


On Fri, 27 Nov 2026 17:18:58 +0100, Michal Wilczynski wrote:
> Three fixes for the Innosilicon HDMI bridge, which the Rockchip RK3036
> and RK3128 use and, with the series in [1], the StarFive JH7110.
> 
> Patch 1 fixes the HSYNC and VSYNC polarity bits, which are swapped.
> 
> Patch 2 fixes a NULL pointer dereference when a hotplug interrupt
> arrives before the bridge is attached, by reporting hotplug through
> drm_bridge_hpd_notify(). That also keeps it safe against
> drm_bridge_detach() once the interrupt is requested in probe, as the
> JH7110 series does.
> 
> [...]

Applied, thanks!

[1/3] drm/bridge: inno-hdmi: fix swapped HSYNC and VSYNC polarity
      commit: 13c1716ca1a65f2eb035f2017115348d72dd3dc6
[2/3] drm/bridge: inno-hdmi: Report hotplug through drm_bridge_hpd_notify()
      commit: b60d5bcff4a1341f5c8ec137b9a73d6356ba58b1
[3/3] drm/bridge: inno-hdmi: Don't give the DDC adapter an OF node
      commit: 08734541faf9104529a9562173acb9c566dfd6bb

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


