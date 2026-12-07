Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643610;
	b=Ngz3RItOIfeVS4nL31BoXy62OYHtTCImy3g3H4epcV2ptk1FR4WH7Gg4A2GTFIB29fId
	 oDly57zdmsfQ4QKEJWb7NEz/0vRuiGpPaL9KoS3Smmf80yi90yx97dnz01cA1Dl3/VFMj
	 EmF2HFcTEnI033qpomZk6HSDvtwYDb/sKNAkPHVPlUbVRAVE1h3HJKtUlcx1XeBmiOr96
	 BeU+MezuCAJsBUojQHZZeaweif8vRW2dk5gRCLj8UzJvwgXCC+7fQAaSm5kJciZR/h7oX
	 js0dE52hOyzrrL3XaWFKZkcN+bgV13iI8dJlXVjVxAGoUpFb9re9+7N8tTwehhHsLQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOoktlLbJZTey8+aE7U7wuAd1/iCFYX+e/NBx1xeJ0A=;
	b=vJcAPJVG119F+tVz535rQfQbyt7q3G4ikyEsAjiESe2pT9yb6ZW+UIzaLfmNrjFlfHqU
	 mQfU+DHKKRXR+Gg24aYQIQNJVR1+VqW8y9XWlTrQpkn9PEpeOKjbBYOF/WY/i+6KqEUX5
	 fDPP0FzhRoUJtz8dJ2YfTom/v62bhEjiczIar7dV5MNSHQAnBqh74oJGyBWwOywseQY45
	 Tcd00aMPB+vfchOTIqVVvbrLj+v9iMWmjvEc/zR/iVbp4BNhMEuZgGSQs55NIYnVzhwxS
	 BNzpo4ZvW0vkq4qzRQxS1SVNsdkKyqCCFjQoI7PKQaF2+gu1OFiJ+cftVRc6u7EB8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT9ZBZRq;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6951E606A6A4
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6951E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT9ZBZRq
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1942677a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643610; x=1797248410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOoktlLbJZTey8+aE7U7wuAd1/iCFYX+e/NBx1xeJ0A=;
        b=HT9ZBZRqJPS3cKvRTcv+uVVZijMgPKYARA11nVQY+7LnYjvngavq/0Q8p7UwPuFLDP
         4l66ycPLxyDsOhi8hbLec0txRRFiUm0SMJoN3MS5ehz9dvFXRwgoeKIcTAfPyQPlmZV7
         yi8T6wvjJ2odOjxHozdK1HcGU1uCJcc7VR+RFZIdSSSYRcv1kh4xBk7Z/Vfrx2nZhmkl
         ZT2Mm3xwWujTEjqeXwoxdxUlRC+HogAMijxZTRIEfq2rrchJCn5jupDCrQcf6+smsznR
         cIgWii1nd4ZnqvWSLWKzOOA3aJVn47c8s92ZRypcXfczk5Ee6O7FFVcdAiMgclLwhuqo
         cpoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643610; x=1797248410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOoktlLbJZTey8+aE7U7wuAd1/iCFYX+e/NBx1xeJ0A=;
        b=ohlmiZWLtb2hOygYpLN2oK1XfIXVFGW20Rtv+pf5gj4l3e++IoSCmrq7Ns+cTuGMhy
         mHAIhSubwa43PAowZ1vYKapyr4y6tdkTYEMbg7lJjgnzqKQqSlUH+bVUBMwLrGmdl2tH
         jur3YQeMDd2BTaeGIM7OMJu9MUgk091AvWMQ++n4UYPGr4BQ0Q0vT/Ui4yDtEj5qjKrh
         sncBD4AeTk/fyiuZVJnE8Cb+I6hOsrnHSwYT58r53qGHSw0o5uQmyFkQtSuLK7G2s3HK
         ivYuXgUiIHG9IJtQOt2yr749JnAKaVLm5s9tdTWCy/y67Qym/1s1XoMHkLkNU+MLXL4c
         ErPA==
X-Forwarded-Encrypted: i=1; AL+hErFIlsCqVCzfv4z7vdKzK8Fz9m5v1dIg/CYt86tIhN3BVaYskqAwXtU5gjkI6u3HrEFV2ZeV2dRtgvx7u+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA99FnueCsvNxRzAUpy8UeCcSRDxIzYaetwzzKNoJDRsda+cbn
	xdjJMhsmEQNjmSBWvewuZgJyQPPGsLFjzU/yHSHR4yeaHj/gjHcYqkYu
