Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958009;
	b=X73UWkrm4xy3CAgjQNmrOSO39J0Eax+xMw6MvPHpsMRy+BmeBcO79iRhdRVqL99Ugfm1
	 tizkIOC7xfcPfDdBkZL9tcOYEdrDLAqgKRwoql6SzmC88oEII4AJq3rKFaAjgq+58f09u
	 SPiZV7F1U3yfuE1ep3KGTsGdrZC7Ak2j3CTnRQ/RYBSTSywXCtFRa0rhEBo6Fo9vwnEiV
	 cY5M38Sp1/KbmvCJuVQdGC1J7jSuS3UH9tKNziMtQKcylgPXCiSA1zv3eR0WRpwm2D4WY
	 WSOZY1X9iKA7K+iiGs8LPKZ7L36isE4mBXBbP1jpnqHDL4wAxA0fn/9RpOaHWGzi3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uRF0iaOLdByLaWKkJPSZ4humbxKzq8UciQ35oFNDZeo=;
	b=fmNgmGgv0iDKGZL1zprgdrFV9dkppL46hKFZNxh6KBIWwvTqx+bfq7SjiBsXHE2V0cAh
	 3WPV7wSkKog3mU3+db2zLUHAPnH0b0D5HtEVOFpBuC51jFdyxz8lcyUkADAG6GGGLeQ9W
	 cxS3ztgHIjTEeLgUFmGl7PYN2ciVUy97IFBJEVXyJozeGh5A5O72mGjMgs2Wk25h/jOi3
	 BqAvSjyhYROn7x6u5cWfRn0NG9vW+Iu67Xr3bjngkhadEcj2o/8QRECC2B4Lz1pUYv+ZM
	 G72/nVPc3iOVA24dqYeshPX4z76DPwdIprIFgYV21jKv29XZxSoOomPHjaoyG2jKycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onDAlx2u;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC470606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC470606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onDAlx2u
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b54c019db4so45905a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958007; x=1797562807; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uRF0iaOLdByLaWKkJPSZ4humbxKzq8UciQ35oFNDZeo=;
        b=onDAlx2u6ZKiEko/POu9/SjVKAzNhrHnt0vKa+EU9Iq4ekVf7uJpauxd9+1HKL4yjM
         NPMuWmRohkCRvDPHAIFWNChB7bc5V/TUXtoypnuSrQCfutmNpNKw/xxa+r2hTzUVNf5Z
         oKSRy8SgzwH4AZh3tF/gF0uSCl3gnbF1BkmGDXgCyTA95g54FgDCWyaEE6GeRmxZBfBg
         1f4sNhx1WzNOVaghEHMbPMKkXjIrHCPdWGOkyyva/QCOXy+b3xI2d1DFw/iJnW7fA1f3
         X+Z63nAqBptHJBmJ6RmlHS5H0LEJOW/cvgvy7siiR2R0+mGwqeHRF3Fru5WGp4EC5qcj
         jgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958007; x=1797562807;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRF0iaOLdByLaWKkJPSZ4humbxKzq8UciQ35oFNDZeo=;
        b=FGqpgcQUfMVv+G9Hw1CnWEX/cDTpAEznJnSwwXn35byWjogLvVoL5j6ad4mMtC3oz1
         JPUS7WjvZTom6zKlr3T5ASnHuHyPUiITqbSaUs3kZ8hKaryPppVMD+QR5XWUi6IYPE0u
         uoDlz2xmFSf8ZLZOJ2pk4AA8xhWYvI2Q3jmD09VbOj8oogHP1+JK27cfXHSLEsWNt51a
         XPp/rSMsebrJLjjqFIWaYYXJH1FDqd923okhQKgswnmwasqALqBgO2dVDkLP1fQR0YbL
         F6PwanYD6f2xVsb84wGGDqjlh4HlON9xI/nwWfs1Js3BerW9N2C9i55RC4yIPkr4YLHp
         0OYA==
X-Forwarded-Encrypted: i=1; AL+hErFkT9DxCZD/WF3DORh4ThkWA7drK3W/5tBiYQRnN8u1iCGXbY7PI6W3ozb5Pf3Ziw7DZZxwxE6OJbk/N7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L0Oeov+pbmVQS6XX5fpWSQsvhgPLjfDId3HpQBX4J+HhXOjAo
	cIO3jhHM2/FoEyKjqyfIfnYHkZRb3UNJfT3yWpKoWF+cNL/4U8kdaq06
