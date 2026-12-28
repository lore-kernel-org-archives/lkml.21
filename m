Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453511;
	b=aYjK5KtR0WGeHLAc+Iu+PhLE/MWIiAre4cjy3ucERJXy6LQcaBHWRyK2Rd6enxGIyinH
	 F2r+9onSRdfFr484z1vSA6wVb1X2Mv/eXGWK3bVTLI7RKFSs9NZ9Jw4vAh9dOPAFRi218
	 CGV43E0Rn+jLhJ14vjvjokaJqIjwvTBYF/S509yExrVMjZzxVRrHG5PjxnMz9s7JxLa7l
	 HPD8mZ9hAzRcM+9sX4+0nmtFmM1yq8Xo8Ggn5HEoDxLHci/RkJYdDf/tAMzlC3BsD969j
	 AuZJZHJJ9QiBo4POB0gh10sR/IfvQ0bkXYckkAembhz5my4bjeRRNMnQb6/p2rit0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HP8olYEJ00lVNtGwHWkdO0Q8DLEtlhetsXinJpj4KCo=;
	b=5F2LxqXH4QEuzC4aBnS9umGmXeTYU0OcOR+1XNN5G/0y7tD+FLPWQ8N3DDjyNQlodd/s
	 dRUKp9RG6lNoPWsk4IE6Pziv3cpN1uzcB8aAko6iZM3+KiZgnSb49QJttp3h2c0uo8km0
	 7qHVd22D2PDTVzxCjNtX/qHePSNgzDWNh1nfSC/U49psR1Qd61LTl3s1Dk6E+Yye6g2cU
	 zythfxBq8gNNQR1/KEAXO4EMSZ07KMUi7o4H9QvSnCXypLgyV4S6jMYAU/Vv9p+T5TIUO
	 vMaWoMufJ6lc1l8lGl4+ZHCiQmj48REbKv/tJy0gQ5AdcutaTkduA66XXZTE38TDidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E/j6/ven";
	arc=none smtp.remote-ip=74.125.225.139
Received: from mail-wm2-f11.google.com (mail-wm2-f11.google.com [74.125.225.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8505A606A69A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8505A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/j6/ven
Received: by mail-wm2-f11.google.com with SMTP id 5b1f17b1804b1-49814d35686so5344615e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453510; x=1799058310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HP8olYEJ00lVNtGwHWkdO0Q8DLEtlhetsXinJpj4KCo=;
        b=E/j6/venygzJ30Xa975gIu5PoKvI+770eVS9MZtuFgnTAgZd7cU/2wymYNl70yz06N
         wcPq+zHdkSeKY+MMylWGpLThMTFkMjbCHKPEKlhQrKxSTp8eb5cIbdf6ros9rq5r+mKL
         pP55J2qJUM+494eU1DtBvztgc/HDviDVu1QDoBJbZdwFKJiYoT4cOJAmUhZwfMEELH0i
         a0Qb4gFp3h56O+z0E/qOTyHJvGo7nSqcEBE0+ttvD/Gfi7mMqz+CSQzKr+d/4XW6d8Lj
         AU8nINsMFkH/oi6G5HSAvZ3cMIqyz6547AvqNwuSabhico3cNXbUmEQ1X7gl6+OVzM01
         Fbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453510; x=1799058310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HP8olYEJ00lVNtGwHWkdO0Q8DLEtlhetsXinJpj4KCo=;
        b=FUKDs+oU13YT3PhoRGYnHaROLsIfhll4kavCfAfVXsdx9Eh7hxWXaaUn2FL+0ET1z0
         pVWT87ATneSbz2xN9D6iOfjjH3dlB+dPHR/YS2DnM2I2woLaHW/qqoE5GWp5iVQTcxTj
         8N6HO7cho+4xVmdmMjPaBcRljFEI3iuk4JAnD87M0nVauL1JeZZSwSL0y4Dftl+GuJPP
         TbqgRg7xeBthPy095h0NIJCwt3ljUt3qz/0TL36xw0zcuah9jXAOlHiYTy+w4KIEpaje
         4Fi9A224btCIyx4mp66WNmJLNjzoQay2RXNjCN0e7rMaPM1Sn7wGmYWiKnLb+XH6yWry
         y/AA==
X-Forwarded-Encrypted: i=1; AL+hErGPxcdCzAr6fA4LiYGT7OMcqvq5iY9z3dgXqc/q5J7UPMGhkvLFa9r8p1Ivsq/pJy0Fq0CNJzwgUvcu15c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1ardswdZXw9OOg9U/Mg8ROEFDRPzYOr0uu3VK4xWjm4rnJgKo
	YRwFykt69TGcgH1GB1noancZ0VRTm6uNA9ubKK1d8GZKKvuapCz74PA+
X-Gm-Gg: AZFdTZfcaqMWYTzWmjl31QXaeL9cT4o8uwWGu9bR/nhXOZeR1wLBANzNAnRmhKY4qnl
	MsIllIANB6/Lgvql66L4ztUET1dm/EDYpXSTdyYpIaDkXj00M9u4RDLhGLmuNrbNNJ2wAXeLS+e
	Pgxw2YulQVo9TlucT7yhm9xRkt3goWxY7IHONY3iZHO/620YvaM+YXNle1II6BbYtjT0/CRC0R0
	RM5LbWAGYJpw2zToYnWLgmdRVPWmjsiPLC9eWeGz8t995FpF8kIlaKRS9FdFryx8hnEvEKBzivd
	GNEzogh/ZtLErNhbkaoSEIz2raAqqQXi6qlnW0d6wczunutq8NyFhCh4Qj5UFaQPUgFtrrX6xon
	uWFoU/paLa5w7A1i5nlhJ3kdXGLcS6znpLJ6MZzdDdpoLuXRuiy0bmzUSpNkPktIyJPopSLR0uE
	O4ztZbb+U6rDwXnKL0viM9L3tw/U6i0pl0Ug/+NSlyXMH5VP9akaHUT5oJz4+jswNM0fxFswu4a
	gF5H1xiSGC1RKH25PHGioPcAjkW3AUR5U/G8W+6eE2eGc2RWBpPlC7DnhfDSjCPBqiv8F5nLtw/
	QDGa6+ENGXi8kry95MdptG5iCqeMYVpl8q9GGJ//boCOJF20bBXeEOxaVULs1xjSOZeAnlHQxZ5
	9xvdE3ysHjOxSvcPNnHJm+mGd2JibHlRwng==
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr289710835e9.17.1798453509796;
        Mon, 28 Dec 2026 02:25:09 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm541115185e9.1.2026.12.28.02.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:09 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v3 2/3] ASoC: codecs: ES8389: release the supplies on removal
Date: Mon, 28 Dec 2026 12:25:02 +0200
Message-ID: <20261228102503.3804047-3-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228102503.3804047-1-alex092lap@gmail.com>
References: <20261228102503.3804047-1-alex092lap@gmail.com>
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
 sound/soc/codecs/es8389.c | 44 +++++++++++++++++++++++----------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index c52aa111bfb4..13c749c6ab10 100644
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
@@ -1103,6 +1112,16 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
 	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
 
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
@@ -1134,22 +1153,7 @@ static const struct regmap_config es8389_regmap = {
 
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
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x10);
-
-	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389_power_off(i2c_get_clientdata(i2c));
 }
 
 static int es8389_i2c_probe(struct i2c_client *i2c_client)
@@ -1167,6 +1171,10 @@ static int es8389_i2c_probe(struct i2c_client *i2c_client)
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

