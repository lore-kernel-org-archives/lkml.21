Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643681;
	b=uHn41Ky3wVlfNjIPClrU6D8dISiriibWJbIgTm1an7p5uPfV6X1sdQhI2PSGuSsaN8TZ
	 tgjIGkR3ih/T/kcwFu1K+n7RxYDvjjufkZ3LYTFHXz4+CidjIs29QwwJRuq2RqV6phDVY
	 mRxL8jytqmdVl2kdUnnxMYPhJGCzt3WyixKNvbvV4BntH+oB5fp+0hDE8rKCvKCcTf0Kv
	 kDz4TuxrOpADQDRvMn1PmNdfo0tdeClMFtRhmKOpZINjzQz8I0+gGrLP2Hq8gfktcgQbZ
	 gaCc/soWDrz+lR74kFpLmAQ6Bw3TQk8KGl1vV7+jgLDO4NyXK7HoTrHkYWsw1vVK1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mCvSrGZTqM8P15I9SSR9J6BgV6k+3TsFd4OtJ1SSsYs=;
	b=IFDctNPtEuiNxHbnqs1vJGdxALUc3U9gEcgwpI7U86zpqjSXiDau3OptkLKLY1dNdOy1
	 zTLowNeyWElzGkvgBfv3m71Fy3B+7KYNU1PoRUrfeH/qRzydhSzgpoW692sECXQU6qs/F
	 u/pA9enDlPO4FIOJshUgbnNKMJQZlUBI+2dOlIgQ7i6mPAb5a9SNRAiUL/oOf5NPMLyYF
	 fiBkjwnA1qY5ypdl0qrwBoLm9YeLY9yArA5YaK7JzhlXYBGsAEY9wB8afaRO62H023JCc
	 kkGidVFhMNcyJkYWB/SXMc9XUZ4lQQIW84yJJN+50+Pp5uQOB1Zw/9LA5zIdyq9nSTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsVJmQNl;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6516606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6516606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsVJmQNl
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb684859cbso1901007a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643680; x=1797248480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mCvSrGZTqM8P15I9SSR9J6BgV6k+3TsFd4OtJ1SSsYs=;
        b=nsVJmQNl3v0VxVSLb89yJyFdwzRUqRRGWtqWpKz/XBA80rQPJH6QZD4hhT/qfA9F5J
         RmLn1r84fHnG3clJYwcgHnteSsSC1nfTfWT1h4Pq0BJzbcqLQIhQtccpYzimUJjK5O09
         NZekCjkQnZ185t4mrFc/jymIWuLeFOTmn90nRzEG2hStc1dIbubrtWPfj4WxhtJxf9hU
         +C2UW9sL2EJpDU9sL1OMcARZ+mWvqJCoyGE/LcYoZs0O8rcC6HIu6svL1JWruyvD7US/
         dqzoI74byuY6lEgAxsJwMDSRU5lf/5QugEMlE68Cml7a1bxaSDIeFcHO50Cd75yCEy0g
         kdxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643680; x=1797248480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mCvSrGZTqM8P15I9SSR9J6BgV6k+3TsFd4OtJ1SSsYs=;
        b=230Y+DI6jwb9w2re93eNyGYUAuEldMEO84e71zGoetTpXJX24senwHVU82T52FHerG
         anJU1aQSZ2FQOQJDmTUkTEgZBx9yUh3BtRQGG/D7cXDiPSPgAvGl5+vAdosTP4EHh1S5
         fYDN3mdzn7KBRrH2KHo8XrpQdOTYgQ0YRgdgrfPoYB3Q47NgpPnLEUNn+uWiNh2IUn6B
         CfhmjwtN46As9ERPQXakdp/1j3kCKAZ4lcMyOnFSbkNXmlZP+Pbt4h5ppzz6fl/rlY7H
         rozx9+FdFTqnCqYl1tzMOL9MBaN34x0Zwg9VK9Mw1PHTzrPZpqkIXaxTHXDr6xMCpmyW
         d7Vw==
X-Forwarded-Encrypted: i=1; AL+hErGh3f8e5K/15CY7rmMyO+8I4Vz63/O7W6fmludeTLMcts2GxPbThjKKaOlBQtAktr4hbaosOGft7nfACtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJLPl5a48NtNBYLCqhlMRBi4k5rL3vv6dP6UCRR+4lWTkLV3oi
	LVNLms4zp6PD6xtvXRV3ASjX1XQ2eJfJSDD9QW8oCsw9xpTz2qzF416g
