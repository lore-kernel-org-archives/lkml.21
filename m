Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643688;
	b=T30ljYpYdqkCEHntUVgGf07ysQwTInHeSthj5cUQ8RfcEmOAADEVuOPP7Hw8/8Y5Bi+g
	 i78KvaqRebfmDnMCQUT6bt8veeFBFcMJsWH4CharmgdZj/T+ZxqGBHFlfWt05z3HESg2g
	 tsolWUztLonmT74ZHGzAQodXOw9BDxXvZcxKtbhrlxkKwDiNcJRYghRk1UCdh9tPe6Bn7
	 JewrR4UCr+rlnml19cyEEvSOzyaBAZI66fHBbxHffKobU6Mxh1oBX25J94rcI/F/u/1Ts
	 gvxDPDZHhqtLRxmQFxH8PSyd4Gj5qgDtgBrU/FR0iM9omg3JDjDJMXY65wnZaCo4fyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y10UTAYG3sYtpZBqBmW6W0MufBnQeNfhAHis5DilmF8=;
	b=OJmoR0OOSxnP6IYVIRuGqYBfv+vDgvNs4755As685rJt9gqvd4jd2ldi/u26yGA4w9Yk
	 xKUo/H7/Kn1OZu4jPsIiB5ZNH0eADPYaqiDlUGfiaN7fDNxLYhFOFVauyxkNKMenEyqP5
	 lJfhHArHR5ZJRvcWW7zgKXsDP5twc1gjz03jWmplHrayEVFRhLRSZb35yl3ncRR+Q3r7y
	 jIBOI8+LZ82hW/L2zo6fJa0Jg0fgilLhxzP5DUxG6WPnk9ghUa1edDqz1J5THoQ842h2Q
	 zEDRqC/71kXtQM/Rf+92GLm5vsbkKDIF9utgUGIegsLRqNjs/5yuTQJpvV2AFzSKWfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dKLpf/BO";
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEE8606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEE8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKLpf/BO
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so306894a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643688; x=1797248488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y10UTAYG3sYtpZBqBmW6W0MufBnQeNfhAHis5DilmF8=;
        b=dKLpf/BOS4pl/B6lU2OBLv4zbQppRBLWpJ9NyHzp2HBbjXC4pPIwwFqSnXXGseFpM6
         iPBjTlGr4XLVpddKK5oZT3yESlbw6r1VS5yvyTi1/ZWzpY4f3AslNS3QUr0QFC+90ZL9
         z5JpAM/M8WSxKkeePhU71yk5q/Jry54R06Rc7rrlshsPCA99qZRHwrP4F6nYDLl+lviy
         PHsZLLl1t4sNdjQyb7fhKnyPUcCfcQM4n29CoLpPyfDFJ9escUbLKOtuW/fbTLzUdAoY
         SHwj/JirpZ4U6o0eP59ea17wtVNptkym6JoPoT2CyefkwdNml8N+rYCnsEVQCQYZhvxV
         SBtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643688; x=1797248488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y10UTAYG3sYtpZBqBmW6W0MufBnQeNfhAHis5DilmF8=;
        b=YXYhk3TYapR+lBKVuCS+g2d44bsvZ9DQLwI5HqKc5UmWfxiohkKkmRSy4U0w7Ufc5q
         G8M+c3xMSz74t9zkO9nC72XtS9bn09XVBY6ll/MVpjao4Vs2jU5/5k3/MKeZvFepi0kv
         5WMf+Uw5gQse9J5/bQRL/jDyXw77l7qtng5DHFFZipvqXHKsLceK2WVlZRSnfpFaZWAA
         MZFZ4HMDwRH2DmgCIvNDNfrAWi98GmeupT9dzmjEnuFK86Bzy4rRkSKGPU99tgkCUjnG
         UD3y8VuqoZkImqK/bsVcjPxkHhLC6h2wJaaefhOzEvsmxyzHswakgWyh/j3JygH0mAwh
         I+ng==