X-Gm-Gg: AZFdTZcDRmFKPgZqknw912DJ1BN/e3B8/XcX7fb5hezNei+ouaI3uO7ht5VtQns6CHB
	MsdpF9M8TvkZMgpTM3tKh6JcJGRWc6zisX+qRcTmcV82A1SmzOKTajirpOXGf3Ts1qUG1+/XN2o
	lqVTtpExTr/RxgG1NCSTCk7TxDX0ZAIgEuAErCgsF3QbNEftKqiP46clDvkf+I01/mqGruY6iNK
	HMQetOhT7qfyA6XGO7UVNN3hJUrt35GmfcEzii90e+2LmtHRQTW9aAvokpwmkfzJITp7uiNlQTu
	Rxoy3PEjvi8xK6InkkIH2ECVsHWmV8Vr5oOWrhEW6t4SJ0b9ZR+lMrx7fwjwCs+nW77YDjPEowY
	hHfVQnElXVjTr/wmA75Xh0+cLhSdFTsbFeonyZcbWhf+8Pp023wbgbr69lLQExcs1YWvMblkaPJ
	2R+1AvVWdLNSV+gItFjb4K+ZU1QlucaHEP81O2xjpRfymPKth9E0M1AVH1zslR3S56JSJPqQK/O
	YzV6CpxFsqiKvR+EFEfn/woLf+kG5rmwFQJJvYH2y/ZdHCw9z88E4UHZUVHyiNwzKMLJAu9nebA
	5gjyXoZL0J2XLANcJhpPpUOnz+/F087HLL05u7jB/baQqWF5bofSA+Esw+1uegJxxFJPv8G5vfi
	nmzxlCfa/J9hi1Zgd1f+VPr43DWILI5nMggQekQzdDaxm
X-Received: by 2002:a17:90b:2652:b0:3ac:8446:c1b5 with SMTP id 98e67ed59e1d1-3b5e067d7bfmr9909949a91.31.1796643609679;
        Mon, 07 Dec 2026 03:40:09 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:09 -0800 (PST)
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
Subject: [PATCH 2/5] ASoC: codecs: wm8962: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:23 +0700
Message-ID: <20261207113926.491450-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207113926.491450-1-phucduc.bui@gmail.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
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
 sound/soc/codecs/wm8962.c | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
index 1832685aca40..684ddb8b6e2e 100644
--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -3892,13 +3892,15 @@ static int wm8962_i2c_probe(struct i2c_client *i2c)
 		}
 	}
 
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		goto err_enable;
 	pm_request_idle(&i2c->dev);
 
 	ret = devm_snd_soc_register_component(&i2c->dev,
 				     &soc_component_dev_wm8962, &wm8962_dai, 1);
 	if (ret < 0)
-		goto err_pm_runtime;
+		goto err_enable;
 
 	regmap_update_bits(wm8962->regmap, WM8962_ADDITIONAL_CONTROL_4,
 			    WM8962_TEMP_ENA_HP_MASK, 0);
@@ -3912,19 +3914,12 @@ static int wm8962_i2c_probe(struct i2c_client *i2c)
 
 	return 0;
 
-err_pm_runtime:
-	pm_runtime_disable(&i2c->dev);
 err_enable:
 	regulator_bulk_disable(ARRAY_SIZE(wm8962->supplies), wm8962->supplies);
 err:
 	return ret;
 }
 
-static void wm8962_i2c_remove(struct i2c_client *client)
-{
-	pm_runtime_disable(&client->dev);
-}
-
 static int wm8962_runtime_resume(struct device *dev)
 {
 	struct wm8962_priv *wm8962 = dev_get_drvdata(dev);
@@ -4043,7 +4038,6 @@ static struct i2c_driver wm8962_i2c_driver = {
 		.pm = pm_ptr(&wm8962_pm),
 	},
 	.probe =    wm8962_i2c_probe,
-	.remove =   wm8962_i2c_remove,
 	.id_table = wm8962_i2c_id,
 };
 
-- 
2.43.0

