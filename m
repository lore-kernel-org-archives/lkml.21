Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643693;
	b=bP/saq0d530bsKC3FN8epj2Igkp3k5/KoRTPuQdhYpRA8l8GnEVw4Eu0BD88Q+VoRJOc
	 DDbVLPuOrPPbxYKuuN4LBdf3Tx3IKIWjcqPAtkjv7iX07bHNx9H4GOgo2eCurG+msQMCG
	 bt9Ze38/9WhMwpXCtx+MfKd3hd/PPFobu2BXY+u0ZhKJxGfHrjpq03ciils4K7JAaL/Gz
	 OMIvF5PkP3urLrJYrDRg0MMuUSEQSq+lsPnDP/1HDjPMH6SxLfp0jTmG+DpgfWNn+/tHp
	 GMb0KmQEuwSCfipW9CTBUROO3OejrqFfu+iWxezSfbKtbSxi/c8sPDFXB55gtGjNagQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=csrdVmCJEA3S9HOhw3FBhQCh814TuCCStoOzj0fH64A=;
	b=IUsed2pKUB5z3t7zHTP02X3Bxso3cm3wh9UtQHmXW/KW+j6nWfklB+MctqXeMmxrfg3B
	 gzIjricesPvVvDsZgmFf94UdnOXJ8dlyqbeUmnqO3sxQu5d2JLL/lVrBw94t14rZ3zv0J
	 DpH+IAQwLfzcTwUxjsI81ylYQMHXviL4SUW+rm8e3Hu4n4yElN/pw8nJ+DybbRDLmiz8W
	 MNRq3jL6GbdwitTeepbMGrRFYcPfeqEJgGR9T61R2q2L26Ltjw92q5HshJ9iqIXyJl2is
	 TD3h6KPv2gLAhQUa3+yeMOxXyjmVZkogJ8omip4DrXNlluYOUoTEi2Xm2jkNKMYxVvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeQSPOns;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFC7606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeQSPOns
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2114095a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643692; x=1797248492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csrdVmCJEA3S9HOhw3FBhQCh814TuCCStoOzj0fH64A=;
        b=CeQSPOnsrKD5J1RlL1UadJxuxXj7Bleo6ICKkXteDMkero3QtWz2gWFEh7v7oc/LR/
         yEKyG4WNMGKSGbV45Mfg8U+ibgonsfr5oDZu+uxTs1hsODu80RDSwMHH6Y53qmsrlNOA
         0CzzYi0WCu8xWGUL8IudTgRB8vqJq7rRIs/N9EFcaQ9wvKXGnqC7OkgMxa4CG1QskGGe
         LrhkloLs4z68mTJl85p5h5/pOvWXLzvJv7hOVEUG60cNsnqhJqwQ1qmRJ5hbULF2dvJa
         Hzws4Tzs3nwBvLqLhVna0ZYYqiqOtZTeBMy+Qtkd1/tEcQ9liGy4aAMyV5Uua+p+kmfj
         iJhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643692; x=1797248492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csrdVmCJEA3S9HOhw3FBhQCh814TuCCStoOzj0fH64A=;
        b=yXlxvwhuCsvoWl/tFyiclMYuZw+qwL7F3akwoavd/nptS6eMMwf4P5mA+ZqYDVLuAv
         4L6emgJ6w7CpTwr2i0m/VkcNIypxk8R1O/ZusiC2915KnPMLxm0sawZ3UBRwhymoMjZA
         UKNkjVjGQi7OA3S0VU8qSVV9H0lCi6oCENPyJCwvkMSqexFFd+qnVkT1lm1+65vubQWz
         f1IB8fhfHpJnqJoNo1+6rgXXc9tqoJDSPbI1wsOiByXBmt/8ijBkNzgU2dLuWobUUKvw
         IQmORBPob1t4Twd8nY0rCJmpnU7R9ItTckvpXNmCJ6rfYUWN7AFngh9WA9poM6b9h7gK
         DmNw==
X-Forwarded-Encrypted: i=1; AL+hErHqp/WhRqTp6vkBHx+Dt4m9XGyFHurr2i+H9ueH7F0Wh5ptN0aT4h0uFyZ4pHBpqu2bg6K6Ib1FOotldxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt084CJHm0EbP4oao01CHNJTiJeGR2XyqcYWQWdDEOz7HRuUoU
	89qoSKtjLLvf1dxjDUMtohln8HfP5NFoWwGX/Wrs8TnqfEWv7GiaE/My
