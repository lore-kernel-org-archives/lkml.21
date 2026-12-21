Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896762;
	b=lV+0fNDHOeReJ5tsMl0WvGZyEF4q7aF2Mg85Z6I1j/QG92APjr3eZJCYaXODs+y0N+On
	 RkBKelmns2cYkn7VNvHEhcC/oZERxKp9fn7niht6/1Kogz4Ugju/CjnGqgvZHr9OwzAyX
	 9T3x1edPsWz4ugPTsdE8RkGkJjoYKmlit0y56Wsom90snxKrxyOwXzxGsBQ/o4t65GMaU
	 51acv0+3kwhPJAfHa1k4u+L0f0Do20Rv2VAE2lH3gN23xuX/7onhMi3qV8ElTmOFoHTXu
	 gZWCA6Bt7jowkYnKplFU+10M4SpmUPAH+1rl3TviyvejDVk5mFhGUzZwpaTYqiG/2Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
	b=V3jzthAWPyZXbqcWSWqjZgUFyPv2VDNFVISSyqmtoPcs7Z2OKjflFNLPOrV2kd6ZDz0f
	 /f3XzmuqOnB/6MgzdRbMZN91a/IG85RR0MpMQEyaOtDIEgQeEWAiIFQGmvLl3xR6h1mWN
	 t2uo5ncB1roasE6rtQjv4Iat4agDKQCfPAevfSPi1sX0CbHHGUzjylb5BHt+v62sfLA81
	 MQ2m9Fjyag5FIbGFQyOMUjNkgH4XW+9QEajC0w8VLl4SJv/ZNpyMBl54HHR3j2ycgS9Ft
	 tUpxQNvDk2iBi0SMvRambXjlU0VmPGLYbtDIZdAPKmXLzbJCUjTZXXmMDHhd/LhuRug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoLgAI5O;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FB6606A683
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FB6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoLgAI5O
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57309bd40b1so110473b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896759; x=1798501559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
        b=VoLgAI5OhbN4CnXmjFM2GYxeIH8aIQk7EfFNsBIp5yIFbXxl8aMoPKan4dCan5z4Bl
         FxRSWT1mzZmH/idFlPDOGItKWRQnxIlF4wxSiIvjGI7SdFTD/OFh9K9JqhvIfd+qnMGz
         uzOHpRsgZyfji1d8GmW7juNetn9YKn6U3PE8ulFCTy4QB83BxBBAplVachlv0AoJjwhm
         ZW4fLJYvcWaa25Z5U4tNyJslDg6DSQXH4Zmaj5Wqefedz49T37AOorbO252jPoKwF5vs
         3jP3F8DvPjXJztGK7JDO83lMLlwwAd/YsH+v/jVntPXlU644at+/auP26tVnawIuLirF
         dCBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896759; x=1798501559;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EalGivwdmda1p8nWBn3PeV4mkIwRJ/cqt5UBt79Wrg4=;
        b=EcHz+WZPmJzX1QNi2wwvJxWLCZkw7Hyv7XX8oiGIS32xA4H1iBYoIBZ4ki777FQtKq
         5D2TNVMmtZtTzcUaGRAIGF/pb2QRzcSNIYMxSqXZDhJ8FY2521AX4aRJ1TYuQ2mRWDj3
         fbv7qVUfV1k0g4RXI1K2s3xUv1qzV+scEJAVL1+2/+sG7IhaLZZ63+e6W742MNRDX7kL
         lxntBs/IfwP9i4MmXspFdjVDdFvhyWLYKlp2yVmH40V0L0vzZHpVgDr22a48wW1Kd3Gd
         AXuHogKQgoWV+ld3mALVK/YDqJqazsAFCUcD74OujEZgpkIkWJN4qqEcJaIKnkChZAsu
         iJ+g==
