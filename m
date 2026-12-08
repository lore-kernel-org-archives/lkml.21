Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728437;
	b=iNr0pWgRsCFmPXi5desDDK0EkMwSdsS/oaI4FnEm56qJH6tefHpP9pqIATVhOdoBPjOz
	 RH+OecfhHy/kTyAUn23kXlSyDYpBrUJt9X/9WwIgQK2lxaSJuKWjGDlvTmP8T5AayJ0Y7
	 40OYP7TMVvjTEFNCGwuwdGG1XZrQkKwy5s7kaXJdNIBrVBWotWi+oLWskAfq/UEn+d4SU
	 9m9rIMOar7a9if6HawHKi0CDCUP37SJx+0/mJwde2JKVtNKt0BYIZsugmiqvXuN18tIxD
	 qWKQCQ3hVJghvfcAQ5G71v07IERKQvn9m8UjmEo2DUMqBTdHH0pAeyKlp39AuO8gRvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TqJicjI3E4MFhiUgrWUMHjTu/kx3BNofa3Kog3YVLio=;
	b=mZd/fumYJjxHZzOxhAPZ53fx9m59HYBBeYi+Q11sOR5NNDv4GJ1sSc9B2RAKYk3dPHvV
	 v6cft6+QvlOOLh+N9MKS7elLpuSFIIwlbmPBp+Auw9A2XhSOhkwiERNqv6qCYFHVH26qv
	 6Fja43ePLX3nnGYH9TG7cgU05tuWIyO99qZxrXO8Ze0BdhE/hXhI+CqwRtwExq5HXyaaA
	 nKkkBjx8HZvjsO+JleFIZkXNjLJenSUW5oAUDu3THaPfOWguV4CWwuxuK7m0kponJjlkq
	 Z8pGhDr+X55A860VxH3ckhjVNVcsRwrpOBkuWjGH9sb0X0rbfHEy4uNzWZufgP6BbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m17M5R2d;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D58606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m17M5R2d
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd69954c755so3628162a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728437; x=1797333237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TqJicjI3E4MFhiUgrWUMHjTu/kx3BNofa3Kog3YVLio=;
        b=m17M5R2dLaX+fhJPz0ZINz2HiDyLulafqJvUtfojqVKtKU7yH7devq7cVzXHmHnfWM
         QillA9xdEzVRuRHf3hd0GmXetSqPov8Ug3lbV8paFRcsTp4fbKtpDjZi5p+A5BBoFdBK
         PxIzuyWX+boTiS3PIPgoRXXjRWS69uMxSKLxOMnhPpgNK1LhDz2gFU2eeskRFhHnLT67
         vgoCdq1AvsOP5CtZjKseweAce1t4Dn3R791zHZgwW5aLtvJ4FINhhCAeIydNNgivgZIA
         lxPeAqZA9veEgRrnYAP1hltXG56dVnD2poNSmXzh9qVo8b6d3P4A+ZimZwICn8m4Xcu2
         AyjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728437; x=1797333237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TqJicjI3E4MFhiUgrWUMHjTu/kx3BNofa3Kog3YVLio=;
        b=a9Eucc2yg4e6ZnNJIYyUfY6oG9rDdNh11nq0lV4SvWv/qv9YlCNG/AFQFt4ljFjRPo
         cxcqBvC1/DG5atQMITfmsrzVn/QBpmuE/dywzcGFTc+2EuEFvbLwslXb+7ryKO337Y95
         ddK9xtcelMgPpJXHgKrNxsDnp7vwuCxKTjrHmwIHOoa1fvG/VDlq9pMmpAq6Zyxxnlwd
         PzEQJu7xcBFzvQ1IZhy3dF0UyWsSBWyPYoCEgBJoQJK9ZT2V9h0i85zfxg0FIlRrt7e7
         p6SwC3fx34uc+MqS16Ay8/F4zy+P51DRx1r5QDqv0jsbewQYRLz5C7j3gI9dtmKwu3S3
         pSHA==
X-Forwarded-Encrypted: i=1; AL+hErFST7jee2YCMEmrk8rRYnNwRffej1ZREYndcNANPMESIX/eJpdi4zeYfOdf4ivFRtQj39ewuXG5GvjvFdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMpb50dJP9aAwr2X96YGut4f9vujn2Kw2KuBMHzJCnDSPToPZG
	rtnFyqroMjr7MvBUZnWYg4viZhU/OKsNHt842IwTc4E7dNsHoAJqgFmE
