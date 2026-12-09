Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823678;
	b=UYqvWpmBwFbcd4z2NTi+k71p9xiMFGNFVdldhoyexyjLDNDGIYmRq5gOrI/OJzTd94qy
	 yPXzGwUCS1iTsMQyEKt+giYjjrT468KOkKTcY5R3iZ71wXthASqd+FZw6KMZ7DuNCYNLF
	 yJW+cbAKjVN0x8Z6Cmre23wLbLoa2pw/U6spKi5C+I1IF2QhbBhkxYm+KLkuhFGUHLxgB
	 2T1Feb+7Rxu963L5dKKtGA8KBHaszZmp4B0OIrNDggOBWQf8R/pFTSOHLTUARpeSa1Hoa
	 hhQqB5ZB/YcXFWjCx6dC83vPmQYICeYUj15R2iFgJgLEQYk51CeOfvKBimf7kaldhVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIJLnR8mvA0IOAF4uENU41r5hp+SJkza9aFDBte4TmI=;
	b=DRaLUQzkyV+A9QyF755F9kG4js2cM8j0N8417JD7rBq2TRx1rBbxeTdIgu5EJ151ndx1
	 yHYAaYIJPnu8WeWSq760jiiA1DrNyyN4i+mDX3VZpCth5vgs9mLXhmEg85l0cMA5V+YUw
	 whxqxEyHKMlhH/dge1CCx4Wt4o3TfxjULz8ViWI7OnLILjaxQYyb497u2WnGfk/KAGTJq
	 mSOmJRV4o26VihQnrH6WlEDVYHBspIvscCHbIXyedRczoaC2wtkYihVAYZUFhbxd2wI0V
	 lvT0B3l1QF6oydFROejFhPWbimagrlkxYoR41qL741qUVcvbUWBqgRN9AcWBTBCAD6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx+9CEbl;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D23606B3AB
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D23606B3AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx+9CEbl
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so970852c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823678; x=1797428478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIJLnR8mvA0IOAF4uENU41r5hp+SJkza9aFDBte4TmI=;
        b=fx+9CEblP0iUIR6sn23fjysi8OZaY1bcvHkdpJxWMsmdSRzaIDHISASG4BcGJu2FO+
         IomNtJj5Rw0dDt0SOoDzOitnkJZHYi3EKQ9ywvVfBa7lRt+hitf1Tl+GGFmLyxCNg59W
         BcyOEuhS5qzHHSBAas7+hD1mRBXXsyUUAZmo0ZhVUB0l5CzEu2DdBSl264KoSgkj+fd3
         lei1F3ADL3LIRXT1TA9tjUZJyo54CsAgg0n+etfbJu2CKqGYehSQC389rqAiSNxTb+XJ
         1FcPELlDMNzpPr5WUVIO6aTb/3qaGEBEzg3dcrjWvfBMZvacLuU/FL2Yw5hVFFcvd4FS
         ajMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823678; x=1797428478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIJLnR8mvA0IOAF4uENU41r5hp+SJkza9aFDBte4TmI=;
        b=rHX56sS5uUwmT+6tFSs6/XzF6jzjpGq+zLURx6FcpGPRCsUMYBm8kXxv6JUe7gNDj6
         F66sOwyiZyqPQUcZq6BMcDVYaGxN2C3c+YR7YkNzkSfqmDvc5Ie7WwCUfW/PbyF/eIH+
         HDwvU3uCDz0kTBhNW/GV4AHZVnGg2vcbavHhIWQlh57+Eey3VcgOeNXzcpYtqMQTYdYI
         mS/MP/ux3u1unoAVvD3HQ4HCp3qvZ0gG/piwRUm/vP7iyI943oBsa7w3YyIiovo3QUe7
         1MUxFIdDrIXc27gUzCIcNUyGr/veLIGp910D0eE+ZkQg48o1E29v2lpwb5G/CkOw2Pan
         EmUQ==
