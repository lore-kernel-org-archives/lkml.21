Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643673;
	b=M3oNVYBDAtt7gu6CbNUIGA7DLACMkgbFx3u95ZozIZIyBrt+z9HDuGy4nAZDNEJ0/dAg
	 tuUr7iV0b/xM1R4BmxWOjvrCfpoLAJvaWJixuc/hItYUJdULHBZB/KivYaNv+b4RE+mgi
	 kLlz7srvsbUrUR1/vRoSYtGnf7mZabeO/dRT/0lVIzngv1QFHMnIxJNnNb8Br/g7QdRyZ
	 Ex0HWyLp0hOCtsKFN6jm/3Az9e4TTMsYw9OvRuZWyGhWNIySETcDD5OL+VopQUM5vHZql
	 Lme2u268KISD3BVmbulgRgBYRXgPUbtgRwIp+MIjzQUg5ek7jNjKaaBrIS2ZlxuBEHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N68ucxuEKPhEUuzbrDWPXLjGi3UOsK8Xcl9ODBk9JXI=;
	b=R/+gCSDbMYWRImjhMlsFm6iraN5Xx/mry78/8Uk95EvrHxkrau3ELmGqjrM519RwIRhY
	 t0kCLAshJbatraYXqZaKMUQmyUGBCOCTd508/aXqQzRErmPBbC0ZnbjreQj/DIjJ3Xks5
	 rHAzydO9z3oqAMTalYqEin/fokGrBPYlkujWFjH7tg4f5RkltIp63mT9S/PG1F+aCjsnn
	 ruUlbl9+SUii+didqohBpkYNaZccLSv5Fxtc3q/wZfL3CZxY/4nJmLgYED3q+Bl6UDrxp
	 zNisA8b3bdaA48Ko0Cdzg+Rn7VXYV/pXp3Ghn89KSY3q0iVM0zpOfvMmtHHu5EwxT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0Es2DDa;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AB0606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AB0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0Es2DDa
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so1796378a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643672; x=1797248472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N68ucxuEKPhEUuzbrDWPXLjGi3UOsK8Xcl9ODBk9JXI=;
        b=k0Es2DDa6uFf2RA+FR5fburd6Ithj3zNBBl+qxcCxgp/Oq4ppwBrG9qSB8z7HhoIM0
         OrxoLlluqOMQNfO3AhQ+UrUcald2MxuPWjYkW8xzp8mjDMlyWTF6WrdCrtNfRApRPv8K
         lmyyeaBhY3ytgCFAl7tikSRABiPHwkIvSzY3lXneyRMZj9YINl3iNPK6g/xd7m7bIZWv
         zbmt5oKEKlPw3IiIdsAbdKIcVKe2UXDw/KDAWq1m1hDcfHzkeWgbntcD473ox5LC2k/R
         /Qqeo10eekpug0ntZ4XV6lmLjuiBl5JhUsEm7hNYNHWkLwy15jkdStUN8f6EW/o5CKMb
         K3nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643672; x=1797248472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N68ucxuEKPhEUuzbrDWPXLjGi3UOsK8Xcl9ODBk9JXI=;
        b=rYuWWWzBa6ClgUDruU2xUjKt7WULcdBM0FlWIU6fphEFaLQtVMUsYTKQSAKN7+PsgV
         GPXX889DaW4pIuE8Gm7gHB7VcyMliLQNg7Ybixgrn8RlcrEFQHOPPILqOI2Qbjw9Yayp
         jh6JVbQcMDrzSoPzz/V++gdWZ5StYUEKadf3e4AqY8egCj90Fcp7ICYRmySpeJm1kJSX
         MqwUlidt1TlNkr3mjIT/vvK6JKf2qnQ/E6gdoOvcTFe67aqrmGirUk1FP+C63WtqHhwz
         fQiD2bAvwaGmXgrivkwC4xPH1H32Xv+CbLT403VQo1nc/oZzKDJlv9KOYCDEQqK1Dmbg
         9Mhw==
