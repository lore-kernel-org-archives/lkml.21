Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643665;
	b=qGMeI6X4X0eMMbMJr75EzCHrmWHHQgvdZHUhiuJzz7j+YWq+g5QOdxCaWltO9JQvRddM
	 SAzd24FU2CWUNzHTh6eqL43erJTrr0uzPvVE+s9xuBKmaONUS/2HcpKchYjODT64+hd9Y
	 o+GBRGcMmqwShlIaGGtLJV4NhB8xnPYEuRmZY5AQxLJSHp7UYQZ2T0+hHc6ZITUuYZbSv
	 t921ISJVaWgQRibKFZpMVWWLU8d8hjAq8o69qzAv5pXRE+tyBayF7lk4UrDxAz7PTTKBF
	 ffzOVnzqz7amJX+qBQcNEvbdFBJdP9QBLoo6UQh3t/x/qd4wxbVBzoh+TNg/a7qAhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vwZKyFTbZTaPwzeP1wqm4ER8rNV+DgHQwIAVAXGeJSI=;
	b=1Bdn9pecQ9d6rHNqIV1n/9E+Lag5zbZG70nFope78f3EEZ3cxC49TpRoXaLC805akWMK
	 xI0ViJug6Ah7h80fX60XuZDbhQR++N5SxFHInTfhfR1m6NeAChmp8s2iL6Nup0fUeyiaF
	 3jCxKdE8ywVbTwh0K8GWevnJFQSO++MPBIpvBfWnya2bzyOITCWYmIaujzXChWPPXy/kl
	 kiw/IYmg4/MmN7/JEwipNqsZm+BcA1rxImqM3fEwd5UkTUidCXeZQhbTobULqm8VIft/r
	 7ht2SaedzVs/i6Vu5mbAP+dwNmdZCgzGT3EtPZuzBarRrxeonBC9/xbp2HMDYzNtuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHNjmZrn;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E470E606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E470E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHNjmZrn
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0458cc9easo32121135ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643664; x=1797248464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vwZKyFTbZTaPwzeP1wqm4ER8rNV+DgHQwIAVAXGeJSI=;
        b=tHNjmZrnGfeP3pr2lWWio+CIf8D9eoMqeAsjqPZ8n5eveNjDBUTO/uhWfMQ5pP04L8
         JRTuaqOLlrecmHNLRml6pUjZWXZ3wbG9BxAfj0EVq44QvLCzViU6MVxgmLdVD80g6age
         +nKCQ4rXTPQf8f4A8TRowQt5wKlPp07wNFmyF+7k4lx18gXoM8DawZTVlLcvgyPd/+ZS
         ELUhOFTV1nt34v4pFzNGCdpmHtfSImcVKt+VrwjQOpPFvieyA/835Q9pYUq37MZ8pQDA
         TQBcl7Xb6d5ABk4AJKBOCYSOLCtCULtKkBeey2N7JIuK5u5AENKWaXhzLoTwp8EyWFTE
         A6Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643664; x=1797248464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vwZKyFTbZTaPwzeP1wqm4ER8rNV+DgHQwIAVAXGeJSI=;
        b=x2G4c9hYCxISZTnHjJe90QlYRbf36fqvGoFl6eWrHAr7hvSNxdBJD4wsHbaZ9M3IoW
         TWKCYWdnF0NwuRWcKJt+e+zWcTk10TA38jJYPib2dTQqmNupN6LQdnbJeR2P2o9wwz++
         ZVEVKCwx/uoxgAablGQhLy2FYmXeEzuBo2CdZWac73j0ARLjmPI4GUATvinFjEEZIXsj
         s+skIZVIXqWTsZiEywiq01oHc/hgLi1j8HeeRi2lXus38LXjdy/5zxKmuTaN8F53K0g3
         rwEkrWUyitRY8sJdbzNQOrx6zYyul3+dJOIU2//bmtoT/XOzElsPva7DGqNKwC2vvaLa
         Zujw==
