Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584224;
	b=Pppb8Hu/FxWmnP2xmPYBxipMgPblpZjzR/UXPEjXYorO3QWxWOMXrAhbhbcCiU1aU1e1
	 astSiNTTUnhVlE9XoJGh6+qg2DgB3AcPaNSVE7qx9itpofVZgC3Ll5twe1J7rItiTjUbR
	 1L8zCdQzjAeaFzlYtRLJnT9gjJk7OemiDAluEBZPPe/wsQ2axnyvwySPrCClNw3BKa0LH
	 73VGAGMjW6wz9ZO7N9hRXQFxi7gZk7FVxkhs95SSKlXp8gJMPMZn4FHtSzPG8ULBvmvVR
	 JkUSDKtOjeNIoT1M/kjXZaEjNP78n1iOdXkTTl55OieD97epoWRgl1ZOrSxGFUbryOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
	b=GqL9B+ZYmMsdy16SG0A7qnF8r7HoQoQoNzvvbwNtp8z6pnBknvXBMAlXTq5TlQnRKaYQ
	 2LPfok6ThVUZqKL9oFy53iDf7rBnNU974SfLqx+oSJMTAmb2nUk/33Qfdd5oscfxo7zLY
	 K/wX3JkOMaOvkRLvSeIAaKYPbSNMQPxiTs06oHnkiDBt4C29rp2NT7of2RlgzANOY+QfG
	 Mq2v3EcaCfU2dD6pHPkxZuLeahzIQGDGfg2t0opeyUhiYmjTsJoiBwyzkDPeb24mW8z6y
	 5KAk/hs0dPCUGKhfdZOp1LG8JbhVmivBm/pNLxaTYVAF4yijBVCciMeTLoA3wLXZn4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FpgPG21U;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731AA60A2629
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731AA60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=FpgPG21U
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1296824a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584223; x=1798189023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
        b=FpgPG21U3dzeTvW6SXGFUPyRnvYsSTduzEkgIsVRYSPNWgTySy5KcY1K2/Z9dynJ4Y
         h2v0jsoSN2UNefYdMdqXaeC8rJ/uYbDQ1M1XrGMwoQvt4cUfOdoVvy1AF14pEXdbO8Z2
         tZ3Id6thro2uhjd8xOGlMqk3RcsyaJtvy4UmcH0S7f/TJnq5XRKs8jx4rAVX056HhcYX
         0TGGsmFeRrUicwCKeJFf7zMEYiD3ZRkbnJuRvpt4LpfUV14RCizFzDStbCqE1aakucna
         XigdGZ8/ERMfkZAbzKKjFeEYsZhd7GOgnzpE7RfpZu81sKao3qEyivRwIZ65QbQVUzTn
         mjGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584223; x=1798189023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yh0JvPrMJ2E1dRSEQuSFgJcTChclLLerZ6caEF9iQnU=;
        b=MGkMK3UJqqZFH5praJjdCzqKSLKp+GCyn+3wDeYkeUf/hiXO9cS9gCuiT7g687KkSo
         yIdiSRazeqZfn9LIgh/fGzg8md0vt7zSNUnSbUCL3y3qBYk6M8GfWl7dTY1xLoQOC0wR
         olEPYNuJg47KTza1EYvsJPvz3xOmWhRQT5Ur7WS9qgQ5kCMcSPg5uu7olaivKk/Z+Bfy
         rWwOFmXsAAcq3PLcr52Ow0m7nDLDzu1pHL5ctoumu35NpXPgWtfXAETsuR6XlGZmhEwv
         h8M2xc6sBacx6LkbFrkpxm4Yo2uv4ahal0PrfGv/AOtYwcUe7VxC4G8Ex2TsRKU307j/
         uaHQ==
