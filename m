Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958013;
	b=T0Qc2c+Uj1Oh3f1xIJ0tXlSSwKuPFFq6tn1aRYnn/e78KbvHS5uKqJNGG5+COyOftUvO
	 wJ7HEmX/yAS7o7sX3ENZJGNEan9O064XOvbPCiKbMC6NboOOqjA70o3HxL3Mz8xSAEaak
	 FN9h6msa1NDUQm7Eiml0hE2A1vk/NJV6aRy7PeSi2Phf1J0UZe2SH934M759B7SNivJ/X
	 3R7cEuKHv7HpIXOFOHBAKnL4jutpJyflmvfz7DhDKLeOrpNC1WbFhn2h8fD0NY8UiJC6F
	 xK637rmEZHU0+MDb9YQeyU6bZzxGtHeZHdtmVFOi1UIdmLRYO2oApAwOCsyAJ3GjYrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4FsUhC2X8/6T+CPH5YLrIXzgrWi/WpOhFjQHy009ogQ=;
	b=gJsg1lsnmTkxEY/DFYGtpiJU7CUwcKTk41dW/BUXvHjTEvvo8rilZJRcsrfJRvQGUGUy
	 3X9+pzZJG4ZTLtP3ZH4J/b2Ve7oxecxDPnWSodtzDnRv39DQu7uRIuYDlDrawQ29DtkKA
	 60BQuBA9W/f7UgoVC6sh93aX45hANfaRZAlISI53PiSwduLJPzzcAtM9Hi8nOVAK9SDIN
	 NirlUmWDdvLic4gBaJzepHaBnnxWtamukJ9NZJfHxcL3ITjdjwGyEuRNTSR7S8XSsx8dZ
	 FXJxJcB7nKy2axoCt8xrwobir9/uzwguKAcrnghFHlJh138BupvOJmezr1O+BvURZfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qg85LPO;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF3B606B6EC
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF3B606B6EC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qg85LPO
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52759d62feso7068866b.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958011; x=1797562811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4FsUhC2X8/6T+CPH5YLrIXzgrWi/WpOhFjQHy009ogQ=;
        b=0qg85LPOw+BYeeiQclvx8RKT1wH5rWSubhIfZ7J6ZsvwdCsKUqRnupI5uVuxxv2yA1
         yps4xya4/qhnnufqHEl4X9se1fXWhY0BdE5GNyY/T+8CcGPh0Zl4AfVvWwOXesVnA4xO
         PrUKasLrhj7xOYBN81AUUCKvROfo4LE0LTvlMVQzka6R5pbqh2t5qtnEm8Vdlvr2yWZr
         naezn+ZLh/Y9mhqok++OgYl8AALUYLHn3L0rRyiRnznqMUnWmoJN0yZp4O1Mgg+Ei7fS
         BOZxcTQSh6QP9X265c52ciw+LYSrJGBS9pUBC0fQUQDFJvQ4LX5VVUhMSqAotMl/04BM
         HVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958011; x=1797562811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FsUhC2X8/6T+CPH5YLrIXzgrWi/WpOhFjQHy009ogQ=;
        b=TNGvRGniJyNXlI3ahqLTSBy2mTVWnrp3CvL908/soJhKOGO4CZWCbhztTOAhEuNhmJ
         u8YGApXFW2YSgug/8l3XunIz+XVYSItOrXV60f/5kwxAWY1zRT1LTOcBwNMFltXdnSqo
         CQIogiQBnzjafmyHgft+npPA5KhdWmxRMxopxJ+Lp5bqC1hYd8EeRSStV+etRGoLLMJN
         XsUCqHgxTOkZg1zgcVEFhr+B0m8XTuyILXRhegf4K+hNU8Y5/PnoZtPzdSJCE8XbT4Aw
         EjMup2jRG3dYQdLbjnrSmOl7xR8uDS4HTLwL+PLrUHNrHQoElkltio2aTqyjohRf0PjS
         CvIw==
X-Forwarded-Encrypted: i=1; AL+hErG2SXkVtIwfAwaRG7jjwrZgrbe6AmEqrOH2rP8Mfa36vuWiShh5Band0cpCo/SD4z5rKGfV8Ond3eXkhek=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8t5XZ27duWTZZD7TCUq8SgerOCht4+npEn/61bNjHUsqNhyxJ
	plLiexF9rQafa/ZwJtLILQxFdTP1Sbb2661Pkms1+kJm6pMRLe70o4oF
