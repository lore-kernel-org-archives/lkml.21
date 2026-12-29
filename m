Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533746;
	b=ZLO5ZmuydVUgPdQ+xEwhPW6Mn7FrhFWCbMMkroJgVHe0/SrxlcijtXs0kDLc+OtlwWF5
	 vLgEDi1uzzV0iZRQfiypOdcyoU3SECQ/bUfR0J3VfYLCC9cRGSBEtyFwJyWUpNWRzjK0C
	 +62HUKsgymFR5sN33z+XNoY+t64W8cMcHwrDCKUVkapS6uD1v4wB+Laxo6vk38e0Jgu6L
	 fDD3Pg+a+fxcPzNWPYAxIT0hjxkG+StM53bMO+TGclUYq2/YvGVrcIa0W+K/t/+uI5DNw
	 S5FkBpOypTac9YQhCv6YeRTUUf+a4TvEpCqNt6gA7VBJJuUx4B67ytcObXoI6UFD7CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ee461J4HVYRZ1idLx+plj0pTt6CiCgCIGlSEq0iU72U=;
	b=p1gaJgNirZB0IVj2+xg74X5N0Bqb75GsnQIPbWpFqRRE6MOVnJi2QKD0IKjiwfQxpUWW
	 660EBGOaxkTvZQAgEGS/DzyYTz4KxIXsCdD8py1LkKtbukChNlJXy9lveo5BSJBBl8813
	 JP3gVDdHGuVWrGUwTv4os4kw3xYOrhehvO0xUwnNSTOD3ZEXArwLYh4dkbQICHKUFhUd6
	 HqUzaHoYGPI9GRutMHL4R0IBiqt88gClBlFLOZpW/sKRVW9QaPZ99qkBP7BrgNB6pAw1h
	 uEMF5BkoqNKWFmO5lK/NdUvezmsQXAw9ADmmeEAZLtooN8ymWKOgvavnB1WjanMNKZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QA+bFH29;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CEF606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CEF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QA+bFH29
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso37218745e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533744; x=1799138544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ee461J4HVYRZ1idLx+plj0pTt6CiCgCIGlSEq0iU72U=;
        b=QA+bFH29J/d8B2wn/42LbQwFO0cBHawghoYJY+9ptWXPTCNAHv9AwWqSCWvYbXfiqA
         h1FQPNx8WH/PmFG/i+rFrFt0mPlFEa3arIDFCcZuYYRskQ7VjXgdexuy6pwxxgFU+yH9
         Jagm05i/8HBNIKOg2uu+YwRnr+sjdTigx30R4EWtn0f+iA3BxG+BC2iX+5uLyQaA+zr5
         V1ShJQGWppVkc5zlhFr0cGe6yZSDH5pb4ocC+3qKzrI4PqCLFqZ2F4xU1iWn6sA56bRu
         OyGsy20i7LxL4M4swhADIlrZLpSy5BtMIDuAHFhDBpybSg/w0B13D0uuE/nn2u4aRoa2
         pY4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533744; x=1799138544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ee461J4HVYRZ1idLx+plj0pTt6CiCgCIGlSEq0iU72U=;
        b=JknG6Me3mOiihZi8rqZ6zvGAPKcDBQepon7BMnCzwEcCMGetDD2zJZ8F5D1y3hnuvV
         2Pf5QGo0d4eJopTIOmoc4mZrELI37oQZceCM4ZJiHu7ypfAijTqC9VI9L/VoXpvfnIpN
         EpIMSxnoj/95c1MIDZxblYwMSdlhP4LO6oFAUuLPLsJ015uK/bbmj1fH6k63kakvI2Eq
         Zf+wQ2pdp8XerBbqfYzgGIymUetsvWrv9tZg7B0ZkN3YNUN1Dw1vwdAI+9agtZstVgQE
         xIyKCLZmin6xNBCkswyYWtjv2AxL1t0wFx8heYiDcMsJNa3hZDwW/YV/bVtA2+pD7zuW
         5dQg==
