Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958000;
	b=PZF9s7M5AF9INMRLSWyyPAkGEDfVIEErKlyxZ6bZEOAGtIM4QKGjbZWDRq63xpAGqJgT
	 JLxL1UQqIwmG+ROQzDB1JGRlnxP3ZifpKeH+Zd51CiMgjaaFRapxgVNIZyoGjAMNQtcJ2
	 PFtREIgGtkxYsxJiEFUoScksxSwkPbwrgNAaMcj1reQw3312ekAHKE5rAAtMKbBaifDY0
	 f9MiBZ3Lc76auuRr/NQQ3Lidk1WEpmnNVQU6T3l0NlZOYohTdJiBkVlOkvbQ1sMyt4Z1T
	 hvNf2HQBxX3lgLM31xhzZX5K8AQy8DdOvoCm0pPNkkO72e9wfEx3CblHlKCLSMTueXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lyNZ6AGZcOBK4+FvAn2h7m18sX5lv9A11pvoBAHnGS4=;
	b=cQRwlHYTu9WroJ4NLLfSyetceQTTIfRtz9TLNGD5qYf+0RIJ+zQE0UgDK/7oPPPczirB
	 b7ssqn2EgCH1vb37JCoabg292FwAvPeYjgfWz2WieoZA2lT+Ozi3HhpMe3xIKc/o0JbZN
	 4vNFljZOcOXBLp1LuraQ8xq9Zhnx/afPlyGkDtM7M1q7kLu/gbZJrdrEesF3tVGgwrDjL
	 qTiC9LcR6NtYz3ZDE4mNmLyiDez0axhWLMes0h2s+kd3/9MSV2JAknEuHssRxzOiLYLTn
	 rxxinK1hsIn/+GkZ2igxAZmuEgv5whMiXwpII6pMv0cLLNPqKQR4Y9bu7P6Qi+/IAsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKzaaUO3;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8078560A5BD7
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8078560A5BD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKzaaUO3
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5571d448b2so5819166b.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957999; x=1797562799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lyNZ6AGZcOBK4+FvAn2h7m18sX5lv9A11pvoBAHnGS4=;
        b=VKzaaUO3W3Sam2rGNGXWnBQNPWZjNnLQ9CvKyCLhTq9Gq0XW58g8tlIx5feQvAhtBg
         Aa1aWrDHYaCkKrVdd1XninZnrV/NwTCFbtRxn2UDGgy0IO9YZHEsOIWQnMLtBoGBWMbX
         iOHEu8ZgVtXVSYBoqdNAxM5MQRC8NXwLQZla69mhdpBaPR/n1p9G5B+7Egr5FjtAIKRg
         TOcNLdtmRM8Ty7qHlnvo4pBEcLY9PuGi3/o+CC/dvLq93rnl0HZVBYRCWCKDCVJ6PsL+
         WH/uz8j/UWdUNAm1CwTf9tg+/wAhh0N6y3cFgxGk/zAY5k6YRBh3MaFwDqkV/CawbKsH
         xrkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957999; x=1797562799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyNZ6AGZcOBK4+FvAn2h7m18sX5lv9A11pvoBAHnGS4=;
        b=PDNA31p+m26XLEut0jXlz5nYCB4BFCZKVim1G8znW475KkdZYiMS6fWBzQw79UHE4z
         B4va2AF+P7nSkjZ4cbHqPo0VoGCrds/BSDrpuPr78ohz3GyD2n3SpJUAbAlOxIxooThs
         +ZcZLNC8TQzvPZ9X9G4KwsEjbIA7cgRfVnrDnPESQDRegxk+8hBXNGzOOn8NTqLRZokZ
         wQ8nr9P8hUcil8GXCCnWH15OZ+P5R8no1Fo8Ruq/Kn36CQHhCSn9qNF3w8Oo+/+ivqYe
         RZ/+ViBmHZKAGvLpnKAEYTFXrq1ILJlAQtMPpXEv2YfDJhVqVPHV2Ln45GVmzGeFg5hQ
         TPdQ==
X-Forwarded-Encrypted: i=1; AL+hErGDBCsH+K8h7Eki/SffC7TeY1Mqjbm+7nqOo9EspamRanq2OGemimvP5nJU9fL/JQVOgSrgadHG3lS1HwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN50Cqlan3U9qKRrXZ7CK/wwFRYcvzuN1Ek3f/UjkTDsLdO06F
	0bIigLYkbIF9sRhXSCHv2rSgl8tzi10GB40DGwPEP1SOjWNTh8cRD9Fb