X-Forwarded-Encrypted: i=1; AL+hErG8ipz5CTtpcR+ukL8jsqFUdheH2sAGgNVDzmQ7E8cKjm6M9wWBenF28ctxABvOwBlWnXSPtF9UQoMD2qg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLbv4taHPlqxDFetYp2v+tkMIneM8h5chSwqqyb2FwpYDANGFN
	ciQkHOr5gLS6RR7BcjvCWUVXq2OjGPwIa57d+VKUuHBLNP0hgr/fE3E6
X-Gm-Gg: AZFdTZf1sUDZ3vkhw5QIFgsSLIQ39ObyyiVvp3EBNCkqwi3MZxXLb86qJR/vA6g8tWP
	3ztLNKad4CZEJ0l2GGqQSag0okXFMHJvOgTfRqeNfnwtoJn7XjI0WgcZjzt1B4iw74TLD4B3ChO
	+l8PmycjU2KPZM//KsAsRizbDEOf+w12TFme99fzIlmg/AHApwsgQcAphDZ4DZujj6pyjbSOKuK
	yizo/2R4Iz60+ziO2lYe4RcElpBHED5wG2R94iWWXyNlmRvN7KgICh5LumJ8A1iTVhPufcid6xY
	2v4e74Mn4XmuU95GOn7OJlCCY4hkY2Z8x5dkzxs56zwKnjI4blTjn148dyb6Hsyy8KXYGyOWs58
	cwpsNw4WRG93esZsjYyPjzAgpNShDBituGk6kHW3tY7l4XnN7DhLuUhTlQBBqcsazVeYtmpE8ea
	qOe2Hg/sPxvYalkxoJD9cp9bMk0FpWK90dLMqDbCvsKBez/EV/o539iuMqwh7dHQWadVUkg2gf6
	x63IxOMWNM/+rtIBTUflksMrRV0citeelHdiJf2b/TfGCFYWhukoonuUNhtldThX03D17y9gSBc
	Dhn+jFPLM+Ox/6UsKyfuzfSrHMhO7LftikomptLxqrBIWxEoxqtnKeczEkYWINefpY2uDtA8Prq
	8v6FRoh1vynRUZ3h3wDGI66eEsWuYC8q7gobwe/PF0Lku
X-Received: by 2002:a17:90b:570d:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b5e0636a23mr9272223a91.29.1796643664220;
        Mon, 07 Dec 2026 03:41:04 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:03 -0800 (PST)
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
Subject: [PATCH 2/9] ASoC: codecs: rt1308-sdw: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:32 +0700
Message-ID: <20261207114039.491528-3-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt1308-sdw.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/rt1308-sdw.c b/sound/soc/codecs/rt1308-sdw.c
index e8c85877b25d..a33466e76d8b 100644
--- a/sound/soc/codecs/rt1308-sdw.c
+++ b/sound/soc/codecs/rt1308-sdw.c
@@ -711,17 +711,15 @@ static int rt1308_sdw_init(struct device *dev, struct regmap *regmap,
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
 
 	dev_dbg(dev, "%s\n", __func__);
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 static int rt1308_sdw_probe(struct sdw_slave *slave,
@@ -737,11 +735,6 @@ static int rt1308_sdw_probe(struct sdw_slave *slave,
 	return rt1308_sdw_init(&slave->dev, regmap, slave);
 }
 
-static void rt1308_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt1308_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x1308, 0x2, 0, 0),
 	{},
@@ -794,7 +787,6 @@ static struct sdw_driver rt1308_sdw_driver = {
 		.pm = pm_ptr(&rt1308_pm),
 	},
 	.probe = rt1308_sdw_probe,
-	.remove = rt1308_sdw_remove,
 	.ops = &rt1308_slave_ops,
 	.id_table = rt1308_id,
 };
-- 
2.43.0

