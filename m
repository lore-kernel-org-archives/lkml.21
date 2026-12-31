Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698610;
	b=ztEW8smGanMWAelrlPn9yl/jhSvOFIORw0SJ9yIxYIA/ho/7a8PbcR831fBA4mviWsU2
	 wJpCdgqIp2bYHgsCS9RMZK+BuA/5SXrE2/wCLcJIjH5umlWmnL8B3TJTACX5d5hGPqZXV
	 Da4+HQ8aP4JrhL4/PRZjh5GWieyDWrO7e1l5EI6bKuUt5xBKhp7GDjo8XIwAn7nXG1R4a
	 nFGHjaCeLYxxuVI4728bCO+om3P9inGFathJSORxI+ItMpwKZVqox8aY76VE6MHTiL7bK
	 /8IVktjv2HBAOF7Ls10n5ZENi9UjAKWSvvD0Exgx2SlYye6PByGA1hkHyYZUXz26waQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4zOIIkVMIVZBs13HwTlByobtKueYuCeFBzr70CpHxa8=;
	b=qyB3RYXEaBA/mxJE6MsJKPIrmocdabX9jcSKVb+ZQ0/53g7jTIG0TXoU/7w10bmWHaK2
	 ML0NSDr+ANPgn3bNPgvHcS3swl8j4z/fpOoeptXNwXAjFcLGOSNJDRYi89QTTuoW5+2wZ
	 CWT6XPYFVRUfuYk8TeNW6gXVP28VJ3gnNmI2rFURfugUNAzCI9XEtM/g6PuPdBLUDH0cZ
	 HEi3iPekAqosA9CHcwFZ5CN7bLI98o/hNYgwEoBT8svM0OJPGk2bPHd/f41WUJnxJgIfQ
	 zmFGtqg9rJeineIr9MdTWb2IbHBmnh63eS31XM2tvuUtSqwGS4EQhpAY3cwaTDXW2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjGaD4vu;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6246606A687
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6246606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjGaD4vu
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f720af013eso51190875ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698609; x=1799303409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zOIIkVMIVZBs13HwTlByobtKueYuCeFBzr70CpHxa8=;
        b=pjGaD4vuMzVVyawTM3nVcx0WKOSZDNbVGITEgePDy2hn3mDPq4VvIEp/ccFKBs8YEf
         ySXriMyRFAwNMRO24SyJsxsShB1V7niUgtK1wzpu7TR4fwr+ErwnG0ynvvKomv+JswAP
         vAOMcWK4D/IdpAZJPyIV3VZerTLmVfsCy+IYgqTVhhYK2XhN0rSFMq7trT+inDiUN5oi
         HPXJN23h1OhJVis0WXxZJ1SvGOmkyjGVc0Q59g/jlNsubTpMqAERhQCyMgSRpxo9WgKl
         xyb404MbhMmKX8SHggeMyzctIkpsuEMZGjPRUtlnE55WQ1O3qj1GNMD/1ZO9eSHirYWN
         p9FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698609; x=1799303409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zOIIkVMIVZBs13HwTlByobtKueYuCeFBzr70CpHxa8=;
        b=KuALWIPOztNOw4pbCaikaHEMUvFxteqniCq/V1zkxRY0VQokmkX5cyKOjO2Y2h8gM2
         wt1B7DvGflAycLMHxMP3ofBFGtsxLHXPzUje5IRYX3jrzAatAsZFYE9PJnDOE+kWV3sE
         BQTRxgopWKLhZ9Q8YUVQaHAaGn4bgMStpJPJiTqDc3QKw9aM6c9jah1MUiX3awks0QQc
         f/H1nTaxlpKvAcDoCo+4y1HmUsTEP/AE3AWyLID+Czb4dAvn7pseu1QRZB8CqoSQuxRp
         60QXWj5PFTnv9BwXyXjDKNGeA5UJy2FlzRbYN4kH+aYSlvZmjodLsJxviaIAvEf/AmT5
         Rokw==
X-Forwarded-Encrypted: i=1; AL+hErG24wbdOHt7pxbZC2GiEJMPyX2/2NSR0TR3vgxdhjuPQZIzbkx0xsxczvs/wG5cxRQ15ZuccJB0Mj28FAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHuJpEpEt+vkqzq4QyrzOg7fg1zM21zi0UZL6+QEWQl583+FQ5
	LKY/U3VyiaLU951dRynzIyz4t8CGbr+PT/Yxpvd/Gi83IADlCfMl+yhmSLBBJC0DDrbc/4QG
