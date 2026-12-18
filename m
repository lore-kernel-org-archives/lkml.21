Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584220;
	b=L07Dn4J3TqymKLK9Q9RgWiyi1op4iXzzQqRa6tbS1+LsjPLlTfRL1YIvcjP8otbxiaPC
	 iIa8tYSHuoYHVmDtOh18XayeKjoOMSEVt2NVWIrDj2RNtccOjRVR8CP7AvBXP4JBd6OTH
	 a7BF92Y/xt9isSae2Jd3aXcD+eW1R3zGDAonTpRaeYRGrk/8cvLU4Qf4NZJNDV4xK9rDJ
	 yNyN27f+YnN7DPtaGOyu7O7gixg9Rs9R+DjU58Z9San6GVbNZk17iEptRvYW566eOP4cm
	 MDztsW9+/TxhDyMrOfP6oltoWyYIS7FDO+CwXZ9ntPZ+bkaJ4emCqO6eqg3D/w09Dyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
	b=TEyerR/B1FpAZaN8NlZF4H1D0Pifr9lQuz5EqvrJSTzTJp6LoyRJWDOUwnwBy9ikHo+p
	 B3pbR+GqDD0ve99ryejIOfq7ehZDNaGWycI3pjWvBSz0DkTWonAzmlip7MPj5AcMPkH3q
	 6aLUcKZiAw4bgXlS5Yzqg+l3vmAIyg/iTPo5OxKtV4Tltmw6FPVeQ2mNe86+LziTCcWT/
	 i/CVVT2zrECm3REPQUkGsrzzEeS2rjI5LIR4Rjcq8lXYKuFK0ksa2f8hvPM8/3KDSaEWc
	 fh98R184jc0K6Zc57VkG/3hfWKJNfJQWY1Kt0b+r46Sii4tJs8zWH7c+uYQYCtbP6Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Xf3HlAoy;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BA0606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BA0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Xf3HlAoy
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1296788a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584220; x=1798189020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
        b=Xf3HlAoydzbHtJxCDUbTofzcxPomeP164+DogZXx9d5pI2h6HT9QPbRbGpdkEfLcWU
         +mD1c9PR20zNrdLtP8QiVn50Q4mLV0C75nc+sNnSIdndtl3kmAVa8qNzQC4SZ4YDxl/i
         0c0BzN24030iEvz6huTrAzh4jKV8NB0W32Eyhm99Wp1zXqnArU+rZcmvhPIH/uy6NRGG
         3ThU65OlYTv2z8ejxo9ElzDb3SqgkL1IxmX3yDd6mLb8ktUrfR3uUTTJOoRobGdCBGef
         kU7LktjAXj2ZsA7b+WHYeerJYm8/6aAUHt0N0uRdOPqXDe/sYiBQAPMbnZvHaSyppDxz
         CWjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584220; x=1798189020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nQMNgYQmXprgSoTScPae+tv2+7NVzA0mWamcEkRLDw=;
        b=LTq985/gKJqPo7p5pDy1KC/7FgoHfbLttxmxU/TDB24SdqdPBP1M9r80nOFTqeCcZT
         OPvMi/1eYDE8qrMJe/Lm5XCyec17iP66t/4dLZUf679Tdd5GL/5U0su7EZ7ZVohZsaLr
         pCq5X7A2z0z97bk6Y9cOfBJhWVgixJ46PRxAQgkNuWz+Ph90Rkjuu9sobYlxhqLvfSDI
         nJU9S0p7EjGZgSz+3cxaYldvrDrxC4vkL+MBNjHC7VmXj30dDBhmH4FOMJD6D9qJHoSR
         WylpSuTvPfxcgqbnUo8IzNKIUV0DCt0LMR6Hs4ZAUJpEGBgyxMizUyfT/ypWNntYpQoZ
         tWvg==
X-Forwarded-Encrypted: i=1; AL+hErHvFE0Bm8A8G1rXY+2hAChsj3oN/BY3KeK9TBlcWTIENgTcfoDAdy6rX5ASIIRvpIPCKDF1t5d1LMBWDRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEclkSLrcOTciEvRtPhRH13e2FFCw9vL8ilEE2FTIWqbg6TSGx6
	Ld+JH05FCGUOA8Kg+pRJn/61ouyfBuMrSKq68sOUM9j5V0nVJtS3pnjELVGh+1mtBko=
X-Gm-Gg: AZFdTZfaLssOr6z4vw8MQlMXclXsUeJGO/I3rOQLC+U6hwqwUgykuRlH08csnOMSr8K
	AUTjxgLuoVHwSsMFHW+wHfGqUsKuKgB/9D83+9CY37XnJKzXZDNai9WKj22RLzB5my/3FLHAivY
	/pR3cqFOLizhHTZPCdGvwnwsGbxj7Ul4S3R7w+vYyNmFeLZt5QWyiOWgRGgwKUJ1gqeuLTTdRZF
	PCE/B82m5Vg2YSRBp9CC9oZkap3mD8vf8cBp/QCRPoYxwqkd93N7HCFBtbBl1OzGLa45h/V+YEi
	J1Wij9VbtVJGxl1tNU8d23Ox/8r1Modu6xgIHmkWRFQYJ/scguWvfOir28rxETiVw5Y++Tx6+4i
	ksElUHlahv/ithWTIIHzyVjQSsjFrff40/bPy4FTwyGkDsUQZEg4F0d1uybRsqQO9940+bIPe/r
	a958JOlPtJnPon064EYRolEhqd451IRnM4FgQoJwyMxL/UTQrhjYWBobjhkN89Qu/HMkPALkQm2
	038+xL6wNjeBmk1odutdhr17rdT9pzHKaHbqLCl7b1seMF6UOoQ/2yMdD6tzjHWX4skxIaQvf5A
	zprhTIK0qrTt23kGUipuAEbdSfONSqr5fe7X6heFCW/dxQRO3It1hzXAUe+aDltds8jD3IPQupa
	guy+pq7iRWetzgnhvV1kOucFughR/pD832Afu
X-Received: by 2002:a05:6a21:6116:b0:426:6a79:e674 with SMTP id adf61e73a8af0-42b453d80f9mr1374396637.39.1797584219841;
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:59 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 02/13] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Fri, 18 Dec 2026 08:56:45 +0000
Message-ID: <20261218085656.3904602-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

ftgmac100_alloc_rx_buf() takes a gfp_t parameter so callers in process
context (ftgmac100_alloc_rx_buffers() during open and reset) can pass
GFP_KERNEL while NAPI RX replenishment passes GFP_ATOMIC. However, it
calls netdev_alloc_skb_ip_align(), which hardcodes GFP_ATOMIC and
ignores gfp.

Use __netdev_alloc_skb_ip_align() so process-context callers can
reclaim memory instead of failing under memory pressure.

Fixes: 7b49cd1c9eca ("ftgmac100: Directly receive into sk_buffs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 3bda9eac81530..b1e850abab660 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -440,7 +440,7 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 	dma_addr_t map;
 	int err = 0;
 
-	skb = netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE);
+	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
 	if (unlikely(!skb)) {
 		if (net_ratelimit())
 			netdev_warn(netdev, "failed to allocate rx skb\n");
-- 
2.98.0.rc1.299.g237ac43ce3-goog