X-Gm-Gg: AZFdTZcPY+C4z7x5252P/gqlf1ZWrDMY2zTQ+1MB0i/POsdzk5nY2H6TXAKiQSxBFqd
	GN8FkdjuhhwYooM1p0XaFJKisyyHDT2PbBBSoL+gxYBNVqFoRQsYMlaSAF9yCYNChcQnKWGkQu6
	7ZHMKwjUTCpLIh/appEamJJLX965Rdxc88Tv7EddeleDzq6WnkyaQA0YHT65TANhTJv9LiAA3zf
	AOsT/LQQnGlpuu8GKKkXW7J9BFVIS1NtFuFwQ2Xb5TptoEv8hNxP/78eeBRgDZ0UXAszO2Zj630
	I06SqJNkcABQ79VhVxuUuHZdAlBcgypdOn+xUGp1C6hE2UvUNn0izQ+UY+C9QOQN+o+xAklJf4k
	YxiU2r9l40C/qmFrS2eTkCkO4pBpA4mF+A5pj1AR35E7LedjRhD1l0iUjeBovojv4ZuPZUH587B
	S1zDOkVWLBUC2OgTPtua/kSD2MU6XjO+PBS9jzoN+mfSQb3m8dwXYJIalHhPHjLgIbWQ9IuA/v5
	OVHuBaO5o+K08D8DvtsOWzHwOEB4MmJwwE9YK9Rd2j1vD/HzMXr6NBgrUf9aYeeiS58X/hUi0kx
	eCOLtO4+HLvvMe09LAYt5c1zzIeJl6ecO3Ccm6Zsbq6ZdjZos8ERU/oA9AugjMIYNtogeSO6faY
	FI34SJsSc/tpsFLJ9ancF/W76Zylqa2tmvnXKL9GxAGcL
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr7952660a91.40.1796643691676;
        Mon, 07 Dec 2026 03:41:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:31 -0800 (PST)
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
Subject: [PATCH 9/9] ASoC: codecs: rt766-sdca: Remove redundant devm cleanup
Date: Mon,  7 Dec 2026 18:40:39 +0700
Message-ID: <20261207114039.491528-10-phucduc.bui@gmail.com>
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

All allocated resources are managed by devm, so they are
automatically released when initialization fails.

Remove the redundant devm_kfree() calls and cleanup labels,
and return errors directly.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt766-sdca.c | 29 +++++++----------------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/sound/soc/codecs/rt766-sdca.c b/sound/soc/codecs/rt766-sdca.c
index fddb6f46a60a..843f7590ef21 100644
--- a/sound/soc/codecs/rt766-sdca.c
+++ b/sound/soc/codecs/rt766-sdca.c
@@ -1186,29 +1186,21 @@ int rt766_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 		rt766->fu113_mixer_mute[2] = rt766->fu113_mixer_mute[3] = true;
 
 	dai_drv = devm_kzalloc(dev, sizeof(struct snd_soc_dai_driver) * ARRAY_SIZE(rt766_sdca_dai), GFP_KERNEL);
-	if (!dai_drv) {
-		dev_err(dev, "Failed to allocate memory for DAI driver\n");
-		ret = -ENOMEM;
-		goto _sdw_init_err_;
-	}
+	if (!dai_drv)
+		return -ENOMEM;
 	memcpy(dai_drv, rt766_sdca_dai, sizeof(struct snd_soc_dai_driver) * ARRAY_SIZE(rt766_sdca_dai));
 
 	/* get SDCA function data */
 	dev_dbg(dev, "SDCA functions found: %d", slave->sdca_data.num_functions);
 	for (i = 0; i < slave->sdca_data.num_functions; i++) {
 		func_data_ptr = devm_kzalloc_obj(dev, *func_data_ptr);
-		if (!func_data_ptr) {
-			dev_err(dev, "Failed to allocate memory for function data\n");
-			ret = -ENOMEM;
-			goto _free_dai_drv_;
-		}
+		if (!func_data_ptr)
+			return -ENOMEM;
 
 		func_data_ptr->desc = &slave->sdca_data.function[i];
 		ret = sdca_parse_function(dev, func_data_ptr);
-		if (ret) {
-			devm_kfree(dev, func_data_ptr);
-			goto _free_dai_drv_;
-		}
+		if (ret)
+			return ret;
 		dev_dbg(dev, "Function type=%d, num_entities=%d",
 			slave->sdca_data.function[i].type, func_data_ptr->num_entities);
 
@@ -1253,7 +1245,7 @@ int rt766_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 	ret =  devm_snd_soc_register_component(dev,
 			&soc_sdca_dev_rt766, dai_drv, ARRAY_SIZE(rt766_sdca_dai));
 	if (ret < 0)
-		goto _free_dai_drv_;
+		return ret;
 
 	/* set autosuspend parameters */
 	pm_runtime_set_autosuspend_delay(dev, 3000);
@@ -1268,13 +1260,6 @@ int rt766_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 
 	dev_dbg(dev, "%s\n", __func__);
 	return 0;
-
-_free_dai_drv_:
-	if (dai_drv)
-		devm_kfree(dev, dai_drv);
-
-_sdw_init_err_:
-	return ret;
 }
 
 static int rt766_func_initialize(struct rt766_sdca_priv *rt766, struct sdca_function_data *func_data)
-- 
2.43.0

