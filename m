Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824496;
	b=hrG8QGYZ0h5pVPaEsXJJTMPpY0h9t3L2qNstGFZW3d4nlvJwx08ZDTFreRzbgE43Gm6l
	 vl2l8xOiNrojrkiLGx62a2a7ZA6kqbPZQZZw/0WtEvYzQHQ2f5eYUfQ0Zk/sVxO0e4PuA
	 008eSz7+GRPL+LF/AixeN62aSAPE23T1v/SxDZaAJGNZlccRTy3ol0YZPUtpzoKuoK0mm
	 VNz93ijvYPioGebF69G8LK1V3OsmDGdf30Zy0/7awpu9pN6PHO6l59vD/Y5bDirm5vmtO
	 wwtsFzpLE2Lw5oI6uDEZBxi8sZXTC7yyk+1mLma5kLFfLZsUJbM95aiS2/6HRpS1sZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S28rbURYTzxene+rGC1R85broV3xjfYGH0uHu89DR00=;
	b=aWm3a0H7rxjCRJC+exY/+Yp/9xbjKUNOsePinq39zYxTOXhpm8ycj28MYnprF3CsvBR5
	 VGU40mp6xgM/R//hzHBEJ7JY+e3T3ZMTYe/rLguR6s6v0horqlI0+wVfEH1405pDMgodv
	 5QCWekfu5WByD/h2W/NT9ypaIekpzyDRpqquT7GCx9YIGpKfy4Livmt3Q/QZkIcPZP9c4
	 +rqVjsYaIu6jyL5uaUqf39GFt4VYSoDjRsGMatYvL7/JTSGZiOYauFpGAf663yU/HNZ/g
	 Mm3dt64pOSoGr18FX8nP+a8nek6D0Chv43n2j9JvL5X0EBUjsXcjvUNt81ZAJ0+l6lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMuNvJy8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08074606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08074606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMuNvJy8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso127961f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824494; x=1797429294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S28rbURYTzxene+rGC1R85broV3xjfYGH0uHu89DR00=;
        b=pMuNvJy85oVGDDChDfhGlaOSKO/7PSOF9vIWAghif2TPrZmdpg8ZJLMrR4+NT4R9zV
         /LwmFCGOkGgr2O2Kr9UiE7BVKTMjh9TN3Q2uid103z3+IYdMQxB/zimbjHGnkDlMVFyD
         RlPIBRIXttjISWEgR+WbxsAyqHzdb85sD1wtVGre+5oDBfxP7kawhhrExVJCR9CaetfD
         8zWzud/F/tUbxwtBUt1HhaINnTqOzsvUPfimc9Gnkx5ANBLLLKDS02Zz+MhWl137Wru1
         2NbevKQ7UdIb0JIIg88Gk4WDrVO7wtsRmYuQVSUpqiL+RiI/jeXKZZNQxB8w8wRd1AxN
         lGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824494; x=1797429294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S28rbURYTzxene+rGC1R85broV3xjfYGH0uHu89DR00=;
        b=hsIeavVpgxcvyasOnnXtlIHfD1VWxyqAFAW00H8yIkE3sjXctHz/c35Jvq43YHB2ri
         xcR4qPTBB0uZ/iN4E1dYni/bxvQPGJWmzAAmwjWhpaDOT/eiDzEIcAmM+/pcxHuFpZn0
         A1v5edPxl483jm+rrES+dVPM77zS9sLVkChPvaFm/fig/scAOYom6UeYKBzFcDS+Gtnu
         qBIXKF2GVec0B+dwyWUMc5YEOP7OZyD56nM0RQVvz/6ePVx+kXh6wBuX+39cdlUZqMiY
         lgxItIIG33VSP874fBVWnz/nvTfv0uz9lkeiRcHJM9Wyf4lEoqGpDN/GxZFue/84lC1r
         JPBQ==