X-Gm-Gg: AZFdTZcj2zCdXScuR1bucQrap5oJqHxgvQ1Bm99cHha1CaLTFnwzB0KvCItpDWkh7sE
	kGGDEZAxy2G2LCq7wcaQq8wHsB7mpv2jVKCxK7RWNsIWonrPinSpvGMBlh4ED6j1+XF1KV6vyyE
	Gf3aJ1L56JwkWBvi0uxcTRf5q2UHTC75q0kwCgQB2FIgf7fO9tRk+ge01o9SLT6IhagJ0M/Cr36
	su3PcOa8IFApZSmD6DO86dDboecG8O8+H66puxSbkCI8hl7zvpl9Ax1AGG+OkMKY74lDQJ2mlw3
	CqdaWBZ14yNFyRlbdoMA0LdlGW/ovVpgeujN2+F0LX3wNe51NvoYteM2XIUNAuGfxQsjHVZNJAM
	cf3gFPDlp9m0C0e/ikcMEUMsx1tzNkLGldt6Egcr3XaXHCVGOBpHgjniy8XOaqMVSJNawmQLqAy
	7mRfdvbqgzz4UYvfFPfM87pt0EZ7nuMVUrbCzySHeoRnmSK95+uU6k3warlfNJawXN9qwWwe/Dw
	DrPRDZ0yUf4q4usCvoVUxd4s05A9M7xHiRKx2GMqU95+lytjHxML5BEl+g9uRxYM08RynqVTIfW
	ZWIVvZkOEvS005RL7Zc/o+mk3FQosuFOuA6Xc+/feLeH99uYBxWC0XuKQ49cjB5EaaHFxXvcKBC
	YN8d8xXw=
X-Received: by 2002:a17:907:a812:b0:c55:8557:5a7d with SMTP id a640c23a62f3a-c55d0da652cmr79551066b.1.1796958006945;
        Thu, 10 Dec 2026 19:00:06 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:06 -0800 (PST)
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
Subject: [PATCH 36/44] HID: pidff: Refactor effect erase
Date: Fri, 11 Dec 2026 03:59:09 +0100
Message-ID: <20261211025917.2662277-37-tomasz.pakula.oficjalny@gmail.com>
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
Return early if trying to erase and device doesn't hold any effects.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 2a47001b9f59..b611e1be23dd 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1070,9 +1070,8 @@ static int pidff_playback(struct input_dev *dev, int effect_id, int value)
  */
 static void pidff_erase_pid(struct pidff_device *pidff, int pid_id)
 {
-	pidff->block_free[PID_EFFECT_BLOCK_INDEX].value[0] = pid_id;
-	hid_hw_request(pidff->hid, pidff->reports[PID_BLOCK_FREE],
-		       HID_REQ_SET_REPORT);
+	pidff_set(&pidff->block_free[PID_EFFECT_BLOCK_INDEX], pid_id);
+	pidff_hw_set(pidff, PID_BLOCK_FREE, false);
 }
 
 /*
@@ -1083,8 +1082,11 @@ static int pidff_erase_effect(struct input_dev *dev, int effect_id)
 	struct pidff_device *pidff = dev->ff->private;
 	int pid_id = pidff->effect[effect_id].pid_id;
 
-	hid_dbg(pidff->hid, "starting to erase %d/%d\n", effect_id, pid_id);
+	if (!pidff_get_effect_cnt(pidff))
+		return -EINVAL;
 
+	hid_dbg(pidff->hid, "starting to erase effect[%d] -> PID[%d]\n",
+		effect_id, pid_id);
 	/*
 	 * Wait for the queue to clear. We do not want
 	 * a full fifo to prevent the effect removal.
@@ -1093,10 +1095,7 @@ static int pidff_erase_effect(struct input_dev *dev, int effect_id)
 	pidff_playback_pid(pidff, pid_id, 0, false);
 	pidff_erase_pid(pidff, pid_id);
 
-	if (pidff->effect_count > 0)
-		pidff->effect_count--;
-
-	hid_dbg(pidff->hid, "current effect count: %d", pidff->effect_count);
+	pidff_dec_effect_cnt(pidff);
 	return 0;
 }
 
-- 
2.56.1

