Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877405;
	b=KG+43FHHH6xqctDyoIdyT1v9fLWIxHNSF4mnGXZnvDVmsk+GPzECfTSd211qW6q5fsoS
	 M3V+HtrJalLehmaZ82LnkXgW87r8v4tDVMpcUqndg5mpm2cHgoeng/4LNosl1xEn41pbG
	 Ux2P+7S7wXsuJ4K309fQKdgvcfuYYD3cw9LEz7qf7KcmqNXzGpYTR8PWc7O/520VB9UES
	 p0xUfawpw9d/A9ABjLAWowvXWPJxc1yM5xltNB1vcOTggXiVQ2ZRMetvmNTnjLXxmqojp
	 WX7QIRqU9tI8fr1k3EKhTCO5wcSm/HEYBaC5m9FbkGGnVla4AfTKXdDQyk6dEICwHqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=V1hrBlzHuTo0Ij1Sr56i1IrLaNwmjXEQ0oJFNf7zYIc=;
	b=fA5qZQifhVry17CDojODj5Es+mPNYMXz7vNsBIMlXzLhMRfRz0RxnZfLQIHZsgnnE2Pr
	 F+TBcqLf9tHe0wkie8MFWP3VQlIPRdExKE2bEcLJ52ryoE1pcaA+cxSohRgNizS3w6yBA
	 yacmp1OvbgJwX+pR2BLsnIlWAih8+dMBezqW2elv04zLwKLTN4bJjlG7RmZ8wnufFcw7X
	 zz9zaq8SzQ647Zj4f6untQawA1F2lQ9iJuj9NgSmRDgFcVGK2eBXcQvh88NQ2uFdooV12
	 oP3vJyVwrQFAkpG4qwfRtxc48hD9RjAbzvKtcXohc5f9qlroldQajmOrPh53gNO1uuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X1ASGJOz;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FB1606F9D0
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FB1606F9D0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X1ASGJOz
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso376555e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797877403; x=1798482203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V1hrBlzHuTo0Ij1Sr56i1IrLaNwmjXEQ0oJFNf7zYIc=;
        b=X1ASGJOzLxdBt+Je0IfhktjDvgGkf6XVWX4lsbY/cF0V0qrgXMnzQvZuznkAEjfiE8
         X6VB8brRD61eSTrIPwYlrmS0s6GqzPSfiG8RevnjmlMvu7KvNn03jrEMp9iqq0Eid+a0
         awq7RuHxchMWQUPVAFCdxAMFyu5Z+hECj+HHUfmvlCQ6FfpnmwsJXixamPBTUkNYgzZu
         UzkwLNfzunngaO/BcHrCiAqkqtrjIw+SxuLVsYYXyJHipX27ysXE9DWIMBvnqM/TKHwI
         0NrGHmsQmpVhgfd0VvTt58Jkz7TnaBnU38/bLJYa22oreZg4f9yeeHWzwKxDlnJOEgkA
         3dGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877403; x=1798482203;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V1hrBlzHuTo0Ij1Sr56i1IrLaNwmjXEQ0oJFNf7zYIc=;
        b=oeauAvK/AKaztfywL2TrykNUTfn60IK6ejIQBT1j+GWDPPlk/z4qJjkVYdypdLgtPA
         IMXFm06UBgtJFxbjmS9pO9PsCBrcQj2pLHjgGYjwbFQV4LDYxmCKSICTTyeiUIz1YEj/
         71gT761uMi8Snxv5EVrwAE3RQlvZ7QCXFzipCMGQZA35Bnt9INYLb72CtlnUmng5snR9
         dHrBY/e5WUMNHzxZMO5s8bwGwljlsgjOv6Uk7yM4FQq5MTGIK8fQpzvNpQg1QZ3QUNO9
         IogVPV1SHgWpC3M9PYoRP83uCt10FT+VfEasKV1tLU3a5iCKjmzD+HsPHCHXEURndjj5
         QxfQ==
X-Forwarded-Encrypted: i=1; AL+hErFHkYXPVDP6lGpDYKWVZTHwmRzZa6hZwonTkI+I6nEXZNsNZ5M9vi6NmvgFQHJrLTwB/dP3tpxaOR+m/GU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt79YpARoJGB5YM6gYqGem+KjIphimqHMDyy7xQxbeaWResGJx
	QAkcmaJBXipHmFkTB5uqFfBVWLE5vHa0a80Xmkmv0d0elS0bbBRHSud1UXuqz+j6IXk=
X-Gm-Gg: AZFdTZdtSwUZmpxbLW28Joo1fvGhu2h8Ipu/Ci4Zz5iSSgg9PXbprBEKwivIquTtMYQ
	fcCaMhD8hsumpA1CfyUxNY/3C5XA5vVOxIJQnvzB+UQDNy7QTInScBqy4uLy51Vk9KGIRuKbcZm
	nt7fuuprHqz9X3vvMnhkR4sECCI7qJt0FaoxqDyXRxKgp0wvS7MFDIoHOMcoNWUXP5fLiMncM7l
	g/gnsRA2Qba9vtj02kaAKb5wGT5Z65u+Z6nGMrGhG+c8oI4tBZNmxDle1tKdVuf8qVdORzdDpTT
	vOL56+dwPrHiyVl6/AZWE/Rf9Uax0zYFde+a+KtGM9wvmNVoAg3tFGakBSqbD/8rr5UanRFDN+j
	fRPtAl7hJcZ8WZjmrBqBGCdojQlbTXGGv6s3WmmsZWok5lmXshKlbBu13BcDSFeOWc2tsK31cTr
	m/mKmK7bcONvwHRN/eA6lZN82iTasdbqwjpku+0bwbJ0Nw/A+jj/ugXJt1JpTICTmyLlLci0HMF
	aAp153mhdtGbDCagc0JvUI53H1gB1vCBVT3RMtZnLaiMmLOlmL23yurMQ5hT77igOT9m5iVu+5p
	DPdo7FqLD8PfszMR50ZOMdYKWi5HZjeyKNqAaxm11h3fbmOMNjiVHeDEflJ+9o+4/WTfWXahCFC
	jYYGlckzGZ8O6+ZuWj6qfHseiBsxsZtOyA2g48w==
