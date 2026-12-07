Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643685;
	b=TkCxgwYFqI0PbVa4z4rlvmzBr28KEcfKJEc1lgaVKLTLyiOivGtP2AzyEJwBxxDv9nF6
	 jI/LlutpDMSlfEgH3zi3BBuV9FefDOHbPx3UKmivWV3nT9VXG4yT0HQllLP7KKwJQvMVN
	 sBZmHckeB54jYh+RPXe2m9MvTUMoix+B0CSCTx6yoonFH4pBdRF7u0SvLbgLcXoj7T0i3
	 KLrmnpC+XiJ/Vc6F/sw5rESB0vJlTtuo+3o9Qbv6/RA1JN1/jvZM6mjDokyZOrX4Q0F5T
	 Tpn41oBdyj39HeAaZL6w2/A7C6g+0YI9x8nm9DuaQ5cpCspzI4FhzVV7xquTpANBwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tJNBNWGPGkoxvQWWJPa7SogYqGgpTB9mCiH/V+s9rsU=;
	b=WfW3BQsQmyd7w+Fjnhrr8FLiW2ZT+wnywpzfFrI8PdofLxEFIpZyCIUYGELKFMLNmgYN
	 U6yspZ0YR6rSoeezTbqvSqkI0y/ZG6OIdtsHv2qr7rjLVblCGYtqaRJYJC9jOaC50CxSF
	 POJ3k00uiXDMMaV9YKH2UnyQo9nzyAj8IdTX0RSSasUgOSyKLVslghSRuytpuYOwSzXAr
	 23FzAPk60koo1MSSrXiGx6Uekvba5f2ZotP0FXAibHr6ZoSW6H1k1gkbz3cc1dDCw5g5O
	 6xxv9DCqLpAQuItR38YSG5gHZVM+dE5JH2Kj/yAmepN2g4TLG5Uz/RZtE4rDK+8AV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFxvNnXb;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A26606A6A6
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A26606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFxvNnXb
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so698782b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643684; x=1797248484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJNBNWGPGkoxvQWWJPa7SogYqGgpTB9mCiH/V+s9rsU=;
        b=kFxvNnXbojnEjcB/fj2Hx2uyyD0tZf2P/0Ni2SqD1vzWhakfodD+Bfax5iRnXsPS1b
         uHDEhGC6zOoWc17qqzTAo8CNU/Nhb6hwpXk5fsdATqquO3RCZeoh/PzgsPrZdJlX2D0/
         1vcGf1rRBeWjQVEtR57enXins+N/FMgcRaHWOPcWPoQ3gApwKMa4Sz8RNyVYVwgdU4IM
         cn/RVZM0tpADPpjCLd3g0v5hEcsLGz5nNHT1pVqQ04bJ447mk4gqFsxgUphDZl50MJjW
         Ot56JZk97UZwcHyE99HebZp5UkSZ8N0w/APSBvzTYWM6C40+0ktIWmN6IqIC4ssCKTub
         08pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643684; x=1797248484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJNBNWGPGkoxvQWWJPa7SogYqGgpTB9mCiH/V+s9rsU=;
        b=UZ/rDAPI9dfs+OgYoeIHEaR7GgsN+eQZPb0DmhT20HWCeXfhpikkh9XT442b04T0wV
         ZSv6cELgrE+pSzWZ0x3RA5j9iD1IjJjV/XXLXrsz8KOuAuAFWVtsXM1+NNEGI0poNCkL
         cl3/6R8MboL4aya1nq4JTRpzv7sIvDkEH3X57bICgS96Hqr9Ls3MMGz38UCYxGqfwsgJ
         Mu9Y14rVGCNX6qp1gXW90TEDVulWGIt7VMknkDVh0V5UMDGOm/PSoFPx29XdQNnSx7h9
         xRNl+2nRtO/9nEhzQvLrFv2oyeYyr5Xnf6ocB5AwxM7RYNuO58rwVuDJOmO0N1uTmw5I
         VsuQ==