X-Forwarded-Encrypted: i=1; AL+hErHgP3JTTSGVAeZ99TXrUQF8/NZvO0yZpnSJzc2TJykWQLyuCWk07c2lxUlX8lM1U67nhmvqvpf1reXu8po=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnOiqT77H8h1ywObGPFg6woLu2tEO0857ZQJ9ZZVO/ET+XfmNN
	4rDkIbJ2QJklyUm2Kj6/VZ4AA4h0tzVifIDHM3qFTJGWvbemISNwv9pyzyZktNzm3SsOUAkPhNQ
	vsIdyL4s=
X-Gm-Gg: AZFdTZee8XWM+xnk540krGFnIcMY7LUC+nWYYFlO9gw3iSUPLCm4vJzdMFwZ5K5YmZS
	Zrli7Ykw2zTyP6FbHiL39z5/EJxdBuRVoY9tz/s7jIJPRqOTjN24KOUrZPM7yhk0FGom9Pm0dG5
	6ltIIQ5Cw6F/3TM/c9ttgbR1LYQGmLxoR0BLdVEwrKOoBM5xwpfICwNoTXiGeofmIRseDT7m5vF
	EQVoQH19kkzoE5llLE7LbmsQD2kiROzQG8955ShgwDo03rIK9ATz3Fwsv2z7zO+D5V3vZ6hNTZ4
	UbH/yGPsDuZFq3n8YUWZOI/aidIcJTMTl7RjjalI39ASmmj5SbsSGu8kDcdNxMLH5GCoORKWzlG
	uYEYxmdlP8+K1JcEY4mpFK4i1dikQnzBVSxNIBhmNTk+HSN5Y4vgAKm2+KDVYQfPDteupqtTPXf
	DbyPTZfgCTvEjKFaHIgznqT+9C5hYLjSbBl4kfzmv92GIzEq3SuWbzikR3rVz++pOrI2Xir9mum
	hf/QrSxoaHvADT1jLDElQh7Lg5vdNTpkSCa5EW6oj0H9LZpU/suAER2MBDCx9xJskzx0XV+2TF+
	LAd/uIqRIEUgXUlovf6ESHpRg+JbGmPM59rwsgLdptoU8PPgYq3Jxg7IGLtWOkYNEa6u
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr333493985e9.4.1798533743975;
        Tue, 29 Dec 2026 00:42:23 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:23 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH v2 0/3] crypto: engine - fixes for engines without retry support
Date: Tue, 29 Dec 2026 09:42:23 +0100
Message-ID: <20261229084222.252318-5-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

Two crypto_engine fixes for engines without retry support, and one
omap-sham fix they need.

Patch 1: omap-sham can free memory it does not own after a failed
runtime resume. Patch 2 exposes it, so it goes first.

Patch 2: the engine stops for good when do_one_request() fails.

Patch 3: do not wake the pump when the queue is empty. This saves about
a quarter of the CPU per request, one request at a time. With 4 threads
nothing changes.

Tested with self-tests, data checks and injected failures: patches 2
and 3 on S905X and under QEMU (virtio-crypto, with lockdep and KASAN),
the whole series on BeagleBoard-X15 with one of its two SHAM instances
disabled. With both, an older omap-sham probe race can oops. That needs
a separate fix.

This applies before or after Chenghai Huang's series [1].

Changes in v2:
- New patch 1, omap-sham.
- Patch 3 (was 2): release cur_req after the completion, with busy,
  which saves a lock round trip (Sashiko). Measured again.
- Shorter commit messages, code of patch 2 (was 1) unchanged.
- Rebased on current cryptodev-2.6.

[1] https://lore.kernel.org/r/20261208141644.433987-1-huangchenghai2@huawei.com

Link to v1: https://lore.kernel.org/r/20261209165444.627291-4-jmhautbois@baylibre.com

Jean-Michel Hautbois (3):
  crypto: omap-sham - resume the device before preparing the request
  crypto: engine - finalize a request that do_one_request() failed
  crypto: engine - do not wake the pump only to go idle

 crypto/crypto_engine.c     | 24 ++++++++++++++----------
 drivers/crypto/omap-sham.c | 10 ++++++----
 2 files changed, 20 insertions(+), 14 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.47.3

