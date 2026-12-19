Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693371;
	b=dkRc70ejH6gzUKyxSJpD0JBjZCX2C+uapwdLwvtKiWQop4QNe+0ISVy8PdnWz158iGLD
	 sg1Klqo7trdXVNNA3VJ4wG6lkfH5wHBs8qxsuXFVb+OfZSy58nEQgiIiInlGRZP6pQlW8
	 OTLt9VwMDBJQYTAb9qOsulZUhrVTf98Uxb1H1XwppMc8ut+tulIreCj5a2HbENmbZ7dg6
	 RG/OHLLCAeaeeGC3rD+GIDUPwqZzG0T9b4UT6KONe+n+ZzAvCuJXH2F5N33jTkQI091SU
	 sC02Ls5lNhLkqU9Fvcb0g1BrHomUB1R5jR+wFbNDLSRuN5LRc9XF9BU25taVz/rTvoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1qxKte1WVtTU/Fz7LDqwlTCPl1j7yuGzj6equBWQGQc=;
	b=gMYSUQjeh2PCN5CbNsJP4iv3arC2zVnyf1P20PKUeuuJcdXQ+obM5X4Ror+hgah/zyp4
	 /ADztQfGIFjcE+JQuYO5IbUZaS3wyLLTNEWTOaHmZUrZbhN/coqEriL0wWJBt7Q/Jh7fp
	 CJ7f54NUrKib2AcMdqwRwojEze/U0Y/tu0QFoQiaL/JgBfnNDkqCftMLdC8w+bYVllj94
	 Cz5aX0czQolAGA0Dg8+A+769PRSVrTAbcy1Waooj3Mcv3mYEcS3i/S52ZAUd2kHwbFHk0
	 giBhq20KIgcc5WpeTS81H0AqA12g31o5HNxe5ouFb22BDi2XravHafLyvzM6YOjNWfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPMs0r5Z;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A41606A692
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A41606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPMs0r5Z
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so879052f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693369; x=1798298169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1qxKte1WVtTU/Fz7LDqwlTCPl1j7yuGzj6equBWQGQc=;
        b=EPMs0r5Z/PuXI/Na/zqr9xXak3tdlap4qy6NsPSiFx8Ymlkv/tXYCuo2jZgu9ylcTE
         P1NmuENJuH025kYETuHj0mfeeA0LSclsX3GGJ2CyYz15Yoyfg2AEfBgX6+w+t0SlEwBB
         xZ/AUQBY2y3WQO33DwRJ88A0HT3WHOeIXH6jx2C4SsHPXjSPuzG9pWwHk+HQhEdT1Faq
         KZYwj8KoIgP7GFn0jzROJzCA0Lp0N6b3jsKVwlkAIZLv+cgPFIht+yxV4oXi0aPGRyrx
         pOJ2HDx0AR96jY6gQ8BqsHfo6Ug9VhqBybPgSuQatWE+GAN9B812tnqqeH6oG/a1f5sO
         hGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693369; x=1798298169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1qxKte1WVtTU/Fz7LDqwlTCPl1j7yuGzj6equBWQGQc=;
        b=nRGfwzSAJUKvADmiDjzew5M4rvcqHeIWBPoy8M7HEc0VwxyBbnjhqJhNQF2d6cERxI
         vFVbePKmBKaDgaZMKYeqq4bFoQ+F822MdB61P2/dX1XvOcigKRC01OH++O+BTJoGIq5H
         pYauhOvWagBGETB+ltJjYlUdlGSI2W6Wu50T8dQcqXL4MN/5WI5+8ilGbwMmOqD6pwLK
         xLhHdBvvKjv5L7mOpzxu/ieEXlW7qKuZzQHUznfpB/yk69HG94hH3hbqdxAYBoEkUQ/1
         3k085gMDLe8YuQBgRiYturMSCXLBZotZxDErZ85D45+rBJ2HE2yZUnbuiouEUDHKJ/d5
         +x2g==