X-Gm-Gg: AZFdTZcrKxdZ1ujNDiNoYdyZT8rIuW069PilddkqJ/ewnArnvo3ShQfNMU66E+ySYPc
	yV+lXqk02pMSyhjXWjp3GTrkcSAhKD4jvcsGCmo64QhYg+cxEyKGwXCXy2TrM5IN26L17ie1eBo
	oIaEHHKyWjlfSaPkVrKopJLHcB39EcV96jmh5D31yXlYv5C3HGXGqcdcqsBf485GjrYBUsNAYrL
	KTtAqDZpgukLkPljtxxQs4e6Z1BITH9ZtZMFCqkpOi95+U+nOOgbyjEL77MPu1Mm6cpJITcG6/N
	zSV1e4gIVQGpNofw9TADMKG5A2rLoBjyVxgzJ82zGbBWiMa32Pkeqm6gHxJ1hgBJXMigaYV3LH3
	53E1J1khZb8w8HgfIlna2BGfRA4aRdUAqo9i2QtmdM0FxiOqxipiF1vuyl4ytNW7/3epgrKCXds
	/8M0CzwAnaxOArjrWsBqlW3oEEX/52lDLkDwYgXrZLSjvQanUbwortgoVspm4zhyyJgcY0XAH47
	IkuCxTWuo+OmjZFsZe2dDtOe9SxFDTFGQqQy04oppMN58K3xSlPexSOFtuNZfe8fGK7/KpkjqIO
	yp9QBv6jicB6HLleGpT1XXBbGuHMvqRSSA8k3LCt4BOHb/x7ZJPxL3MUE9ntk20JaYj29D3tpxj
	SJhj/Ng6fCNUAHICLG2794nhGqxCfuoB1yHCxuSJEK569H5c2vJUyZNNOvWxoRjs7/Tg+pc4TiB
	/BGN0lq307czySxpT0KC/yXw==
X-Received: by 2002:a17:902:ecca:b0:2f7:77e7:aaed with SMTP id d9443c01a7336-2f777e7ab7amr212702655ad.53.1798698608924;
        Wed, 30 Dec 2026 22:30:08 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm243924195ad.2.2026.12.30.22.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:30:08 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: sre@kernel.org
Cc: wens@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: core: Report battery temperature limits in tenths of a degree
Date: Thu, 31 Dec 2026 15:29:50 +0900
Message-ID: <20261231062950.815-3-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231062950.815-1-carsonwhite060@gmail.com>
References: <20261231062950.815-1-carsonwhite060@gmail.com>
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

The battery info fields hold whole degrees Celsius, but temperature
properties are expressed in tenths of a degree Celsius. A supply
that relies on the battery info fallback exports a 45 degree
operating limit as 45 instead of 450. The Pegatron Chagall DT has
an operating range of 0 to 45 degrees and its battery driver does
not provide its own TEMP_MAX property.

Convert the six temperature limits at the property boundary. Keep
the stored values in degrees for users of the battery info structure
and check for overflow when converting to the property type.

Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-battery data")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Exercised the battery info getter with positive, zero and negative
temperatures, the missing-property sentinels and a voltage property.

Found by code inspection with Coevon. Codex assisted with the fix,
regression tests and write-up. Tested in QEMU on x86_64 and i386
with local KUnit tests. No hardware test.

 drivers/power/supply/power_supply_core.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06..fcd11833b 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/cleanup.h>
+#include <linux/overflow.h>
 #include <linux/module.h>
 #include <linux/types.h>
 #include <linux/init.h>
@@ -1109,25 +1110,30 @@ int power_supply_battery_info_get_prop(struct power_supply_battery_info *info,
 		return 0;
 	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MIN:
 		val->intval = info->temp_ambient_alert_min;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MAX:
 		val->intval = info->temp_ambient_alert_max;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_ALERT_MIN:
 		val->intval = info->temp_alert_min;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_ALERT_MAX:
 		val->intval = info->temp_alert_max;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_MIN:
 		val->intval = info->temp_min;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_MAX:
 		val->intval = info->temp_max;
-		return 0;
+		break;
 	default:
 		return -EINVAL;
 	}
+
+	if (check_mul_overflow(val->intval, 10, &val->intval))
+		return -ERANGE;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(power_supply_battery_info_get_prop);
 
