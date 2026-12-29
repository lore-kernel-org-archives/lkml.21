Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544627;
	b=IdQbYZqSREaxmwSgvXc2sbmQwDfPd3BWF7pqf2LT8fw6d/tOhd41nxMvIO+EkDJkiGSO
	 tN+X0naPuozDIXiFHLJWqW+MBo6o+FPwuIhJvCMhHfV92JgDWF4rUI8Y9hYgA0Wu65tPZ
	 9wiMLh4dhGtxwQdVGS4DS/X91/cyVFLtby1kIAYAkoBFVizRY4p56ty8l/t43Nel0Gy8v
	 ic17EaqcC+AQcO0+hTWpKcRBC+RVCf+zMq/Tb+c4pN6tCyn+SH0elanc7s//VJBlcaCqG
	 AoA5eKYQEWmoH/QwfMfcrzVOWKcnibD7sz4UXY63eeR9GmSR0lpJe5ZEhJzST3LKaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2x1tM3OGYn1hGIv9IMoGA7J1z6WW0KaFo1KeYUY9tkE=;
	b=MdTZLeE/1QctINCW4cK5TSReHjj9QdDdIk402UH6dBFnlk1SPhsAloXP4qLU2bWfrEDn
	 hx46+BhQFKELgoN+HMB0/V5fsu0O/y2M/Wvtf22f8WqFnl372X9/Ia3u1UXQUVIo+v9Kv
	 XG5sxTC3LDsKcOqVEjHR8g6umeycN/kO8uGeBn1OnhAoZC4Gji2jhaIFz6ZMwT50laP9a
	 kE1qm61tohrAgZk0gh5sJxSbb3HGAj6b0MJ65SvbkCFEuKEfPnhSEcsbk2Rt/bM6jdts5
	 XITfWiVVGNSoBOLHzLne23ZdyQylczd5DYoeDoYO7kXy3sHRN4y25SfCK/vx5l8Lhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boRZjszW;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BC3606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BC3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boRZjszW
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f2da990424so371159b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544626; x=1799149426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2x1tM3OGYn1hGIv9IMoGA7J1z6WW0KaFo1KeYUY9tkE=;
        b=boRZjszW6rOLqaUjbOCTt9atMyoXe7lpCnY/JSdhd1f768rlbzYflMILTu1AToIEu6
         ynYNGpgDHCp3HLDmS1BfsBEDXqvMEiZmwDiYiqQ3LMZMS0md1XIXUolOQe9TjDt4fBFW
         lmmvUEszpucCDa1cqixqzXP4GaykWh4181sUXgB47eDsqw1C5J/vWbS6iS/r+DP5h1fY
         jdDOCiafADuNHEsGs6ojaipofQ+yHc8I9tNAAyeCXE9Y3VMvLlwAGWImwUP/QHsWxlz2
         T19oQlWWRITmDox05JoRcLZQ6z9khzb2FA2t+kj5FUDmVWJhEPYATIeqMLoMg5y1P00g
         1/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544626; x=1799149426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2x1tM3OGYn1hGIv9IMoGA7J1z6WW0KaFo1KeYUY9tkE=;
        b=KKLcqvHz2esyZxuyM5EZU4Jvm+M3Blo1wB2/TZB75ssXO6mSA5tEnXKf5xXeHDc+iZ
         KuWoWtEwQNZs1Bergs2rpb4MTjazG1TFNejQNaJxqQzZZUzuM75YAeuT53g8Bx85Bken
         Ddv0QNXASxO6+oiZFGbQy8mhnLvMyalPtcWkNUSbrNuB2RCWTYw30Px/MkEbuymwgeYP
         DMjFnVw2LdnRrsz1loSMoK2CsSxeqs0+9OQSsrGyCj1u8Svb5xTyvCsvDthNGMSLMvTX
         z8/tmApDuV9TqHWP3oA6Hv2KkTyPokYeB7V19tDT9U4oH5FlB1P4ZUvwLBMM0WRLZ9y1
         dy6A==
X-Forwarded-Encrypted: i=1; AL+hErEYQTmhIOCCMTGddkyvJqHJlVozHBID1iMAseb/5lRnRoKoQicJCXsMejJQGtdT1TqsBgLC/LkrQKsTrGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOJp5j6F2YCmulvBUgObPtSmrw5nQSzTIIY7DZzAa13GjsnHjU
	uDKKj64X4KnJ663EAl2yc43lwfab2XBhEzASWgrCeC0PxooqMT9QWV8f
X-Gm-Gg: AZFdTZciyjdJUjJxyxJtgb9F9PMeT8sbbEYawuUr+vxwerN8RnHu4lB4dtm2KwynBxh
	ZLbM4k2GZ31m6l2Xp8JQpSc4JAm4uKC1m0u5GeTrCrL6kKRt52quW9widyexiXQyTAA4fXqJkK5
	dpTy9NAIQZPFEipOYaDMXKG9tHSDzj4PSzhJ+P1lKcpo9d2zC/9kUhQjGthuz31padnBVyzzbcL
	i6Z1n6DlQZ8MNh0t8E7XJrGS5qR9UdkyAPintHH/hN7j4lrPbhwJuKOpRlcmKfhKYwQllqzYnng
	8c8n+DdT8H42xT5m7sxsepPFb9FG+30S98D5j1DdOZ4XeMRkmCTXt/SppqBmLmgbqX3omvt0GLD
	AKbComnIleDS3ZUbWhBYOppnyyhGq4GU3Rxh19o85gQf7PN3eX4wsku8YcoMGqvcyBL2cJrv49c
	F5rtWZ6JW5TKGI2McEIfqmpJrQzxyQ8Twk+Dr1S1uEV9lCQR0DvQ652/JeqXhP4FxNlzKi0nt1K
	ZTypJQPQn7GNTX5BpstTYbSF1lkrRBWxKA5u0/069A3uj1diZsMekqLQvO5c+WHpgTIKO892d02
	35jjxifgXNQXPrsRFqW9MRuuf1iaOLH9p8ulmESzwJn/agAUeWrw5LToX+FHuvLTl4OVwRdoo6P
	hxoYA
X-Received: by 2002:a17:902:fc85:b0:2f5:59dc:2444 with SMTP id d9443c01a7336-2f7722fccfemr223585305ad.22.1798544625986;
        Tue, 29 Dec 2026 03:43:45 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.59.47.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm207448185ad.19.2026.12.29.03.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:45 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Hugo Villeneuve <hugo@hugovil.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Bruno Thomsen <bruno.thomsen@gmail.com>,
	Elena Popa <elena.popa@nxp.com>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: pcf2127: fix regmap_config corruption across probes
Date: Tue, 29 Dec 2026 11:43:47 +0000
Message-ID: <20261229114348.435-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261125151108.423-1-akshatrawat095@gmail.com>
References: <20261125151108.423-1-akshatrawat095@gmail.com>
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

Hi Alexandre,

Gentle ping on this fix, which now has Reviewed-by tags from Hugo and
Bruno. Please let me know if anything else is needed.

Thanks,
Akshat
