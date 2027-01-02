Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798877747;
	b=o39tBsNFVU1X1jC8czrlEp/3XnVL4IHDpq8e1N+QeuVXo8j0tLbvzMNZgAPu5/9piFzO
	 k+689VOWcaEPNPmmtDhNgkW+FnqdQr5Z1pzHXLGxiKqSz4FbFF5krJwL3Oj4dTEEZkDfW
	 XsoJ7nZ5CJuoNHKU0bwguBKWQ3PYVDc50F3QCWq18AuEQzF4G77pdOO0tHoeCUBAwwm0i
	 0q9+0gn+h8f19WhCmlpcznY9LM8epdzXmfNnaqzXKHPXWgD2OSuMDhfHrXiwPeG3q7z7B
	 RWtLLH9S9ovDsrt1VWcsgjSKAPEurhBppma2Es38RQfSOsGAFVTYqStAfLfRM2Z1qtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798877747;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FakBrtLuyP9AqTrc038x17t2jcqBLhA5TJqjVAv8MSo=;
	b=yTB8tcNH/Z4NPkPBWACO3kBR60VYJcWQgPrJ06OTehkVJo47IP2iPd4tIouw13Vs07mY
	 O5dqcN1Ej5WuWsS+hW5e/Pw2ZOIzETx3zFhhr0UjSQpZOBZomB83HdrLBeaX1OVC+4NOH
	 2os3ujWEecdz2sayhxBbFg8oLR8GirHThe0ojS2lEqsapJMwFk1U/lhTWaZwxZj0/KZqu
	 7dm9zxDwrc8Yr8OYYAnT4mRkHmpy8gSD3dqpSdZowyjugtDmUarN7o7mFO2Ol8+c4Zf/l
	 rllTZmRvKz1mmfVME+sm/MzcxLasxvYzW/avKc5hs/O/3UvFt3N35Nunn2s2PHjj+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=MSIztdfK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nWl5Xmng;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66392606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 08:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66392606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=MSIztdfK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nWl5Xmng
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id 7F1271380946
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:15:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Sat, 02 Jan 2027 03:15:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1798877744; x=1798881344; bh=FakBrtLuyP9AqTrc038x17t2jcqBLhA5
	TJqjVAv8MSo=; b=MSIztdfKm8I3OIzMnC8DgdoUNVzL+evj6KX4T8i03zUXB1pD
	N2NSt2s7umaZgSJZcD/yK7iz9AyW986IEyOgHzFCox6yiHI9WQGmjNRX8wg/pW7y
	bIRauYxWZlCeFhAsh/FvvCHUp+QJoOqelgLu2h+/Mt9UlzZ+lZmdwgNYgXSd6BTe
	1HfUW6GxupxXoJVkvWmKyQ4vSloEV795J+GMAQV3jsWyL4ecb035fm5W/zSZMXpX
	bz+3z0xYPabWpYn43JR8zx8/qi5uY2yGx4/Lw7j7YwtsyNiACxrsE2Ifrun18Zp+
	enBne03J8h2dMYjteXzgIrJ50H62OPsiTa7vRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798877744; x=
	1798881344; bh=FakBrtLuyP9AqTrc038x17t2jcqBLhA5TJqjVAv8MSo=; b=n
	Wl5XmngtqWDBe7TP1f22f8nu+aqesdt63qDIUosy+yfBs2hfL/+CT3XTg/Wx67ft
	Lw042pRoBy/7EUGfaemUvYaINGOxQoDzNazdQ0Tt3NXowFb5SY1uA531LratlBko
	f87AtATMsuQM9zbNlISX6BKe0CM6nZDt0kMKOTVB+13CraHaVZ/NvmhSRHIwUHcm
	XF4WujvZIRKrDsGdRyPWkDPQVjZU7Vt9+UDVLDj/O6FK/cuMDZm00bGfEf0Cng44
	w/k+Jo+qz/DwUotk6quORNPIXIfS5U4FMS1I+3tRLxDRpUEHrqQO6kh0yOO/7+ua
	M596HjugyCJis3zR0zYMQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798877744; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:a8E1mgGzUtDcBaVyTS0P7ojAKBJaBOhbMLGwxJOhBP1Mdg6
	AfBQqfp36LZRHYTaRmuCIycuwF8s47InVjzFAbU0/k1MMrnWSk0HV5rJ4pI3Q8TW
	0Y6U9HqgDPawW1+dH9Vlk46nlxhQPXGbHXP8XGm1Fn+KxbNVp+8vkPGEYKzUCwEA
	l4nymo6kJCbSXOCyLc6oH5Yphh+o3hMMcbEvxeabxoS/BZPCR0imBQSLQAVUs/GD
	tMRRxgWhUmjqj6i5kzjGBCDecaKTYymKic5wb10Z50bp5XycgsiL6IMGWPwczVjl
	ACBwM1PQNMXi6vfA1dMx3HQkVPK1SfzZK4jPRbw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+UKliWWW5y8S/voC3q3EwnNQcB3NXURYtsvhkbi4QQE=:FakBrtLuyP9AqTrc038x17t2jcqBLhA5TJqjVAv8MSo=;