X-Gm-Gg: AZFdTZdKP/pKoKa1oiKxZJJykMwcOlneryKsBAYJIRWzHl65Q/NsV+wX0tLxggCNF2D
	WKcyg4lghcloWEfANVgPH17cVt9vVJ+cYpC92q8nZsZ+noi+hQnwDFh3jXIb/4FuIO0yxXRNVWs
	hkdNZwg0qmTu3xcJp6yrRyyzHfElxt9lu0VI66NoVTcKE6d3RbU1aBDJkraqffX2jvxtOuPnc9E
	20gw6TSdIsihYdUv7uqBJfakYOaKEQZ+4PovTPgp0Wxioeyv+/Ow5QLYNRaXmTGvQiP3RBVaIue
	9uoYQ6FEXaEgdIqsiTFoXSQChEL3UukqQ2aEnNtQy3dwBEkXCRD7RLYvwvFamwwePyZy9lWIHox
	WmdjOS0xlVtyT4WE3DsKj8hMKYciWyOKYtCt75o7r8L8S541ae9TlLWQEcb0ueFzDlfpPJEn3Ep
	Q7GMy37mILgSweCphv+bev0wcLaZd3D8PwQjXDkdJJRSkoyds3jbOkXBbJNAwttm2Jv69Ex+vQH
	zzSi5LibkwFEOpZNC8JFf8mmaQUiXXSOYgcdgv8XrxcrPseDp2/uHG8IfNMtc+4V50ARe4KVpi/
	In+m9qiSu5/p2A+dkMg9LlqqfiBbbjzL7RacnvdyaghlM1iYvedZy4Kol2N9L01jW6FiCQltLd/
	WKYzjXL8=
X-Received: by 2002:a17:906:b749:b0:c40:5ee3:8694 with SMTP id a640c23a62f3a-c55d2205a45mr49543066b.4.1796957998787;
        Thu, 10 Dec 2026 18:59:58 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:58 -0800 (PST)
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
Subject: [PATCH 29/44] HID: pidff: Refactor set_ramp_report and set_gain_report
Date: Fri, 11 Dec 2026 03:59:02 +0100
Message-ID: <20261211025917.2662277-30-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Small functions so I did them both in one go.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 84c1f7f53471..6c88a89863d6 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -847,14 +847,13 @@ static bool pidff_needs_set_condition(struct ff_effect *effect,
 static void pidff_set_ramp_report(struct pidff_device *pidff,
 				  struct ff_effect *effect)
 {
-	pidff->set_ramp[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff_set_signed(&pidff->set_ramp[PID_RAMP_START],
-			 effect->u.ramp.start_level);
-	pidff_set_signed(&pidff->set_ramp[PID_RAMP_END],
-			 effect->u.ramp.end_level);
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_RAMP],
-		       HID_REQ_SET_REPORT);
+	struct pidff_usage *sr = pidff->set_ramp;
+
+	pidff_copy_effect_block_index(pidff, sr);
+	pidff_set_signed(&sr[PID_RAMP_START], effect->u.ramp.start_level);
+	pidff_set_signed(&sr[PID_RAMP_END], effect->u.ramp.end_level);
+
+	pidff_hw_set(pidff, PID_SET_RAMP, false);
 }
 
 /*
@@ -863,7 +862,7 @@ static void pidff_set_ramp_report(struct pidff_device *pidff,
 static bool pidff_needs_set_ramp(struct ff_effect *effect, struct ff_effect *old)
 {
 	return effect->u.ramp.start_level != old->u.ramp.start_level ||
-	       effect->u.ramp.end_level != old->u.ramp.end_level;
+	       effect->u.ramp.end_level   != old->u.ramp.end_level;
 }
 
 /*
@@ -871,12 +870,11 @@ static bool pidff_needs_set_ramp(struct ff_effect *effect, struct ff_effect *old
  */
 static void pidff_set_gain_report(struct pidff_device *pidff, u16 gain)
 {
-	if (!pidff->device_gain[PID_DEVICE_GAIN_FIELD].field)
+	if (!pidff_check(&pidff->device_gain[PID_DEVICE_GAIN_FIELD]))
 		return;
 
 	pidff_set_scaled(&pidff->device_gain[PID_DEVICE_GAIN_FIELD], gain);
-	hid_hw_request(pidff->hid, pidff->reports[PID_DEVICE_GAIN],
-		       HID_REQ_SET_REPORT);
+	pidff_hw_set(pidff, PID_DEVICE_GAIN, false);
 }
 
 /*
-- 
2.56.1

