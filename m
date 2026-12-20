Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786026;
	b=TnhmPCq0FNCFi3YUJ4AXh4aLTE6Jq2E5nd99nh1vrVWk1L2OvhrQ7F1zvL3SSYtzz6JI
	 P+ZU5+8XyNS2n9Tw4fDV9shLiFFyWGCuUkaF8c436z2hR+qx18S+zRu2IMO9+rsnqusQn
	 md9Le+AMoloYos7QI5crwW4zYoW0yGh8qc/hDUmCJterL88bnjKmMK+psdjRK3frTpat0
	 8L8Tnm5H+SVbDfSEJTcEzT81uQxxTKSUKpwwqxh06LQnoDbeJ5MkqygfMr1fkVN/3aqXd
	 47GnRGkwP+TMqqIHphS7iBpb6pvZq30EvnJ0CpAX/enfEnunTD0yS19X2rLpOejK10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
	b=Z3GGY0My2QyBsY+nrB9X2hR9m/p94KsRVdtlQXdbcAKjJQTvuWW9QAWSBeA6Qr+OL8gA
	 vAyA0L4yAQiwBUpzJT8Dr/FHHbm5DVl8PM+RDo/3lULTG091igABXVEIVE9QDGN11RCvp
	 1fvn95Vjie+tvk1vG9WdOobXEE9hdAAIc0SPP05UB/U8wAzwCFx6zUFEd2I/MY2oxHJLn
	 Zcl5bZqQK0QyofKZLwhuGQdkZos/f7Piy7cjE7CccPnhG9Fax4pmwfPuu59Slzreo5Ya1
	 lbytad5ToHkAMCXHn/IQyIZtV0kiblYM1Zlcyj6jZlZ31QYY1/hkHIFCLDp2eGci6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfngRQwj;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23BB606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23BB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfngRQwj
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-585e6c7357fso356798b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786025; x=1798390825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
        b=YfngRQwjAnsLf6KIuCjAZ11wpKTOBJkomUr35CdPTL2JjOl76AtBNlHc/gzLbra0GE
         hcvYXmFwPIqFRPF2NJngLIKnsq0eNePrCgwZgdTwYuy5/BCbA1X+Szjejec0P7/A3ks5
         XvUeHF+nWYeNfN/EcK2rqNvWjcMlkdC7Vk4MFoQmDFxmjLnwrFhqHklbBv4Aco7A0F/o
         AhrfZPcDtlmHb/9QQdpP7WfpILAEAt98nxxUBjWqXZTmd7Xei8wdxmUUuadH5ISpY4Ty
         z9CSyRwzSlfp6SE6E4a13QsB1lOLEDmMEd1bg67U5i8G8qlCVeXrqCgpT7SxNpfv20lK
         alXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786025; x=1798390825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gOV8LtGBmTOWRUX0DHFyYwilASKaHnmefjv9QW9bXg=;
        b=CJ3E3tOXJeEemyCCsxsQKjrKO2rmMI30tE/wCg3HZNRgJWGl7NAp1Gc+hxPXxxp8JI
         L55+Pn3+VtAnxIC5BtWAsmdnkhesdcdt4joAQ3L07Hr4noMCNH8U17LKqP/vlgELs1Sm
         VVCW69kL2lPCFTVsprD3cm+DHTe8yG9sKiai7cyrthSTeV3Uq+aeztUzlxzlhStB/R/+
         HbjKlnis8Mr/kUFQ1YIi1nozZgM+cUsmJR/XIVSrBWmT32uY4WxuWGhvZicVZvriqOo1
         KccidpmwiQ+4rBR7Vg3D6icQW63LK+z5M0hg/mLTmIEm3acYj2+eV7Lh7X1pkpFNxS+g
         hpCQ==
X-Forwarded-Encrypted: i=1; AL+hErFIyknbez2e9ccccb+SYLjkqzrHEYalbTQ1a68QqdOU1u26N9G/sc1LMWMmUlRp2O5HotoOVhNhY/4TO2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyTMN9YqPm8B4+TdyVNW5UhsNoqh3lnk4Pz/NlUfy6pdiDf6fJ
	pMJdARbHKaQHq6Zd03uC1j7/D2y5bYxpulI1cjD7zVz/jzSgI3JkvHqa
