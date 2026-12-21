Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816041;
	b=TjJQ9QN6AZuaCMWbOj6U7xzcno31sdMXpjzTcBiheKuYEkEP2YDdcBYz5cCfQrN57/kt
	 hphFvpTKl6oPoTFfdCIyA88tP2Nlf88v+eJWPf7oGm95xKd62sv9sAwkSUmz5DYONY2DN
	 rmGrz83VKqOH0BpZ096zcUU4p1jeP2SY5SnmYRe0wO8vAoOjmNXoq4+pZJfcos/PcBkZk
	 ZIMNZNFeqBeYLRFg3OZ8N62AaFZsFw/gNMe9QsPuTWZorA/I04sxNV++IiyRVUjpFwRPU
	 0Zmm6j797BNO2FvRGs3gnxPFmpqmthS+D0symRucvVvdZBZcW+s8VkknxnytHpYMeFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8oCJQwFlO2Cgt4EcwYooM+BmgX+rsGCZBjApq398cNM=;
	b=tc5H6fOWPiHaYPhq5I7WJM/bQpB43aZm1nZkYFXb+ZEDy+GvNgkh4YkOPgtDMxm4TzLK
	 UZx95GSMZxInu2/SrNxwxcNzIIwNaXC2bgrCqG8pPN4qXyvvFmc9TeHRPWW2hqeqm+cqd
	 2YSmy8gNMnEf9e49OPRXOlWxTgfdJJW9YKsy/W12ywX9uyLcKnHUSNsdEiPE7k8KM4BS4
	 nvuaX8ThHTTAGVyfkafay2kCabv+835TPJTlcYpUpbSwtuf/lkTBxUTWdbOvbccNyF+b6
	 iqWC2QQv1lgQAJXtJrjZAwokqauDOxAyqvy5csGBJq5E7Rel9wgihz0MF8uhkIHVgPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dog9WURw;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F441606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F441606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dog9WURw
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9247e9ce88cso9121436d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816039; x=1798420839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8oCJQwFlO2Cgt4EcwYooM+BmgX+rsGCZBjApq398cNM=;
        b=Dog9WURwaKHT+xvzbb/WenGy9Zo1GWAirxDYUQrc+ze14toAIWDnzb2UyJRV3mars4
         frb6xPwpLUt/i0ufu55i1piKPsy490Fd3eBq7lJlxCw8E4N5QU4MmABSzJWoGOzHn4aq
         q3JnPC31NbB9LZLfP+hBwjvgZn918piPa82ocLABzSQ1SHiUu3WDCS7Ceg33oTYPXPK3
         vmm9so/X4KE3qTeVbeKWXRRsLmv/o2Mt77mHbVVbqzFgPmpM5LDUhKC/3tPuP+PGRuGR
         ho/OIt4M9BpoHiVws9PKx7Ie96nwBklUUU3IR/oR6LjI8VsFdex/PWb+NQ/77uS52kq3
         jc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816039; x=1798420839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oCJQwFlO2Cgt4EcwYooM+BmgX+rsGCZBjApq398cNM=;
        b=ZaZeZE4IPmJFYR9Ra6F/YsJz9YvLER71gpffoDIraeRBefG6bqWinMulMhmkOK5S50
         h4mx6Od/mf8Afzni7VufRZiSJugC+pHqqwiQ1uJ1ArcHNzWF73Wz2egZNaaXC/IvN0CN
         PUIia7LF/e5IU8wCijlvHPV7bM9SHRBwCnhQb9PcjHG7Wjq5ChympCPlL1hr+goC+XZX
         2wFaT5oBzaxE8RU3HEDNYqn/EqXZk7/jweFdIJksBdhvcnWsPKHtegTCwdSCqKIuDcmY
         ZIwNkIQFxnP5qwqvBNtc6iszsh0H1XZ2pQdA639ZD7WW6UiK19GP9acMFoHhGQZmA729
         cKig==
X-Gm-Message-State: AB4q+uGbHJzd4Hy7e971juFsvdASaSMzAIloJY4qioamSsr9edmXmpvn
	LsbxItXcnb0pDrXsu/QlQubT5FxxR7gfPzm/A6Voj6jx5baFn+roKGo/fgBWvg==