X-Gm-Gg: AZFdTZeQ0+GVHFT0ibMf5OHJzslhzEeewpt3R1lfBqY7XCqyB+wo4vmAflSUE1c61il
	JI/xXi+2sdV286fVfAw0RFUXpd14knuuZWEdMpKl1Nun3j/KK27Ui6vWQv3ZhJMddcS7OoB3RJA
	A94HJVmxCRTSDvEXdsEGEmNSAivN9DcLqMIHB16CsQwTCSyQXoHhPsSUDIKmsS6/ECAewQNlKj/
	WqbdG4uWHzF5XZXxv2sd23MmgupdDsjfAvenpDYx5+U1WARjZxTwfxvbNd7ynXkjWt1SpKv1+RO
	J8StfGdtb8lT6PLtq2+VrF51eFIAFSYjVwCNkoKbSKXkxvQ2uZLXh7MX5GmvTAkGTufDFTJNtSi
	mqzaCc16wE8DJFurzrzBhjw3lSqGbpiDHBU4DAKpGJjGtiXuABKufVESdmaTvA9d1OkgBvJWCdv
	TJ4HJOpA3XrrcZCbcMfC4VySywK2B+EQVgKdtKnCNBfFmnjiEOo/u36vxmuNqA2nOXQCpsZHYiy
	X6rrsTM3cx/0wLIwBE0wrKW10IZDmrazFmyUmZ330WnLocVKs+1/gvkpIre50V7fs2sUsY+Z9Iv
	hOfOSZaZMZjxo43OViTUTa7Jj93IjjfVx9fAvovJHSpXRjfGA0LCcDrO26cKFuNSbbldOT2i76S
	8z6PS4aUrXQFeGu7EhkIHcFrUdD9O
X-Received: by 2002:a17:907:cb87:b0:c55:8120:fe58 with SMTP id a640c23a62f3a-c55d0cd1094mr80784166b.1.1796958011503;
        Thu, 10 Dec 2026 19:00:11 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:11 -0800 (PST)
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
Subject: [PATCH 40/44] HID: pidff: Refactor driver init
Date: Fri, 11 Dec 2026 03:59:13 +0100
Message-ID: <20261211025917.2662277-41-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code.

Always informa about simultaneous effects and device memory size, even
if they are invalid. This is actually useful info during debugging.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 7e6c01e0a1f8..491dba00e162 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1751,7 +1751,7 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 
 	pidff->hid = hid;
 	pidff->quirks = initial_quirks;
-	pidff->effect_count = 0;
+	pidff_reset_effect_cnt(pidff);
 
 	hid_device_io_start(hid);
 
@@ -1782,19 +1782,15 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 
 	pidff->max_effects = umin(pidff->max_effects, PID_EFFECTS_MAX);
 
-	if (pidff->pool[PID_SIMULTANEOUS_MAX].value)
-		hid_dbg(hid, "max simultaneous effects is %d\n",
-			pidff->pool[PID_SIMULTANEOUS_MAX].value[0]);
+	hid_dbg(hid, "max effects is %d\n", pidff->max_effects);
+	hid_dbg(hid, "max simultaneous effects is %d\n",
+		pidff_get_safe(&pidff->pool[PID_SIMULTANEOUS_MAX], -1));
+	hid_dbg(hid, "device memory size is %d bytes\n",
+		pidff_get_safe(&pidff->pool[PID_RAM_POOL_SIZE], -1));
 
-	if (pidff->pool[PID_RAM_POOL_SIZE].value)
-		hid_dbg(hid, "device memory size is %d bytes\n",
-			pidff->pool[PID_RAM_POOL_SIZE].value[0]);
-
-	if (pidff->pool[PID_DEVICE_MANAGED_POOL].value &&
-	    pidff->pool[PID_DEVICE_MANAGED_POOL].value[0] == 0) {
+	if (!pidff_get_safe(&pidff->pool[PID_DEVICE_MANAGED_POOL], 0)) {
 		error = -EPERM;
-		hid_notice(hid,
-			   "device does not support device managed pool\n");
+		hid_notice(hid, "device does not support device managed pool\n");
 		goto fail;
 	}
 
@@ -1826,9 +1822,9 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 EXPORT_SYMBOL_GPL(hid_pidff_init_with_quirks);
 
 /*
- * Check if the device is PID and initialize it
- * Wrapper made to keep the compatibility with old
- * init function
+ * Check if the device is PID and initialize it.
+ * Wrapper made to keepcompatibility with the old
+ * init function.
  */
 int hid_pidff_init(struct hid_device *hid)
 {
-- 
2.56.1