X-Forwarded-Encrypted: i=1; AL+hErGpyc87cSh3vx8ADzQtcWoOihy8Wtfb9S7fXzm4dm0/gOEK0NIxK20s1WyGcjIVS5zF4PHXtwr98vnrgls=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk+pkePCbTmuo1vqVP1UrkGWK9RBqorzvq+wkwi0vl5r49L1/7
	QmpNOY+pGLe3to1H9x/LyDapLOL2kIIQMmHAetnb8NKrp4R5Js1gkVP8
X-Gm-Gg: AZFdTZdcMdsLQY72rQiQ4ZoLAfHkL7IS3FP0kNOlf0G/be+ee4ztXzlUNJVhfGP4hYg
	PC4bO/jh4UGUOIxR6SKF2RicvJs16p5zLAtgqdAc8VICZxwIJFdS8lZaTkwn1ED6tKPb3rhAhy0
	U0S8//jrmLK4ylvyxJqlv1UPbLjm/dQRGb85C6GPe2PkfTey2b/zLHkdW9xWLSxh2TcVsSdijib
	w5xYApDKUD3qlktD0ZqTt9bznY9gZFOJsbvxRQPu5FtChCBvmWFg6F5MHy0uQw2IgOr7PfCwbca
	qq8eqCDQnBCFhRCzM3Goy5ZLXoAzW5WPKNkQSudFvuYGpduIXdmCm/G/soV2uDx3tundFPJnElB
	Oqf6UzBKZt9IGC0LldisHtuYYdx2HZ/TErgKcg5QqADHu4PvPJY/NpJfT1Z/UTSdrCpKteO4eRS
	gklBhGZhMiTRohe1HxesSG/lZgjA3E+KL9XyaUOOd5FE31aRKNvPORsv73PyhsLtbEx5whJl1Gx
	Z5HmrYCbbbWQLOTCXYvVk4uGaIdeFVD+GmGB0+R3zC7J8RMGr5lrIRB1nvSn2ypG7lZAWjcWWHe
	ZIfJO1YWfz8sT3OzdIFWCJLC7M68LtnYUfbh5cnq+1GDJ4zXY0ixKIpmtFr8p2kIFYeLCPhXlF4
	fAeboZ8pizg/0NumxvM/JLs/unHTIlcbU2YXJmAp4ivWpUlf1/pZa62VkgJQ5
X-Received: by 2002:a05:6808:c137:b0:586:85aa:f250 with SMTP id 5614622812f47-5899cabccd6mr352997b6e.30.1797896759448;
        Mon, 21 Dec 2026 15:45:59 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566e0f697sm5493868b6e.15.2026.12.21.15.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:59 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Mon, 21 Dec 2026 23:45:47 +0000
Message-ID: <20261221234547.1011969-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit

wsa883x_probe() enables the vdd regulator with regulator_enable() and
undoes it only at the err label. The regulator itself comes from
devm_regulator_get(), which only puts it, and the driver has no remove
callback, so nothing else disables it.

Two error paths return directly instead of going through err: the
failure of devm_add_action_or_reset() for the reset action, and the
failure of devm_hwmon_device_register_with_info(). On either one, probe
fails with vdd still enabled and its enable count unbalanced, so the
supply can never be switched off again, and a later successful probe
adds another enable on top. vdd also stays enabled when the driver core
fails after wsa883x_probe() has returned 0, and when the driver is
unbound.

Get and enable the regulator with devm_regulator_get_enable(), as
wsa885x_probe() does, and return directly from every error path. vdd is
only used in the probe function, so the pointer in struct wsa883x_priv
goes away. devres now disables vdd on every probe failure and on unbind,
and does so after the reset line has been asserted again, the reverse
of the power-up order. The err label disabled vdd before that.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no WSA883x hardware, so the probe was run in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, on a SoundWire bus and a vdd regulator
registered by a test module, with allocation failures injected into the
probe one at a time (fail-nth). Without this patch 76 probes failed. 28
of them left vdd enabled after wsa883x_probe() had returned an error,
one with the failed allocation in devm_add_action_or_reset() and the
others in the hwmon registration. 17 more left it enabled after
wsa883x_probe() had returned 0, and so did removing a bound device.
Each time the regulator core warns when devres puts the supply:

  WARNING: drivers/regulator/core.c:2678 at _regulator_put+0x70/0x80