X-Forwarded-Encrypted: i=1; AL+hErHnt/pqdl8DI6JJsQ6+VGtxt9CAiqh6sZGSDJVl1h+dySlijerxRMDdjXUeIwdlaFwHaN6lFkXJNnIFbNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFCuJRSelaQIKwveqN3K7n6K8egoG/Cns4L2VTctvh2eCVMU7e
	YwbQ+kFYIAJ9u2XtewRkhfVLTW2Suzv+aRVvmEoy0xNsTtIa4a1Lyt9J
X-Gm-Gg: AZFdTZcQYFaIQnoMa/yITxzciLkvyGBufhy+x8Di0I/j3ugXkLgf5VjXs24vWUFsYgT
	O3yN5kdYXyWTFahs4EwXzF9sX5N+2A+BzAJ4YQVMfB7OhFKtr8/INmdI9M6mq5Mrs0kguVkPOAh
	K240ac8a8q4bFwR00tbY6n55eHAPAmA7a47CkFgVSu4v77DcGT4Ji1nDGaRWK6spWo0+jciqyo3
	Uw56ysvZikz4iZXknTULhFaUCW02PGZm4cGvWqG2gaNPySVKa4NUm3S+IyJprhWbwJIZeSZhBCZ
	cfscWSSytES4w565/qfMGWU/jwYkP8D0vW/j5fYm9c8GxExyO/fBbHpv5Z8BvuRBitGYD6TOCOL
	QCnaX/6qF7JTqAZ2EGxhpQJHYO17kNIgAH/6UvHgIW9V7B7VOlDEKjThIDbgglFruZ/UNGGsWki
	HVpn9JB0EJ2WEgusY2S9sV0RI6Rie01gCcKcpmlKJUx4AxLYgacXHVFV7Zk/9k7pHMaPz9l+hMr
	Arcj30kJaAGY38DkQKG5j3o53jF0J5eoMxGoXmx/FVzN2MlHN3rbBsgpuYcLRbYhAAFo5e3siLW
	I1G5CUnYl3fg0xWZ0B+fXiDkEce2QuMScnp6ysKovVm9Yvvye5zmD9hXMWbDy697g9EX25+wQWy
	4cLKTk5DqC35+N710BsUf22jLU9i650szMieFQhAmfdrN
X-Received: by 2002:a17:90b:5306:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b5e060052dmr8523218a91.12.1796643683862;
        Mon, 07 Dec 2026 03:41:23 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:23 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 7/9] ASoC: codecs: rt715: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:37 +0700
Message-ID: <20261207114039.491528-8-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114039.491528-1-phucduc.bui@gmail.com>
References: <20261207114039.491528-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt715-sdw.c | 6 ------
 sound/soc/codecs/rt715.c     | 6 ++----
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/rt715-sdw.c b/sound/soc/codecs/rt715-sdw.c
index 83a101fa1ded..4ae67c7f2d14 100644
--- a/sound/soc/codecs/rt715-sdw.c
+++ b/sound/soc/codecs/rt715-sdw.c
@@ -469,11 +469,6 @@ static int rt715_sdw_probe(struct sdw_slave *slave,
 	return rt715_init(&slave->dev, sdw_regmap, regmap, slave);
 }
 
-static void rt715_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt715_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x714, 0x2, 0, 0),
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x715, 0x2, 0, 0),
@@ -528,7 +523,6 @@ static struct sdw_driver rt715_sdw_driver = {
 		   .pm = pm_ptr(&rt715_pm),
 		   },
 	.probe = rt715_sdw_probe,
-	.remove = rt715_sdw_remove,
 	.ops = &rt715_slave_ops,
 	.id_table = rt715_id,
 };
diff --git a/sound/soc/codecs/rt715.c b/sound/soc/codecs/rt715.c
index 2a52ce3618de..ba18e6b49085 100644
--- a/sound/soc/codecs/rt715.c
+++ b/sound/soc/codecs/rt715.c
@@ -1045,15 +1045,13 @@ int rt715_init(struct device *dev, struct regmap *sdw_regmap,
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
-
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 int rt715_io_init(struct device *dev, struct sdw_slave *slave)
-- 
2.43.0

