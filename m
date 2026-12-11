Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000420;
	b=t1jQZ98XsVUxupm3CpEWMvUwsmxEjcc7Gr8UxOOI/Er1B6k5vrHS3B3vs3gl+b+PGIgT
	 ocxxcg2JYN1s6CDafEiZt4+Di4TT5wubDAk1NNzyiUPlN5HIAB4LHpH2F1Hr9fSX3901w
	 4x+9vLDsgmHV74pWkmdkAgYLo9Yx5i8olOflCSc0jt1A1UyILeEJb09PyFCExIudUXBeq
	 A/o8YWhWK2eCc8m7l9G6LP4sqFiXLSs/H7hxUMbdwMl4ST63IVC2tXMaBsLyHzftHlco/
	 NvpbfUjoFG2OKZbCGn+hflrcNFm36qcCTbtRiV7k2zbr25TP4HD4orJir7C++43jpiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
	b=LXY09uzCOl4d4ITgd/BOFO4oqbbW0A/CUThhTqZGQWtHcLOjBAc7QF30LUBK12UPzcGT
	 yzLhbPJX5ZnNG0xy+SnmrHqGIxontLopRmX0eLCkm5XhXo7js/RmOqWCI4H/BwNTkrvt4
	 PwccqG/mCriE6s7FUNQUzigwFM8pGPXyVLp5eqEl7gZs7nAfdVMW1SBrRh/ECv6fTa1JF
	 XM6NVE+elacjPWy7Q7leYqTvNqsspOGU9mqk5UZr/77kxASz+zO471lhvUDerpXRuLKIT
	 XW2dkifRVYnqaGIbjNwcxG9TZnIIr4yPwpYrZfVk9yFGIyLdJkyXWbDW1ssVHkRxB9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kdy7QcZ6;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D73606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D73606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kdy7QcZ6
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so718076f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000418; x=1797605218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
        b=kdy7QcZ6buazOxarB3Q9Eh/75PNom18MxsJIzwq6LKrMLymuLdcqab8XqQO4r9Gzem
         QN/nudw42N+4k8w/BrOxBe/phxY3xGz76KZwkAa0Pf7lhj7i5ofrOyOprQ0nXfYQCxsw
         XOj8hm/9T9pi7Axv9lUvwf4tgf1CbbDX45lJcpgJ5rGXc5iMpOalNCjbULmxHNJz/LxU
         V1Xtc/HApE5MghuJgnljsTuIEURTkvKQNEfm4vA2mrPiyZVYNVcyjsSIsMPFXj/gqh6O
         RtLAuXxoWh72XHnu5A9A7pDyKb5HWoOwSW+uu8GmzzL96tSMBUNIWH+PYMLLw0cOhx7S
         Jx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000418; x=1797605218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
        b=avK0iVTSXS5G9KX/LF9P0k8To5mB97qNHg+ilvWme8v9PiFN7F8gVWJcxAn49Y/f1Y
         i1WTdAsDgyYmVcG4pmLIxL0nygHs3yrZqZAiZJMkhbSCdzuxCxEKBn1BZ4A8RBi24Oi3
         4XsMOoE7yJHiAWgvyajijorbtlP8esqdKkIjl1sd2LbAZzlvOYd8ZQCV22uGsvN1bV00
         nqxSvS0zy87JNL22gbKosTcHDEH3UN6WZNTsHzRv2yFcvFHk0chtqW88A7/T7SMYVz8W
         PvOM/q1I7wNiPvNqS5nGjC0cijJn1UI+vh48ifJPU0+GUDbzvsq2qzXP2+rba48a/eHb
         1itQ==
X-Forwarded-Encrypted: i=1; AL+hErEaqj6Z6Uf/bDGNCTeuP4ehI7tX4akgkcEK/zt654jK0WFByI6ADea9N1rlPopLWY8gIuw/3l4LmQmwWGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvBreGylT6nrmiy2vL+ie4fWX4NZ/F8dyDw6OJqEV/2dV7rHEz
	3UekWfZU+rqMg5sUvXmJqtkU1TCV94oQOj+GEpovG938gUQebK2IhqIILro+W6DWyKw=
X-Gm-Gg: AZFdTZe27sLEfo0OFPNVJtUUBj0Fr/S0xsqsxkmnbVNqvDAyHizp+tB2TT+DyIsNocO
	tCeQkoHM2MF6Az6WKf/2GbdbEMoxLxxgwbcDB6x7WnVKnl41xMYtJLwuP8SRS5VjveMOVESwQW1
	X5w/eMgpBhf4y3rQWHpiwX0Y4d7mdoPuoT8F/jRRsCf3PVEdqO4WkFeQyIT3S6BJQd5fM9+86Wb
	5Qn5Ir34OruRUvC3oB+r/GsN8hhBi9CopDpGyWJjSzlK4vhlEK5427zr33U5K4pZC+RrgbcZcdl
	xFsbxqrvSWly9Cm4eIIV3GOAZ9yxuewdOJyK1hxB66SejZ41JSh854qPXuSdxBcJDcz0BkGmb3e
	8IMxoIcMMI6FyryqfAiaIrR1dp6QsodppkSztxnwxE++QeDW6ZFhhkiJ9XEJfHL65F1IESF70uw
	nAQXuUGVNHKrqQqVVhlpqYw9ua4izWn7wBxUqJJo7f06yw0AZQO3cuAbDNAONaSIrgZoLPHZDF3
	50vfewX2sPeHvhjH/dmGUp32PmuL/ds1ynri+oArpHugB7olJMedefZ35LbKswD3haQMRj/k3i7
	RJ9fYalHq4/NkQMHSB4SUxqVQekNrr7PCWs4SWXHbzad65Y2fNLu1rT1yhCeJLEe+YUnbDwsgbZ
	WEhdIPTv0jgL6
X-Received: by 2002:a05:6000:2482:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4e33e3b6b4dmr5515931f8f.31.1797000418327;
        Fri, 11 Dec 2026 06:46:58 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:57 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:55 +0100
Subject: [PATCH 5/5] drbd: reject out-of-range sizes when draining data
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-5-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Linmao Li <lilinmao@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Linmao Li <lilinmao@kylinos.cn>

drbd_drain_block() receives the peer-provided payload size through a
signed int argument. A wire length above INT_MAX therefore becomes
negative. The receive loop still runs, converts the negative result of
min_t() to an unsigned length, and may receive more than the single
allocated page can hold.

Commit bd910a7660d2 ("drbd: reject data replies with an out-of-range
payload size") addressed the same issue in recv_dless_read(), but the
error paths which discard payload data still use drbd_drain_block().

Reject negative sizes before allocating and mapping the temporary page.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Linmao Li <lilinmao@kylinos.cn>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index ead4ce1b0952..4869434dc73a 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -1767,6 +1767,11 @@ static int drbd_drain_block(struct drbd_peer_device *peer_device, int data_size)
 	int err = 0;
 	void *data;
 
+	if (data_size < 0) {
+		drbd_err(peer_device, "Invalid data block size\n");
+		return -EIO;
+	}
+
 	if (!data_size)
 		return 0;
 

-- 
2.56.0

