Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506344;
	b=xM5SeA2SSRwX2/ke6sXorOze0+vJ2K3oWJmm6j2RdKmuBh4u0KJoslI037vxjN27LaLA
	 QS/HZStdE7EIGgQONUguXncKVWF8fPm4znUrGUtrib/ZIrLD25QsHGLl2qXqzxOGvUIcT
	 xg3vcLQdfPfFjyh4fhvD2z7pUKZHv9NMmMmNpc7pQ8OzTOcj37DnDb/PDJ+evGiBgQv7z
	 LcFUUWRj22Qnrq2gxM8WbSgGNmvcxGfk6zHjVQnc2a/PiN3G+6+a7zAEfCtNeEbPKz5WY
	 8oCgswaqaCgYnc7/x9DjGjxE7MAxR58bx3+7XW4f5PBsqbzfPvSqhW26OqGQf9MpVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
	b=l1wDKQ4fmyl8c7Su5axcO1+Vl59nQaasCtpFWdDQEwn7RjGK7UBuFjyct/4G2uVnW48t
	 tX7/X5t71vEuzfRutwwBAEVDM8fzxgX2sxgCN8YdOgDCskYyASBPB9oTHCJlPWjOI6+zb
	 K2rmav/6RA9k010sBjyP+0F4Zm4giN5yGn8O73cRdjQ4HHWmAHLMmsM0fNQ4YV16NJmq0
	 rurybHEJvpu/WT6kutQJpTXHWybdT6gqCcvFQIw/F5TATn7h7PiKCxHN+nJ94uDckxpZv
	 DtYoTEL1tqD6CiYnMu2h9n13IgX9I9i2AYqYBKvE5DpP8zU1vM+XujhFblXsnxGT7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8kqnCPn;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B52606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B52606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8kqnCPn
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so619668c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506344; x=1798111144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
        b=y8kqnCPneXFbHXrGiCMa1J/XyqNxMWRCihlrOnPm7OXDi0Ar20bsvU67Nzniuhw++M
         /r/X/djPeE6cvrl7VKah6BZAsHQdUQX2mLtYMhoqupYJ0WXXQCqjhJoT24Rqr4pWs+NC
         4jd7CPXipU1Ie5WrtYVqCnHyZ/BhcoXSI8Mi6M6ZlOi/3nn4hVId+ne0dkN1XJ3fCEJl
         3zgOPHtBHvrUVChHMlRyA186wPCUaXrpDkM4CvNb+v4ZdA3m+Q+QlWoOtRDn1SoczANf
         uFkKs6YGnCZWMRcXl6mEHfKexBwvxXa5x9y71Tci4Imb1DmvWxI/iSYegIfpTA9cu6zG
         QdjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506344; x=1798111144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
        b=sdkWYwnfsiKcjHH5FGw1gxYg37GYEsYZFIYrIqpMhd9B/Bee8YpZZZWRldEFUWkfCO
         KFCv8DeScJEpGQEr4iVcm/MUrbxaI9at98s2JWmAvJcDQtzIONcNdT0B6UnQWRyGTM2w
         N3E+SGnq+is60ZKeImyHUOMWQRHN530VO+tyAx5BLCG7Q1IJuW5xnsudB+ZynIR9UygM
         TaaGgVa0t7kiD64mAJzUQT59KWN1vccocYLahknYdNut+YT8rtAzmuAAPZlP9WuAXQg/
         pjGpmPda46Vqvgj2/m1J4H529hmM4sOJGpmfOg6pqfoEnYXL4Ej3QqgTFVFxKXNEj6MA
         Y0AA==
X-Forwarded-Encrypted: i=1; AL+hErGrgXD1mv+b20XStvkMHYscLEumy5do1YmFDlG+695asVYdTc4+g+dXmpz77ytjScOoSGhw4rXhtosEWUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaOP2gIh6yHhh4ULsDo7CTpJsRhruPHk9Oz1CycWSBqa0gvyMt
	ReYwK4/EQPg7XXvX2KzcpnIK7lhauPIz9J/x3s+0Bf2BsOhmClvZwkBT
