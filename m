Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504511;
	b=rCQB6DJpuvk1EqTJ2xYKSDfBWIIbW1VKQ3k2o/ykpCAjh/m+QAG1zoBypuIHdXMTKvC7
	 5vQpIuVqJSpKX5HiNKmE6MoppZEcYTsivzm8N9nU1IhSLY8LOuHOVlKQl/C319mzdk3EF
	 SYVEte0mTohAHBw5I6X7ul4/vloY3Yxl9gCVrLOPiOCddtjh5vujPT/mJebFs+e2d5tZ9
	 ASGNR+FPmq3y8kbYfJneUnTSy5go8C+f5PWu4Q0mv66pIqnKWOCsmSQ0J82Oxwu302pnl
	 XTtGeL8kBy7DU3U9jHtYjnxa19zBEmLY9KALTmx5fSHsAxNnUgDpPPaEAKlkN2j2U6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504511;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=ehlOdow96dshwl0GqVvmAgiD/r1fvoVqLB4L+7oNFMU=;
	b=ftoW1SWp0p+9bD1PgXAa1FJ3ToB+9VW8ANdrQEJGD5sj36lGdnRZRgUteloptunUQ/Q6
	 3kHg6jZ7CfiKSGRWy6bUZUAw6l2NrvEn/994Q+szs8QVh2L5OXwUvP0IvZcxx3svjrC6f
	 AaaBUmSQdn6ZkqbXBKa/zzeMd9aOvcO+b5MTy/191NGMZjpAwy5Wn+vh87Hmb2ppkslH8
	 xBC5Dor0TDFx2eZ2cTyJpX5EwRBU+++gMhLjsxpxHWrMzcl3xm0Ug5hgB7jO6Pfi23PM7
	 DgrMX4aXBGrmTh+92w6GwnNQgq84cbXn3XW2VhfonyKvZfDLBntmSg7EQDuGOzVshrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BMpXGSQt;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F7F606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F7F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BMpXGSQt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BD7C71A1C8B;
	Tue, 29 Dec 2026 00:35:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8C037608A6;
	Tue, 29 Dec 2026 00:35:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7DDC311550051;
	Tue, 29 Dec 2026 01:35:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504508; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=ehlOdow96dshwl0GqVvmAgiD/r1fvoVqLB4L+7oNFMU=;
	b=BMpXGSQtext/xqMZUY+fpwc8QlE96C8rJc7VDo56Wy2EQT2/cORxHwZtF/sz7rWMSKWh/G
	hgw0nIHxRvlYja1cbzPkaugNgCWGngfbEL5Rss7dc+mYNbJpfg3On1K33j2ZP78OA3JLxa
	HKrafGrEYhhDs/JTZGF8ZZAcYqU7UwO0/XHpScTvkx5YJh2R3pOpbPMdMMSehYEbhUr9U9
	E0FT51k3w6EFZisBowhs0c+KdEgH4XBrFWWFRYKJj4ks/DvxnZHpjdQzvwZQlvggw3LfHF
	gFeUpkgaotzv/FireDIgLhRwXHwaia7T5HN11JnjHG+jclA9fY4RlJMSCjhAHQ==
Date: Tue, 29 Dec 2026 01:35:07 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Cong Nguyen <congnt264@gmail.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-rtc@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: mxc_v2: fix wake IRQ leak on probe failure and
 remove()
Message-ID: <179850444196.2685085.157272606703961288.b4-ty@b4>
References: <20260918155429.2549137-1-congnt264@gmail.com>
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
In-Reply-To: <20260918155429.2549137-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 18 Sep 2026 22:54:29 +0700, Cong Nguyen wrote:
> dev_pm_set_wake_irq() in probe has no matching dev_pm_clear_wake_irq()
> anywhere -- not on later probe-failure paths, not in remove(). Switch
> to devm_pm_set_wake_irq(), which registers the clear automatically on
> every exit path.

Applied, thanks!

[1/1] rtc: mxc_v2: fix wake IRQ leak on probe failure and remove()
      https://git.kernel.org/abelloni/c/e3966c2aab5a

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
