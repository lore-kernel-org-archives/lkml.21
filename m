Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482265;
	b=G7sNTVFvHrmM5hYQBuRWkegRxuwQEp6A73hvIFYGhV1+IMHaARF1dUpYGlUgff7A+977
	 efKsu3KteTQI9MUkdkP7QcSXpBTM7WRHHhWglGd/jdrY3Tr/wacURX70PO6Hlk43yB66s
	 v6j80nmGMKvCUqhYWCqdkGxGgl9usNo1/qO1kRoeI0iManYJMrhJxduUOaQFnXKytlYde
	 EHMY0FNGeYmAwawJn/8K5xoTLymyMK3FhCDYGF68Wusnb4Jx+o1N2h843clUf5z8j+CHk
	 x9OOWhUELtTDNvSQZ3+44dJemsZGpLaQiE4/gpXWroXxVU6lF9Q6ow8dbgyNBQMYk6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482265;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lRss5jtpCR0qYaZDZMLVUWUxyUMM4iQxcazrB/+G+kI=;
	b=CV68aSkBvwxiMwQJXAj/DaP51Ojl0qQZDSoU3NLvNqtbtGtnvmHEWRJciVxOzdTKETIC
	 Y0171YGi6ymzD44zKJW6gZOF1H7KLf1K8d/zQN2DdTo9o4zzTHjyfCUAn+k93yn4XOUep
	 RPVeas1g1wjXi3aaO5SQJzPtfJHdR2zN5oXN9QFBmC6E//nUmpJ2h+FP76khHTYvgVN++
	 8tus99RUv3LSpOoBggm4xCYbo2obivGf9c/wGnjW3DGvfpL0IrPbEtonFGtSUi/nUgXos
	 lXf3mlcRiCBMHNWA4E8bjpYEQWmxB/0SekQVZcZeswtOeT5T29kXkR188zft6Qak+QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mieulab.com;
	spf=pass smtp.mailfrom=mieulab.com;
	dkim=pass header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=rMpxFuOx;
	arc=none smtp.remote-ip=95.215.58.210
Received: from mta1.migadu.com (out-210.mta1.migadu.com [95.215.58.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8017D606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8017D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mieulab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mieulab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=rMpxFuOx
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lRss5jtpCR0qYaZDZMLVUWUxyUMM4iQxcazrB/+G+kI=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796482262; v=1; x=1797087062;
 b=rMpxFuOxM/R8s4JgITeOkzF5oYohstVclsev1oyxFmSsvt3qScN9WREfHGPjTvOANhzjI3jt
 KBsuE0E/AKItd8JN1Oe36cfCU+kJcplg4vrc4V6XCKDEAvg6lAbkrqJHi97yRx3eyhsujoLlie+
 +jhoafLmwhtjv2/T4yoG3nzd/rvXgf7w4FMfyeYIZ5YZqAtde/fxj1vqmUkSFaeUkN5PRcK1sFI
 GZbJMzEl5pv2M0L5l2fT1s448EekKPx4Zb8W3ti6zqoeOJXtDkkHjAScEZ5dCCh6DBSUZMPvt99
 M7Lz7YkwX4/BR/HrIH31cTG6TwzKidZIbIKNPl2vmiMzQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3aacc78b248695bb;
	Sat, 05 Dec 2026 14:51:02 +0000
X-Mizu-Trace-ID: 3aacc78b248695bb
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
Date: Sat,  5 Dec 2026 23:50:51 +0900
Message-ID: <20261205145051.3998619-1-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
References: <20260718090710.70534-1-zinan@mieulab.com>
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

Hi Neil,

Could you take a look at this DW-HDMI regmap range fix?
I checked that the July patch still applies cleanly to drm-misc-fixes
and drm-misc-next. It can be applied independently of the GXLX2 HDMI
support series.

Thanks,
Zinan