X-Gm-Gg: AZFdTZfhWRT9jtLZXBLk5k7vmybnokwnYWuWNkr3Dwl6YlDA7fFqyQCWPQaCUeJ2cpZ
	SzacDCAnxdtqQW+5cWXUYSJQ1EWOMGCO6jzI3jng9msV11Ho5195h6cu1nwHGSR+69j+XVs6+Nn
	9oRlOoavOPRfNAOX0VTWt/vVAceida2UtXHhGKJPZoQ90f5fhLw7q/vOGxsk2zoWSwN+fQs86eK
	SIj1NMJzkNrJapF8XLybX2uTn4ypcM+MS+XoaVRjoINMrFRd0EV+Qlvkmzc4h7PE8XcykUe2Om5
	vNhEqVRr4XqvhLCN9SENCT5tsGdNrtM23ts8fFwlaL/mqya3dp8TzZZTYP/9mBtNd2EPEz0d+P2
	TvQ+hvNOmqBmgSgUKqeoe/wl3Es7yhNLIInCRiK4RIg9vQiQ5W7x9i16FHGpMJkkuo90lPQAOg8
	d0ql08JOp/bsm+LYD2ftP/rzkQc6ywsBtfIQ4yCULrt7WQNT/8Ntal6rzn1Qnni3nMaiXRUSjqY
	6dzBM8iLnSoWWPeKDrJEUVo+/ODoxFUsKx3YaJwBMdQcxdL4j04vI0P14GmiV0sX3LFGyr0JpG8
	HmTrgTbhwqkyTJ1OJ+ks1epmoaNSLvtwL0r0tXpVPjG5hAQtGALRM5OfgptYvLKd1mW/5BRdddk
	CBpFf
X-Received: by 2002:a05:7022:b15b:20b0:1b2:42db:8a54 with SMTP id a92af1059eb24-1bc094900e9mr1340284c88.23.1797506343018;
        Thu, 17 Dec 2026 03:19:03 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm3058115c88.15.2026.12.17.03.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:19:02 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] power: supply: bq2415x_charger: avoid cancel_delayed_work_sync() deadlock
Date: Thu, 17 Dec 2026 19:18:55 +0800
Message-Id: <20261217111855.3883037-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

bq2415x_set_autotimer(bq, 0) holds bq2415x_timer_mutex across
cancel_delayed_work_sync(&bq->work), while bq2415x_timer_work() calls
bq2415x_timer_error() -> bq2415x_set_autotimer(bq, 0) on fatal charger
faults. This causes an unconditional self-deadlock when
bq2415x_timer_work() tries to cancel its own work item synchronously, as
well as an AB-BA deadlock against concurrent bq2415x_set_autotimer()
callers on bq2415x_timer_mutex:

  WARNING: possible recursive locking detected
  7.4.0-rc7 #1 Not tainted
  Workqueue: events bq2415x_timer_work [bq2415x_charger]
  Call Trace:
   __flush_work+0x239/0x560
   cancel_delayed_work_sync+0x69/0x80
   bq2415x_timer_error+0x83/0xa0 [bq2415x_charger]
   process_one_work+0x289/0x7e0

Use non-blocking cancel_delayed_work() in bq2415x_set_autotimer() and
check bq->autotimer under bq2415x_timer_mutex before re-arming bq->work
at the end of bq2415x_timer_work(). Device teardown in
bq2415x_power_supply_exit() already calls
cancel_delayed_work_sync(&bq->work) outside the mutex.

Fixes: 0bc98cc61552 ("power_supply: Add bq2415x charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/power/supply/bq2415x_charger.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/bq2415x_charger.c b/drivers/power/supply/bq2415x_charger.c
index 4fa923396b0e21..e7bf1e859a93b0 100644
--- a/drivers/power/supply/bq2415x_charger.c
+++ b/drivers/power/supply/bq2415x_charger.c
@@ -866,7 +866,7 @@ static void bq2415x_set_autotimer(struct bq2415x_device *bq, int state)
 		bq2415x_exec_command(bq, BQ2415X_TIMER_RESET);
 		bq->timer_error = NULL;
 	} else {
-		cancel_delayed_work_sync(&bq->work);
+		cancel_delayed_work(&bq->work);
 	}
 
 	mutex_unlock(&bq2415x_timer_mutex);
@@ -992,7 +992,10 @@ static void bq2415x_timer_work(struct work_struct *work)
 		}
 	}
 
-	schedule_delayed_work(&bq->work, BQ2415X_TIMER_TIMEOUT * HZ);
+	mutex_lock(&bq2415x_timer_mutex);
+	if (bq->autotimer)
+		schedule_delayed_work(&bq->work, BQ2415X_TIMER_TIMEOUT * HZ);
+	mutex_unlock(&bq2415x_timer_mutex);
 }
 
 /**** power supply interface code ****/
-- 
2.34.1