With this patch 73 probes failed and none of them left vdd enabled, the
use count of vdd is 0 after a bound device has been removed, and the
warning does not appear. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cf6518224776 ("ASoC: codecs: wsa883x: Handle shared reset GPIO for WSA883x speakers")
Fixes: a02c42d41af7 ("ASoC: codecs: wsa883x: Implement temperature reading and hwmon")
Suggested-by: Alvin Šipraga <alvin.sipraga@analog.com>
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 sound/soc/codecs/wsa883x.c | 30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

Changes in v2:
- Use devm_regulator_get_enable() and return directly, instead of
  adding two more gotos (Alvin Šipraga). The Sashiko review of v1
  raised the same point about the teardown order.
- vdd is therefore also disabled on unbind and when the driver core
  fails after the probe; commit message and test results updated.

v1: https://lore.kernel.org/r/20261220170019.3834498-1-bailuyao1997@gmail.com

This removes the vdd member of struct wsa883x_priv, which is a context
line of "ASoC: codecs: wsa883x: add VI sense capture DAI" (v6 08/25).
The two changes merge without conflict in a three-way merge (git am -3).

The allocation of the reset action is reached in only a few runs of
the test, because the number of allocations before the probe varies by
one from run to run. The numbers above are from a run that reached it;
in the other runs every leak of the first kind is in the hwmon
registration.

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..f9a7b7baec2b 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -465,7 +465,6 @@
 struct wsa883x_priv {
 	struct regmap *regmap;
 	struct device *dev;
-	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
 	struct sdw_stream_runtime *sruntime;
@@ -1606,18 +1605,13 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	if (!wsa883x)
 		return -ENOMEM;
 
-	wsa883x->vdd = devm_regulator_get(dev, "vdd");
-	if (IS_ERR(wsa883x->vdd))
-		return dev_err_probe(dev, PTR_ERR(wsa883x->vdd),
-				     "No vdd regulator found\n");
-
-	ret = regulator_enable(wsa883x->vdd);
+	ret = devm_regulator_get_enable(dev, "vdd");
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
 
 	ret = wsa883x_get_reset(dev, wsa883x);
 	if (ret)
-		goto err;
+		return ret;
 
 	dev_set_drvdata(dev, wsa883x);
 	wsa883x->slave = pdev;
@@ -1647,11 +1641,9 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 		return ret;
 
 	wsa883x->regmap = devm_regmap_init_sdw(pdev, &wsa883x_regmap_config);
-	if (IS_ERR(wsa883x->regmap)) {
-		ret = dev_err_probe(dev, PTR_ERR(wsa883x->regmap),
-				    "regmap_init failed\n");
-		goto err;
-	}
+	if (IS_ERR(wsa883x->regmap))
+		return dev_err_probe(dev, PTR_ERR(wsa883x->regmap),
+				     "regmap_init failed\n");
 
 	if (IS_REACHABLE(CONFIG_HWMON)) {
 		struct device *hwmon;
@@ -1671,18 +1663,12 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	pm_runtime_set_active(dev);
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
-		goto err;
+		return ret;
 
-	ret = devm_snd_soc_register_component(dev,
-					      &wsa883x_component_drv,
+	return devm_snd_soc_register_component(dev,
+					       &wsa883x_component_drv,
 					       wsa883x_dais,
 					       ARRAY_SIZE(wsa883x_dais));
-err:
-	if (ret)
-		regulator_disable(wsa883x->vdd);
-
-	return ret;
-
 }
 
 static int wsa883x_runtime_suspend(struct device *dev)

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

