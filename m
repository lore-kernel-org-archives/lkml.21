Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957988;
	b=0fcyifjioqVSCkqpAgcIMRPx+ujo2S32OLzy1LJiwB6HkFayFSt2MxuaEUOSXaL6BAKg
	 QJ614rPf4ptUpg4cTk6vVzS5Eawkh//+J+ydzBBYZqRHUdDypiVB9vLKRoNhqwLJ8ZNYQ
	 eJnJM3vdo38nbDeCfTxaG8mSvo6+q9G7U1VS9oqzkhXW0o1tAOggHTX8Hm6dwBtlNYhdI
	 8h83S2129hm2wfxV89y+c2O8PVDIoGf3yXk9h1e2/0afHqQENsGFqlkw0P0Dj/dqXVm6B
	 iL0p4BcF6sx/TXfw8CyP9pq42lr0kknreZhYi+rUXfKNW1AMeh1aW1CzvU9kgbT75Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eiwsFj1DJGAD6eUSwL3QJ7gjjl9A4uD/IsfoOn96gt0=;
	b=gxezXJoasH0fXAXoEhn5Z8BCpiGZQBzPExhU4TExCmpSyVVtR0GgRhZhAALDJz/EaEXR
	 V/utMdABn5ZA4PVcKv9yPw/drHcTjHmC1g7C3+aZIyffER2p9pN7OO/6eK4e462s1bem1
	 uHnYjrrFU8rLUh2iMvLBw2Pjv7wHmD0BIIM5v9+HD5gQo6EfjNLXllvOEWrGFEtKUIzjn
	 1wK6ixX6pb8dzwBeIzRGEylof+DNXRbyGbhuaTnahM9QeS0MDZEec0IOcgB1F75RGKf/7
	 2MpKyqYUx8O2aBKoef4XKzpWVGRTdujCVWnnVzfEAYKBHnGC7LcO0ZuHVKC12kEEMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irgPfV2F;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A998B606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A998B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irgPfV2F
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c524ceb14ddso4007166b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957986; x=1797562786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eiwsFj1DJGAD6eUSwL3QJ7gjjl9A4uD/IsfoOn96gt0=;
        b=irgPfV2FilDqC21DYHiKnznFrvXR+Mq+32gVIVziiSrS91kQ1IFAMdc1oclavPEKO7
         oaFoQWR975OGVnCKyZS59dzC9tjWlDu9GhOWVrxM0Qgr4sorzcI4q72Rw8xAD7mNpq+S
         8J+H2MGTNM32LZupalIUlKhClO6mpz9hRQv1cOVHivkshkX95O0QfM+LC0PI3s0e1rTa
         Tsy0uvlylJwg4I1AOrD9dhdkClMSUE3P6GzW/IMJ6v5kic8BygyryegGycN8LRDXeJCm
         q6zFxSgUXsAI6PzsxoD/REDqY1BnKN1b7YXea8ik/HozGIs+/msdcxDtj1yBpcrtb76j
         FjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957986; x=1797562786;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiwsFj1DJGAD6eUSwL3QJ7gjjl9A4uD/IsfoOn96gt0=;
        b=UQVQOeJ/FlCEfWOCX60ij56zV0SQPnFbfsmheERiFQ/C3BSk6HAE77KodVvDMKMggJ
         jrehbw3CrcFr/ppgYVu3U58iN38HKd9xFwTXd5JpPa/28BbBimTpYc8MiWR8sImVaRC7
         YT6hZmfTjthE2KUcQrXJTtZFOAVLWl89zVhhTWgwYcoyLc1fqUfhOvStftUUgC4DrW3n
         KLQJ8edfLzk7syl58NXWo1mH6gqIVdM+/SNK2KDTA7o9x0ake7DdKufakHP7+lhb9t+z
         pkeQ6Bd8cCjntji2VROk0JzlRMRcz1/jP9U/9J4a1Ngbro584JL7f180uFsLGXgESbY/
         M+PA==
