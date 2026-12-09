Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823690;
	b=JfY4wk+6H5xS+rHZfU86GMB8snvAZ4x71mO1dHnE8bo1G+fX+VRRI3sme6iiinIY25BX
	 KukI9CCndIfI+LDFtvSmJTxRBePo+26LxD0Udp+xBkwFnImRRO4Qwuv4nUoJcRV6mFSqW
	 k/tU9asjFYgNuGlznceUjW6vUHa1b6CUtYVzFddAmVW8frSQ5mDVJlAFa46boVnj84Is+
	 GT3o0OO8KzBQkLN8I4RscR9LLyrTFGPe1i+nXk/MFBdEEml40adbx+14Us6sdh+Dhh+FL
	 gKLgqnr83h5TPn/fzjgLy+gfx/lL92DsDcQ8I/DzVKNPKt+5zeVXprRfe4xaEwVON7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
	b=OU41e4vdCEs4DLLzRJdlm8ZJOV8NZ8LqIc5e4rvKP3dGpcRO8Yp4QGCeQbCMMbaqW7rD
	 JZFneEtavuHb9rnCG9h9W700LuOY/HRjGw0ep2+ueMrEQtkEQcBep3pjXCTIs6yOtBvzO
	 dF7Itf0eotvFa/ROeM9Rzjl4Hjs1QlADgF9pvhlFCpI/8/VuOVcK5WskuEdEgaxTeH4AB
	 OpiKsK7/fAMgI244balGfIUh/zX75WmnO+evpqjXht4ao/tfu/0RRb6aH++5a2l1vcqrC
	 BoMsIPqNXCnqElqElFELSEZMSXYBcYQvOdLSTCpnM3iw4undgOPBjo7VQdU+ov7sehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkZtZdFa;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E094606F79D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E094606F79D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkZtZdFa
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so1423757eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823689; x=1797428489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=RkZtZdFaCiuNJdajrAqqRhzEl1CVHYrCK3cTzmasXojsdUKKKOxgRobmSRhwb7FpW5
         1thjcl/BwIzx/trL7v1dMIMtIdi4t0kIrGJrjxzahhY7EpX2PiMJ3w4dZVeMMvElmXKT
         4xKuOm1pQlOCPet+lU6il3Iu2Q6ZlDQTHRgvPeHKST4dJP0chcmasJTDuwsh3FWtbI1P
         LV1OV0eoLY8bIlNtdj6WF2hxlRsej8ahlXux+tXlSeaLPMzA6hUF8Apmt/eat13/uBVB
         Ma2o7y/siOq6t34qSHa3JiEfxtyDjSlgswRk65nY/iH1rqoyMzsF+tc4W4bzbIoR655f
         W/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823689; x=1797428489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=1nScnVNEWMd6o0O3re4b9fl8Xr0H+7CSY7IUPTKnt+BbFuu6/cYabZK+4QbMzJB51Z
         m2X5F9qMH58Asm3CdmJ643RNJzGCi/wUCV0hnt0bKZ9/h/TMThAI9hHOxUPUEvBFAiNB
         KBDxSbq09u9y2YygVzIDUhy88WN5ZoW3mYiSnC6oSdhKwCDeZGZdQue+vEUc+k6lNPxi
         kxFNuCcZEIjnegGi+TlSjw4PYnqE5uOUo9jkhqF0npv+K9QmFTzqIjsfIqUrMX4Bwq5m
         wV9XlMYIntH4SBlLbQRBg+aoNK/Jk6KiHD2l3m5lOfmM+ZMm1iGRglMZdtRIqmacEfPD
         JUCw==
X-Forwarded-Encrypted: i=1; AL+hErEjndApsCc5xUB5Gbpm8OZD0+H83SaszoJu+OdjIrL77kzePryHpTj2XBvDqxuNfWUy3XlKm6J32VKEbYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEAW2xHcwJwPnIoybK24EWMLa5udLr6u7vkgJKaA0c8ki2c8t8
	O3fIOGhRAXqJtnMT1BG/Lm+0H1I2apIYoMuEt/KlyC3gyFiPo8kPlrFb
X-Gm-Gg: AZFdTZd6rMxn982LKQ87tQmp4h6+hasR8WujA1f7mdBNdyqckqzd/bVB2QZyZLJGkYD
	DqTN17YPTTa/3GtI7nU/SZk++R2n0yYAtF/m1i2OK/wr+pUkaBtoN7I145GM4HTuBllTZvfjB41
	y8/KPaZdOz/cobGo0hdmM93JeaL5K1Qz96nuPFvPxlrfdC1HNzVOwZDdE5eXsxPVam7Zt/l4803
	fveX61FIo7v3mSjhcS6WzPnqjsUW6+uGvhNiGGWTX6Lcqkwhmzw6KYTf7k/qb+aK68OAQtUMegq
	YEAftAPioc0oSOtRjF+uY/2KI/EppjlG2nUYf60K3et5iIJU4f3QC4NkEat8R2PnrLb13l/2eyu
	d+y0uK+PxaYRLpGPYKgC5djvdM24Ijp8GGg9MxlcKQ5YqSR1bzX7lTOQiaWtrrMT8Q1GthWSXIr
	F8ghzPDj95DsuA/rQ2kBtnjIw7elhiu1vawZd2gu6qfWM0Gab7ULZf/HSujhCU4g5h1FWG4vfoz
	UAtGb5lUOQOhqTdkOQYr11JUwE8TYyn6+BDiMKCEOtqJ6Hl9lkjQc3afsLxXa/FHq9LV/5dgSIT
	S7O+TgGmcQITgjFygQ9LKztN60guyjJdN72mPqCz9TYTa9EldMavPDU2fpAYnEzNxcM8zMw4Uc8
	X8x2Q1eAXFTy4HnUSE6gSmEl6GaOefWqkrUmepOZ8im9sZ7vsOcdnnVY4RVc5x9DIZBtUq9s6Z+
	6EYljwYlDc0sGzcbccWt8M1A==
X-Received: by 2002:a05:693c:8952:20b0:386:c6dd:261e with SMTP id 5a478bee46e88-389bc38b86emr2333886eec.19.1796823689377;
        Wed, 09 Dec 2026 05:41:29 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.41.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:29 -0800 (PST)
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
Subject: [PATCH v3 4/4] ASoC: codecs: rt5670: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:40:25 +0700
Message-Id: <20261209134025.1269-5-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt5670.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
index c34e7c590c85..98fb43f04a3f 100644
--- a/sound/soc/codecs/rt5670.c
+++ b/sound/soc/codecs/rt5670.c
@@ -3315,25 +3315,13 @@ static int rt5670_i2c_probe(struct i2c_client *i2c)
 
 	}
 
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
 	pm_request_idle(&i2c->dev);
 
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_component_dev_rt5670,
-			rt5670_dai, ARRAY_SIZE(rt5670_dai));
-	if (ret < 0)
-		goto err;
-
-	return 0;
-err:
-	pm_runtime_disable(&i2c->dev);
-
-	return ret;
-}
-
-static void rt5670_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(&i2c->dev, &soc_component_dev_rt5670,
+					       rt5670_dai, ARRAY_SIZE(rt5670_dai));
 }
 
 static struct i2c_driver rt5670_i2c_driver = {
@@ -3342,7 +3330,6 @@ static struct i2c_driver rt5670_i2c_driver = {
 		.acpi_match_table = ACPI_PTR(rt5670_acpi_match),
 	},
 	.probe    = rt5670_i2c_probe,
-	.remove   = rt5670_i2c_remove,
 	.id_table = rt5670_i2c_id,
 };
 
-- 
2.43.0