X-ME-Sender: <xms:LbI4a2Y1fSy2FWVru7QPNex5CnPs-hYZcw8cGjJqhjyGga-FxaMPJw>
    <xme:LbI4a-RToh85RQtvFNbrYP-rnul_O7FQQDIDD2Z-hz3QXeK71UwnVxFWOiO68jTjb
    nWuucuBYFEcSCf5vzT2iGggu9y-jBz3dGTlt3NCj2z55MZwXris9zw>
X-ME-Received: <xmr:LbI4a-ig2LXEcbcBb60uGNeAOfISXL6wspMRJvdhe9br6DBJ4la0RmJNfmDXY1bjifwQpZVCncfw3ZwoGnadUaynZATdchlPC08k2JE>
X-ME-Proxy-Cause: dmFkZTGeGA6LtAseNRowAzeHO0ul6hXzjKA/BdJMYqNkmwnX+3DnOlmXwIrjwH9MeJuxQV
    aUztf2iaPCSsNEgGCImpkHx2Wf90vpClLnIoMBhWfwi+/byScX2pTvE3mXgB3wtDgsR1Qr
    TkoyDRK+b0fBDXLdRwL1zbJ3jhi9UERpTOXQNpFbYq9I6P7NHLssOZM3rsYRqgRAW+7wRJ
    yvqhya81S8V8cdWU7fQ422034vIWsVHY6rJYHx41kV3dQ0dOfxZu9st+CGLlMAC7RvlTd0
    pV6kWRWiY5ChXlBOlK3vV7ngUKba9EsszuoEUvmsQ9mdZ5ztFG+9pR09Eetx1qUv8xOrEG
    nM4w57CInziKxwhXqi24oMdoAkIH62zwrw8L/qdo8iCQwkVbcFUItLvvx+H6Di5jUaC01u
    YXXl1vh1wfch7uwMj/kg45/87CTxBVzR0IQiFdmGseqNKNkre7zlQL2qp17J9tAnTRQLuh
    nlIAlYBH3g5ZklXXuUoFEaA/5cd5Y5qbc4DTwbjobKeGEGF31SXGo8PG3RanzmIQmlzmuB
    X0cpNMOR+2HLimXT9gt9f6GkXDGCIBayE397brIpgXLFPg+y57aSeYpVA4ssp/G3VN6rQT
    avK2Fn27Mtw0vmbmPWeAiutBtZWewss57uxs89l0mD1Ze07pW4EwCdaWGP4Q
X-ME-Proxy: <xmx:LbI4a6vCT6AbsvxAbw-5rDKdo9KFTZEbRqOi0lijMl7ZNeD5OfS2NA>
    <xmx:LbI4awzex0ZK8yCFCqAcJA3ACcCXjGfaPEmlaKdO09qBju2C6dqAGg>
    <xmx:LbI4a4Oa0p0qTuK1TM5kXSUsHPvyf5StbJsQsX7CvMq3lurVA8tW7w>
    <xmx:LbI4a627_rxMwWYpc8B_UgHEgVfujGr4PGSpERnQVwJG43CZK4ZkAA>
    <xmx:MLI4a2-Ss-rnU-rGs1h3B7aQ3PLiEBKWjS62QNL8X5hRbHqhoWpWLPIq>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 03:15:35 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Alexey Charkov <alchark@flipper.net>
Cc: Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Algea Cao <algea.cao@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] drm/bridge: dw-hdmi-qp: Restrict register reads to readable registers
Date: Sat,  2 Jan 2027 16:14:47 +0800
Message-ID: <20270102081447.1085469-1-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222-dw-hdmi-qp-readable-v1-1-4dd8e015201d@flipper.net>
References: <20261222-dw-hdmi-qp-readable-v1-1-4dd8e015201d@flipper.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this patch in isolation on an Orange Pi 5 Plus (RK3588) on
next-20261127 with fde80000.hdmi (HDMI-A-1) looped directly to the
onboard snps_hdmirx (/dev/video0).

Without the patch, reading fde80000.hdmi/registers triggered a
synchronous external abort at offset 0x10 in regmap_mmio_read32le()
with irqs and preemption disabled.

With the patch applied, reading fde80000.hdmi/registers returned all
504 registers (skipping 0x0010) cleanly without external aborts or
dmesg warnings.

Note: on this RK3588 board, CONFIG_REG (0x000c) read back as 0x11e0d501
and TMDS_FIFO_CONFIG0 (0x0970) read back as 0x00000001.

Tested-by: Yu-Ti Kuo <yuti@eastwillow.dev>
