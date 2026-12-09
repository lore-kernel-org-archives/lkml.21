Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824751;
	b=tRXhlJLLOSimSKSgMHXuAKkcipCcHlb0Aogln9hT0k6+ExNRfFWcEzEo1dc4n5fxred7
	 QPslJ/NmsuQ4Uu2y0DLCTbSNefiZ/Gb1B+qI3KmNAuHw0mSyCQHZdqjUXOooyHLQ+mtDL
	 MhoFHFYinZlhwl5EcwgTHmM0/HCs3EF3dux9ZthokYfBg9FESsOjZAsuXPGE7RyN82gVW
	 LrhjscbmbNlUAQzSPr6lkRAggSVLpR2ANjmkIj9NrxVVGdZnLpJyeF9BM/uEvAjaQGOJo
	 Bz7F4t5yqHUHeCu6eS/fu575eWU8GnI10e5PNnWuh8HSGAdEl910/osmqKOwN4kTkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
	b=QZXxyNsrPxAg4fYaGArmTwU2Vxw0Qc6cSqIiS+4M7FYEFbgXTJq3j8cyrIKtcEIIRpLW
	 e0vmiZC5QEvVePk48H2ZF9SMzMw8WzO2tbk974crqcG2KdoCWFcGXJh+d5Py6WhyN7E4C
	 q1iPvsle4hxJ4LHboQ5LYes21PvYuwLw71bIwAv6RdnRKuSaXbBIC0n2WDtYoWmiQFPlU
	 DvcKPHw4gjp1kPTfSUYvbnvt3m+np6eJnSECIhKZyM8HfimX6lq/W2kU+QRP8EwxKzJat
	 n0HVUlNXOtdPp18D87ywOT2XwmaxPWfU9gMIDeET7boGhGthnAf6J0K8TWM4Q3Hhkrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ei13MOBk;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F50F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F50F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ei13MOBk
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso756146b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796824750; x=1797429550; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
        b=ei13MOBk1zaHd8Y8BBhIUy2Tv94vu+2U48Ht5mIalPBUCQ45y8DJX9LpnlJB7lcFht
         SCg/kr+w/0ltZH+SFAzFAE4TpS0g3QBnWHzTfAAREbxEClE0Q6W2DPH2WQWmBgX6RoDB
         wbd5IGQ3vAYLpHOFbm2RnvEBRXVtoAOwMgfIQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824750; x=1797429550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oChRQUu9A+guCb0bG9zfIp09jI5mjYcWIU+CqwQ4ItY=;
        b=SlP63biEZDQWWFPFH6vpol/bT9j326iTS2Yvsb/trSKjZ6UEs0san6kV8VnW5otil7
         qh6Mrh+ylm4ulgUMEs9PVonjRYTvAwS47K6tpusDSilwKdeh+/bOa1qpqgoZ55SkuAvz
         S+4AjRLt/WsoQaWbfwkEVB/9/9X5eoeUt2ox6xo+7Me2alHg5+zIGk/eMy+QWXGwMNEp
         up0KlLQzkU7FdC2r0y1q9uk+qwOEdVivMnAFUeuEUC4xhkiLuRx2nV3fqSB4YXlwJVRh
         bDRBf6f4jTpQcFWpIwtgnvYg63YZPhWrzaXptFUhiJf/pPhHt2Jt6NLMyd4SXH7kFHak
         k/yg==
X-Forwarded-Encrypted: i=1; AL+hErGszgyOgYCpW+i4NoL0Jxyl1pbVEZWSrxqTXPGsQf71e4vd5H1ZFNtGDpkXHFJ0ljRNn833vuIZUh5sAG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz71eUGOj3gyAUzS2YnfJq97sJvtxA0XtKVzDytp62yjF6EWAA
	NcnVjFecFfFIib0l0EEhyQnY47nKIhP423NM2+M9FeirZPk/dYSOywmKo3SSKFr4Rw==
X-Gm-Gg: AZFdTZeDsbikJOGcOm0/emd0oOihiKFAAXyuWFEW7y815SrdKupXkJbqn1OUOrdJzqp
	gu8/QHvh3urCOSE1L8Pl8eOEeNzh/dExact4Su/FC/5TejPBGrkTrNBw0Cr8inJ0y9ulsl4AFDi
	ZBkc3Oa/Oa0Lgd95ks0zmiDE/1doCSw5E47jMJZs8szEWM/XhQ31kFxEYAvYG30iN44x2xCMfWC
	FU5FHViczcLGZN/5zDwSfesM9lPYQxTOsBp/C+tFpJ+tlu5c3+JWYpqyRkWV1JKtiNZ1/UAKwG4
	6EBRgWWjVrULimtUpL7ndnhN4uYHMeIsk8+kfZoYrfUg4AM46DC8kxppOezz5nuLZKyVwX9hU1a
	cLjqcARHsrqGE9QQMPClbpfIYwU5s0MV1Dr7fGQL646cR5KpKli7ZT1XQpiJKnFZnvK+/8fCYJ5
	fUf9iNXU5xcPWRX2ggICkAnTVo/jpdFkL69yCp2hQoxiSyU57yMuKfQKAVfCL8x3a9TUg4DsXu+
	Q9V1CjuXli2F+tG7mBdFc+DKNeD9C9PYeDMU3ac0ITdfph6wlO1njl37HbcWJU8ePaT9zxITfh3
	+5f9ZjSddmYjCfRSWZ9PoQKJUnZ1s/iKNRyqhZF9jg3hlVATcnPeDwvyEfg3ogesafw=
X-Received: by 2002:a17:90b:2884:b0:3ab:36c4:b502 with SMTP id 98e67ed59e1d1-3b86f5082b4mr3110552a91.30.1796824750578;
        Wed, 09 Dec 2026 05:59:10 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c26sm16941785ad.13.2026.12.09.05.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:59:10 -0800 (PST)
Date: Wed, 9 Dec 2026 22:59:00 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axleDobSF8-UO4Ve@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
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
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>

As a side note:

On (26/12/09 21:24), Nanzhe Zhao wrote:
[..]
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?
> 
> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?
> 
> [1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@xiaomi.com/

I have never received this email and was not aware of it.

In fact, apparently, SPAM has a ton of emails from you.... gmail
doesn't like your email address, for some reason.  I'm surprised
this email made it through.
