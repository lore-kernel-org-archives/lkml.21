Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927972;
	b=OCM7rOjVCY65h/+5f+6BM7/sbezW8/CYJMQsWpRTYc5RjkzWHmEZKLGY2otpFNGq1Yc7
	 3F4SXtSUYlOGvaO8U5TOyE/4v8I0BfMGMi4YLGWHLuGyDGgUjmfQEXhHh9Dzke7IsBx8z
	 uWw53iyAqvp/+ZiZcOPY0ccpf1cF5x9VdYvp6ln0FkJYHU1WW/t3/dbgjwJ2gwK2xwQ5X
	 fO5gEy2NFHzOv/RkUMixCpfXKOwVjtqedgxKQAwj4Jb5KV5wd0Q4qGZCAh54GQfKy0MTH
	 L8+X88cXhL3E4lXGDygNlWez1dXN/PEH0xPgxvN0VETBpxL1fpYIFBRmpXlK7NdX8XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927972;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=hj/xHtpdbkVJ3Pqzuh2tcdcOj7bi/LpgA3lNNQH73DY=;
	b=zASi7tmJOOoGlBZArSDd9dViHhZdx3GjQWWRAa1qZkunhKf+E0LME4xsOvUs4bsr3CUQ
	 WUnR/qGvEmAjucfq8MJH+LFocv3j/Rtv2sdMQWbp1wV+YUWdapR6SOxjF0q+lFVEM3RKL
	 b5NcdnRcBov/xVxhft8/sxDQEy4rStf7Q+P6W+WLoXI8fOxSlKrkZBiWx+nupnNHpIeAS
	 dCvWaQDIGVLAhqhPuuDzhyegzRO9ZeQqG/aW9c9JjLsZyjhcrdQY2d7EJMgV24AwTxloW
	 /ELl3/rLoViG6NWH+ehJ5mhi3KyyhIvTVm5hnGwicxdK/z+7fybcitgjE9wFxgHvTuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=boc4IA82;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF51606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF51606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=boc4IA82
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DF6D14E41A84;
	Tue, 22 Dec 2026 08:26:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5DA7602E5;
	Tue, 22 Dec 2026 08:26:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2D6C3103C1594;
	Tue, 22 Dec 2026 09:25:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797927961; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hj/xHtpdbkVJ3Pqzuh2tcdcOj7bi/LpgA3lNNQH73DY=;
	b=boc4IA82h2RfRNQ7nSbcI96PjiCdgTDTPwB++r7Ksj58wz9EAgdbVg95cVkOtbNQTPt0hF
	QtSjsrr5LRc/VCUjLIBT6tmqpCz/PZFkJfQQO4uP30o/kcFXEa5iS605iHnZ1RlTdGK8dq
	JszC2zq0TJlSeNhk5CXHym3/v3AzqZW2OXgFoq/Dtz2zRsmIYdcRSCNVBr5QDLj/dR9oJd
	+G6MeYNpCs5LGidweU9EgEuE37hnhBTczUdFJ4TewaEanyO0U544SGrmGLhHcpGC80n/cG
	rAeidnlTtAF50XlzyMlx/wN31RmFij/tuWLHabSqlVItuEF15jp6GYinlYWP+A==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: tomi.valkeinen@ideasonboard.com, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 louis.chauvet@bootlin.com, aesteve@redhat.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>
In-Reply-To: <20261117184019.430513-1-andreas@kemnade.info>
References: <20261117184019.430513-1-andreas@kemnade.info>
Subject: Re: [PATCH] drm/omap: dss: simplify omapdss_device_init_output
Message-Id: <179792795789.358863.4810384593202150164.b4-ty@b4>
Date: Tue, 22 Dec 2026 09:25:57 +0100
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


On Tue, 17 Nov 2026 19:40:19 +0100, Andreas Kemnade wrote:
> During reviewing of a regression fix is that function, questionable
> possibly unbalanced drm_bridge_put/get came to light. Sashiko
> review pointed out that of_drm_get_bridge_by_endpoint() does not return
> NULL, so the questionable code is simply unreachable and therefore does
> at least not harm. Remove the dead code.
> 
> 
> [...]

Applied, thanks!

[1/1] drm/omap: dss: simplify omapdss_device_init_output
      commit: 2e44714e70a674321d6ed71267657ff27102d035

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