X-Gm-Gg: AZFdTZdddL3QfAoHOK+8PTdRGdHVVaBlcQPuYaIY4cWd65QRP5ZSgr97WeYlBbskQBr
	NeJCW4DDtnQcUYcA3xV075agc2sawXrvpZmPKHyXeZ2DQVe3MFOy9/oFJhOgZYSD79JtPEWc22R
	qfkmNRO1NTAlTQVpg6UtZIEFRB2nJOCi9qbXr+TZSkv7BkpgiT+zXWlaKYzd7nRCv7OHaVkqtGj
	r/vhLAJGA0DzfjbB8ZSzoDRwrJnTpluHsVFB6WyZoYoK8SCYLJsL/uhsMWJhHlJOJBFmtgNkHL7
	TnDJAN9EXfvsAU18hb0eglpklhwobkh/4tGElWegGtgzP72IP7YJJHMz/6Xh2WY/VNn2jIgfLZm
	W7Ju9OIlB7uvzd00EH+OWqfWYo1vL3fu9ARjXL05j1rGSN5YiZw05rrtenanrQ8xV3gZxALu06V
	gP148W2vYQPWaC5Y4i4sv1Yd0a++wMoc2wMaUx92EEzOV9b8aa7piPlGzAjm2KOPtoZtoPMbEbO
	IPqLzJmAbh/TxoE1WjEGPq1si9liAhzX7oE45MrMAIMVB7sBE/R9lzlvnug1wCSjTpBOc1bePiI
	BIaEazO/x8Fs3hcDvoJrmTJAIDcRGbS2re5Ziz7KtCrgFS5+LEhGZWDqnc99QtL/tKL9LUBY8wI
	mY5W1ni3SQ2M0US5Y/qwHDmTrMIZC1//jZa3PjznZBCgTc7N4zni8TJA3lvbFU7Nu1g==
X-Received: by 2002:a17:90b:58c5:b0:3a7:3474:b1ee with SMTP id 98e67ed59e1d1-3b5e06a4e51mr9386031a91.60.1796643679825;
        Mon, 07 Dec 2026 03:41:19 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:19 -0800 (PST)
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
Subject: [PATCH 6/9] ASoC: codecs: rt715-sdca: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:36 +0700
Message-ID: <20261207114039.491528-7-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt715-sdca-sdw.c | 6 ------
 sound/soc/codecs/rt715-sdca.c     | 5 ++---
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/rt715-sdca-sdw.c b/sound/soc/codecs/rt715-sdca-sdw.c
index 49926c6d420d..7394e8eaaebe 100644
--- a/sound/soc/codecs/rt715-sdca-sdw.c
+++ b/sound/soc/codecs/rt715-sdca-sdw.c
@@ -189,11 +189,6 @@ static int rt715_sdca_sdw_probe(struct sdw_slave *slave,
 	return rt715_sdca_init(&slave->dev, mbq_regmap, regmap, slave);
 }
 
-static void rt715_sdca_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt715_sdca_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x715, 0x3, 0x1, 0),
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x714, 0x3, 0x1, 0),
@@ -261,7 +256,6 @@ static struct sdw_driver rt715_sdw_driver = {
 		.pm = pm_ptr(&rt715_pm),
 	},
 	.probe = rt715_sdca_sdw_probe,
-	.remove = rt715_sdca_sdw_remove,
 	.ops = &rt715_sdca_slave_ops,
 	.id_table = rt715_sdca_id,
 };
diff --git a/sound/soc/codecs/rt715-sdca.c b/sound/soc/codecs/rt715-sdca.c
index 15f6a97044d9..503c7715843e 100644
--- a/sound/soc/codecs/rt715-sdca.c
+++ b/sound/soc/codecs/rt715-sdca.c
@@ -995,17 +995,16 @@ int rt715_sdca_init(struct device *dev, struct regmap *mbq_regmap,
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
 
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
 	dev_dbg(dev, "%s\n", __func__);
 
-	return ret;
+	return devm_pm_runtime_enable(dev);
 }
 
 int rt715_sdca_io_init(struct device *dev, struct sdw_slave *slave)
-- 
2.43.0

