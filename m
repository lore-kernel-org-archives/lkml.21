Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058561;
	b=Bp9I/rqLQw5G1ug9t36Cy1ShM1cpOR1N3usA4lJK16Ye+G0X5pxx5X9iOGyg81lM7ujj
	 lLKuKin11DA0bO9A9n8UGivX7iupQrt5EHpkW8+Idzaj8IbO4wkxfnYpId/Vp9Yub8GtG
	 XQGr39Bo52CyVypnJtk7Mf8nDz8WH3ZDf2o3lA+iwbdMbIj/4Ca+SfPGxbLN7ucM6Zoe9
	 59YSqHZhW1ro7aXltOoMA/oKP/4QH6t3fBfErTvLOHaOIy9BFwJFDF0Orayxz+rdF2xFy
	 SR2JExcl0cXBwextka0ZkUPu8dgc6wlgNR1I8QxzM41qoEGvRwn2BdUdN5pQkGlpLVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
	b=t8l/MNiwDlEEuVa1hdXn73jpHktzrFnfFgieTJ6kAEBZqqeKpk4uV7tVYeV5yURZesQr
	 9VZa1JKxT1sPR4Sw8gTuubK9AEGl+2lOgdLDaQ84JCnAgOfKtK7eSXaXSR7fIwgc5Mb8O
	 ZV9dTZrsvNVzB1aGiOkBIMUgqh+8LyKK4qLuOLVAhfw9qZlEX3nyKo9hKOk5ugj/P9X3i
	 KohdYJwA5qfh1EMIrNA/UwXe1D4gh0rYCAsf+I8Owjof2945tOronoFLF3bKr+ESTWXDI
	 vNhKqOjqSOcDWdogVcxrAPLas1jKUg+ohbMu525xdvqpBAoIP6a/Lj6oRdy9AAs85ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7tkZ0GK;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429D8606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429D8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7tkZ0GK
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8355271f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058559; x=1796663359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
        b=a7tkZ0GKWroHYGs030VEDd7PdK3RvN6r6oJ7Tnfz4V6jf10W51ePKxNMhfjroaphxf
         NRLivnnwxtnmAf98uhx3PhuxQEQp2Nd6NklAx0JTj8IFCL7/j9/eyysw5Z850Q2pm1kG
         QEKq2dvSpshs3Kh9kR9uZUejzKpCbOrXiHY3624rQKtLYNSUM5n+0gas8BFlZ2g1xlF2
         IVykhcSnZz/JgFfSt93tBfNZi/8GIRBSjBxcr9sLGv6BNMcCpMjJiL4f2VfeifgHLtSJ
         KM/dCtS5lzMWW60sc1iGscFs+MbMBaB64//qIMop44X2yqhZynM9MmWk+c409VbEGiTz
         mBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058559; x=1796663359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+On2Dly6EFiJXqTYJO8yGE1lRBTzL5N1H6wGagbdGY=;
        b=AGn+zXyrxQ2ehlIzBZuOOT0Ni+zUfp24RIsxstlmdqTEb+F/GQJPJSBBhIHOSxayfA
         43Pz6h6Thp0jOQUXKF8FvNiHlAuOjwZ2FFzuxsE/290IbhcYCkrFBFPwMScBncb1DLv1
         lYW1FJ7nQMvC/e07nJ7RmUYY5HZcffKKK4ze+yo2nyN5qtwETxJZSFBdmGpCDXCaSSB5
         GPBaE3SRJT5YeaTqKs/DzlhGPS/Z80Hu626gR63hvEsIw3uIaYNz6/RkaiGdpMsWexxL
         3Cnt+ZU0vOsTQR9tnmL5Jl1PMKrsCtMBBx2NeAz1ImVZ1VFqyC8Uy00AQDe1pERVqMeX
         JGyg==
X-Forwarded-Encrypted: i=1; AL+hErEL/UzO/HD7QOQiIJY0XafrLeZOfUfZXKVH/GCCSijHTStqxd2ksP6+RjNN86HED4mZEuebm2TQQzdinWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z99Kc77HTbfx6urYRUyW29rW+r84r90MwG6/t8Bek2a0W5vxYnw
	tHOsficIRZvM6VmZsCxptI/+M+PACSH38WFKVJ8I6Eom1zWiwJYugFaa
X-Gm-Gg: AZFdTZfK1bF4mYGounltFYqIM8ubUIDcQ05djQsEpALtLkKaaPRu9Gdli5xXPn75mtf
	8AP2Mbcw1E3gH3cot3UELBD1p3W9CMMYUW1dJ2/DKMCwGSTgKDGuHMKZqx35fNHP9C3qYZ1s5R3
	jVkdmn0vSFliPHuQloIsJ/zM1ZoiBIynkOMhl6DCB07LCblPLVBf4AsICOgHO8mgq7dl50U10H+
	G/xPkqyM0rtR8SvCQZwjS2qoaIIYytEDGfouqM1gZcn4+heJB+XBz3X7xP0cUlmGsdz9QiEVJPl
	fEddBfuKVnsYPgxj4FfwfQ2fDJIoWQEcTtS0GrsfjjLLiv/XrGfZuinkmJUQTo1sz72zwzfBNLp
	zcEiOqy/QxFEUh1PO8p6k8Y9mqdvYZHFPjMywoIUNkGLkgPLxHUwm8FKivKOoXQm0Togon9F3C/
	ozp2H7Io1ClGVkUcWUdHIlXl22qxdfLResYyCAxRHG05eJDXnlvSege+LJw3PrdfZHnrVDHMdTy
	vik8fg58DmIXPGJW1wjHnr2xk5WYGe7/VjO7Snn5vmA2RtQNn2Eia+9l0mlVq+FO1IVXS7RdHqt
	fp7gvQxFGU3xo+AU03Wf27RNItFX5O5JfqnRhtzV9cXOZUmFnS9EvMTx1vMuAxcgCDYEOjjqyQY
	aruriWuhfRHv6XYgZFjhFg1lV
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr721174105e9.12.1796058559544;
        Mon, 30 Nov 2026 09:09:19 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:19 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Evan Green <evgreen@chromium.org>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Adam Skladowski <a39.skl@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] Assorted fixes for icc-rpm
Date: Mon, 30 Nov 2026 18:08:52 +0100
Message-ID: <20261130170855.3784416-3-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260909-topic-icc_rpm_smd_qol-v1-0-6dc5b5e97626@oss.qualcomm.com>
References: <20260909-topic-icc_rpm_smd_qol-v1-0-6dc5b5e97626@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 6 patches applied
on v7.3 (b4 shazam --merge-base v7.3 of this thread), as the prerequisite
of Dmitry's MSM8998 interconnect series, whose driver sets
.qos.aux_qos_port, added by patch 4.

Booted from RAM with that series on top: the MSM8998 interconnect
providers probed with no error in dmesg and no oops, and the display and
USB consumers resolved their interconnect paths. This exercises the
series only through that one platform's providers.