X-Gm-Gg: AZFdTZcmVeVFp2X2PCKhezEPt0X5HuJSFcfFddj4+/knNbKz8txdMnfbb9EXwAp46Vt
	nKCiGpMcOQoyV0hcq7jc733sYEcfvnBIqL5rGOiD+G6SH5PvFvyqaOqVisZRnjGFgpNqAnJYeLj
	tEHhumHwAGAv5I5P0dvDIuAu8AQ90KfQ6BB/0EDb1l0RBRvfJ/RNajtqoYnJFKErpa8CSR74+d6
	OHYOHDDqe12k9I/3x1AgXbT+wW2rH73tWdXtGqPP464kB2ykZh4BqL+ISV4UunvnXJkug/2u2YM
	VN1oTt4Sbi09kPAkUiQy6DOcFtLTh8f1vxxrOuC6iWUvAOBg7YNgNbGbyIAOeawU/UW5gCd7ty1
	3QBUlKRARdA1rAFm3KyhU36I6UJSaeBKmtBlL7XnsUZdveNpnqqOWhLtLFnSCvTkjI28Q9ID9ol
	jw1QowCZ1UdPFhygnobRApoHAu3/TCMk4co19PSP2FCLqdPvESjFvkvmKCmG6EIoZm0Lbw+qsHJ
	LX//M69G64w4O/q7CZ/TdxQWYJ5pN4tFZqhifVCtUfP4UFqq908XEp5qxwMV0T3haMwVBl+SQut
	X7Ar41JRSHhfIs0w+XCMDlg4GG7JPPn9R1Te681R64xirYVrjOC6S3Q0YUQsMA2Y2kualAJiuDH
	d/H8tRqNJB6ARjIi45sjwjOWO0KQnRg==
X-Received: by 2002:a05:6214:19c3:b0:924:4b32:c4d9 with SMTP id 6a1803df08f44-92471df9707mr120711246d6.52.1797816039571;
        Sun, 20 Dec 2026 17:20:39 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40781sm42457836d6.38.2026.12.20.17.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:20:39 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] HSI: omap_ssi_core: disable runtime PM before removing the controller
Date: Mon, 21 Dec 2026 01:20:31 +0000
Message-ID: <20261221012032.21172-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Removing a port queues an asynchronous idle request for the SSI
controller, from the port's final runtime suspend or from
pm_runtime_reinit(). ssi_remove() and the ssi_probe() error path call
pm_runtime_disable() only after ssi_remove_controller() (and, in
ssi_remove(), after clearing drvdata), so omap_ssi_runtime_suspend()
can run on NULL drvdata or a controller that is being freed.

Call pm_runtime_disable() before ssi_remove_controller() in both
paths. It cancels the pending request and waits for a running callback.

Found by static analysis.

Fixes: f704e1103e05 ("HSI: omap_ssi: fix module unloading")
Fixes: b209e047bc74 ("HSI: Introduce OMAP SSI driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Should be applied together with patch 2/3: once 2/3 is in, every port
unbind reaches this race.
Compile-tested only.

 drivers/hsi/controllers/omap_ssi_core.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/hsi/controllers/omap_ssi_core.c b/drivers/hsi/controllers/omap_ssi_core.c
index d0269793d..ceaa71e68 100644
--- a/drivers/hsi/controllers/omap_ssi_core.c
+++ b/drivers/hsi/controllers/omap_ssi_core.c
@@ -536,8 +536,8 @@ static int ssi_probe(struct platform_device *pd)
 	ssi_debug_remove_ctrl(ssi);
 #endif
 out2:
-	ssi_remove_controller(ssi);
 	pm_runtime_disable(&pd->dev);
+	ssi_remove_controller(ssi);
 out1:
 	platform_set_drvdata(pd, NULL);
 
@@ -551,13 +551,18 @@ static void ssi_remove(struct platform_device *pd)
 	/* cleanup of of_platform_populate() call */
 	device_for_each_child(&pd->dev, NULL, ssi_remove_ports);
 
+	/*
+	 * Removing the ports may have queued an idle request for the
+	 * controller; make sure no runtime PM callback can run once the
+	 * controller is torn down.
+	 */
+	pm_runtime_disable(&pd->dev);
+
 #ifdef CONFIG_DEBUG_FS
 	ssi_debug_remove_ctrl(ssi);
 #endif
 	ssi_remove_controller(ssi);
 	platform_set_drvdata(pd, NULL);
-
-	pm_runtime_disable(&pd->dev);
 }
 
 #ifdef CONFIG_PM
-- 
2.34.1

