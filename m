Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957982;
	b=21T92ZHbTYUuYVjr4n92mNArb9I83GO0jhq3tNTHn9CLQ9SFQzKvn7MJotpCctS1IE2c
	 j/6J7if/X3WtFNgDCL7jC32ij3h0UqA8poxTF+rb0OprUZf6VV241TEMYwHy4EWbKgxmI
	 7rxaGUt8GM6OBpoHB6IWCe3H+K6zdUVWuOldKkuJVT8FTMSdp3YeCCgrcKAqN7W98H1eU
	 YOBrE1Y1iuc9CElK/RG+j+t0v9yc8PK/2b9u7fnkmdpek4rovM/48ho8ILgXKmK2dx9S9
	 z6AsB902w0kSBcU0rtOzuMKDUizf+wqOnFG+BpjVOUDB+dX4FHgPyjBC00iYEH3jjqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8CEC7WqJuhNEBrZDQAa98YAwGiruBK30E2Y1xtI8RqM=;
	b=VXbVeybdFeOO6yYvfwvqdLQLIW/ZX3kjUmgVn1xPoAh8onVL7CrNs/z7403vS4cg9lv4
	 1+31fLRsRq7SjLRIWDDbrFVQRxd1tqg2XA5VHqPFZHFNu5mmh+xIhivsSfUCkXETNTQyx
	 e08UNlQ/gPVPZ3P3cxgfAoVAAlFTA1+E4UZxNsP+wIAMtnQXzJGvaXT5saJQD749vXYy6
	 jWK9SLY19OLPzSWNe74dZvf+qHb87lhLaYFp0SZHIFnItZfXliUw0bFfrmm4kx5sENnza
	 4Qd6+UgalUENksHmUAZm9WOAa8F1dBYGsRitlPtYwxuV5zoPMP42H16YcAD75q1fxdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQdmqJr6;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F95606A693
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F95606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQdmqJr6
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52b17b9a08so4906266b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957981; x=1797562781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8CEC7WqJuhNEBrZDQAa98YAwGiruBK30E2Y1xtI8RqM=;
        b=eQdmqJr6AcalliN/GgEQiXfp7PyXOSZ9K7quaRogQVsD9AjQsHv8QKY6N7+jSGsd16
         kWg2yj/F+HRl87GlDDXfH6aNoPoGgRP9J6+YVCaO6iDfJ7gi7Yk58pCPcztJ1cEo5plg
         /NOlt8FxLs6oFJ7dG7GMB4sXC0wSQfJ8hc7zsPUIU7++qNo+IffTCyJLb/h8jknaX3ue
         Pv4wh1jmyUIBbcqHEXio0R0p6yJdYkivYmhlfCv7Y2gcpyZX8SJ8U6ACqfHoH1OSMJ8r
         vht5X0QhPNLZ4JVxo54rCbg1GKGk9eXacHJQ1cN02dY0p8DRNlxxdXnL/mhLlhJ4s7fa
         o16A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957981; x=1797562781;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CEC7WqJuhNEBrZDQAa98YAwGiruBK30E2Y1xtI8RqM=;
        b=aDNGXyD8nceZMtOGxCI6jDtBmCakCl2YJIWZSpE63ZdJcTbJ/yszRffFiZENWxlEI5
         IbKSAlk+Xkfl5yIqwl86i/onBDcl4RJcVJZa6fNLtGoGt9dR0rmRODSlGppZoSZvSCAQ
         wgCTQHJPfJ2egyuejbGJJXoLzXcfrUprk5SVGUH4rwcfECLW5ZsHYodnrSKI9Yit3VIs
         ERYZXhhVhXflytDXCfmciry7+1HkuzGKRM7Bsqem6hAYGbEBuYLVaroUiwzdiMabRJqv
         KMo+bZjKlxosAr7ZJBB54W4cTBRlrnDDe5HQUijxjTt1brQZSSY/B/lhuha6DukxWOHk
         ONhA==