X-Forwarded-Encrypted: i=1; AL+hErFNBjrIiAtXsCPNtN2Buhhg5Qcx14J+Mnp25nexicgKdXlTEpmLy+YK+UxsX+JVy6ZZNw7GHzg6ocFZTzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6LIDB/91xcSUPyRbPehEv0OVggmxEtKoQeClNeNN1apmyjbFB
	JmF1O3SwS0FWBAWuYlHI5dRFMC445E4cOmIqZtfojQ7G89znHAIIGNxC
X-Gm-Gg: AZFdTZdSt1DouHcYlld60ZExsDw+hHZYGU42MQLt9iNRNNlD8VqjSLSqpmydo9SsXlg
	8PZmXrpT6rnrJHx8WaaEhg25sU8aEMbn6nHscEgvRFShlsot5OkfPihsf0JbNzoSXwMp6cUAHiD
	t0sOkYYMPzYgS2YqJtPUjxcmieZIXBJH/ylkPGJ66Bk0i0DJPRDq9TqisUyffBY+Dg7eSqQBXxK
	ee6BU9QO6kodeAftYoe5ju7iZvmcppWILJtdFhjM8Z+ZGCtvKDruiKzNGPzVC1AkVO1MyYtDTyM
	Q+kp1QSnCCA/zOAk8hm09/Brxl4Q4+R5rVtd2GOg9RJrtiudPo4SpvqMfQJHsjeMzS/vCcHncuw
	0dLSv/cXnzAY8q8TLbkH6HKSqyxYdgDW2aLxHi9zRZdxvdqm31vts2pWdLPCKYJbqMjMXVJeyCt
	i1C7jU8qYVSQigpOFWO7CN5J3gDMNLFRw+UVxAPO1hveZByuzA0T78R8QYc0yd8+L8a/O5AZR8H
	R9HtOjZQIilMrUw3QJHaxQ3RoM7dfFZwyq91VT58Wghdm9KoAoejDEpX47H+iXKD4qzAHk6Ho8G
	/5FxAh8JqS3Y6vbaXL61/EljBIGWjMNfbIR9pkRzVWGYNDxPWUR8HcN64uv+11B2UZmaauzvbjX
	0vuTe+u0=
X-Received: by 2002:a17:907:7e66:b0:c51:356c:2657 with SMTP id a640c23a62f3a-c55d21e489bmr65015566b.3.1796957986099;
        Thu, 10 Dec 2026 18:59:46 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:45 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 18/44] HID: pidff: Keep track of device's max effects
Date: Fri, 11 Dec 2026 03:58:51 +0100
Message-ID: <20261211025917.2662277-19-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we can internally detect anomalies and devices that lie to us.

This will also make it's way into debug logging to make it easier to
follow effects and internal memory state.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 74a803027801..1e27ec0dae53 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -246,6 +246,7 @@ struct pidff_device {
 
 	u32 quirks;
 	u8 effect_count;
+	u8 max_effects;
 	u8 axis_count;
 };
 
@@ -1700,7 +1701,6 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	struct hid_input *hidinput;
 	struct input_dev *dev;
 	struct ff_device *ff;
-	int max_effects;
 	int error;
 
 	if (list_empty(&hid->inputs)) {
@@ -1748,14 +1748,12 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	if (error)
 		goto fail;
 
-	max_effects =
+	pidff->max_effects =
 	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_maximum -
 	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum +
 	    1;
-	hid_dbg(hid, "max effects is %d\n", max_effects);
 
-	if (max_effects > PID_EFFECTS_MAX)
-		max_effects = PID_EFFECTS_MAX;
+	pidff->max_effects = umin(pidff->max_effects, PID_EFFECTS_MAX);
 
 	if (pidff->pool[PID_SIMULTANEOUS_MAX].value)
 		hid_dbg(hid, "max simultaneous effects is %d\n",
@@ -1773,7 +1771,7 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 		goto fail;
 	}
 
-	error = input_ff_create(dev, max_effects);
+	error = input_ff_create(dev, pidff->max_effects);
 	if (error)
 		goto fail;
 
-- 
2.56.1