X-Forwarded-Encrypted: i=1; AL+hErEUigjTJL0uiUIHAORw0ejVoPNzyYRYXZskf70K8jnY+CR+JeTfpXgTz/U7EBMSe12SzthvB51WBs+Z2wA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtPz5bNAFae49x0cXYKbiyPqP9Vvi4fqmCdOp/gJjOnbUJ6a71
	ImQbzPgV44Fk4gFPjDJKnawH2O33zrKhTF3MnVw5pd4Bg5Rv+llM58Jg
X-Gm-Gg: AZFdTZcUsHO4v1D9ym1d5myPM7rEclkzFrK7486H8kwHjd3xzFbvkhF0b3835vc7FEC
	GGlXMRD49Ih1TfB1i7O1TSBXUJdAW1HZki8aG9CW7aCkAdwqhDg5DPpeH+JhZ0N5HlIIp9PyBPc
	SCp0sGvDS3n/Wqp4rOZrGFCiPJCV+42eQHm8nTqGWwSxTUiKpWnj9FwdlraFJZzzxKrnlJ8qoRa
	bbna1VTK3fTl3lMwpj453IL/Qnu3euUBVuhMd4c1SGItrTdQ0lkBKbQoQdvR/Q5EqYc5nEAcqKE
	EertnEN7glfsBNbMmg3CLNcx3+qg3dCZyAYK8GEup+G5XyZyoG/GI7ZwmviG/aJxL1rGExkizj0
	O3heoIousb+soDQnPw5QdAdzIDMBAojzH7d/29ArC7rIUHRqFNLNk0n+SOJOccQsLJLc5ABowox
	htScsJUaIm1JGyS88TNe+w55no1UdrA2apm1T609voK8hF6k1XTSI7EIV0jA8SgfDb7sauCLfun
	iAJ6uDnudiPgz6YBT2Nli0Ul3xnQ+otZPRI4Gtrha/wkORpofDF6E0dXKmdnrKZz1cNuVllqRFD
	VYLqJj5CgyUm/HYJkxbF7NSE4kWPcrn7W4JsdLuf/d4qMiVNyn8c86ZiaMpn5m+GrqVooo56pVA
	AY/IneSPpxonQs8k0pqH9c4fEVa4Wd+iCb2Grpuevlq2Q
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b7e59398b2mr3444878a91.9.1796643687735;
        Mon, 07 Dec 2026 03:41:27 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:27 -0800 (PST)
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
Subject: [PATCH 8/9] ASoC: codecs: rt766-sdca: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:38 +0700
Message-ID: <20261207114039.491528-9-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt766-sdca-sdw.c | 6 ------
 sound/soc/codecs/rt766-sdca.c     | 5 ++++-
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/rt766-sdca-sdw.c b/sound/soc/codecs/rt766-sdca-sdw.c
index 8e76bf725ccc..533d2bd763d9 100644
--- a/sound/soc/codecs/rt766-sdca-sdw.c
+++ b/sound/soc/codecs/rt766-sdca-sdw.c
@@ -225,11 +225,6 @@ static int rt766_sdca_sdw_probe(struct sdw_slave *slave,
 	return rt766_sdca_init(&slave->dev, regmap, slave);
 }
 
-static void rt766_sdca_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt766_sdca_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x766, 0x3, 0x1, 0),
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x767, 0x3, 0x1, 0),
@@ -329,7 +324,6 @@ static struct sdw_driver rt766_sdca_sdw_driver = {
 		.pm = pm_ptr(&rt766_sdca_pm),
 	},
 	.probe = rt766_sdca_sdw_probe,
-	.remove = rt766_sdca_sdw_remove,
 	.ops = &rt766_sdca_slave_ops,
 	.id_table = rt766_sdca_id,
 };
diff --git a/sound/soc/codecs/rt766-sdca.c b/sound/soc/codecs/rt766-sdca.c
index 547c55e307ab..fddb6f46a60a 100644
--- a/sound/soc/codecs/rt766-sdca.c
+++ b/sound/soc/codecs/rt766-sdca.c
@@ -1262,7 +1262,10 @@ int rt766_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
 	dev_dbg(dev, "%s\n", __func__);
 	return 0;
 
-- 
2.43.0

