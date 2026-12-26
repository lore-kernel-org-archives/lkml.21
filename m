Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323751;
	b=bvjt4h4ga7jdI3IpA+Vi6To9humFy8OeWLH60Yd3u/ZCIrmSjINIVbpcvF7+SKL+MYab
	 qgl5dFoTZ4XjhCL5bd0bFFFcWrB6rDYptfMXY7e+kcXsE5pD9vAdObYRgoulyWEPj45zy
	 U74iAlxwqwFXDGwBCHcZrd+/uxJuSJDj+azt0FXMpd3YWM6JagOhQLxJHqyydvuK25QBr
	 a7mNserShBqTdyRjKLPOkoZY6uQKL7+LH1wcG2rEFID6q3cltXYP+LXcrT6OXcEJX9Au/
	 SDb45fGEtDFKHqpmNAXTB0do4SgLzzaT2Tfb1iOocWeWQJqMGdFxZQRPE4lYo2EJBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ei5rLXFaClUwzi2u5cm3w229zv5JsknJwUQHilHTHbw=;
	b=uwuxzCS3rdB6unUBg1z8+h0/tYn3giuA713Q8LQD078fGFq/qjc8xGrDbI2pzSJeOqT5
	 cvU3vuNszzUJeizqF4kxdOtWr4bD7yomU1zoKjQ++g+pq7zRqBdpo/Cvcyto+bkNYJ9pp
	 NhZACCEl22G76d52CzDqv6cYuiYsLd59qP/NC2OaD3rciBAM1Prr035E04sXi7IH7d+Vp
	 1wWe1jIh/QzJLV9OiToOJMhWj/2K20sC0MtoGTk5IZd76wgnEu7A/ZZ5JjjDV2Fm8sJk5
	 dAT2WZmiYy9LPFEqiLNN9mjzquChMOZkZfgf0D+hsbjYYU7khZ8XmLCdUvzbPOF7DGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=me1aWiff;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA491606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA491606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=me1aWiff
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b92245c36dso30806247b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323750; x=1798928550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ei5rLXFaClUwzi2u5cm3w229zv5JsknJwUQHilHTHbw=;
        b=me1aWiffS+v2F7SKeI8ZT52FI2NVzdhHVnCTkLLVOVKDfgL9NGkUCdoRSWJgvrsorc
         Fbbz4SJJzb/amN6QYRCKra6nrGq+KsMh8UPvtXMIMS1vyw/HYDjlelhc3GYOQQD1w30M
         tnHj7Juhlg6ANAServ17gczCi1YRE/NhPk+MaX9fHT1Hnz7zMktZJErKJPPcKMS9yO0y
         UBHrq3Y8stM+PXn+ybZtDnDZbpH996jaC1rzSI8/ZYfCzSMc2LToUFdnmt7lmxm4iejQ
         6y99wNPdA8IahPgRi9hHtZhbe54DsPlP99ARJRWvzVgTinLz0uubgGHDuw44eQprCq53
         QDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323750; x=1798928550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ei5rLXFaClUwzi2u5cm3w229zv5JsknJwUQHilHTHbw=;
        b=1XnsV5P4ncn7AyAleK1LBPXg+yJMqC18hHjvhbUdJdmdyrAe/zrh24kZuqB47mfsO1
         XoCuPxIPSAXrnkXA0RYwFJB7Jrat0+5mAwyZlpXFV7sLXDhU8VqxBEVy/VCTvjZdaZAr
         w+jZE8CuJb4jv28DYShvX8PBBtft8/77pPlhW61c0wZApEXJLjv1LfOSVtdhXTPg1lxH
         p5dkEc87S/+/+7m/SEBmJrwzn+C0WtnzeRGiM1blVNopL0Xxdy2pBUetiQ09oeHD0OYb
         6ruMGtqXD1Gm5r+jiN4pYDuWdtCzAjXGzlHeMoWjdr5l+LXIbj5OczeO5SX0QULxKU0m
         x0gg==