X-Forwarded-Encrypted: i=1; AL+hErEFdEVDqAJ+OVubN8teR2hJEecwpH5hVayQ298TZjfLj6LNTWPXrT1w93mK5MLfvWoJ3xhBVLKQAWP60VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxmTrOwHlNsDkW8s0nzj36IbEi1NmVEllZOacJOQoPWDnnhnes
	/Wmt9rHcqT5gE9u50tpBk0N7ioP6WMcPznmn0xwTGj6wNWpryYvaSKtiLoiP3Q==
X-Gm-Gg: AZFdTZfPNnLeqRK75GBJX+oybJw3zGgd8IE6Akqmz1yXtuTI/OgT7ucnpQAUZWKEk/d
	KmY+uW8hYuciwu1YmLq1FttGUkCj+mt9sp5rsajZZbemydnw9KE9Vs1JyMz0hyH6s6orPJdXfEt
	crAGIBICHtCxALog5oNTScpklkwxVxzTI/+RYAkycGPZgQgTRpMvKA2wV/ck01819ab0ME4w36Y
	d7Ewa4uzeudekEKzk1vy/Swc39b0Ms2xLVcJ5gcv+YDo26jXeWD2SLmFJhBNoJPj3mroyWi9zry
	OEjIYnH3to8QJflf9VCzFYMjPXLiucbWvQjnhsbF9mjhn/7wo27M5aSYnSATlxmjRE4SRZK4kEg
	zh2UIzV+fnvawtPoJROUwioiLUyaU4S32x2ijF1XU+IfbaJrX4LjsQOQtwljofhCm8g2Cn5tNqq
	sQoBZ1NGZqqSIaS+zL2yfg5By6hRUPKDxc3e3P4Ai7WCLrV2JpmAH1A6vXgPbj9PkwDIYSVyK20
	rikP8fEEtCc/HdVRTvIvarhXow0E7qmUlsNA+0VRgqw/oOiG7k1O3TEIWHMQFhEVQ73dwSkOzZk
	k4jK/H1M99tRENDQMghKvpsPhk+GeVASS2qisR+74n9cGF/kPIDQdSLOqVGrorCquSr9v99Ltz8
	auYpjCa799cl7vAkc+VfeWBZloAJ2Kjk2w5W5FxBxukto
X-Received: by 2002:a17:90a:e7d0:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b5e067d7a5mr8877192a91.61.1796643672077;
        Mon, 07 Dec 2026 03:41:12 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:11 -0800 (PST)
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
Subject: [PATCH 4/9] ASoC: codecs: rt1318-sdw: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:34 +0700
Message-ID: <20261207114039.491528-5-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt1318-sdw.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/rt1318-sdw.c b/sound/soc/codecs/rt1318-sdw.c
index f2b98eb16d63..7a54658e8160 100644
--- a/sound/soc/codecs/rt1318-sdw.c
+++ b/sound/soc/codecs/rt1318-sdw.c
@@ -756,17 +756,15 @@ static int rt1318_sdw_init(struct device *dev, struct regmap *regmap,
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
 
-	return ret;
+	return devm_pm_runtime_enable(dev);
 }
 
 static int rt1318_sdw_probe(struct sdw_slave *slave,
@@ -782,11 +780,6 @@ static int rt1318_sdw_probe(struct sdw_slave *slave,
 	return rt1318_sdw_init(&slave->dev, regmap, slave);
 }
 
-static void rt1318_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt1318_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x1318, 0x3, 0x1, 0),
 	{},
@@ -841,7 +834,6 @@ static struct sdw_driver rt1318_sdw_driver = {
 		.pm = pm_ptr(&rt1318_pm),
 	},
 	.probe = rt1318_sdw_probe,
-	.remove = rt1318_sdw_remove,
 	.ops = &rt1318_slave_ops,
 	.id_table = rt1318_id,
 };
-- 
2.43.0