X-Forwarded-Encrypted: i=1; AL+hErE6D7K1nWQDjAjW5tGRnVXrp7u01pkumAsawUK9UGUOQQAA//RCDHjg11ag/EYZfFX1wVPbb6MxghZUgNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgVCHgXzI7W1rm4WoKVA9rK/KhTNhaP2RUcIWVEQwRpoFCrQOm
	2wkE96QPD3ya8ZNYj2GPRIqD5Oe7RbLpA4vLjePvk5CdUp/oQFWi4Cj7
X-Gm-Gg: AZFdTZdjRUWlxyry0KvgBQu8trG7xjxUW7Qd27TL8T+zkmyOkdZG5ZXzwu8P0sP03+P
	5ZowCLFDwE9PVyFP7uaYS5hFUwomTwnDjQ0nZGrsXy/UGyYVp6mlplv47CZKFhuSUkAtEMugtZp
	LrI7mtliirRBlTiLocuesKiAO82qZLvKnzyKQvR96oYz+swrPkhhtxEgQJr5g8PUIowawpMfPvQ
	qc1p0iTeCa+PKIrd15lukWkVfwlSZNqYC9NF4eYrBJqAcyumbHhvO/FfqYmiuYEEsNHFokMeWI8
	KKWIUIpDCiA1KhIyCNg9ahhhbvslE51B37xRWXJfYtOlWs3h6dRSHmEDtqYszlU4oU4/NO04gdd
	S2Pb6+ITQNLetiv7BBAdWRFBd8ktpWE7nap7VDaLiRRIwh+YyfC8xew+7wPcM0Vv3ncVPA1rKX9
	plewsIAc3UJ79QAep2H0uosIMCN3PSnSg1Gpjw3hj6bkevNvXhUydMMK6ED7G6qNfWICv2YRVdG
	O5CSHUNtNrRHz7hJ9nB125NdX8UAMBNEt9hl8OFSc8Wcn71zD0W2ICl89RCjPk3y2SQySxUgj3b
	1vFXPUo8WDGaLUqBvhGFR8RrLh5P3erbtVtfncgThzhvj1IL3ErnmRWECkTjbmSHiTd9BdL5ZjB
	TQix5gea3
X-Received: by 2002:a17:907:edcc:b0:c55:791f:fe45 with SMTP id a640c23a62f3a-c55d21c13a9mr63896466b.2.1796957980782;
        Thu, 10 Dec 2026 18:59:40 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:40 -0800 (PST)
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
Subject: [PATCH 13/44] HID: pidff: List all missing special fields
Date: Fri, 11 Dec 2026 03:58:46 +0100
Message-ID: <20261211025917.2662277-14-tomasz.pakula.oficjalny@gmail.com>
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

Just like with the previous change to listing required reports, list all
missing special fields before returing from pidff_find_special_fields
with an error. This will facilitate descriptor debugging.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index f3e65b865c55..abb46488ad90 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1287,32 +1287,36 @@ static int pidff_find_special_fields(struct pidff_device *pidff)
 					 PID_EFFECT_OPERATION_ARRAY, true);
 
 	hid_dbg(pidff->hid, "search done\n");
+	bool failed = false;
 
 	if (!pidff->create_new_effect_type || !pidff->set_effect_type) {
 		hid_err(pidff->hid, "effect lists not found\n");
-		return -1;
+		failed = true;
 	}
 
 	if (!pidff->effect_direction) {
 		hid_err(pidff->hid, "direction field not found\n");
-		return -1;
+		failed = true;
 	}
 
 	if (!pidff->device_control) {
 		hid_err(pidff->hid, "device control field not found\n");
-		return -1;
+		failed = true;
 	}
 
 	if (!pidff->block_load_status) {
 		hid_err(pidff->hid, "block load status field not found\n");
-		return -1;
+		failed = true;
 	}
 
 	if (!pidff->effect_operation_status) {
 		hid_err(pidff->hid, "effect operation field not found\n");
-		return -1;
+		failed = true;
 	}
 
+	if (failed)
+		return -1;
+
 	PIDFF_FIND_SPECIAL_KEYS(control_id, device_control, device_control);
 
 	if (!PIDFF_FIND_SPECIAL_KEYS(type_id, create_new_effect_type,
-- 
2.56.1

