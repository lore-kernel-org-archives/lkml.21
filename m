Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601379;
	b=TAjA1EEvKG19or1XQkwMYcz6rGrhpMaj4lml+626Ii9QZYG3LFWeIfb9Qwu735fzAAgw
	 hzHLYS1Ken39xNyHyo4bux5hYMaYeYdk7P8XonZL5y+qB3WyC8Bq/FzOtBbNwbQ/XP4P4
	 jlMHkj5dbmvGxLWdUi8MI9z9+zWi4dUIUiXdUCAOe0Yuh6uTNyMkhPnLZT7OCQE2RU8vF
	 x/LS6GoNtP2CXdpEGu1FI1uDhv49AXpv+wO+QlYUZuYnbvTc+kdGUjZRPRhx+kolSR2D5
	 hb7NNW7feQhPRWjZASIC5UcNjK5RxlYNGfcKFTJleJXbPI2QouuetDpZu4ewilLF/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8LIsCQXOdhfHSAmqELksC5agNCnauFNHYc43kO+5M2U=;
	b=jufvaCC35Hz/k/eNdz8TUJgSMr0gFinaguBFdRGs/L4+++oatfjDN4g1shSaCR1CudzU
	 gGc+6FhYIH+mDhWkJr1sP5M/o9DYc8BLwd4lXCJr5fdq9Ua/05M6v4YXdnM/g9TFqTfcJ
	 slzlonD9Z9CuxxDHHMJQIZqHFmrsOLvnWXmlWNQq3uFNr0Z/pZS2JBKkI1AsFVRVeBd6i
	 bZ2b9g0mDxPZmm+B4KM7Vt8AzpqObLCQXlOk+Lt5NY+WODUin/4PlD323t5sQEEAl2qZO
	 Xj0oHBQCsWB4XvTnkAuXTQ9jyDFKzYgGrWO3PGSUw0IyZ7h/GeKuczCgbjmFM26LidA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACESyJhi;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBFB606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBFB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACESyJhi
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so1189162f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:42:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601377; x=1798206177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LIsCQXOdhfHSAmqELksC5agNCnauFNHYc43kO+5M2U=;
        b=ACESyJhio9nz+Mu64sRvNY588rK8WIV1CdFK5SXc/kFhtztm20cWvzdDxdJznFzB5h
         hcttv/S7QuOeYP4Qzwk72s0drWrq0R4p+BN7eSJAxdAaLiOGK4m3KOlPXTJoaDvSeVbw
         dlO2IhAwX5OxSStLOziyKe+Pk2stQOinGEMvhr5potMPLX79kvumA8Y//blftJ7sP9xp
         QO5yJpqGFe4iFpXDXm97D9n6vQcxbOmb6R9Ie+9AHrsz42HgC+aHBKDWH/2ZZgX0lt7i
         +buTf0TEMGoDQZTWh4xEeH+izaqi/y8e+IN+U3SYrOdzz9MtvTH82hElZaDMS6d3i8dl
         mKyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601377; x=1798206177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LIsCQXOdhfHSAmqELksC5agNCnauFNHYc43kO+5M2U=;
        b=VNoGQyWm+XGM4uZCpda/uX2FYIx6uN9iKgvEdpmQGJXgEVUUfKCBBgiP4pNoNWR0vT
         fbfx7QAZPN23d2t2g/osrnyb/rc6FbHomrYssFwocFPjZa4jIHU1yQkX/bDalNZKFuDi
         fVTgjxoE62pTlUbNOrS3hN8BM+R8nixO6Nb97uoVMgZCz7xBjsswNkf6wm2/MEABMOtL
         Fo5D+LVnGD47DxiA8mue0JiYoFJmq8rsQFka0HlofG9/6bf5lpLd5R5y6L/jCpazSjsx
         69l3NQoMcZ47dFcBhCk+9eKBwyCrzVRvcIDggx33nEuCO2wAFJ0IPycPh9csbWdO2p38
         dMzQ==
