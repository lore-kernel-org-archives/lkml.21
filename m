Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203363;
	b=qPFofeLLbUZmP0VqVZT5wihhaXsYc95WmiK9u22pFCtrAMjtzN73hDedE3fH3E7DJYMO
	 2vLd85P1WemBY3tRgRyxiVUcGWfR7bmz8NIwlL5Y6rZXV5mbjmC2AGLpYJBWrhx1Zc55q
	 SgmtKq00jauqPg8Ja3OmSNqF4AMLDjg1WYWg6F5drOdANPLzE4Tq+KHRlOW7yqsclbyWx
	 HYliULBkeHvqogVmEDQuf1H0KSj64Vlyo6x2cqhg8LjMGI/rbhoHvqgvigS7x5DwfMX+h
	 M3jv4beVpTqML26YxMH1UDP30qGsX8uQ3f1GVJSc0akg1rSJw1lN0khFwwY+MKDnLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203363;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=iAcL0eBjYWNpnHbWZQ6VO/WAUzmkSRxtC23eokbed8M=;
	b=qzDiM5hFMsS3k1DY7b3DFDOfpccR+wr30y3kYUn4DyV2a5+Hqzs6oGBYjpWdGEmGyYxl
	 hDv7nCAlBk8WBwV5E//Yuf+GVmAyNLzjavJW9WxdQ7PnUi0vm4u4795GUjyCZ4yX7tJpc
	 Eynklr09ORCUFDKfLHxUf4e5Em4nOJFyfnBhuR5x21PxQxTdvihoNuSVDuQLTQOJLR3OO
	 eIdyeRWDrFPj8Q5hn228fxlz92UYMW6MXQK8lro5s2ybDXDLfsKWvXWfYsAd/W2qQBC6L
	 wAh6LEpLwAh7o/K0oQNn8e4qpuTqxwOcDe4OliWPRP61kN7RxXtlf+mQleMDLcYm61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bBOC0oNh;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5327E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5327E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bBOC0oNh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 795DC4E41750;
	Wed,  2 Dec 2026 09:22:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44E086075F;
	Wed,  2 Dec 2026 09:22:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07F1111EA147E;
	Wed, 02 Dec 2026 10:22:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796203359; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=iAcL0eBjYWNpnHbWZQ6VO/WAUzmkSRxtC23eokbed8M=;
	b=bBOC0oNh36e27l4p3U6rBLpKIdLsm/ucLtpO+mKR92v+vmoCN05Eu0AtlCRiCu/p4/lamv
	n4IJf8oszwRr6zM4Ac6bnliJjeLuu1HVm7LTFGoBMhIWSZN3NOivFH7X8MXccpqzo1/BKh
	W3dacKckvHb0ZNey+8qQiH3tN1GGAUBz+xccYFPdVQuMhVUOcfiy4zDwycm+sdAiHCRquX
	GIYAU9zPMdgwhPairkPhyKQoSRKQAkyzLYg6MlXZl2MGkiUGj0dIaUCcf0vpcXmyLN1LFB
	x2ZdnMH1uwTis2nVdGIuPGf3yY7twDYpLyGhQcPcu6IsWwndYXTRbf69PoEs2g==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <rc-b1-20261110-vc-19-b220c856ecbb@gmail.com>
References: <rc-b1-20261110-vc-19-b220c856ecbb@gmail.com>
Subject: Re: [PATCH] drm/exynos: hdmi: put bridge reference on probe
 failure
Message-Id: <179620335370.894022.18067755472303910799.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:22:33 +0100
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


On Thu, 26 Nov 2026 13:58:53 +0800, Yige Jiang wrote:
> hdmi_resources_init() ends with hdmi_bridge_init(), which takes a
> reference on the next bridge with of_drm_find_and_get_bridge(). That
> reference is only dropped in hdmi_remove(). When hdmi_probe() fails
> after hdmi_resources_init(), including the -EPROBE_DEFER returns for
> the DDC adapter, the PHY and the syscon lookups, the reference is
> leaked, once per failed probe attempt.
> 
> [...]

Applied, thanks!

[1/1] drm/exynos: hdmi: put bridge reference on probe failure
      commit: 766c402ebe98abf355319ee2fbbaf205f8be5814

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