X-Forwarded-Encrypted: i=1; AL+hErFjLQPzu5VO9O0VUksiXK6o3TmBasaD/3Q1xRId6emI9PWkcbFYqRJuGzCBQX2itNgl64qBiJMWAZIawJc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sBBZ6zNemEHqjFN8S5HBjtA6yx40oiooMnO9koVEDCbHB8sgU
	kT5HGRdi9oO2V34noPikeuUncMXBCKOjYjgaEQYj5awAa3odah90xbvw
X-Gm-Gg: AZFdTZcFcyoFfv7oLYzAlB3VvGRC5JgtmMeEe7xP2iudFQuTVX+L739hs7HfoDsBgBF
	5EkI9Ds6/dsSn8cmECUxeSJr3UIlaBrYXShHPBhpGXuQpFVeXB0r6Dd1uEMw22qb67UmlQBSNzR
	Qar5eSGU70r5PhzmmzGeoHhSB6CoBKGWcCAL+T/zpRdCB/RJgOxYojFhHr83ofM5zk95Sl3d6K7
	g+vRaoE1FfM6LXtIvaxQKvqH5R8Gx/ww+OQQk9jSIaXfwDEnb8kSi9hn9TLAWm/yISq6liCH3i0
	MxzZxYMDc1YjHZ2yNsxZhqTFmS5v9CDk0ha36fSh2nTEaE3ifbPPKJecj1O0+lvMYawH+ziw8j5
	8ATxp23jpHI+3JwJ40hbaIxGNDovkx4x4jStWfMV5Q68zlA3VcIhlsImRhdZDh95OhOLHrfhOgh
	SW96s/tdQKmY3wBZ67z0OWEsSn3C4UoInX0ErlarseKpanegcwvRTBm0jIjRCk35KoiksX4wjhp
	fkwe0q8c7KLYYqrgcBSt/a7z9w1c+NzzEUlzMr2Qhq4/e9CJwsdOinDa07G2iGtioT/tsHh+aWA
	3NSoOgK8cwsc1tEtnPxg20Dz/+cqeTIUiRoXUXSVxeuEF49hB/onvkk/1yhxII4qbyuy4/PlIK+
	4hKzdRStQVr+QpTnDSo096lisEKoCJrvfckda79UxXW9kt8PEOkKiDs0ooFCsS4XxQ1okxvd+jv
	/tuQ==
X-Received: by 2002:a05:701b:2403:b0:1b2:42db:8a54 with SMTP id a92af1059eb24-1b5fe8a0e68mr2108296c88.23.1796823677709;
        Wed, 09 Dec 2026 05:41:17 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.41.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:17 -0800 (PST)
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
Subject: [PATCH v3 3/4] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:40:24 +0700
Message-Id: <20261209134025.1269-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209134025.1269-1-phucduc.bui@gmail.com>
References: <20261209134025.1269-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable() to handle
runtime PM cleanup automatically and remove the redundant remove
callback.

Set the runtime PM status to active before registering the power-off
action, disable regulators if pm_runtime_set_active() fails, and skip
disabling them again if runtime PM has already suspended the device.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Check the return value of pm_runtime_set_active() and 
   disable the regulators if it fails.
Changes since v1:
 - Updated the da7213_power_off() handling based on Sashiko's review.

 sound/soc/codecs/da7213.c | 36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
index 53ed58ca9ab2..33484fb21255 100644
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
@@ -2206,7 +2209,13 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 	if (ret < 0)
 		return ret;
 
-	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, da7213);
+	ret = pm_runtime_set_active(&i2c->dev);
+	if (ret) {
+		regulator_bulk_disable(DA7213_NUM_SUPPLIES, da7213->supplies);
+		return ret;
+	}
+
+	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, &i2c->dev);
 	if (ret < 0)
 		return ret;
 
@@ -2234,22 +2243,12 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 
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
@@ -2271,7 +2270,6 @@ static struct i2c_driver da7213_i2c_driver = {
 		.pm = pm_ptr(&da7213_pm),
 	},
 	.probe		= da7213_i2c_probe,
-	.remove		= da7213_i2c_remove,
 	.id_table	= da7213_i2c_id,
 };
 
-- 
2.43.0

