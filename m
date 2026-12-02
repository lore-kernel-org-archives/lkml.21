Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254031;
	b=pwMgdlIbWUbumiDHWItg4ijDaCzF1SuESlHrLIRxDUOAeceV+oY88nbN/HUhVRSjTn/t
	 b4V+CWwn/GxxqZITh+uy//VdHLDLX7qcGD2Kpurgt2QqAtaPEeTj3FBg6saovwTgvOqLo
	 MAGfy4mSkLBK4XGnEIT0gBEepuxqVBlqhepdJlreDar7z7ZtmcqhTOOD5mYp77SO1EnxV
	 ZgoFPMSEnMo3dTZGXADD484JX5/VCaKcNXO6uIWCA45qc6lPdcO/duYBwRwSkMvFUH7J3
	 KIO++yRYyqXmwnh/VplqlJ4cIPfPhKr0UiqFumxcEFi80TGWywk16X78WgLy7Vj6dvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
	b=TWaEQCzEOkVdR0k0Y7g+VwsBF3XMAmm1CtSHr5GNx6FSobF18ErZXVaOV0Z1lml3qyeA
	 zb5wqqHRfbn1JSyv476iFUsA+ZhDYN+pdOtvPxBAGJ1Pkh6E2lEfRHKtUsNijJ3sz3YUg
	 YKmYoT8bH2U4wFn+BtNjThXqe8wL9JL/d6OpNTHrJnIGSU3nZn2IqYiiuaELBgRUNx56o
	 8navF1OrzGC/zv2HmXoXyEiKdHmCG+1LZggyMrylcWUXY2v6EOsyqXyZXO7wO8GBQ8/4y
	 xx7/t82NScJBr95T6otwBPLwkbNqtDkAhhYs/KBu5KAxqhf01eHAjchjxjThsAf2ekA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fim8bd+R;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71082606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71082606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fim8bd+R
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04bea9a93so120117145ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796254031; x=1796858831; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
        b=fim8bd+RQd0kWDBYPzTzTAyEYEFvxD3xDaJBcBIx2PZKGQMx5DBENFtJWZ6G9CPuKJ
         rLTKMRL/Gq1zr6BplyoIOsHe9V/jvfVl+wR7hrksys4GPUoWf5hUndz9Yrz7XXVCm1Or
         1Vt8GcY7rJ5Oqx9QJ0trYibQLyFWda0cIe986HzAZvMKJtr1w/rF+PGe8SXEN12U1D7g
         FWJ6b9MH/zCvEEJBmNIURHe+Oc9GFVlfxmgB4HWsS9ZpZ3+SIz1RyfMEYEAyR+JbAr6x
         hgIiPqr0KyNEpuxZUaXZB3cMq2tB+QOFnfv3fV9YqPKejvDtRmS/XJ7BR4K6/BDr74fn
         q2ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254031; x=1796858831;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
        b=mLuxfMkOXkBL81kvgDoRadm1A+dl+2upNlx36KciIfUQjPHWPpafXLFunsxWHcOK6d
         kf9/RcUKfc9TXwyQ0134P0dc5CVYYX5SkZlO5sJBMEAF7RA/xDunmhwlnuA8M+YigUZR
         B80jvVf2jCYisxvbJcQWpXRHUvIRIIsf1/Ha/OOYlZote8e1xA/XS5RSb0UIGINXkUlk
         K6u2QMhRnM/+nfK/hf6W+VgOAdlLp9cm1OMu8imkURgN3iohbogYqThlfNr/+vebO/3g
         obGmgPioGSsDO2j9yJryB2HFwJc0FgA5h+mK5qKLhn4OGtuQ2OPCVe8h3V7riscJfAVu
         +46w==
X-Forwarded-Encrypted: i=1; AL+hErFiSkt5VwoYUfjn9CoA00lQsIs/UunOilNyKcnLF9jxsYjn4Ts3Eqt2ua+a4gEj4SuQ0kTmS0ouakMExXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sn8PW37GdkdVHi+d5MGYXqmcF0hmv+04qtt7AVHc31NNVMFKP
	QsvjEBbXbeurZxw1wm8T4QRbUMdvsyXJsMv3vzDWqpFwaH372VdNrbCclqiHdy4h03A=
X-Gm-Gg: AZFdTZdPWpCDvCmdDeObf0yYUfzZWTigwlReEnnzM0M2/EMpPtJCz2JAMvSkNvDOZib
	tCOCnSY8iVIXql3Zf8ytS0Fl/fvUV2+PiBcythRVdov4PCZ8tDDRTp44Q/mP0iIuKlmGTl0jBk8
	OMKFscNsaoJBZkFEzz18Lg94gwLBo8Wt6NDkk1QQmJGFqKpzb1xfrk/E4qiIU4fmKQTLdYWD9VN
	NURWe9WH9WM0AMy/dqTqgodbt0Bymyo1hDC428l/6ah3p7aCWOFBlMi4ElxddFdytEYk1iAAr9a
	NHdrhRzGi1pfx7SjKDcM7Pf1dkrp86AzFnuv3XoXeyBOGvzqOmDhSpXtrzSljP6ARdoZCwSmdRJ
	IeJSi2LkxkpwvVbeuLP3DQIAzTDGpR+lCXznPvf8dJrvSeje37JwIToQxaS3PocuUOYYaX9Xgs/
	ORwn4w0hXLX36gThCrB6OBuUxvr5o2VEp0QNzlUjYHh2+FkLJfoe+g1ocscUvLqtwR6fz7Mx9fN
	bePoc24QGvb0jVW5r7J+8A8VbLyrBg34JromWqjRWrHf0w1UEEBbxqqiLbG2QrxlvpaXy91/hlo
	zc9OTVbLyApTrxrY4EL9F/t5XQ==
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr458686155ad.12.1796254030628;
        Wed, 02 Dec 2026 15:27:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f03f0dbe86sm209206835ad.32.2026.12.02.15.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:27:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, Tony Lindgren
 <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andreas Kemnade
 <andreas@kemnade.info>
Subject: Re: [PATCH v2 0/3] ARM: OMAP2+: Convert OMAP3 I2C to ti-sysc
In-Reply-To: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
Date: Wed, 02 Dec 2026 15:27:09 -0800
Message-ID: <7hecbznu0i.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andreas Kemnade <andreas@kemnade.info> writes:

> During suspend on OMAP3, I2C suspend oopses. This is a longer standing issue,
> in the past I mostly tested runtime suspendidle behaviour on that platform
> (including uart autosuspend). A change in the I2C driver fixes some corner
> cases in pm for ti-sysc based systems, but breaks systems using the deprecated
> ti,hwmods property. 
> To avoid that maintainance overhead, convert the i2c definition
> First fix the I2C quirk needed for these older chips. OMAP2 stuff
> is not touched due to its planned removal.
> After OMAP2 is removed, arch/arm/mach-omap2/i2c.c can be removed, too.
> I may try to check again if there is some safe fix in omap_device.c
> but changing things there has a very high chance of unexpected side
> effects.
>
> Handling the commits:
> In the past (e.g. around commit
> 42a79edd4a3dc1bb8e89fd2849f9e8e1e1c13977 for converting musb to ti-sys)
> these changes were handled through a separate branch to keep them in
> order.
> Here is a hard requirement of the order. Patch 3 can most easily wait
> but having patch 2 after patch 1 is a hard requirement. As the
> affected devices get their devicetree updated with the kernel,
> that should not hurt too much.

I've queued patch 1 for v7.5, the other two I've queued for v7.6.

Kevin