X-Forwarded-Encrypted: i=1; AL+hErFaxphcoKvwn3gqVeIX2NUCJ2o6hi2P12n5XL58nQZjkbxq58hYkc5pDVEWRpOA6ZNy3NRUTLEgikuQBU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5r7rzDOoKFzPrNUZtIklUYaeGamiDL0hK6UrAUiPsypnKhjgy
	5wZVHXdFGTfggBWtBxEG1KuswXPbH9Awb4g7VoHkMNFxNsTG7iK/8TH+xy3WeVL4Lqlzrg==
X-Gm-Gg: AZFdTZeR/R5b+wKypzMP8Pa+KqkkH4jjQCMFWKy1p0HsFmy/y3T6vgUUDS/TX7nn0ka
	cgjY4QDQbqbLnlEAGrGqn4InKOqB0FfLlgukzs+wCfo7g1+vLv8gQnHlvxkGbKXvygrIz4F5s3s
	YPIg+bpdxIGhC55AeTggjjAjUWSKbv2ORVc+k31xyLwmJV2FF7o4zgeISPiWC9yLY/RgIrNQS2j
	bPu544V4IbxDIKyDR4wx7nLzMykhPtC6KZR5IO9dcHgKDbeiOH+hwK8nW0nvAYbtJynvhvzC+2a
	KeaJLFcKXwY2ijmr+Hwy6+RsGIT+gZgWRWFj9nXFMEIKaRoXwI0D4i4zzMo4VBZC0EsawU8Tsvn
	I0iYMB7GIKzloHfkJYRW81TsXmAURGNl80iRKmz9SP7Zc0wk2S9p4K9UX6YqkxyF3wPPp2kqSdn
	WSLsY5lYGoyekbzXS9SuVp1br+RHflDUuxDUxxJ7Lv8otrxxtSSEkBfH+Tyqktywfr4xybpKSp1
	lcfHcJ5FpyRCruuvSvpGpPYqwHAtsEmB6KOdIokl2NCtCPzXb/6F1o0WUV80JvKRpH88RgG4ARu
	fhCp6WXuoHc7Xu6/h5lNXHf3a2jECtG/2xQH7d7UzF86Rv1akfskljYTxPBXTwXLrvnVF6gadQI
	qWS8g
X-Received: by 2002:a5d:64c3:0:b0:4ea:3377:7c98 with SMTP id ffacd0b85a97d-4ec1de5cb07mr10109009f8f.31.1797601376949;
        Fri, 18 Dec 2026 05:42:56 -0800 (PST)
Received: from roman (213-225-8-27.nat.highway.a1.net. [213.225.8.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm10468968f8f.56.2026.12.18.05.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:42:56 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Subject: Re: [PATCH] iommu/dma: honor lazy TLB invalidation in dma_iova_destroy()
Date: Fri, 18 Dec 2026 14:42:49 +0100
Message-ID: <20261218134249.11813-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1cd58bdd-88f1-4838-b78c-37972f8b5624@arm.com>
References: <1cd58bdd-88f1-4838-b78c-37972f8b5624@arm.com>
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

Hi Robin,

Thanks, I missed Marek's series, my patch was an independent duplicate of
the same fix, so no need to take it. a0aa8306adbb it is.

FWIW I built 7.3.8 with Marek's v2 on the same Snapdragon X2 Elite laptop
as my numbers: 128 KiB QD1 4172-4331 MiB/s (clat median 20 us),
128 KiB QD2/QD4 ~5.9 GiB/s, 512 KiB QD1/2/4 4933/7243/6989 MiB/s,
1M QD2 7788 MiB/s, same as my patch within noise, and latencies match
too. One extra data point: 512 KiB requests (the MDTS cap) are 25-29%
faster than the 128 KiB clamp on this drive once invalidation is lazy.

The kernel-doc smatch warnings kernel test robot reported belong to my
version only (the kerneldoc comments over renamed helpers), not to
a0aa8306adbb.

Happy to add a Tested-by if useful.

Roman
