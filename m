Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717108;
	b=Nnk2qa09HEVdBaU3+UwNrWIYcI5D3c3y1s24bsxS3NPvre7hvfzyRHGdhbB4OxOU3Scm
	 tqSnPyUK6SBDPWuG1jpJ8qPgbmz+q4FXJjXtZQy0IYhcQfY77DaaM6/gWSDi3qI2p6tYa
	 g3vsXXg2Gn/bFCOjwS5m8fy8XARWwILUX2HEMEKLe8VyCtaSe5iTsZEuEZ4YJ9+3BC8b4
	 5AHRPucdGXcK8+3Fsz7lascWI51tnM+QSRxL0j9R9z72fbiLpcr+4uFFusTkrED/CW060
	 kaDCmbL0o6xh1vNjXosZw+AvELioDDzeyKiG1NKwpkDQwq9sj1n1q6pL2IYDdRZ1bVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XSjrOAYRxj27DKXZGytq70NiBs84ZK8JpeqN9zwFQIk=;
	b=aPUzbY+Ae1Bq7qmDctpKSz/mnjwsVEtdhEUjq8M5C2qx9WTDiP6On5qRi819LWn3qqEt
	 7GuiTDMjF4qk82Gyy0I0rrFdsXTJ7G2VLbvE930W2yGl19gXGTBiZ8cLSGZKoxhSciVwb
	 Kz0xY2lfXfn7LVRwkTo1QGXbNjqXqPwXHfjEtT1bNQTdszsUWTRyKUMsYtCufOVO7MGcY
	 xAldRnrGYrQv8X1/T9u9Mj2SRRoSyzTv/p78osh/i+lBSJungl42vFZiLlUMoTlMRxQcd
	 l3CuAlerJJhjKXFlD4MRUEbO0aMEZC05OnIb3//RQxAWRWdQhZ4EFD4Xg28JUVsH7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSLZuAFm;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B852D606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B852D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSLZuAFm
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f19b562441so1816623e0c.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717107; x=1798321907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSjrOAYRxj27DKXZGytq70NiBs84ZK8JpeqN9zwFQIk=;
        b=sSLZuAFm9ts2qRjwyRz6m5iPL8WKUbGFpl+ERRCNp416bpco78fVRaQGAahPYb6UMo
         hFa+Z0yN2VFGTtio3J0EgREaDaorr05EQaPBZbj7OgxzZj9kHBHSueByrCPItFUcwJUZ
         9uo/y1wn8URgNHVpRsoMG8ojJXEfb2EpD/cM2f9kaGfQPq/RqcJZtQG1VV6Xj1ncosQy
         rKgLsgNgce40x/20rFWL/2Uo4F/owjG1YTd22D1noUKY/gTyYEMllfAVAVY06gitrmbN
         VoB/hJIoy7gfhcF8XF8MBDQyDLs8LLbCBZ4ZpNumEl03+HfwiKGhTkfES0qJEoq54Q4k
         rwlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717107; x=1798321907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XSjrOAYRxj27DKXZGytq70NiBs84ZK8JpeqN9zwFQIk=;
        b=NhZzZeTFXqvKYMJkpHb3CXG8Lp+aG2OeFUlgL+KfB2Bfttwd2/sdCbF4Nc0jCBQqAZ
         hmSKqvztlbTZ/d8CFYE7GYYJJOOFNqyYY31dITGWISkmb9DV8aVleSb3lQW8TVJlgDs3
         XE5fJpWjzF21zuG+1pbd5K7QfDZtQ3coG7Y5xuSJkH3nlMzB5+BCcFdavowIOmXAcT7F
         Mq4VVWFJ3srXL3uWo4wjT+pwvR57PNNmgvs1EjfRgUsc6zzJ4vP61XU8T9pKYGRqdT04
         rkp8e6iywK5CTHzeyD5Q/+u2O9c76v1Y2IuL1yJpy29BXP7wdPIwutD1MWrSehcq7Wqi
         NxrA==
X-Forwarded-Encrypted: i=1; AL+hErFzTkTOMut7M8jGt6hf6ySyKTrMwdjQwcHuGU08vpxwKhfFCh/zhQ2XxhzISpaJ1mLD3/2gl31gD84WUGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZv9miY7+BRYBQvFlFhJJ0SstEtmXDWgMq0q2+5Q632gcajTxc
	CMGR1QIsBMxFmKym1g/gKUHBfWPxDwZfiVSSXrO2814uz2ShL3ZOWihK