X-Forwarded-Encrypted: i=1; AL+hErGfTnKuYYKk23RjMOSOYDj21ATk4VIIOhgf15/ZPvLn34kWkGaW5f1+ZkHtqLZb8LRYVjQRzIW8P4PZBKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgBqoWbJh3cczejX7Dr3eQ9eCGAZnlDQGuPk+syxnZ+793600Z
	Xh2Gm+IVIw8ruANU2+q4OXzTmq6bSt44qsB8Auug2GfK0iyN0yh31oxro9SpspgFArw=
X-Gm-Gg: AZFdTZdUvAh16/YaAypUDcAfnpinNfHYWB9Y0rTzabrmAKFwdYVXw8hW+fLFuEqCA4u
	ZF0Aspa7uusHDVN0D8tI/pKOHoKXNRnSnzPIG/KBSSFCbGUB2pOJGuxQpzsjCj3WFfwsL9x91fa
	ixtYrWwbpzro0TAcplJ9agtmHNQsn6iFh1dhdTSK8AWObQ6SJsvcZUkN/NVzD75pTES3oUJ9hbo
	WN+VYjfrv1+IM/TJdATeMFmK4+o7Cn00nRN51A20Y6hWsp9RCjGcvQ4jDAy9C7dBpv10M72xplm
	UQA95AIlPGZ9/0FlabhK4v4j+bf02V79c0kcvwg/EkJuvofIo7Cp6G9XOsEo6yVjovi/y68WyWk
	WFNsW3BsJkuVldP/2cf5mujr33keZjaUa1J+YLXk+taI1pg4awTY5zaeoegek5zj8Ax76bRgU+K
	lPidebhwnSI7Sfuq5EhVfvbvCTPHFcDxhAmQS3Sj7wprM6OB/3eFW/EUrV9kSGlLeMGy8t7ErK3
	7RZvKWAVfkJt87SbacyMREOy4JaVNXg1aAABlFt2GNvgayEb8NYEfbYdMHhaUpYm2r0yzYLQPx9
	mO83iy6xmz/IfBNDjDKBZpPj82N3moYjnT7Ri4nYbMx2k5zpAu19ly3F/JtQIM/nD5w0uq0y+cU
	ehumWwKZ3KaMUFDR8PG9cDXA2T8QRNuesBkt5z1yiCvqmVTyr7XDqcc64KA==
X-Received: by 2002:a05:6300:218f:b0:42a:a6e:aa26 with SMTP id adf61e73a8af0-42b4220920amr1797897637.10.1797584222837;
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:02 -0800 (PST)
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
Subject: [PATCH net 07/13] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Fri, 18 Dec 2026 08:56:50 +0000
Message-ID: <20261218085656.3904602-8-william@wkennington.com>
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

ftgmac100_tx_buf_avail() reserves one sentinel slot, so an empty TX
ring has at most (tx_q_entries - 1) available descriptors. Both
ftgmac100_hard_start_xmit() and ftgmac100_tx_complete() require at
least TX_THRESHOLD (MAX_SKB_FRAGS + 1) available descriptors to keep
or wake the TX queue.

When CONFIG_MAX_SKB_FRAGS is configured to 31..45 (TX_THRESHOLD =
32..46), setting tx_pending to MIN_TX_QUEUE_ENTRIES (32) via ethtool -G
leaves TX_THRESHOLD >= tx_pending, so the first transmit stops the TX
queue and ftgmac100_tx_complete() can never wake it again.

Reject ering->tx_pending <= TX_THRESHOLD with -EINVAL in
ftgmac100_set_ringparam().

Fixes: 3948b05950fd ("net: introduce a config option to tweak MAX_SKB_FRAGS")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index dde3ebe055627..0801fade5ec29 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1194,6 +1194,7 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
 	    ering->rx_pending < MIN_RX_QUEUE_ENTRIES ||
 	    ering->tx_pending < MIN_TX_QUEUE_ENTRIES ||
+	    ering->tx_pending <= TX_THRESHOLD ||
 	    !is_power_of_2(ering->rx_pending) ||
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