X-Received: by 2002:a05:600c:6208:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcc4686dcmr30724725e9.22.1797877402767;
        Mon, 21 Dec 2026 10:23:22 -0800 (PST)
Received: from localhost (p200300f65f125a08a1e0613b61f67ce7.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a1e0:613b:61f6:7ce7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm138279085e9.1.2026.12.21.10.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:23:22 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	=?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Kevin Cernekee <cernekee@chromium.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 3/6] ASoC: Drop __maybe_unused for various *_device_id
Date: Mon, 21 Dec 2026 19:22:56 +0100
Message-ID:  <c9b9478eb6e1fe82cfb701b7030f07214d1f2435.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=26714; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=1hXh2hTEpUhLQxf6Si4Q9KYotkQfoH1QnKlXam3JdkE=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrKW6FYlxzH/zbfIODv3F72mSPaJSTcUVCQj50k BlnDZLrqfiJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayluhQAKCRCPgPtYfRL+ TphNB/91Nl+mLcYgLvpWSj7A6yNJwIzyvmN0VnIOFTgcJf1WOEJlvdk/7skNhV5f2iPaI2jzUie 1yqw1JL1l/aBq0LcyN2HezkwfvhBJLJjP2eT9cBSeSrayKRUGwDxvNdKiVk7QVPaTnsymaaTRLg sEsZbGT0RodhIm1P+TRVWY4dJKISit5xq/smqYoL/Yzn51EyLxazVx9QdPxD4jiNmWd3gCgdNmZ ZLRqgUev8LW+/4QvMdoaLDB4j7RrwV6wgTYmEr6kMl/BhRrWkkm3PaQD/faWpPyOzKtAJZjPAjX Jax/PHpJrHbRxRU0QnRTTx525fovHCkpwdllDECFQS5DbErG
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Since commit 5ab23c7923a1 ("modpost: Create modalias for builtin
modules") MODULE_DEVICE_TABLE() is enough to reference a device id array
even if the driver is built-in. So the structs are always referenced and
the __maybe_unused never needs to suppress the respective build warning.

With these structs being around, it also makes no sense to not reference
them from the driver struct, so make the respective assignments
non-conditional.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 sound/soc/codecs/ak5558.c          | 4 ++--
 sound/soc/codecs/bd28623.c         | 4 ++--
 sound/soc/codecs/cs42l42-i2c.c     | 8 ++++----
 sound/soc/codecs/cs42l83-i2c.c     | 4 ++--
 sound/soc/codecs/cs4341.c          | 6 +++---
 sound/soc/codecs/gtm601.c          | 4 ++--
 sound/soc/codecs/inno_rk3036.c     | 4 ++--
 sound/soc/codecs/mt6660.c          | 4 ++--
 sound/soc/codecs/pcm179x-spi.c     | 4 ++--
 sound/soc/codecs/rk3308_codec.c    | 2 +-
 sound/soc/codecs/rk3328_codec.c    | 4 ++--
 sound/soc/codecs/rt1019.c          | 4 ++--
 sound/soc/codecs/rt9120.c          | 2 +-
 sound/soc/codecs/src4xxx-i2c.c     | 4 ++--
 sound/soc/codecs/tas571x.c         | 4 ++--
 sound/soc/codecs/wm8961.c          | 4 ++--
 sound/soc/codecs/zl38060.c         | 4 ++--
 sound/soc/kirkwood/armada-370-db.c | 4 ++--
 sound/soc/meson/t9015.c            | 4 ++--
 sound/soc/qcom/apq8016_sbc.c       | 4 ++--
 sound/soc/qcom/lpass-apq8016.c     | 4 ++--
 sound/soc/qcom/lpass-ipq806x.c     | 4 ++--
 sound/soc/qcom/lpass-sc7180.c      | 4 ++--
 sound/soc/rockchip/rockchip_i2s.c  | 4 ++--
 sound/soc/rockchip/rockchip_pdm.c  | 4 ++--
 sound/soc/ti/davinci-i2s.c         | 4 ++--
 sound/soc/uniphier/aio-ld11.c      | 4 ++--
 sound/soc/uniphier/aio-pxs2.c      | 4 ++--
 sound/soc/uniphier/evea.c          | 4 ++--
 29 files changed, 59 insertions(+), 59 deletions(-)

diff --git a/sound/soc/codecs/ak5558.c b/sound/soc/codecs/ak5558.c
index 9cebcaf8b74c..8e800ae1d34a 100644
--- a/sound/soc/codecs/ak5558.c
+++ b/sound/soc/codecs/ak5558.c
@@ -494,7 +494,7 @@ static int ak5558_i2c_probe(struct i2c_client *i2c)
 	return 0;
 }
 
