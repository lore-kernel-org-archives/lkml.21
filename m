Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643626;
	b=MaRXhadgYoqcuJdnH9WCXflJWuAaaSd6IaL5HO07E19TZ19JbCE+CbnF+wItUhFLpzhn
	 XafbtxW4SaKdugssfYG/4xwFILs09+bEHYBpUJY5afLtJ9GYKvZ6YE+5b/W9ExhZpZAyy
	 ZvRHWEj/xNKNtI8fQQnzplUkNH8G5vX7N1btZb/EbL7V9J1U+RLTjGRUIozmBK9gsgH9Y
	 wKGQRNPtnCx/idoXax6sUGIgoIaRwCHdsfbHJ+FEMHm1auRQ8mpNYVoBfXyqsv+H8/uJz
	 ZzliCPizTeL5XETlAL/ZMiNei5aUrogSqD2z9liBVO1OKwd/TprN2cOtPt5/WiejRJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y3n31ktiECMeVBgWtv+bT6PAnn8Gq3qwx8OOWp2D+sE=;
	b=zyC5TJQYWhYk05CwhXd4oSwhJASfFXCAsJ6ptmhhvGeAHofy06fJuQlGi04ax5elgXY9
	 YhIIBeGzhwBPOLM6jvrzQB0bRKWRssv2keDIR5xQ91KbjP2oxGfMqCtVp2C0JZaoua6hj
	 nqTtDtNEYT5+5hC0QrF8h/LwwAd7dEcyP0teo0B0IFAZ4tvK58WEsvCHs+3SCB/qlxlBw
	 m36tArRGmmCikoQKX42F1YYNx/L1iWrwmL+ur89KVsxZ4tXxsnMR4MhWq4qrg95WecuFr
	 k/77s1F7k+2o64cbX2EXV/fqG/OuCFG/lypumWX+zp+G98mi8kqt1oz2SGQmmHeLdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2wxuyy5;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAEF606A6A3
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAEF606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2wxuyy5
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so2191154a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643625; x=1797248425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3n31ktiECMeVBgWtv+bT6PAnn8Gq3qwx8OOWp2D+sE=;
        b=X2wxuyy5RxjL/mfw77S1atLuwa8P1ma5mq13s04rKTz4tlbFHkqUdzd07na2Mj6UF3
         CHs5s1XMJopcf2gsBEGwQI28B5DNSjo80rUNhiZzkn3Qod5SV0nl6966FOgVBiLrhqBw
         DgDfFFe7GHmNfMNWob0QSTCCyMvyFz4wQ+YDg1IUWTAlhy6JEGbBRFDDjaT6sQmS1dbN
         szE4jJdTJhwxoiDrSiI46natDeSUIhtSSG/4q/WUxg7XdJW4tg+GzTqZF8nIeMZDrSN0
         ObF7z+6mHLBBcyMUD4czSr9eCbCAHK0wD0o15+bsECN5BoXpLlk+vUObnaJn5ElQ043S
         lqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643625; x=1797248425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y3n31ktiECMeVBgWtv+bT6PAnn8Gq3qwx8OOWp2D+sE=;
        b=G3P7oSMHrYt8drS8t5EkSk5CQ7yWeT0vw5zlth3d5DOhUXXxm5sIflm7yNQX9++Wsa
         jaR/Yx8HsBzLVZvFI67/a4N1Bn/BH1f9pWW3MIOeRiXpQyKSINOk7jc3fBpzVOVbPN78
         JhnILvVwEn8fbZL5GPzor6vp37XRY9Utrmm4VOgNbZt1cuQKgNDOd6kWduB0ovCxvkEA
         TSCY4XM/u4SmA0mWtvqcBSVWoR63BFPNAktr5djDisVFjnfqQB/GNK/VRHJzZKj/70BN
         5z3n4k8FMw5fdRxWnrSHlY+iZAxpp6PeZSlXDIwdNR9SQXotzwTCEYIoTYl9Mbe1cuE5
         Qq0Q==
X-Forwarded-Encrypted: i=1; AL+hErGvYkocUEpkONdpBbs2pCM8jJjRYGWph6qzm4a906NGU44yIXBlD6ZFcUlyGgLU1Uy5ZM5Q0MmcNXiFlbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMZB+hvYigCQSKwNHn+se+9dK7u1e17bojnq+8A5AwGzTm+uCE
	wq7O+XvUaecM4anFWDmABt73LLXUI72cypc889W1bmXeHa4JWOHISrOq
X-Gm-Gg: AZFdTZfJl55nT72b1Knk+jr5A3icvOQ2N2JkJUp6UGQ8CZYGGp93N2Uq5L3G/+rCQB+
	649Em9tkoFgdENGjOQ7gPKVnkvdKc3PRpdcqNs5kYAzt4wQbF+0jFZJTYnbalKJUx9rCpJNWs8l
	IDFawNmMTmZbI6QMAB75uqndD2R4YhTz97QyDiqSIsB/TqLNLCOx/R7jX7eJ5CbFuHhh+HuGwvp
	hrX1EJapj4fT3eaXptKnYGVgG9ZKUGQvAWh0SoWDBreluqb90wxl9/eOFhsZjgpLnp4XVgmM9Xg
	13N1YW21Sfci0gr5d4/3c5f/E1JSB0snuxp/vH5zy3rs5LpxLrxZptwfX6kac0ebn/zz7onfdfu
	wrVV69EM8HPmNakDi11psTSBUfyOyz63tY4uEiE+hnyYVMQw8xww65rsviF8v4CBgVNYXpAWCH/
	oom7Zh7U27PHslEupM5cBHuWLXWb+PvTx0uUhd0F64l4eAJjcwFiBBmGWRmQR1AMaHQbMI4VvSi
	ZIegjM2JWtX7PE7ie+0FDOlc1UoZG+2TeVa4lSaS/IXr2KF50X4vIpYe5FsydUqQx/STKfL6BNH
	JO2zSHfpxp94y96FWHbUf8JkKYRAGyY9B0GOAJDcpREdORsr3qmWZrnmMrtWgNgxGjnmI/2BwDU
	dSXOPNvlhxqZVgOD+g719Dw8adVe9ZBxCMKS05vIFlu7J
X-Received: by 2002:a17:90b:3ccf:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b5e0697cf5mr5974176a91.39.1796643624900;
        Mon, 07 Dec 2026 03:40:24 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:24 -0800 (PST)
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
Subject: [PATCH 4/5] ASoC: codecs: da7213: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:25 +0700
Message-ID: <20261207113926.491450-5-phucduc.bui@gmail.com>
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
 sound/soc/codecs/da7213.c | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
index 53ed58ca9ab2..fe4f35bcffa9 100644
--- a/sound/soc/codecs/da7213.c
+++ b/sound/soc/codecs/da7213.c
@@ -2235,21 +2235,12 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
 	pm_runtime_set_autosuspend_delay(&i2c->dev, 100);
 	pm_runtime_use_autosuspend(&i2c->dev);
 	pm_runtime_set_active(&i2c->dev);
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
@@ -2271,7 +2262,6 @@ static struct i2c_driver da7213_i2c_driver = {
 		.pm = pm_ptr(&da7213_pm),
 	},
 	.probe		= da7213_i2c_probe,
-	.remove		= da7213_i2c_remove,
 	.id_table	= da7213_i2c_id,
 };
 
-- 
2.43.0