X-Gm-Gg: AZFdTZce/F7iFfk7/bjF4awROOwjctO1o53Fe1ZhnS0sZjlD/4IvVkz6xeEBagSfnFz
	XbZ+mkjkuEOOIAIWXY76mqecUIxbIm5NKp+m7kw8ekQD1Eo03SHWs0oOPZZ+7Xq6XGBeXPSTnFp
	wTuQNLnQikH/JfdnWreiCge6MWcZoVwC8GayXVmVPisXdVxB2Zo5X6xoKgQTqIJbEzYPZ0hSxsi
	1u7K7dJyCrcQ/7kCD8GgrZWKC+yjx2Gl0fHwsJKSqTOwzdFAZYnarJoERdGg6SDvN98hwaQF+8T
	v2/M3keeVK7KaHTQK8PRf+rD7ncIz0pphLEr+7loxq7sZb4U2yC8y1idGb5IMCkx+Paa4f5dGtM
	wLFzGpUYo95kzGAJ1UZuHv5kdV2UJUeouvhbqBNZ+FbU0dIWZRibcVmy61vZqUCl2GJbOYGM/BO
	pkdHCkNfkKZtZgXm65SSvsjZBr9CwoQKF34gpbcxZoPO0gEP/YpvvtJPoqW/9EW6bMrcd85fECY
	Rgu7BS4kf/ViadytTDmPTCBANgPyGmh1mb8s8wIB8/oiVJbPiQX1TjOCccxhXA3hJUtbfohqVZi
	6SvCQZaOaL5WCUncLS7tD18YDqJCr/9eQ7gIfgobmetAXar2CLAikyzXswlC//2Rk3etCLGMI+w
	WHT+kczX0+LYzmkH0hiwWKRa7f+sfsovRZprMIMU=
X-Received: by 2002:a05:6808:1b0a:b0:573:5cd9:3111 with SMTP id 5614622812f47-5856877a1d1mr3595878b6e.9.1797786024523;
        Sun, 20 Dec 2026 09:00:24 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-513118217e4sm3897402fac.5.2026.12.20.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:00:24 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Sun, 20 Dec 2026 17:00:19 +0000
Message-ID: <20261220170019.3834498-1-bailuyao1997@gmail.com>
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
adds another enable on top.

Jump to err on both paths, as the regmap and runtime PM failures
already do.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no WSA883x hardware, so the probe was run in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, on a SoundWire bus and a vdd regulator
registered by a test module, with allocation failures injected into the
probe one at a time (fail-nth). When the failure is in
devm_add_action_or_reset() or in devm_hwmon_device_register_with_info(),
probe fails, the use count of vdd stays raised, and the regulator core
warns when devres puts the supply:

  WARNING: drivers/regulator/core.c:2678 at _regulator_put+0x70/0x80

With this patch no probe that returns an error from wsa883x_probe()
leaves vdd enabled. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cf6518224776 ("ASoC: codecs: wsa883x: Handle shared reset GPIO for WSA883x speakers")
Fixes: a02c42d41af7 ("ASoC: codecs: wsa883x: Implement temperature reading and hwmon")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 sound/soc/codecs/wsa883x.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..deb0acc7aa27 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -1644,7 +1644,7 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 	wsa883x_reset_deassert(wsa883x);
 	ret = devm_add_action_or_reset(dev, wsa883x_reset_assert, wsa883x);
 	if (ret)
-		return ret;
+		goto err;
 
 	wsa883x->regmap = devm_regmap_init_sdw(pdev, &wsa883x_regmap_config);
 	if (IS_ERR(wsa883x->regmap)) {
@@ -1660,9 +1660,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 							     wsa883x,
 							     &wsa883x_hwmon_chip_info,
 							     NULL);
-		if (IS_ERR(hwmon))
-			return dev_err_probe(dev, PTR_ERR(hwmon),
-					     "Failed to register hwmon sensor\n");
+		if (IS_ERR(hwmon)) {
+			ret = dev_err_probe(dev, PTR_ERR(hwmon),
+					    "Failed to register hwmon sensor\n");
+			goto err;
+		}
 	}
 
 	pm_runtime_set_autosuspend_delay(dev, 3000);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