X-Forwarded-Encrypted: i=1; AL+hErGMrfbN0bBb47ReWJAbyz5Vp8IWyMSMbgHuEw9gR9l6bXIV5ZKpEjh/tLIYLpkqHQNRGO27zx2AmxkUMBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPcaEdOTSEfKatiAOm/hig29jpT+E5d1e7j7U4nleT4pHV+0iz
	K3eSHD7eGRRTeOHENwsKC2RABZXRXSPSouvbURfM5AEb1Aurc6P9emGw
X-Gm-Gg: AZFdTZf82osdB4uov7yLZfb/6jdHu6v6e/BTDPYkX2wF63JkUmBYcFy2rtJlWscYSjb
	PLI86OwflAIGn4LD/Fh8x3pYD6qiAB0xGT6Qn+U+vhTnmL4y6AFOyMguGhz2IbYSVo/pVaLD5wo
	LYME/aHdPelXHrpT9dhOIUPT4K9WfBj+Y8U/8fh+44WggQUR/iLFtJYLx75G+ij83CGDe2O12Ny
	+dELgrKDcol1ONe4qu2elqEKDCCvm3Hq/NHLz9TTb0d3lp6zOkAHiM1MbQ/AMy5ikN3GlCXD8Mu
	M20yuNdictqifnX0kRrmjBTlvyznfwWKVwoODIQeHSW/7D3ykFZe83t1I3LFKTcM2+qluS/grs2
	2GstcMFA1+30L3DnOd9t2nmIh3ANHkSBwuhTgu7gdcir8ntYM8Xr8KvzGXRdsbMx46ZMzgrJZqP
	QFPTzrFkZYmJ9yD6VQ+tf+bPBlB3cqVV52/YFDpalKsOAhx9kT9mIJ7McHeXDncNlxKraSobnQH
	ZMkAM3pP/Wf2UDzj1spNthz3phOj9+Owe7mNkH9DMXQOwdX1W8fLorpVzesyaRZdkMl07zxV+9j
	jufahOtGMWiQXjnLXOEW7dx0oclyIH7k6VOlFQt40eu+W50LyS4qXv3mGWz7MF9BShvFoEWtyur
	rnPACVwbB1L/ndWiuqsQzaNvW83NHGn2T2q7GOCuzbXtlH1qB111lofK0CHd5Re7zpP0HbKo=
X-Received: by 2002:a05:6000:2482:b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4eef7b76ee7mr2516034f8f.55.1797693369257;
        Sat, 19 Dec 2026 07:16:09 -0800 (PST)
