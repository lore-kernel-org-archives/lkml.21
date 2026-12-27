Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410923;
	b=NfBTcLNv6IbQ0idapy22cII7gN41q3kfBXEyYH87C6z70JMgqxm8cFrg0JgjPDVzC/V5
	 5mhClyZz1U3dnICAmZqG+EnhT7vxZK4oGAmoH1Mnv2QkMaxwf3gEvqT8i+ueVlAVjK5mN
	 XkjAfk0EN31oQH0yN78yHXJZnuCC91Nsyl9nh8E4j9EMXOLBeLfIIHeHnT4k3KlGFLeNg
	 7Fb16foqisYqvQb2CpX1DmpfI5FTqt0NvfGfmlwHDNkCySoVV3hS+bs0yzipz/Rt1/sQE
	 S6jOLfBKd+EBwoFJjZOWr9LIBiNaqTcYkwZZ/+Fe6vy5xJlwaY++Voyz+3fZmQvnyCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kSt89Df47libDWnX5cqn6W32aJpOPH5/j385c99Vz54=;
	b=X/l0Np883zmqN5X5q7zX98BC9OSXsvvFYnL5qC0NUQOTUpL6IN8ukQyy1Ud+gZtKwHz8
	 jwR8vLcGkUgTxHV61QdUY4SZ6UDXrpEV1RDEVaJC0cJaq5LIfVUydNGGafdG6UTA50U/9
	 0Zn3zRZM+tOo8FUv8fxO7IP060U4aXl5nqDmE3cb5PGYlj1BAXRXHiDJC4W9r5OvR4vvF
	 ins5WH9Gip/ufmniMqWNHfN+4VyIKVZi676Cnv/offing3y+9QiWNmnyjTDHvJsNZpNJU
	 UO+pKVcvFcifb73trVQjI/ZqDhtblFywf4cF5wb/OXAUpZOu+DY9vOBHsQ1V4T2j+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YqesJ7Nk;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E754606A68A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E754606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YqesJ7Nk
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bc0a1df570so11322515e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410922; x=1799015722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSt89Df47libDWnX5cqn6W32aJpOPH5/j385c99Vz54=;
        b=YqesJ7NkItCe9Pq5Rbm/2/YeJiMT4cAeia2NOEfm1Q5S/1K6gzthKHV9suiKuMmsLT
         gbeiG0Q7283AKRm4nVry79VylK386N2AF/Bxq4YKHT16Nf37h2olQJB7cMv8f9z4kB63
         SPchV1w43IrBnzTjsZWdxZcZURNcXrOa5MUUsoFLnrxsCas5Ps3L1ZezMP9V/Xq79u7A
         Z3yFD01ywGLmL64n/AgMi0U9Dw0OPRwFwWl0PsKTZ35JJeLaFBvyvJHL+jYv1YLOzyan
         6p3M02uV6Dxurn6d8Gb7MX1DnYdj4t0MB5hYThU9AhxRagrFyPdkGxT75kmE+bedAA8H
         tiWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410922; x=1799015722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kSt89Df47libDWnX5cqn6W32aJpOPH5/j385c99Vz54=;
        b=c7eLpbJ3L3iFOnjN6VJFqZo+5N8eeoH6pO1x93gWfAdFTO5M2I/S7ytVOOkAgb60wB
         ABl24nYV/jDPTmXaEX1KrTAxZlfDSyCZ2VZ2X3HczrvrW22zTgaxgXYKULHCtJurEjUn
         JwcgCJ4DqUnyueiXS4X4VZrheRsEibYrd7GsmBlw32BiU6t1uNS1nXWCnlDYs+D8dVvP
         YV/9ofPrKqsEJoNt755D3eFm+5j5fWEhGkZRA+OIP+LcCcQ0EB7+TYS5Lk7yzQezbAJI
         DU14qYDw4MghR/pGh75iLZ7Q5t7NYb8UcH1h5hMPkQgvhutqrLSkEEJt3KfTKDUDJB7j
         TRqQ==
X-Forwarded-Encrypted: i=1; AL+hErGdSMoMzm26wGg8WGHZAGw/dFYaFckEjyKQTGEr2c9OK5QqAdOHOMb6DC4eMXp86NfPUlAp+wnO7B3yRSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb2i32BPBuRH/yZ/bsV+DW/bvJTa4yNE9YR5+BAESuadw81bUT
	bfx6yEEanKGJoxRXUpt4DZhu5BKPEWMKJTV1qabnM0HzRfNu3YtkPQrf
