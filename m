Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268035;
	b=mVVe/qnFKVXbxqWpJT29AIdpspA4qJlmKnJlKX/7KV78YFJ/kDoHp7flwKf2sLATpBL2
	 ph7nYrpdxFbV7TFtrWtY3Btu06t4Lhj8xY8UL52jJILAM+SRyCbwi1ujRQ6L1oLNXE13H
	 DZ3FL/NTGoTywIO4fz1fZlvs7fAdLfDwung3vQD0/ekTs9TP88rRP0vZ/jY5rr97OBaqM
	 y7z9XS5Do6lebNPtX+LSmBglTgHsfgdNEPC34hOEbjL4EQveGNISvBa+rrVtpG4CNypLs
	 f6i0Rro2vWk7ksNiWJI9iiFYWuIPr5gxMJl83wq7OwxwxM2XflAyAD+1u+5mpmZweyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
	b=KKStcVDtv2vqJFNFYziPnZaUV0sLZRoe+4Z6IIyrPAQioHLQcGPCf8dT/wtcQ0Z5OzYX
	 vdYWJVr7Maim1Tu7x0WTmdP/N4HUxS5xCqSz8ZIcyMqiX4Jb3PP00YKGEcgmb67dS1BSi
	 hGGah9hqGDX33lNDz3E9S6WiKt505MDcm5HN9osmYZRZ3EGfp0CyBvED8jFdzTDb1segi
	 nqjStuQF5Y4Pxe9y3ETRDb3Q2T/9ZA9BFMAOLESpQzqDZw5kPh3KxICitawn36XNbVppN
	 jn6vmcWjegXg8HsWO6j8tUtHm9ziHWrWZT0U7XsJZ6LhDQp8Ey3EVHPeubA4aiQLcSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZUFuvAZG;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2943C606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2943C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZUFuvAZG
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5663719a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796268034; x=1796872834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
        b=ZUFuvAZG6Oj0gZyQMd0WDgyVCymYeTWhXZCe4p/wrocNl++6EWcaySIUXalVuNUcCo
         hVMuhJn3m+gQQNM9gRsmK6mJcNtNFSpbJI5bhnQEUqw800QtNhccNJWruo3MnZUS38HW
         LCufJanva6CUhLueSYVtuZB9ocY1y1OnutKdVUkxpeRHyxF2D9PhyIN6SbhXABWJoIus
         YrDcxAk6xJOVdzv4Y+lR7ZXM4qdAzd3XqvDn2Lh6ickTK2h6qkSWYrOOtyqvSMhzjeWM
         LlePbJp+5Hmo5deb9HsWsF2uyjDI789PkFYRNVC6dNAGxXRNZ4be2EDS+vewpCqPcD4K
         FTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268034; x=1796872834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fa5+/s4C8bANdG/qbg1265bGnG21v+Ys9kwVkAqPoMw=;
        b=OxzOM/6cnr0CxaMHlCt6Ui93vPTpXKkp73+qCHPcYr5l3K7W82mEXhhh0nvo9mstsw
         7Oy/4uUDykSO4TD0azANnzkApQ6RTKxZoJl7XOdyM7BuWRMD5mlCjEUjNftPXLEMnnqS
         jEqp0psYvyfAUJN+rMnXDjXTq8oknGNnhGXWT53/0GY3z1DIUa7oIoLN/6hn3iw/9BLZ
         ff10tSzoqbUaECnjFpJp0iDi059OgyAzmWCyKGTCrbzOEOi6sQXCSPsVm0o1yYrJUAce
         Y/LThsJr4TRWn1teo3i5sQrL+9hr144UAgOaGQm+M5zSUmqXB/SxPoW0vdrdfv1uxAI9
         oJjA==
X-Forwarded-Encrypted: i=1; AL+hErHEfLEe2Mrg+NlsB2txv3JBv+NEkyPDjrk6+ayvhighHQpVmbfE4DnN4jY4MENeMaavXUP8cPL/3/oo4l8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3cfXKAeQ1UYFAOAIMZ1f4hnewzpY4YpOc+fD4KUpcgPILVgOZ
	zUPLTOV42gYLym2TSamJ3poAnt1HxA770W7vxklRRmA1n2U0i0hri7Pty5CKOqbRRw==
X-Gm-Gg: AZFdTZeqj8OWWj2CgAOl5WTHT6V3gZy25g/iBzi3bsw38kDy7NDF+cmhUQqm2wHSnD2
	PNF+0vbqhHseIoFk9PgJXs51qtppm5kPJpZWIG+/FermqwN/hdmHg9SHP1m2ZH/iz3RhMl+oVGH
	kQ4AnjZEHtefxcMXE8wkkTzKOfuT+YSojopOuEFBrfB7j4/MZ7vsxqOODtUrfB8E67bpUFteiau
	JxEA0wAk272a3aMijfX3w2MIDm5zXvJmLQkyaKi9pVrJFHZDHRtUw2++zzAzPEdkqim/+qWQYIg
	CUYYoebnhiA/r6FfNXOQd7Xw0/zZ/oTCUYA8pgeubK+lOFp4paFL9U5f5ZsKp8PzhipL3wUVTn2
	k9U1KT1lY5qz41CsKE/oSPKXlPH6pwnOmQ077kwvj5o7UnIVXEZFLhJBVLMp+gaqOIpy1G7P/vQ
	jBdDNpPCqdSZFpK5+3S/+0dQDzqQA1sQwlfbPKr1hYPD+0hqYQmCyRP2+M7xF41vyc6GCVDXi5o
	r7AzTwslrXcZKPVqbOHgFwKXlnJpaq6qZ66zuq1nR1MwTFalKXdtccV0jPs7JNaioIUkj+nkPq+
	0FAN48eJpzvLd+DENbzA1s6lV1ZTJW8A8Xn3DWFXt0RufaDR2hLX0DweX5lNBsthsFARGVuINDN
	emjjo2+x2oh8d035H/z4=
X-Received: by 2002:a17:90b:39a7:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b41c961e33mr41213722a91.39.1796268034224;
        Wed, 02 Dec 2026 19:20:34 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b457a58d04sm29141298a91.0.2026.12.02.19.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:20:33 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s-vadapalli@ti.com,
	rogerq@kernel.org,
	bigeasy@linutronix.de,
	martin.kaistra@linutronix.de,
	vadim.fedorenko@linux.dev,
	r-sharma3@ti.com,
	robertcnelson@gmail.com,
	horms@kernel.org,
	nm@ti.com,
	vigneshr@ti.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v3 2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
Date: Thu,  3 Dec 2026 10:20:26 +0700
Message-ID: <20261203032026.3938698-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179626594448.3146.5046422925015545198@kernel.org>
References: <11860c23c6bf9e54dfb10715615641aab8415ee1.1796179313.git.jjc@jclark.com> <179626594448.3146.5046422925015545198@kernel.org>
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

> [Severity: Low]
> Should this have a Fixes: tag? The EVENT_POP write with no wait after it
> in am65_cpts_fifo_pop_event() has not changed since the driver was added:

I omitted the Fixes: tag because I haven't seen the failure. This patch
is just to make the driver follow the TRM's procedure.

James