Received: from PC-Marco.local ([151.59.115.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c68sm5131759f8f.25.2026.12.19.07.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:16:08 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Sat, 19 Dec 2026 16:15:57 +0100
Subject: [PATCH v4 3/5] media: i2c: ov5693: Program the sensor at stream
 start
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-ov5693-fixes-v4-3-3cca570bb90b@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
In-Reply-To: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Chris Simpson <chris@nilk.net>, 
 Tony Garcia <tony@loafecho.com>, Simon Kruse <simon0x+git@proton.me>, 
 "D. Manresa" <dmanresa@gmail.com>, linux-kernel@vger.kernel.org, 
 Marco Ziliani <rylos78@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797693363; l=4125;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=Xi7Ls+NBGbROdmq1X8NRmR+65+8oyDDGEN11pmb5H7E=;
 b=IQEZcuMWGe5byTcvzl7lrjSFgL6niWeKjKN54AcZ26y1XbK/4QRtRu9PoDrGJpp5w3pzMJTmJ
 38hjxanzCu2AgT4hQvKzfBhSITBT7sCQUxwn7zMuOpZqf+U24gENLW5
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

ov5693_mode_configure() is only called on power-on, from
ov5693_sensor_init(). If the sensor stays powered between two streams
with different formats, for instance during the runtime PM autosuspend
delay or with runtime PM disabled, the registers for the second format
are never written and the sensor keeps streaming the first one.

Do the software reset and write the global registers and the mode in
s_stream(1), under the driver lock and before the control handler setup,
as most sensor drivers do. The format and crop can no longer change at
that point and the sensor is always powered. Runtime resume now only
powers the sensor up, and ov5693_sensor_init() goes away along with its
explicit stream off: the sensor comes out of reset in standby.

Fixes: 89aef879cb53 ("media: i2c: Add support for ov5693 sensor")
Link: https://github.com/linux-surface/kernel/pull/181
Suggested-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov5693.c | 73 +++++++++++++++-------------------------------
 1 file changed, 23 insertions(+), 50 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index fe9018f30..cf5acbe5e 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -653,33 +653,6 @@ static int ov5693_sw_reset(struct ov5693_device *ov5693)
 	return ret;
 }
 
-static int ov5693_sensor_init(struct ov5693_device *ov5693)
-{
-	int ret;
-
-	ret = ov5693_sw_reset(ov5693);
-	if (ret)
-		return dev_err_probe(ov5693->dev, ret,
-				     "software reset error\n");
-
-	ret = cci_multi_reg_write(ov5693->regmap, ov5693_global_regs,
-				  ARRAY_SIZE(ov5693_global_regs), NULL);
-	if (ret)
-		return dev_err_probe(ov5693->dev, ret,
-				     "global settings error\n");
-
-	ret = ov5693_mode_configure(ov5693);
-	if (ret)
-		return dev_err_probe(ov5693->dev, ret,
-				     "mode configure error\n");
-
-	ret = ov5693_enable_streaming(ov5693, false);
-	if (ret)
-		dev_err(ov5693->dev, "stop streaming error\n");
-
-	return ret;
-}
-
 static void ov5693_sensor_powerdown(struct ov5693_device *ov5693)
 {
 	gpiod_set_value_cansleep(ov5693->reset, 1);
@@ -735,27 +708,8 @@ static int __maybe_unused ov5693_sensor_resume(struct device *dev)
 {
 	struct v4l2_subdev *sd = dev_get_drvdata(dev);
 	struct ov5693_device *ov5693 = to_ov5693_sensor(sd);
-	int ret;
-
-	mutex_lock(&ov5693->lock);
-
-	ret = ov5693_sensor_powerup(ov5693);
-	if (ret)
-		goto out_unlock;
-
-	ret = ov5693_sensor_init(ov5693);
-	if (ret) {
-		dev_err(dev, "ov5693 sensor init failure\n");
-		goto err_power;
-	}
-
-	goto out_unlock;
 
-err_power:
-	ov5693_sensor_powerdown(ov5693);
-out_unlock:
-	mutex_unlock(&ov5693->lock);
-	return ret;
+	return ov5693_sensor_powerup(ov5693);
 }
 
 static int ov5693_detect(struct ov5693_device *ov5693)
@@ -1005,12 +959,29 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
 			return ret;
 
 		mutex_lock(&ov5693->lock);
-		ret = __v4l2_ctrl_handler_setup(&ov5693->ctrls.handler);
+		ret = ov5693_sw_reset(ov5693);
 		if (ret) {
-			mutex_unlock(&ov5693->lock);
-			goto err_power_down;
+			dev_err(ov5693->dev, "software reset error\n");
+			goto err_unlock;
 		}
 
+		ret = cci_multi_reg_write(ov5693->regmap, ov5693_global_regs,
+					  ARRAY_SIZE(ov5693_global_regs), NULL);
+		if (ret) {
+			dev_err(ov5693->dev, "global settings error\n");
+			goto err_unlock;
+		}
+
+		ret = ov5693_mode_configure(ov5693);
+		if (ret) {
+			dev_err(ov5693->dev, "mode configure error\n");
+			goto err_unlock;
+		}
+
+		ret = __v4l2_ctrl_handler_setup(&ov5693->ctrls.handler);
+		if (ret)
+			goto err_unlock;
+
 		ret = ov5693_enable_streaming(ov5693, true);
 		mutex_unlock(&ov5693->lock);
 	} else {
@@ -1025,6 +996,8 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
 		pm_runtime_put(ov5693->dev);
 
 	return 0;
+err_unlock:
+	mutex_unlock(&ov5693->lock);
 err_power_down:
 	pm_runtime_put_noidle(ov5693->dev);
 	return ret;

-- 
2.56.1