X-Gm-Gg: AZFdTZfXMCE6HkJVglqtMLdr+JxZ65Gz45sEL9NOVFLuhAXFYmXPEwx4Y0eym/sjzj2
	cbHol1TmO0F2f7IahIQnVSZtdVmdxEQtAcSC/Va0UBJz5PqCGRg7i2o2XuqsxIaXChvnTDBwxiP
	VHhK0aNW2u4Qisdwc4iaIerpwUbebZLpag4u/6x6u/AOu+LCmvl7t83HeRo4nOsPmf2xPcHDifX
	krFgpH/t4YvEWqFEHw5QieuyfK3aUKC5usQ/jDEK6vAbdUMpfnKbFIHqe8BI5JnK9ze8kst+nzi
	BqX3J2w/k0SMn0S6wIbh+gNTx3NDBUNlvzxKEeupjETFj0rNEPchftSjIqCOOohj9p+raJmHLnT
	bCb3ePDNiCQE8ElxBPThGcKp/1T0/uMBo8uU/wHN3/hEOAk5E/8A6uv+BGscDSe/RS0L8BsKXd1
	xQ6BAZ1MSHZzeHOCvUjPR0ABRk19JaDrwZC1caEgF76EnjmuHEoqBGLsfDQDoZTod9uquUosA1B
	VBKKhkd1d38KQlxA7HIBtSTdYxxdwBouVrLBKVBrONN+fRc//0climUgS/JGLPwQWk/Dh1e8nBJ
	SToK6We8xRa0dnoiW4u4JzYddrXfmSc+xIgxlS+UbtYWLikwkP54jDGwNZDE4Se2u/tTFIQJuCN
	ONWfOgvSgDXMibgc6acsR+sXplHHM+UuE
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr299455685e9.35.1798410921980;
        Sun, 27 Dec 2026 14:35:21 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm561511795e9.11.2026.12.27.14.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:35:21 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2 2/3] ASoC: codecs: ES8389: release the supplies on removal
Date: Mon, 28 Dec 2026 00:34:49 +0200
Message-ID: <20261227223450.3282818-3-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227223450.3282818-1-alex092lap@gmail.com>
References: <20261227223450.3282818-1-alex092lap@gmail.com>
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

es8389_probe() enables the core supplies, but only the I2C shutdown handler
disables them, so each rebind of the sound card leaves one more enable
behind. The shutdown handler also disables them when the component was
never probed.

Use one power-off helper for both paths, and run it only when the supplies
are on.

The register cache belongs to the I2C device and outlives the sound card,
so drop it with the supplies, or the next probe can skip writes that the
chip no longer holds. A mutex keeps shutdown and removal from powering
down at the same time.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, over repeated module loads and unloads.

Fixes: 59e447ca608b ("ASoC: codecs: ES8389: Add members related to power supply")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 44 ++++++++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 9b24c7fc609c..8e1b5f4cfb1b 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -13,6 +13,7 @@
 
 #include <linux/clk.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/kernel.h>
 #include <linux/delay.h>
 #include <linux/i2c.h>
@@ -43,6 +44,8 @@ struct	es8389_private {
 	u8 mclk_src;
 	u8 vddd;
 	int version;
+	bool powered;
+	struct mutex power_lock;	/* shutdown can race with removal */
 	enum snd_soc_bias_level bias_level;
 };
 
@@ -1074,6 +1077,8 @@ static int es8389_probe(struct snd_soc_component *component)
 		return ret;
 	}
 
+	guard(mutex)(&es8389->power_lock);
+
 	ret = regulator_bulk_enable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
 	if (ret) {
 		dev_err(component->dev, "Failed to enable core supplies: %d\n", ret);
@@ -1081,6 +1086,7 @@ static int es8389_probe(struct snd_soc_component *component)
 		return ret;
 	}
 
+	es8389->powered = true;
 	es8389->hpf_freq = ES8389_HPF_DEFAULT;
 	es8389_init(component);
 	es8389_standby(component);
@@ -1088,9 +1094,12 @@ static int es8389_probe(struct snd_soc_component *component)
 	return 0;
 }
 
-static void es8389_remove(struct snd_soc_component *component)
+static void es8389_power_off(struct es8389_private *es8389)
 {
-	struct es8389_private *es8389 = snd_soc_component_get_drvdata(component);
+	guard(mutex)(&es8389->power_lock);
+
+	if (!es8389->powered)
+		return;
 
 	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
 	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
@@ -1101,6 +1110,17 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
+
+	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389->powered = false;
+
+	/* The chip forgets its registers, so the cache must too */
+	regcache_drop_region(es8389->regmap, 0, ES8389_MAX_REGISTER);
+}
+
+static void es8389_remove(struct snd_soc_component *component)
+{
+	es8389_power_off(snd_soc_component_get_drvdata(component));
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_es8389 = {
@@ -1132,21 +1152,7 @@ static const struct regmap_config es8389_regmap = {
 
 static void es8389_i2c_shutdown(struct i2c_client *i2c)
 {
-	struct es8389_private *es8389;
-
-	es8389 = i2c_get_clientdata(i2c);
-
-	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
-	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
-	regmap_write(es8389->regmap, ES8389_VMID, 0x00);
-	regmap_write(es8389->regmap, ES8389_RESET, 0x00);
-	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xCC);
-	usleep_range(500000, 550000);//500MS
-	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
-	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
-	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-
-	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389_power_off(i2c_get_clientdata(i2c));
 }
 
 static int es8389_i2c_probe(struct i2c_client *i2c_client)
@@ -1164,6 +1170,10 @@ static int es8389_i2c_probe(struct i2c_client *i2c_client)
 		return dev_err_probe(&i2c_client->dev, PTR_ERR(es8389->regmap),
 			"regmap_init() failed\n");
 
+	ret = devm_mutex_init(&i2c_client->dev, &es8389->power_lock);
+	if (ret)
+		return ret;
+
 	for (i = 0; i < ARRAY_SIZE(es8389_core_supplies); i++)
 		es8389->core_supply[i].supply = es8389_core_supplies[i];
 	ret = devm_regulator_bulk_get(&i2c_client->dev, ARRAY_SIZE(es8389_core_supplies),
-- 
2.56.1

