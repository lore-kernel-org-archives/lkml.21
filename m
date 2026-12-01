Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129206;
	b=zr74i4uTQsBpA/eFykkseNnZP5N+akSld238u5+lOoZCG2v9s+Er/SaGcAoXr4vCer04
	 Cb10gIIPX2nnr54v8F6Sttji8G5vsWA7sxCKesvRvEJhRAXis8SohpkPjYQSIw/TW2Quy
	 Ht8lBuObQXkw87neOZOczCKsmYdmO/OD1JaGYIVQ1oMHDCuaKVIfZ5bumo/fw/sUSJzN1
	 CH88xw+TT7vEzVWMpbxErLb1BB6N0MK6dffdocoTv+tZQG1mZMpaGbtWnbtd+Q8vtfl6J
	 np/ji0xRJoR6WzFakH/ETo/i9weUePYzRWAQKILPZsBcx8VEAf/OLP/dY9bRudmNhrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=Q7HLhVsE+iz3jqP9awXZB9CoRdwi5JBgKYx9sHCG89xJHoHbRUsAGV+xJp6hd6mr/y0T
	 9rfLJ4S4rEzOR4gXd1SkUCWHTYwSbQamyP/0vWNig65Xw8ivsOhxopqb7M78tgBbD+mS4
	 7d9ECC7fAH6pq59MC2hjTw7oeSeOJQ4qpODH7S85DdDKWY+OeBAdH7XqsdwC9s1AqRPAq
	 a8ID2MaXpormgXScfD5wpVTso9j8VWtFS6gdgYS175BJLaPKLfO20k7BEF+P3oonkNVbU
	 Y3/PwZ4R/u9Z5YM9bkN7MK/Sswi808f1vTuZwMeDPy72DCWLOJKHFRpCt64h8BaHooA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFcpSWKo;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D5A606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D5A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFcpSWKo
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso2408452c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129191; x=1796733991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=gFcpSWKowiG4dlbm/VCx9xEqGam6j6I5LEHdLwSQgZsj4JfNeZEw+bQ8kUgBBSnl+x
         3nwjJbeN5dVR035OQhCtb32g1b17+OZg6+Z1CTWcQ/6qX+H9nStZVOJwcv3ytsfVGx5D
         A+i9ewVKUsFDB3dqRQ2ip+uaAwm9RR0z3j0lK9pAVvwcmhUnNG0oskxRiZIx/PCJuRW/
         JiCj55/94fQTW3nE4rtPyKVmFDC9cyDnRJ8kYgMUFgNJoJMbWfDPWZ0N+rLPAD56SFX2
         mviZVyMpIPnHDjZi35c+m9He1csh7GDPKZVmHp/zRX3ah6fBXFytiMBQ9wUV/BVjGTSI
         4scA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129191; x=1796733991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Msr8iJEfsavPJtCWmhH1qP6aBYXJB0C+nrnl9A1sCqSOUmYT+TxWymqG+h/3WYFZRd
         z6jaYfrvk+racJbXv/mv7Yt527ILF12cDO8LR8EnNNVlysTJX5iJe6KbIE2m/pfp1EBh
         EbB8x4K7lJh2MRKXADtaBSnQ/0cDY7aZzIuVzfay266bK3OJR15Gctr0LnLtW+vXX0e+
         rKmabAqZpP2ItyQAwLVcbWnWt5rUrMnVgkNAIixnwW+KlmM/5fI0RfdyjSordPnc0fNr
         i3Rk4pHtF5/iG7x8hkcq++Oonen8x7cGStOi0oyMLCo/NRRlK5h5dChknm9+lgKdIfbo
         GMdw==
X-Forwarded-Encrypted: i=1; AL+hErGlSWFLQePubztxDITwPZuCCMgQuqfDD2Z7ZuXJG7t13HCfugXYnE15xNevEBkM+7AFLFCkJEkL7J9mqvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CqQZX/XQvhYgixKndmjVewczXVrf28LgN7Xrs6XyO++cd2pFp
	jpn+50vPOjbXBM7vBkytOnBubsIMTvwOORgTgroGRhHdK896dbAZcG73
X-Gm-Gg: AZFdTZekSDJOJqLAtyl0s8ONxrUVMgFuSqaCbpXGBlbRLEkXOTmlUyrPgDsvm+Vm7LJ
	Gyp4r0BCh+1paH8iLZI/SxwuiDBLi4SfnEVpf2tg9Ol2QZZFyyikcI2U/7mXLcsFjLU/7+ds5RH
	emsBXXNPHrSNb/Ly7VBYQVoPoUj+As7mqO5Jr3Zj7OwrMC6Iew+YBuRZpcenCHgSP1OmPLY2elQ
	M4gne8wedAoc0+RErgyeCiHImFMhqnA5CmG1l3W+UKjf3pvcLZW4iQrhgbSBQoxi91/kxUiBMsz
	Ok/kX7vXINnkx9Ffcl9HIDN8QDmBAhDtbIfQxAhFHDz1K5MF/0hBfb2XGLbdym1ZN63KRYdD14q
	UwVfESCgiYE1d3IOt1J40X9BY8liC6F4YzoSfG4qXFMPts39vBlAL0d19SdYZjT7UJBRd24JFLi
	FZPMvjziGSA0uSOXp4JmGYp9SeXvsrCANS2BdfAseIydvBm7lUCceFi48s0xUBlRp8RyAtYm2P8
	7zVjbFt3TaquegAymgGYdIXjv01Lc91TrU9zD2PPtwpNGch1ljjzrAOdGTo4VA/BybM126bkM0u
	Tu4MFPMDdU3+CJDGxsephsTivA2rErJRau2wOVMoSSqeXHY/RgpVnw==
X-Received: by 2002:a05:7022:282:20b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b5bcb72228mr1913590c88.16.1796129190644;
        Tue, 01 Dec 2026 04:46:30 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm84282918c88.1.2026.12.01.04.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:46:30 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: aoa: Return ENODEV when no sound card is available
Date: Tue,  1 Dec 2026 12:45:59 +0000
Message-ID: <20261201124559.2996-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87h5gx1lyz.wl-tiwai@suse.de>
References: <87h5gx1lyz.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