-static const struct of_device_id ak5558_i2c_dt_ids[] __maybe_unused = {
+static const struct of_device_id ak5558_i2c_dt_ids[] = {
 	{ .compatible = "asahi-kasei,ak5558", .data = (void *) AK5558 },
 	{ .compatible = "asahi-kasei,ak5552", .data = (void *) AK5552 },
 	{ }
@@ -504,7 +504,7 @@ MODULE_DEVICE_TABLE(of, ak5558_i2c_dt_ids);
 static struct i2c_driver ak5558_i2c_driver = {
 	.driver = {
 		.name = "ak5558",
-		.of_match_table = of_match_ptr(ak5558_i2c_dt_ids),
+		.of_match_table = ak5558_i2c_dt_ids,
 		.pm = pm_ptr(&ak5558_pm),
 	},
 	.probe = ak5558_i2c_probe,
diff --git a/sound/soc/codecs/bd28623.c b/sound/soc/codecs/bd28623.c
index 2c454de1bfda..ab26bdd98e2a 100644
--- a/sound/soc/codecs/bd28623.c
+++ b/sound/soc/codecs/bd28623.c
@@ -219,7 +219,7 @@ static int bd28623_probe(struct platform_device *pdev)
 					       &soc_dai_bd, 1);
 }
 
-static const struct of_device_id bd28623_of_match[] __maybe_unused = {
+static const struct of_device_id bd28623_of_match[] = {
 	{ .compatible = "rohm,bd28623", },
 	{}
 };
@@ -228,7 +228,7 @@ MODULE_DEVICE_TABLE(of, bd28623_of_match);
 static struct platform_driver bd28623_codec_driver = {
 	.driver = {
 		.name = "bd28623",
-		.of_match_table = of_match_ptr(bd28623_of_match),
+		.of_match_table = bd28623_of_match,
 	},
 	.probe  = bd28623_probe,
 };
diff --git a/sound/soc/codecs/cs42l42-i2c.c b/sound/soc/codecs/cs42l42-i2c.c
index 6210fa0f3e4b..89fed8c5acf6 100644
--- a/sound/soc/codecs/cs42l42-i2c.c
+++ b/sound/soc/codecs/cs42l42-i2c.c
@@ -65,13 +65,13 @@ static const struct dev_pm_ops cs42l42_i2c_pm_ops = {
 	SYSTEM_SLEEP_PM_OPS(cs42l42_suspend, cs42l42_i2c_resume)
 };
 
-static const struct of_device_id __maybe_unused cs42l42_of_match[] = {
+static const struct of_device_id cs42l42_of_match[] = {
 	{ .compatible = "cirrus,cs42l42", },
 	{}
 };
 MODULE_DEVICE_TABLE(of, cs42l42_of_match);
 
-static const struct acpi_device_id __maybe_unused cs42l42_acpi_match[] = {
+static const struct acpi_device_id cs42l42_acpi_match[] = {
 	{"10134242", 0,},
 	{}
 };
@@ -88,8 +88,8 @@ static struct i2c_driver cs42l42_i2c_driver = {
 	.driver = {
 		.name = "cs42l42",
 		.pm = pm_ptr(&cs42l42_i2c_pm_ops),
-		.of_match_table = of_match_ptr(cs42l42_of_match),
-		.acpi_match_table = ACPI_PTR(cs42l42_acpi_match),
+		.of_match_table = cs42l42_of_match,
+		.acpi_match_table = cs42l42_acpi_match,
 		},
 	.id_table = cs42l42_id,
 	.probe = cs42l42_i2c_probe,
diff --git a/sound/soc/codecs/cs42l83-i2c.c b/sound/soc/codecs/cs42l83-i2c.c
index 3d52f42bf991..e632e97a0fa2 100644
--- a/sound/soc/codecs/cs42l83-i2c.c
+++ b/sound/soc/codecs/cs42l83-i2c.c
@@ -216,7 +216,7 @@ static const struct dev_pm_ops cs42l83_i2c_pm_ops = {
 	SYSTEM_SLEEP_PM_OPS(cs42l42_suspend, cs42l83_i2c_resume)
 };
 
-static const struct of_device_id __maybe_unused cs42l83_of_match[] = {
+static const struct of_device_id cs42l83_of_match[] = {
 	{ .compatible = "cirrus,cs42l83", },
 	{}
 };
@@ -226,7 +226,7 @@ static struct i2c_driver cs42l83_i2c_driver = {
 	.driver = {
 		.name = "cs42l83",
 		.pm = pm_ptr(&cs42l83_i2c_pm_ops),
-		.of_match_table = of_match_ptr(cs42l83_of_match),
+		.of_match_table = cs42l83_of_match,
 		},
 	.probe = cs42l83_i2c_probe,
 	.remove = cs42l83_i2c_remove,
diff --git a/sound/soc/codecs/cs4341.c b/sound/soc/codecs/cs4341.c
index a4347976866a..84194fed1550 100644
--- a/sound/soc/codecs/cs4341.c
+++ b/sound/soc/codecs/cs4341.c
@@ -222,7 +222,7 @@ static const struct snd_soc_component_driver soc_component_cs4341 = {
 	.endianness		= 1,
 };
 
-static const struct of_device_id __maybe_unused cs4341_dt_ids[] = {
+static const struct of_device_id cs4341_dt_ids[] = {
 	{ .compatible = "cirrus,cs4341a", },
 	{ }
 };
@@ -274,7 +274,7 @@ MODULE_DEVICE_TABLE(i2c, cs4341_i2c_id);
 static struct i2c_driver cs4341_i2c_driver = {
 	.driver = {
 		.name = "cs4341-i2c",
-		.of_match_table = of_match_ptr(cs4341_dt_ids),
+		.of_match_table = cs4341_dt_ids,
 	},
 	.probe = cs4341_i2c_probe,
 	.id_table = cs4341_i2c_id,
@@ -330,7 +330,7 @@ MODULE_DEVICE_TABLE(spi, cs4341_spi_ids);
 static struct spi_driver cs4341_spi_driver = {
 	.driver = {
 		.name = "cs4341-spi",
-		.of_match_table = of_match_ptr(cs4341_dt_ids),
+		.of_match_table = cs4341_dt_ids,
 	},
 	.probe = cs4341_spi_probe,
 	.id_table = cs4341_spi_ids,
diff --git a/sound/soc/codecs/gtm601.c b/sound/soc/codecs/gtm601.c
index 1f165e46701f..19272fccf1e8 100644
--- a/sound/soc/codecs/gtm601.c
+++ b/sound/soc/codecs/gtm601.c
@@ -86,7 +86,7 @@ static int gtm601_platform_probe(struct platform_device *pdev)
 			(struct snd_soc_dai_driver *)dai_driver, 1);
 }
 
-static const struct of_device_id gtm601_codec_of_match[] __maybe_unused = {
+static const struct of_device_id gtm601_codec_of_match[] = {
 	{ .compatible = "option,gtm601", .data = (void *)&gtm601_dai },
 	{ .compatible = "broadmobi,bm818", .data = (void *)&bm818_dai },
 	{},
@@ -96,7 +96,7 @@ MODULE_DEVICE_TABLE(of, gtm601_codec_of_match);
 static struct platform_driver gtm601_codec_driver = {
 	.driver = {
 		.name = "gtm601",
-		.of_match_table = of_match_ptr(gtm601_codec_of_match),
+		.of_match_table = gtm601_codec_of_match,
 	},
 	.probe = gtm601_platform_probe,
 };
diff --git a/sound/soc/codecs/inno_rk3036.c b/sound/soc/codecs/inno_rk3036.c
index f5dcc6804db8..c237b899175a 100644
--- a/sound/soc/codecs/inno_rk3036.c
+++ b/sound/soc/codecs/inno_rk3036.c
@@ -444,7 +444,7 @@ static int rk3036_codec_platform_probe(struct platform_device *pdev)
 					       ARRAY_SIZE(rk3036_codec_dai_driver));
 }
 
-static const struct of_device_id rk3036_codec_of_match[] __maybe_unused = {
+static const struct of_device_id rk3036_codec_of_match[] = {
 	{ .compatible = "rockchip,rk3036-codec", },
 	{}
 };
@@ -453,7 +453,7 @@ MODULE_DEVICE_TABLE(of, rk3036_codec_of_match);
 static struct platform_driver rk3036_codec_platform_driver = {
 	.driver = {
 		.name = "rk3036-codec-platform",
-		.of_match_table = of_match_ptr(rk3036_codec_of_match),
+		.of_match_table = rk3036_codec_of_match,
 	},
 	.probe = rk3036_codec_platform_probe,
 };
diff --git a/sound/soc/codecs/mt6660.c b/sound/soc/codecs/mt6660.c
index 0d77e7ddc048..83ec83e9c015 100644
--- a/sound/soc/codecs/mt6660.c
+++ b/sound/soc/codecs/mt6660.c
@@ -550,7 +550,7 @@ static const struct dev_pm_ops mt6660_dev_pm_ops = {
 	RUNTIME_PM_OPS(mt6660_i2c_runtime_suspend, mt6660_i2c_runtime_resume, NULL)
 };
 
-static const struct of_device_id __maybe_unused mt6660_of_id[] = {
+static const struct of_device_id mt6660_of_id[] = {
 	{ .compatible = "mediatek,mt6660",},
 	{},
 };
@@ -565,7 +565,7 @@ MODULE_DEVICE_TABLE(i2c, mt6660_i2c_id);
 static struct i2c_driver mt6660_i2c_driver = {
 	.driver = {
 		.name = "mt6660",
-		.of_match_table = of_match_ptr(mt6660_of_id),
+		.of_match_table = mt6660_of_id,
 		.pm = pm_ptr(&mt6660_dev_pm_ops),
 	},
 	.probe = mt6660_i2c_probe,
diff --git a/sound/soc/codecs/pcm179x-spi.c b/sound/soc/codecs/pcm179x-spi.c
index 1ad2d7bf7805..5a27fc8cc40f 100644
--- a/sound/soc/codecs/pcm179x-spi.c
+++ b/sound/soc/codecs/pcm179x-spi.c
@@ -29,7 +29,7 @@ static int pcm179x_spi_probe(struct spi_device *spi)
 	return pcm179x_common_init(&spi->dev, regmap);
 }
 
-static const struct of_device_id pcm179x_of_match[] __maybe_unused = {
+static const struct of_device_id pcm179x_of_match[] = {
 	{ .compatible = "ti,pcm1792a", },
 	{ .compatible = "ti,pcm1795", .data = (void *)PCM1795, },
 	{ .compatible = "ti,pcm1796", .data = (void *)PCM1796, },
@@ -49,7 +49,7 @@ MODULE_DEVICE_TABLE(spi, pcm179x_spi_ids);
 static struct spi_driver pcm179x_spi_driver = {
 	.driver = {
 		.name = "pcm179x",
-		.of_match_table = of_match_ptr(pcm179x_of_match),
+		.of_match_table = pcm179x_of_match,
 	},
 	.id_table = pcm179x_spi_ids,
 	.probe = pcm179x_spi_probe,
diff --git a/sound/soc/codecs/rk3308_codec.c b/sound/soc/codecs/rk3308_codec.c
index 9cb327f5155d..85de64fcc529 100644
--- a/sound/soc/codecs/rk3308_codec.c
+++ b/sound/soc/codecs/rk3308_codec.c
@@ -1061,7 +1061,7 @@ static int rk3308_codec_platform_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static const struct of_device_id __maybe_unused rk3308_codec_of_match[] = {
+static const struct of_device_id rk3308_codec_of_match[] = {
 	{ .compatible = "rockchip,rk3308-codec", },
 	{},
 };
diff --git a/sound/soc/codecs/rk3328_codec.c b/sound/soc/codecs/rk3328_codec.c
index cc2e70a3a559..d0a2f286d6bc 100644
--- a/sound/soc/codecs/rk3328_codec.c
+++ b/sound/soc/codecs/rk3328_codec.c
@@ -495,7 +495,7 @@ static int rk3328_platform_probe(struct platform_device *pdev)
 					       ARRAY_SIZE(rk3328_dai));
 }
 
-static const struct of_device_id rk3328_codec_of_match[] __maybe_unused = {
+static const struct of_device_id rk3328_codec_of_match[] = {
 		{ .compatible = "rockchip,rk3328-codec", },
 		{},
 };
@@ -504,7 +504,7 @@ MODULE_DEVICE_TABLE(of, rk3328_codec_of_match);
 static struct platform_driver rk3328_codec_driver = {
 	.driver = {
 		   .name = "rk3328-codec",
-		   .of_match_table = of_match_ptr(rk3328_codec_of_match),
+		   .of_match_table = rk3328_codec_of_match,
 	},
 	.probe = rk3328_platform_probe,
 };
diff --git a/sound/soc/codecs/rt1019.c b/sound/soc/codecs/rt1019.c
index 56605a018c0c..7dba62d084cd 100644
--- a/sound/soc/codecs/rt1019.c
+++ b/sound/soc/codecs/rt1019.c
@@ -555,7 +555,7 @@ static const struct i2c_device_id rt1019_i2c_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, rt1019_i2c_id);
 
-static const struct of_device_id rt1019_of_match[] __maybe_unused = {
+static const struct of_device_id rt1019_of_match[] = {
 	{ .compatible = "realtek,rt1019", },
 	{ }
 };
@@ -605,7 +605,7 @@ static int rt1019_i2c_probe(struct i2c_client *i2c)
 static struct i2c_driver rt1019_i2c_driver = {
 	.driver = {
 		.name = "rt1019",
-		.of_match_table = of_match_ptr(rt1019_of_match),
+		.of_match_table = rt1019_of_match,
 		.acpi_match_table = ACPI_PTR(rt1019_acpi_match),
 	},
 	.probe = rt1019_i2c_probe,
diff --git a/sound/soc/codecs/rt9120.c b/sound/soc/codecs/rt9120.c
index 5dc34034dd1d..aad752f60786 100644
--- a/sound/soc/codecs/rt9120.c
+++ b/sound/soc/codecs/rt9120.c
@@ -641,7 +641,7 @@ static const struct dev_pm_ops rt9120_pm_ops = {
 	RUNTIME_PM_OPS(rt9120_runtime_suspend, rt9120_runtime_resume, NULL)
 };
 
-static const struct of_device_id __maybe_unused rt9120_device_table[] = {
+static const struct of_device_id rt9120_device_table[] = {
 	{ .compatible = "richtek,rt9120", },
 	{ }
 };
diff --git a/sound/soc/codecs/src4xxx-i2c.c b/sound/soc/codecs/src4xxx-i2c.c
index 4157f7787801..f1e5fc949926 100644
--- a/sound/soc/codecs/src4xxx-i2c.c
+++ b/sound/soc/codecs/src4xxx-i2c.c
@@ -23,7 +23,7 @@ static const struct i2c_device_id src4xxx_i2c_ids[] = {
 };
 MODULE_DEVICE_TABLE(i2c, src4xxx_i2c_ids);
 
-static const struct of_device_id src4xxx_of_match[] __maybe_unused = {
+static const struct of_device_id src4xxx_of_match[] = {
 	{ .compatible = "ti,src4392", },
 	{ }
 };
@@ -33,7 +33,7 @@ MODULE_DEVICE_TABLE(of, src4xxx_of_match);
 static struct i2c_driver src4xxx_i2c_driver = {
 	.driver = {
 		.name = "src4xxx",
-		.of_match_table = of_match_ptr(src4xxx_of_match),
+		.of_match_table = src4xxx_of_match,
 	},
 	.probe = src4xxx_i2c_probe,
 	.id_table = src4xxx_i2c_ids,
diff --git a/sound/soc/codecs/tas571x.c b/sound/soc/codecs/tas571x.c
index d6c5a8874cd8..48b0a0d1deb2 100644
--- a/sound/soc/codecs/tas571x.c
+++ b/sound/soc/codecs/tas571x.c
@@ -1058,7 +1058,7 @@ static void tas571x_i2c_remove(struct i2c_client *client)
 	regulator_bulk_disable(priv->chip->num_supply_names, priv->supplies);
 }
 
-static const struct of_device_id tas571x_of_match[] __maybe_unused = {
+static const struct of_device_id tas571x_of_match[] = {
 	{ .compatible = "ti,tas5707", .data = &tas5707_chip, },
 	{ .compatible = "ti,tas5711", .data = &tas5711_chip, },
 	{ .compatible = "ti,tas5717", .data = &tas5717_chip, },
@@ -1085,7 +1085,7 @@ MODULE_DEVICE_TABLE(i2c, tas571x_i2c_id);
 static struct i2c_driver tas571x_i2c_driver = {
 	.driver = {
 		.name = "tas571x",
-		.of_match_table = of_match_ptr(tas571x_of_match),
+		.of_match_table = tas571x_of_match,
 	},
 	.probe = tas571x_i2c_probe,
 	.remove = tas571x_i2c_remove,
diff --git a/sound/soc/codecs/wm8961.c b/sound/soc/codecs/wm8961.c
index 13716035a6e9..8b34395c0637 100644
--- a/sound/soc/codecs/wm8961.c
+++ b/sound/soc/codecs/wm8961.c
@@ -989,7 +989,7 @@ static const struct i2c_device_id wm8961_i2c_id[] = {
 };
 MODULE_DEVICE_TABLE(i2c, wm8961_i2c_id);
 
-static const struct of_device_id wm8961_of_match[] __maybe_unused = {
+static const struct of_device_id wm8961_of_match[] = {
 	{ .compatible = "wlf,wm8961", },
 	{ }
 };
@@ -998,7 +998,7 @@ MODULE_DEVICE_TABLE(of, wm8961_of_match);
 static struct i2c_driver wm8961_i2c_driver = {
 	.driver = {
 		.name = "wm8961",
-		.of_match_table = of_match_ptr(wm8961_of_match),
+		.of_match_table = wm8961_of_match,
 	},
 	.probe = wm8961_i2c_probe,
 	.id_table = wm8961_i2c_id,
diff --git a/sound/soc/codecs/zl38060.c b/sound/soc/codecs/zl38060.c
index fc67999c84e4..a9bf18f80714 100644
--- a/sound/soc/codecs/zl38060.c
+++ b/sound/soc/codecs/zl38060.c
@@ -615,7 +615,7 @@ static int zl38_spi_probe(struct spi_device *spi)
 					       &zl38_dai, 1);
 }
 
-static const struct of_device_id zl38_dt_ids[] __maybe_unused = {
+static const struct of_device_id zl38_dt_ids[] = {
 	{ .compatible = "mscc,zl38060", },
 	{ /* sentinel */ }
 };
@@ -630,7 +630,7 @@ MODULE_DEVICE_TABLE(spi, zl38_spi_ids);
 static struct spi_driver zl38060_spi_driver = {
 	.driver	= {
 		.name = DRV_NAME,
-		.of_match_table = of_match_ptr(zl38_dt_ids),
+		.of_match_table = zl38_dt_ids,
 	},
 	.probe = zl38_spi_probe,
 	.id_table = zl38_spi_ids,
diff --git a/sound/soc/kirkwood/armada-370-db.c b/sound/soc/kirkwood/armada-370-db.c
index a60aa78d316e..304cdb6d8f27 100644
--- a/sound/soc/kirkwood/armada-370-db.c
+++ b/sound/soc/kirkwood/armada-370-db.c
@@ -164,7 +164,7 @@ static int a370db_probe(struct platform_device *pdev)
 	return devm_snd_soc_register_card(card->dev, card);
 }
 
-static const struct of_device_id a370db_dt_ids[] __maybe_unused = {
+static const struct of_device_id a370db_dt_ids[] = {
 	{ .compatible = "marvell,a370db-audio" },
 	{ },
 };
@@ -173,7 +173,7 @@ MODULE_DEVICE_TABLE(of, a370db_dt_ids);
 static struct platform_driver a370db_driver = {
 	.driver		= {
 		.name	= "a370db-audio",
-		.of_match_table = of_match_ptr(a370db_dt_ids),
+		.of_match_table = a370db_dt_ids,
 	},
 	.probe		= a370db_probe,
 };
diff --git a/sound/soc/meson/t9015.c b/sound/soc/meson/t9015.c
index 8665dc82a113..3e03df893f4a 100644
--- a/sound/soc/meson/t9015.c
+++ b/sound/soc/meson/t9015.c
@@ -297,7 +297,7 @@ static int t9015_probe(struct platform_device *pdev)
 					       &t9015_dai, 1);
 }
 
-static const struct of_device_id t9015_ids[] __maybe_unused = {
+static const struct of_device_id t9015_ids[] = {
 	{ .compatible = "amlogic,t9015", },
 	{ }
 };
@@ -306,7 +306,7 @@ MODULE_DEVICE_TABLE(of, t9015_ids);
 static struct platform_driver t9015_driver = {
 	.driver = {
 		.name = "t9015-codec",
-		.of_match_table = of_match_ptr(t9015_ids),
+		.of_match_table = t9015_ids,
 	},
 	.probe = t9015_probe,
 };
diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
index 44767fbaef2b..f2dc9a93beb5 100644
--- a/sound/soc/qcom/apq8016_sbc.c
+++ b/sound/soc/qcom/apq8016_sbc.c
@@ -334,7 +334,7 @@ static int apq8016_sbc_platform_probe(struct platform_device *pdev)
 	return devm_snd_soc_register_card(&pdev->dev, card);
 }
 
-static const struct of_device_id apq8016_sbc_device_id[] __maybe_unused = {
+static const struct of_device_id apq8016_sbc_device_id[] = {
 	{ .compatible = "qcom,apq8016-sbc-sndcard", .data = apq8016_sbc_add_ops },
 	{ .compatible = "qcom,msm8916-qdsp6-sndcard", .data = msm8916_qdsp6_add_ops },
 	{},
@@ -344,7 +344,7 @@ MODULE_DEVICE_TABLE(of, apq8016_sbc_device_id);
 static struct platform_driver apq8016_sbc_platform_driver = {
 	.driver = {
 		.name = "qcom-apq8016-sbc",
-		.of_match_table = of_match_ptr(apq8016_sbc_device_id),
+		.of_match_table = apq8016_sbc_device_id,
 	},
 	.probe = apq8016_sbc_platform_probe,
 };
diff --git a/sound/soc/qcom/lpass-apq8016.c b/sound/soc/qcom/lpass-apq8016.c
index 5f5d49c70e22..aafb14904d74 100644
--- a/sound/soc/qcom/lpass-apq8016.c
+++ b/sound/soc/qcom/lpass-apq8016.c
@@ -288,7 +288,7 @@ static const struct lpass_variant apq8016_data = {
 	.free_dma_channel	= apq8016_lpass_free_dma_channel,
 };
 
-static const struct of_device_id apq8016_lpass_cpu_device_id[] __maybe_unused = {
+static const struct of_device_id apq8016_lpass_cpu_device_id[] = {
 	{ .compatible = "qcom,lpass-cpu-apq8016", .data = &apq8016_data },
 	{ .compatible = "qcom,apq8016-lpass-cpu", .data = &apq8016_data },
 	{}
@@ -298,7 +298,7 @@ MODULE_DEVICE_TABLE(of, apq8016_lpass_cpu_device_id);
 static struct platform_driver apq8016_lpass_cpu_platform_driver = {
 	.driver	= {
 		.name		= "apq8016-lpass-cpu",
-		.of_match_table	= of_match_ptr(apq8016_lpass_cpu_device_id),
+		.of_match_table	= apq8016_lpass_cpu_device_id,
 	},
 	.probe	= asoc_qcom_lpass_cpu_platform_probe,
 	.remove = asoc_qcom_lpass_cpu_platform_remove,
diff --git a/sound/soc/qcom/lpass-ipq806x.c b/sound/soc/qcom/lpass-ipq806x.c
index e57d29ea4ce7..86ada6bec203 100644
--- a/sound/soc/qcom/lpass-ipq806x.c
+++ b/sound/soc/qcom/lpass-ipq806x.c
@@ -160,7 +160,7 @@ static const struct lpass_variant ipq806x_data = {
 	.free_dma_channel	= ipq806x_lpass_free_dma_channel,
 };
 
-static const struct of_device_id ipq806x_lpass_cpu_device_id[] __maybe_unused = {
+static const struct of_device_id ipq806x_lpass_cpu_device_id[] = {
 	{ .compatible = "qcom,lpass-cpu", .data = &ipq806x_data },
 	{}
 };
@@ -169,7 +169,7 @@ MODULE_DEVICE_TABLE(of, ipq806x_lpass_cpu_device_id);
 static struct platform_driver ipq806x_lpass_cpu_platform_driver = {
 	.driver	= {
 		.name		= "lpass-cpu",
-		.of_match_table	= of_match_ptr(ipq806x_lpass_cpu_device_id),
+		.of_match_table	= ipq806x_lpass_cpu_device_id,
 	},
 	.probe	= asoc_qcom_lpass_cpu_platform_probe,
 	.remove = asoc_qcom_lpass_cpu_platform_remove,
diff --git a/sound/soc/qcom/lpass-sc7180.c b/sound/soc/qcom/lpass-sc7180.c
index 8c727fbfef98..f96dab8d188c 100644
--- a/sound/soc/qcom/lpass-sc7180.c
+++ b/sound/soc/qcom/lpass-sc7180.c
@@ -304,7 +304,7 @@ static const struct lpass_variant sc7180_data = {
 	.free_dma_channel	= sc7180_lpass_free_dma_channel,
 };
 
-static const struct of_device_id sc7180_lpass_cpu_device_id[] __maybe_unused = {
+static const struct of_device_id sc7180_lpass_cpu_device_id[] = {
 	{.compatible = "qcom,sc7180-lpass-cpu", .data = &sc7180_data},
 	{}
 };
@@ -313,7 +313,7 @@ MODULE_DEVICE_TABLE(of, sc7180_lpass_cpu_device_id);
 static struct platform_driver sc7180_lpass_cpu_platform_driver = {
 	.driver = {
 		.name = "sc7180-lpass-cpu",
-		.of_match_table = of_match_ptr(sc7180_lpass_cpu_device_id),
+		.of_match_table = sc7180_lpass_cpu_device_id,
 		.pm = pm_ptr(&sc7180_lpass_pm_ops),
 	},
 	.probe = asoc_qcom_lpass_cpu_platform_probe,
diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 32f10b1d0d22..6dbc6067fd92 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -659,7 +659,7 @@ static const struct rk_i2s_pins rk3399_i2s_pins = {
 	.shift = 11,
 };
 
-static const struct of_device_id rockchip_i2s_match[] __maybe_unused = {
+static const struct of_device_id rockchip_i2s_match[] = {
 	{ .compatible = "rockchip,px30-i2s", },
 	{ .compatible = "rockchip,rk1808-i2s", },
 	{ .compatible = "rockchip,rk3036-i2s", },
@@ -864,7 +864,7 @@ static struct platform_driver rockchip_i2s_driver = {
 	.probe = rockchip_i2s_probe,
 	.driver = {
 		.name = DRV_NAME,
-		.of_match_table = of_match_ptr(rockchip_i2s_match),
+		.of_match_table = rockchip_i2s_match,
 		.pm = pm_ptr(&rockchip_i2s_pm_ops),
 	},
 };
diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockchip_pdm.c
index e60cd99a7905..bb733d0b36d1 100644
--- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -534,7 +534,7 @@ static const struct regmap_config rockchip_pdm_regmap_config = {
 	.cache_type = REGCACHE_FLAT,
 };
 
-static const struct of_device_id rockchip_pdm_match[] __maybe_unused = {
+static const struct of_device_id rockchip_pdm_match[] = {
 	{ .compatible = "rockchip,pdm",
 	  .data = (void *)RK_PDM_RK3229 },
 	{ .compatible = "rockchip,px30-pdm",
@@ -698,7 +698,7 @@ static struct platform_driver rockchip_pdm_driver = {
 	.remove = rockchip_pdm_remove,
 	.driver = {
 		.name = "rockchip-pdm",
-		.of_match_table = of_match_ptr(rockchip_pdm_match),
+		.of_match_table = rockchip_pdm_match,
 		.pm = pm_ptr(&rockchip_pdm_pm_ops),
 	},
 };
diff --git a/sound/soc/ti/davinci-i2s.c b/sound/soc/ti/davinci-i2s.c
index 287e4c0ea7e9..839a74ab7d2b 100644
--- a/sound/soc/ti/davinci-i2s.c
+++ b/sound/soc/ti/davinci-i2s.c
@@ -921,7 +921,7 @@ static void davinci_i2s_remove(struct platform_device *pdev)
 	clk_disable_unprepare(dev->ext_clk);
 }
 
-static const struct of_device_id davinci_i2s_match[] __maybe_unused = {
+static const struct of_device_id davinci_i2s_match[] = {
 	{ .compatible = "ti,da850-mcbsp" },
 	{},
 };
@@ -932,7 +932,7 @@ static struct platform_driver davinci_mcbsp_driver = {
 	.remove		= davinci_i2s_remove,
 	.driver		= {
 		.name	= "davinci-mcbsp",
-		.of_match_table = of_match_ptr(davinci_i2s_match),
+		.of_match_table = davinci_i2s_match,
 	},
 };
 
diff --git a/sound/soc/uniphier/aio-ld11.c b/sound/soc/uniphier/aio-ld11.c
index a041ce8e23a4..5af23c398a8f 100644
--- a/sound/soc/uniphier/aio-ld11.c
+++ b/sound/soc/uniphier/aio-ld11.c
@@ -328,7 +328,7 @@ static const struct uniphier_aio_chip_spec uniphier_aio_ld20_spec = {
 	.addr_ext  = 1,
 };
 
-static const struct of_device_id uniphier_aio_of_match[] __maybe_unused = {
+static const struct of_device_id uniphier_aio_of_match[] = {
 	{
 		.compatible = "socionext,uniphier-ld11-aio",
 		.data = &uniphier_aio_ld11_spec,
@@ -344,7 +344,7 @@ MODULE_DEVICE_TABLE(of, uniphier_aio_of_match);
 static struct platform_driver uniphier_aio_driver = {
 	.driver = {
 		.name = "snd-uniphier-aio-ld11",
-		.of_match_table = of_match_ptr(uniphier_aio_of_match),
+		.of_match_table = uniphier_aio_of_match,
 	},
 	.probe    = uniphier_aio_probe,
 	.remove = uniphier_aio_remove,
diff --git a/sound/soc/uniphier/aio-pxs2.c b/sound/soc/uniphier/aio-pxs2.c
index 889f64b2c01f..502674223a67 100644
--- a/sound/soc/uniphier/aio-pxs2.c
+++ b/sound/soc/uniphier/aio-pxs2.c
@@ -241,7 +241,7 @@ static const struct uniphier_aio_chip_spec uniphier_aio_pxs2_spec = {
 	.addr_ext  = 0,
 };
 
-static const struct of_device_id uniphier_aio_of_match[] __maybe_unused = {
+static const struct of_device_id uniphier_aio_of_match[] = {
 	{
 		.compatible = "socionext,uniphier-pxs2-aio",
 		.data = &uniphier_aio_pxs2_spec,
@@ -253,7 +253,7 @@ MODULE_DEVICE_TABLE(of, uniphier_aio_of_match);
 static struct platform_driver uniphier_aio_driver = {
 	.driver = {
 		.name = "snd-uniphier-aio-pxs2",
-		.of_match_table = of_match_ptr(uniphier_aio_of_match),
+		.of_match_table = uniphier_aio_of_match,
 	},
 	.probe    = uniphier_aio_probe,
 	.remove = uniphier_aio_remove,
diff --git a/sound/soc/uniphier/evea.c b/sound/soc/uniphier/evea.c
index d5f29737b945..5783a6e7c218 100644
--- a/sound/soc/uniphier/evea.c
+++ b/sound/soc/uniphier/evea.c
@@ -548,7 +548,7 @@ static void evea_remove(struct platform_device *pdev)
 	clk_disable_unprepare(evea->clk);
 }
 
-static const struct of_device_id evea_of_match[] __maybe_unused = {
+static const struct of_device_id evea_of_match[] = {
 	{ .compatible = "socionext,uniphier-evea", },
 	{}
 };
@@ -557,7 +557,7 @@ MODULE_DEVICE_TABLE(of, evea_of_match);
 static struct platform_driver evea_codec_driver = {
 	.driver = {
 		.name = DRV_NAME,
-		.of_match_table = of_match_ptr(evea_of_match),
+		.of_match_table = evea_of_match,
 	},
 	.probe  = evea_probe,
 	.remove = evea_remove,
-- 
2.56.0.rc1