X-Gm-Gg: AZFdTZc5MBE7RILUEQe2PTUScp2u6sLfN3YehICt0S7hCcI0FRWQvB3n6GqyLCSsS6N
	gW2iit8xJ8b4XxIXjIeBzyi8YmmBGSdEug3tqaXGaWxlURYE6bfXPYZckGXP0R8cZwL6cjgw67Z
	ULqPeGdhW0ty+giGOwl8SflsmNjAbqjtngW2+PStZ5f6MftxZGNfMPoGcIchOmcOQhN9cFRjNcN
	rubBEXd6D0/HaI3kTQOlSc2V5P3z3JJnNzCIAYJY95T8+phmqVcFZqzpEwYwcU7Avg70gM5Weq7
	JD2pDqm9wMBCdXyP1rjxH/fj1+1atjXecnKLtJjOobetW3SkMuOR5FYHCgEiUsTrQFyJBFLlwSq
	QJ2VgP7uIrBBm0wqqn/3nLXCTTmRX3/pfNfYB+qe3UK7Lu5Ckb+crrK44IihkYCAs+Im3dQD8ev
	RFB38bCUE64avkxKfpq5Tdd66HpR6MZe3Gf/4HHFKLkp46uJ5dujKhs4z38a9Zw8H07j0HDJssF
	K98LB04DkSavuHbW5FDZMdkfX65zuwsMx+zF2wBGfTB5AV5JAPVj51EXBYs9uTCXnBLV+sFF+fc
	zTsE/YkeoeiXNY0MMrMtbaZuDQbbO1pg2DbXDKv0JJWtuMWam9OgQ+DkqOvBpgfw7wzz5YzGO9x
	a+WKxjLLca+oTGTxzCOAqdsmBfmERqfeMXVYByB5nUwSCn07GXNgJHckCLu50w9AZFw==
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b7e593a1f8mr7120080a91.37.1796728436736;
        Tue, 08 Dec 2026 03:13:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:56 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:14 +0700
Message-ID: <20261208111315.58981-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111315.58981-1-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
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
to handle runtime PM cleanup automatically and remove the
redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/da7213.c | 32 +++++++++++++-------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
index 53ed58ca9ab2..43ce5765407e 100644
--- a/sound/soc/codecs/da7213.c
+++ b/sound/soc/codecs/da7213.c
@@ -2165,8 +2165,11 @@ static const struct regmap_config da7213_regmap_config = {
 
 static void da7213_power_off(void *data)
 {
-	struct da7213_priv *da7213 = data;
-	regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
+	struct device *dev = data;
+	struct da7213_priv *da7213 = dev_get_drvdata(dev);
+
+	if (!pm_runtime_status_suspended(dev))
+		regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
 }
 
 static const char *da7213_supply_names[DA7213_NUM_SUPPLIES] = {
@@ -2206,7 +2209,9 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 	if (ret < 0)
 		return ret;
 
-	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, da7213);
+	pm_runtime_set_active(&i2c->dev);
+
+	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, &i2c->dev);
 	if (ret < 0)
 		return ret;
 
@@ -2234,22 +2239,12 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 
 	pm_runtime_set_autosuspend_delay(&i2c->dev, 100);
 	pm_runtime_use_autosuspend(&i2c->dev);
-	pm_runtime_set_active(&i2c->dev);
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
 
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_component_dev_da7213, &da7213_dai, 1);
-	if (ret < 0) {
-		dev_err(&i2c->dev, "Failed to register da7213 component: %d\n",
-			ret);
-		pm_runtime_disable(&i2c->dev);
-	}
-	return ret;
-}
-
-static void da7213_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(&i2c->dev, &soc_component_dev_da7213,
+					       &da7213_dai, 1);
 }
 
 static const struct dev_pm_ops da7213_pm = {
@@ -2271,7 +2266,6 @@ static struct i2c_driver da7213_i2c_driver = {
 		.pm = pm_ptr(&da7213_pm),
 	},
 	.probe		= da7213_i2c_probe,
-	.remove		= da7213_i2c_remove,
 	.id_table	= da7213_i2c_id,
 };
 
-- 
2.43.0

