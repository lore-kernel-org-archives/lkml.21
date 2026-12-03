Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267053;
	b=cu/W8ujZZPVRrPdkjbinTHDgZaa/cm//15bw9H65qrUzLYJfOzMQpUxgAdqAtuY8jrNZ
	 ca34lEJDX4irPsTXcl8Ius4zHdWOGE4TXIn7GUKyDQSfJJc666eS1ys8C+LC+FAn6DWxP
	 ufvZrRKfP6TxvkLv1fPzOtDcz+vBdLAAM5BA3XeJRAqlXDBjw0wiBfbedDm13Ik4TFLPU
	 GsNNGsEEPRsckwCRVQXoVoZJqIyYO3U+0ZgqbKpUQX1fVoVdNbyv5/7tWjpmn/U9XKuql
	 covfk4IGVt4d3M1YPB8Weh8VvWDhdb0Ao9lgVc5lFnr9yc4Nyc7WazuJclTG2EDugEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
	b=rIWMk/2p+J+Xs28LD/1z12J6twXQlhEqCug5gcy9r9muaRUMV1xGhdJiQqQd/SvnUe5B
	 Dqdk4l4ViPI/yeXUWEno+Bo/P6WBNpq5SAhUcDJqTfdlG0x3fBYNqVBIFSQaksx9LzujB
	 fCE54a811NOPGhm4Zw3jaBwMj9uZqJiIkbMXm6anyvzlYS956yejlUfDZFke2JhSsarsO
	 fVHQ5RTNFqfY+zZp8FOh3zbPajoJQsMOSQlqMiC2FLYqn1aOt3NHO/r0k5JViqUeF+P6x
	 eXmjx0Fpaysbk9ZPqlsQYZQlzNxYOYbAR6f9tiX1jBnDpYko4Iku1pDhJQnDMFUTNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaGh2yTw;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2A6606A693
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2A6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaGh2yTw
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so4474435eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267052; x=1796871852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
        b=yaGh2yTwVrnFGB757HSwOQDPqQohazpt0OFT8W+w930lHn1ajDJa7iseg/PLFWS12j
         q1R3CIVEHplxqzhg9LQDb70dqf12oQ7PHP/3jcQ267fDK1GxaQHaJhtGtr6SnK/+0OUp
         Y+QM63w472Et2rTlLcEkuknSdhK8Ig7/AK9Rs//oMHvtczwT/LAbT/Wg7Nat5FHs8viP
         Xg9g68aFIgQARYehdUfbzw1dLJU1DjIOE/oP0IWT15D2NatvLrgdMZ+DiBvEdvbOYo18
         FVGZsXYn01H35Tknne5Lvjd4r0ewRE91kUr+ZI6fUd2Sqexb2WZUA7YO8fUNpD1q0vUf
         IHlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267052; x=1796871852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
        b=S+AD/N0T6PvOiiWoJNRfg1o/Tie5oZ+KZfdKcQloAK9vLBQm+lQINpXWiDlFutVAXG
         v15FNyJCZ+T+G3PNIB7/iRYlZuu20pESOkG6CVNsvSq4Ew4V63HJpjVG4U1cD5IH4QJu
         XlwIP2PWiGzKIKwn9AcgeRpuHl3DWNtQk2JsDc5SmVkRbW8BWthjPfd0SGLUROG8veaL
         Mr9PFhtbTgqkeTtpZvcIPwwn0Ys9BGRCadaSZPomQ4jSUflR/w3Yezg23qm+ZHtlYbHK
         FdNdq7sBm1VbVCko0Jta6aMh2Q/CCjzuZ6T7oWHELLWg7ILJ6ONRFEQQlrUDlJ5LvGyG
         mkig==
X-Forwarded-Encrypted: i=1; AL+hErHBkWVEPJRhSDGkWZLM1uzdXCbkaLr1V0m1wTxFwu7fX6EsrKTETaRuSKCtI87QscH/BKP3FO86uo/6vXo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fli2Q3Dt8uOM7wM5j8TxRFr6wlEAf2hcgwiFigwMvJllSm4or
	HFNdRU9fOSZvbvn6+geItK++tM2P9tikI/c9k+DLgFpx9tY/exHL8DCx
X-Gm-Gg: AZFdTZc6Ev5i5RtLQwi10sv/nyHnJalCVVzL3tKlWrLtEI5N+Gwm+bUMZj15NZNcfrp
	qg/mXVrAwOuwIsAq4O3LGLdklEkqwABS1y4rFVuanjwdXN5dR4Rg/A1Wb5bxHdytwomXTwV0aTf
	n6ja2/KPX1061ieEqWMjv4y3v/jYYsl2NjRMt2r4uASrRsXyJlvdCPOeTsPFpbHEo7r7qLCyXBQ
	9wwN8HoVtbjciwbJQJeGudrsdi7AqmgB6wZD3gw21pL/rrs+ioiCHWTrOHrTmLFVlmIvYcexlMh
	W3jYmwoL3t+GGX0GEivDvBB1wqR4Bi3rDB1cLl5N4s1zV8m6bjYZc+Lu4Bf2lbK2GyBub1RV+Id
	zFS3fb0ZB1XNmtT59ZOKiQTxK5ay3tMWAKiTl/B/J5L3cFHlBcjVtIGvZthnO4TT8CMQY2WQvMu
	TGMOTcs92OgeqwyxdOX0DTcAmiNAh8Pdq+HKTCHEyw4/yhtDCDk2BoYfIwL1269+Pv0N/IQJxQ9
	kb+suiARwickMgwDEk7pfsPVO5+CYGV4BM+/2PxW/RUenN0x/l/eh44h7dKmGQixgPve3ENv4RQ
	17YiTYVnJxlxwTk7Twlt2OXkqxoCS8ciXqzA5yiBh3DurX74SLKIy08=
X-Received: by 2002:a05:7301:d805:b0:387:4455:b38f with SMTP id 5a478bee46e88-3874455b9b8mr424602eec.32.1796267051577;
        Wed, 02 Dec 2026 19:04:11 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm108654618eec.19.2026.12.02.19.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:04:11 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 03:03:08 +0000
Message-ID: <20261203030308.17770-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-2-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com> <20261203024338.13729-2-pmazzini@gmail.com>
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

As Sashiko pointed out, this is missing:

Fixes: f5e2cd34b12f ("pinctrl: sunxi: allow reading mux values from DT")
Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")

Thanks,
Pablo