X-Forwarded-Encrypted: i=1; AL+hErGzVZbF09ELxWh7BB2v03GubXqB11WO3kqUj/XZnUqCB39yYWexmiPTLn8/8iH+36NELmpDgdB0CUg8vmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXNC++OQ4gQoROtYN1p+SU0F9gVgn9+cUyyCoSJeSJWbMap1/A
	QebiK9C4A9C1FYNYV72tYYnl8U7PAa7kqwXOa0VwwExm+q8RHdXhAdaT
X-Gm-Gg: AZFdTZe6Uq6g8tQh1edp0CrN7UcG3IwYppVs0kYgP1g5U5bQlluYCcIw4qzER1XYsVI
	oSRV5sa9RWfQmpOWA2QRC04fAdpdZ/O/zTDxUX6dhO1b1ZByPAdNTFd5UrnPy0pIk5VDAL8s9wn
	EEiVhaSHXWuPHRMwEHK+rtfknrHWFEA95eEmDbjjiFPaA/eWDWhZrh9MfLAQ2rsDErMkdv9yRIR
	CvDvjRbqvMsDhbscVQZzt0z3HyV+iASkNhndrE1Aw5FhQRCzLFn6dPjTWGt2/segiSbbwRm4VRs
	T5gtG6PkkiR5hvjuqTEQdlb1P0sCUxiFd8zzqAvuZ7mZTXNwYlGryXp57UHM9K29Ujg4JZOMLp4
	AypXZlrcP2R22rTC47J1CN62IKz+4WfFvFg50UwjwtiWxTec8khybbeL8GjwTC/6RIi6rCxtI5E
	37FqBG/V6VFYK23DvNLctmSRXjF1d3A5k+ep23tDMlFjgJgbeRvWSdCAnH9bVZ58FIxGX16TFw6
	yQoQRj7yyRWNpKuzGF6mjkEECfJ0MY3dwif4ACfupQVpR4X83aI9ff4EhbSZ2LB4lyTozrRZUg+
	hX4L5wQkYeIIXKojQ5Dzjc/LjGoVUAxd97u73eYXetRO
X-Received: by 2002:a05:690c:998d:b0:8b9:141a:c4c4 with SMTP id 00721157ae682-8b919155cbcmr52677947b3.3.1798323749784;
        Sat, 26 Dec 2026 14:22:29 -0800 (PST)
Received: from beelink ([187.13.210.239])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef411csm105043337b3.35.2026.12.26.14.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:22:29 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] aoe: two fixes for memory corruption
Date: Sat, 26 Dec 2026 19:22:21 -0300
Message-ID: <20261226222223.1613814-1-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Two independent fixes for the aoe driver, both found by testing against
a user space AoE target in QEMU on top of a79543c10b20.

Patch 1 restores the locking of the frame list teardown in
aoedev_downdev(), which races with the receive path since the function
was moved to a work item. It is unchanged from v1.

Patch 2 bounds the number of page fragments that a write frame can
need, which overflows the skb fragment array when the MTU is 9252
bytes or more.

Changes in v2:
 - patch 2: limit only the write frames, by counting bio segments in
   aoecmd_ata_rw(), instead of capping the frame size of the device.
   v1 made read frames and page-aligned write frames smaller on
   interfaces with an MTU above 9251.

v1: https://lore.kernel.org/linux-block/20261226204609.1336984-1-qwe.aldo@gmail.com/

The reproducers are not included; I can send them to the maintainers
on request. Test details and what was not tested are below the --- line
of each patch.

Aldo Ariel Panzardo (2):
  aoe: hold d->lock while aoedev_downdev() tears down the frame lists
  aoe: limit write frames to MAX_SKB_FRAGS bio segments

 drivers/block/aoe/aoecmd.c | 24 ++++++++++++++++++++++++
 drivers/block/aoe/aoedev.c |  2 +-
 2 files changed, 25 insertions(+), 1 deletion(-)

-- 
2.53.0

