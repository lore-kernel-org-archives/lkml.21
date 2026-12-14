Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222825;
	b=2xnGXifz+pclPT4749Q/7ydVv2LwmcxffuV7X3vcK4/2qaWC/H43+YYL8Ar/s96neU9s
	 wFsEeLkIaT0IJkFRysPcyuQCNWWz+r2JyrEprbegF1ZpR3R9p9OXg8uh329bXolUgngrD
	 y8lPtNpTycOfviuMr8XGC3E1DXl7FVii34e5VJ8LDkf+HkoL3tXsMOlE+YGRa1PnVXoIG
	 UPAyklb/xBACBFcWreV9w/vTaKfHV3mTsRGscEQk1GLBHzY5Lv/8POz9dHvHOSdCCmtyy
	 pYaqYw/zhWnL0S+Fncj+G+vmjsxAruwYtWo4fWgTwtkmTKcj+sHSaa5Ql7PfyUiuzAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+HNaLF6h+3PffdlCkSi0EPro7xDPy/rzUACDB/tYRDA=;
	b=s0CGa2sINk7c5XStXePHUPHo9MzdzjBT+rY551HroTElddOT6mVe/6CRhI9ma8Wv+p83
	 qdrv9aFXdKiFU/FUaydTlnUy+mINK1W5Q3Tt7PlOchwJMtU8GNajtNdaZZafZooOAskJQ
	 H5qtIm1PtyH2P6p5bUIAhrADJ+vqC70TKIvbRIRJ6A/5f3CvfbZtwNvdo2Zxswf7USDKu
	 AkqgcxSCHvxHXLBrp62ufJWf1RqFWIGxu4M1pT9BoSxscTOTkPrB8IZeXY7WJN9o8bM05
	 m1aS+y3gQ2M6j6+jAoTkFuVFWBzvTeThy3ffvgVCevnXvW51j3/hKEpt+taE9y6KwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="iU/pQsuO";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2CF606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2CF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iU/pQsuO
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03920c477so23886085ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797222824; x=1797827624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HNaLF6h+3PffdlCkSi0EPro7xDPy/rzUACDB/tYRDA=;
        b=iU/pQsuO/GuhoL04MruF8kGWXod3Y/D1TMM4kxdVUxF1KGcKDhlO/v2OwO3kBmjHfZ
         CFFWkuKJkPlRURNZ96Ouz9lVdSLhrYduDQ2+KqRCxvLHiJOaQFW1UB7OWe6udsohEFT6
         rgk2jw91UUmfRXDxdL2rSaz6bhhF1K/ctjg9DgGYSme7XKEACqA4qB7TJ8tXDsQ+C42p
         ErK+vL3pbp9rUCpcNtWA1BEHA4YbTkQlN6v8eiD2Q6C2FwiIJRs/wVfsbhncO6dHdff9
         clbZG31X/WBQqsNGZQo0Iq+9F/6gLiBeai/4SghxDNCVetDn1M3zIPaparWEXdxrCy2o
         mO6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222824; x=1797827624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HNaLF6h+3PffdlCkSi0EPro7xDPy/rzUACDB/tYRDA=;
        b=zPIFQ+xdDSbUiqJqboot0hWGuD3p9WTMur8ZHWlKGzPw/H5+DD4uNg1ao5jGCgRPp5
         5xRNFVNrR8pOW6GcFaSUTxMMRalvnl1QKla3agpXbt6Wq79S5Wn/Q//WwibqBVpPaGS3
         I/C17wypQNZsGJUdEbB3yKOAsf0CDTFkQRTsni69tjDelYtYKLl+KSbKP7jrvpPW6XGt
         xotFpyp45eNoL1zJZvgISuCcc3EXSHNF14K9MSynfPlLy/XrSuIWIQ/jbkFVY4gFhXFS
         cX97Dd6Az537k1I0UoX806k8OxOpY/PshBzcY+gdCpM9YGDAVkdLKfoQVEPE4YINGr1X
         9irQ==
X-Forwarded-Encrypted: i=1; AL+hErFAX+Fd8/hqUpK1//TxQOiUd8zHusHdh46ifcMMQdIfUIrAh1puKDgGXSE9wyhPKh/lWcG4xyeYfzpemQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGKvYtzM0/LmM1W2Zle1RU9+N/wR0gvPLxw/5wL+SehYnX7iAO
	OC4k0rdu/WgHL+ZfYZUTRf1StcIitmYX+OEZiToFtQPiWhpku08Vq31zpsyG32PaFbY=
X-Gm-Gg: AZFdTZdsoTi7ZSZ8qZOouzOcsDQGhY0CygYcj/48NS8W/0KmhyKY3h+Pz8+D5rpsKEL
	bX8ti3gd0aq67yoFXAXDmwkf0vMlxbVvczhann6lEp4PGgvWUfpipyK9QAMR8CJv5rN+J45BkpE
	LLlGllCU6f0DcUY2CeC4GR2HFU4ikZ4pR7mbuJ4XX+2VZTW/UYzu7egelwkXUXcsjhDeNxC7W3H
	HSYpEUCHc/Gw7nMriGHWl2f5To5JLaVu79kNMfbnKHnokH1RExlcXoYXJVsmCBZqMj8PKNTOWdJ
	XBKqbeJQhdS60jaPqtAdm1dmsNTBSx/wnvkz/Sgksz4pK2AzqTFnHdmbbeIX9jqTeKGreFWcQE+
	30B7Soc4t40d8m8uUk7j0u2T3EBAZjYNb/5ZVXvWm1OnEUAQBQfWzpynQUgZ0M/vjy+RVMN19J2
	69FFXA21vDKKrnGytbaNtPpKhNJfRvB8gRoN2gAjJ/n8/C614PXG6P5LPzolIueX5Sk7pjMt/ot
	+hBPli4wC3r+eZYHVLJN53nzH60fwTfK7UvtXvTWeszuGObqoo3dGeZW0keqiv+1wRjTDCskoT9
	dHXfGU29zJugK5qb/KRGZatDgYKyokJ3Qk3QUdosCanH3wZDUM0=
X-Received: by 2002:a17:903:2b04:b0:2ef:e500:3aa0 with SMTP id d9443c01a7336-2f4a8e49e39mr39289675ad.0.1797222823860;
        Sun, 13 Dec 2026 20:33:43 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61372sm29864915ad.7.2026.12.13.20.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:33:43 -0800 (PST)
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>,
	linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Drop Viresh Kumar from pata_arasan_cf
Date: Mon, 14 Dec 2026 10:03:37 +0530
Message-ID: <130309a81e538de49b72cebf0776eda1e70e8725.1797222648.git.viresh.kumar@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I no longer have access to the hardware or time to maintain this
driver. Remove myself from the maintainer list and mark the entry as
Orphan.

Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
---
 MAINTAINERS | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..95f8ba3cbec1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15216,9 +15216,8 @@ T:	git git://linuxtv.org/mkrufky/tuners.git
 F:	drivers/media/dvb-frontends/lgdt3305.*
 
 LIBATA PATA ARASAN COMPACT FLASH CONTROLLER
-M:	Viresh Kumar <vireshk@kernel.org>
 L:	linux-ide@vger.kernel.org
-S:	Maintained
+S:	Orphan
 F:	drivers/ata/pata_arasan_cf.c
 F:	include/linux/pata_arasan_cf_data.h
 
-- 
2.53.0

