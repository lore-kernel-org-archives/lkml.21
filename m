Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504511;
	b=D+TyEYHOhVYenYupAAYyIKYHcWuiAXwgZVWZsTLrA3x4usl0mj5yxIKSaBzysxZoJHO2
	 8AtIuqixS3YHa754tr9CMIWFTPvMcEP2sWIZ5/F6AhuiTtCXa0jHpMapJ4erVvqgy7MKv
	 i3IoVOSRVaqkt05SSNVYCMMEOKy3VPHHe4Xuf/4wKdYzxfYOyfWAagxkDJgkZK3Ln3TBV
	 yNvPv/O+M/Ymci+DGLPEok60seEIXEtTIqe2JfeVmD/gbhqhTafoeIEis3NlNkxwjNXfv
	 qnqvs6PTWPbSjvc0yp70HN+Kc5dxrckbb8I5flzasc/d4e9PvHl/Jzcy4HoI/QBFg6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504511;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=FG8fL7ZiD5h/dlfN0eM0YzsDvr9gWw3jApkgVmeu8aQ=;
	b=FIrHeKM7jUajfC8H5PEfFsFRoL4kitueSISxkUQIFdrVnwO19jfw149L6rq0yLrqTLcY
	 ptLTAISLWK9OSnfOkj2xHAqraqMb9811W0bLJcBMlMn9FTZ0Fkyp2GGwWV963r0pU75nK
	 pJahd4ddt4oQWa+t8AQk8Ej9XRBO9eOMsF4FQvmiTzaY7FnEpfOs1Ch5QQ3RnZyfH/lPe
	 kcq8dP5uyFRTTyc60ZR9iUIJtINdgcZ834xvJra01NNIdg6/8glN0cAPDCsIg/IzFCNJQ
	 3Vifk45YkDlJT4QW0V7ArNEQKkJI9yCd51FTN8s2WkKVQaT7mtaGguipHdVfPs/oFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2KdwbsEV;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFF4606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2KdwbsEV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1572D1A1C8A;
	Tue, 29 Dec 2026 00:35:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D4367608A6;
	Tue, 29 Dec 2026 00:35:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D27111550051;
	Tue, 29 Dec 2026 01:34:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504502; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=FG8fL7ZiD5h/dlfN0eM0YzsDvr9gWw3jApkgVmeu8aQ=;
	b=2KdwbsEVuR4SC4e5SQzwh3B6VIgoVpdqGJEv3T2Qk0y3xm7kzbbBYigWU4dDvzqdPE2q30
	ziKHhqcMxIbfMOVB0tqBVZDZ6Oz/LrbZZbZ6DNa5+3Q2ZufwASJ40MxqUNXEWFHihmazOI
	skpIZmknAE/4zPcksfakGc6rJuJTKkvsCz7ubbxSq0cb1a434OhP1JAdptXhFYXwFHrj2U
	BgAl6Mj8/TebsYRF9hwP1yaPUQxE2mWuXyCh720wMMBCzADB1ZecmtQgqYann6ziUpbeHE
	z+N6XhOCfwBu0pTZbddq1PrGpqNjDA8tR+cydIdN4NWc54HW145KMU588R+FaA==
Date: Tue, 29 Dec 2026 01:34:59 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-rtc@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: mxc_v2: fix clk enable-count underflow warning in
 remove()
Message-ID: <179850444193.2685085.290342511370898065.b4-ty@b4>
References: <20260914132505.2356970-1-congnt264@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260914132505.2356970-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 14 Sep 2026 20:25:05 +0700, Cong Nguyen wrote:
> After probe, pdata->clk is left prepared but disabled -- every RTC
> callback enables/disables it transiently around register access.
> mxc_rtc_remove() calls clk_disable_unprepare(), which disables it
> again and hits clk_core_disable()'s "already disabled" WARN().
> 
> Use plain clk_unprepare() instead, matching the probe-failure paths
> which already do this correctly.
> 
> [...]

Applied, thanks!

[1/1] rtc: mxc_v2: fix clk enable-count underflow warning in remove()
      https://git.kernel.org/abelloni/c/17d76ce69b70

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