X-Forwarded-Encrypted: i=1; AL+hErGnMjZ+5xKd19+RPLysO2m15tSrT2HorHgJm9j345cWxuuLpEntnSfzyjSXBC78LRytTsIUYrkjhVP/c4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJYV+8/IbUYcj/NTmY35jGIpXB0F/PWQcFsAmFNlusMQAYLLf5
	fHeDyPwQMLKC4zj/vaVmZ6FmkmBo88jzd1gM3Hl2uqGj6CjnFCaGXXf1
X-Gm-Gg: AZFdTZf4WNvsuRICRsqMtgQu5vYrnk++kINdSPnqKs2KW1ICIoFilFDAZDHIA+Q9cum
	JcSAK+bwPCtsgPQhCN8gqewVvhrTkGZm1SlbwbI06CXBWM/Mv91T51SI2z4hkQFueZzVv7dmYtD
	zuCRnmW1MDQFPsiHHSH62izsQEsi5K9rxmuRN138I9N9qxjD+OkeVdxXEc/qrYkjHATFUgExzRx
	bE6s6xgYSNuzX2KAfHCobmLdxS1WkIfZQymPuK81tGF5yht5VZi0uNLqwv7h/S99WYas56bPIvb
	PmCjjtoG6kHfvW+MFsy4rs9bItz4vjGR0dsoK4mcvS1mY0cemo4WaQRyT0fkEe1uhwH1PG5Hn1o
	SF0Hs/puyV+KWxaCaAzUZFtU9fxXeBAmhyxUUpC+ROkT4mYd8Ju6Ew+ot8iM+Wu0LnjHARXYvLd
	3fslbpT5z2zKudy7UmpPW8+xGQ6aFsTknUW8PQ4smmPZFsnktjFAwXecd9pWZvgtJGCR0BtC/dJ
	pGyBm0ng7ifUGB8fAIXFcNIeFpXlfB7qCrgCwgNl8XTD4KV4MxXmD+C2LVPrPcfC4j2AMxI50mK
	IvREeCLYd5Rqm+uoymFFQeaEOMBAvXiuPiP8fgHaqxnMM66X3+CxLTBZIrZhqAnDEY0p56jFeen
	2yHLh3VhXIm3IPNEYCH+hFge9hrALANIKEEeSEc6N
X-Received: by 2002:a05:6000:200c:b0:48f:bb47:3d68 with SMTP id ffacd0b85a97d-4e18ab2b79emr178795f8f.1.1796824494199;
        Wed, 09 Dec 2026 05:54:54 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029c81370sm6975000f8f.51.2026.12.09.05.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:54:53 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Waiman Long <longman@redhat.com>,
	John Stultz <jstultz@google.com>,
	linux-kernel@vger.kernel.org (open list:LOCKING PRIMITIVES)
Subject: [PATCH] test-ww_mutex: clean up sysfs and workqueue when init fails
Date: Wed,  9 Dec 2026 14:52:03 +0100
Message-ID: <20261209135211.80110-2-fourier.thomas@gmail.com>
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

test_ww_mutex_init() creates test_ww_mutex_kobj and the workqueue, then
runs the selftests. If a test fails init returns an error without
removing test_ww_mutex_kobj or destroying the workqueue, unlike the
other non-zero return paths of test_ww_mutex_init().

Release test_ww_mutex_kobj and the workqueue when the tests fail.

Fixes: de2c5a1523fd ("test-ww_mutex: Allow test to be run (and re-run) from userland")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 kernel/locking/test-ww_mutex.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/locking/test-ww_mutex.c b/kernel/locking/test-ww_mutex.c
index 838d631544ed..9f1bea2d02da 100644
--- a/kernel/locking/test-ww_mutex.c
+++ b/kernel/locking/test-ww_mutex.c
@@ -760,6 +760,11 @@ static int __init test_ww_mutex_init(void)
 	ret = run_test_classes();
 	mutex_unlock(&run_lock);
 
+	if (ret) {
+		kobject_put(test_ww_mutex_kobj);
+		destroy_workqueue(wq);
+	}
+
 	return ret;
 }
 
-- 
2.53.0