X-Gm-Gg: AZFdTZezKGS9N+ZOykqIFCpKBXsRmyOKVP9UaLqyH9YjgsTtuRNI51g+yyQzaudTn1l
	t5rti8TAkBZKN6gsArjYQpi1BFd3O0t0ksP2Kw9FPxzvQZbuoct7LriU5XAfoTKRoXrZNGihRqL
	f6eIPxf7bIqmtFBBgvIYxTeD4xu8iEF5N7BIvY+f5DlUiNeX+LcF0P2Ri2xRc9GAx3cubXd/7iw
	G/ISnx4BpeRlDkoZgeauGhFhZgjdP604l8u+C1EYHQo47SuFQZb3wkupagqeSHzbi3E+lZ0Qxu4
	Rss0myuU20s6X6/HZfiNTdw99ZzeMhGeOORVOdDxuETif3cdVMuCOLZsk1FpiFDcnyuzf/8ZuoJ
	ISgTxZT70AAB+D8+/VLJc2yvIp+CDHMPnqBRUspZrIIm/+wSn3ScTl54K0pTFILXkCUxFvNWYi1
	MoIj2p9cDk6VW2dqP+oADeRH4ZKsmJ9ys3GrMoO4KAdgqdRM3Fn7X1S7OSAFVmwWrBuZA0vB4BD
	IGte1sPuGDhg+N46rFtr9d+AKDAsV2Sw4QTtPigO3LMIoIXimNzK2d7SdzlNX3A57LfjM0c6q2V
	BPnhs7WNzB6wvCPU/9JZwdwrTTfGo6pnbV/58YRGiWtw8SfTCyuwmaZhqDBer1cFxvCU8cjWNkK
	qyRa6jBqvOUpoSRK+KXD0i8/jTj2Vlnyx8q90nSJFHY7kU6KeSVUBc3pu1qslylfOlaBAkLP/EG
	uJBQ==
X-Received: by 2002:a05:6122:178b:b0:5f0:3389:14ff with SMTP id 71dfb90a1353d-5f1d899896emr978639e0c.17.1797717106611;
        Sat, 19 Dec 2026 13:51:46 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9028806sm606581e0c.7.2026.12.19.13.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:51:46 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] HID: haptic: fix refcount imbalance and error return in hid_haptic_init()
Date: Sat, 19 Dec 2026 21:51:39 +0000
Message-ID: <20261219215139.23556-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219213028.21907-1-davemadmaxxx@gmail.com>
References: <20261219213028.21907-1-davemadmaxxx@gmail.com>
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

In hid_haptic_init(), ff->private and ff->destroy are assigned before
calling try_module_get(THIS_MODULE) and get_device(&hdev->dev). If
either call fails, input_ff_destroy(dev) invokes hid_haptic_destroy()
(calling put_device(&hdev->dev) and module_put(THIS_MODULE) even though
those references were not acquired, with module_put() called twice on
the get_device() failure path) and calls kfree(ff->private) on the
devm-allocated haptic struct.

In addition, ret is still 0 from input_ff_create() on both error paths,
so hid_haptic_init() returns success after tearing down the force
feedback device.

Defer both ff->private and ff->destroy assignments until after both
reference acquisitions succeed, set ret = -ENODEV on failure, and fall
through to the existing buffer and workqueue cleanup path.

Fixes: 344ff3584957 ("HID: haptic: initialize haptic device")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Also defer ff->private = haptic until after try_module_get() and
  get_device() succeed so input_ff_destroy() does not kfree() the
  devm-allocated haptic struct before the fall-through cleanup and
  caller devm_kfree() (reported by Sashiko AI review).
- Add Fixes tag.

Found by static analysis; compile-tested only.

 drivers/hid/hid-haptic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index b7fadfbd..b2cabf9c 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -508,20 +508,22 @@ int hid_haptic_init(struct hid_device *hdev,
 	}
 
 	ff = dev->ff;
-	ff->private = haptic;
 	ff->upload = hid_haptic_upload_effect;
 	ff->playback = hid_haptic_playback;
 	ff->erase = hid_haptic_erase;
-	ff->destroy = hid_haptic_destroy;
 	if (!try_module_get(THIS_MODULE)) {
 		dev_err(&hdev->dev, "Failed to increase module count.\n");
+		ret = -ENODEV;
 		goto input_free;
 	}
 	if (!get_device(&hdev->dev)) {
 		dev_err(&hdev->dev, "Failed to get hdev device.\n");
 		module_put(THIS_MODULE);
+		ret = -ENODEV;
 		goto input_free;
 	}
+	ff->private = haptic;
+	ff->destroy = hid_haptic_destroy;
 	return 0;
 
 input_free:
@@ -529,7 +531,6 @@ int hid_haptic_init(struct hid_device *hdev,
 	/* Restore dev flush and event */
 	dev->flush = flush;
 	dev->event = event;
-	return ret;
 stop_buffer_free:
 	kfree(haptic->stop_effect.report_buf);
 	haptic->stop_effect.report_buf = NULL;
-- 
2.43.0
