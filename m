Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823667;
	b=GJUSldMivoygBt9W0P+FGqI9SRGQI6AUd+mfUsHCEh+kPXvMdh2n+4ycT2QsF9T4m3Fo
	 c2vFsB9smLk4c2ZuxZXZKj/qlEYxqKfDH3pIaaBE8Gn442g5Q1SWA/c1ZgOpa6Ixkm3KQ
	 NoGQXvgyBJdbMJZHoyW+XNCPbgTiIK63mNJFFhWm1PyLp3Lgwvk9dQnVtNy5hFIJbDvaH
	 VJRuNT5Wy0StlqxpDNZr5wTzuNPnGDkhScP6JQTzmZ0xo4Be17Mncd6x+rZyiDABf1mP5
	 6wf32OV/yBIf2bRMwXRcc61Yi6tYuqEpBYWyAIQlTDAsNwGyzfjmzK9Ezn1JiKQI4Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
	b=yX/VLG/EeWx2/rRMx5qzP6tLElmc5+vQxFEFKcQJTnI/Xg0DAl7jVHzIAFSyrLu0KlZF
	 h8RfpMNnsS319Lsl+SwzI+5FKyOcD8cAAEjKNHg+zVKcLTEm3XY6C9fbVFRLO/LXrnLcW
	 6Ghiax/skV0CLCyWkeLlKX5Y7v4zQWd4/QgAIyOx9wyhsPzEfZwHtFyeGjKLeZVtfl3cJ
	 f/NPaNQIHqKtOaJkn2d/5swP7vo2dI+APMtHGnWSm5mTP/h1+gfIiJ16NQcl+H42GR4/k
	 DMfJCbK3gneJ/gFqHGmEjfIqBHFoyvSWc7VrzvuV3W/w/wfhJShJS/y719KeSXtRgrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkbhhlR5;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E9760A3811
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E9760A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkbhhlR5
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389abda70cbso1166593eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823666; x=1797428466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=HkbhhlR570Ij1Fj0K/dyQA/mXdUaFHTJcmnbYm+PfvBKFeWX466YvzoKyMeU1bPjrW
         ZiBQXmmlxv8VKcHD5XRmL8bDYtP71nYf7OSW+5zMQL1AcjDrmnO24NcwxPTlN6NUAbyC
         c7kEyLj1g6D62afr8j79VJad6TLkGP7J88mN5MuuuG/TIfuY2lYk3gSvCr9Bd/vg1n5r
         bUppdNolkKNhK3RbzmW01r6/5wnbvT3Zb1/F4g3Q+wwZZFB13nzdeKNzxg0R2H+Y9580
         jqTY/Up8K1B0CzIcASUS0pTX1KoI/RS9PigbicxcVZMv069UkhfKh7OXiO3Dc6kH8rUv
         jFwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823666; x=1797428466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=ROHbib0XvQ3OMRMpcEGmyNyCH3Zq7Uxbuzygc+9rv0ylMb/Tvqx97pYK53LC8C3sRR
         G1m/djbP9/6rCzEU+r0w2IFaw9q0Xygve5sS82Mcckt+T6F+/EWAGDnipQBtNiZ0ijE7
         S4HsDCnj6Ir9IWZ/N9I37UXO+Znh7vSOya2phD0C3zqd9p7Ivq1dcuixjXudzTji8pj8
         7QI6UvIIt33Zs9eDfMic2rw5p1cgzRS+cJKYhnsT8kY8YYx5HterNPtc77S0QzfAwGE+
         QZ5UVmhPN6xG0MQFk7htZIwFuZ8V/m3qnoN9SlvylIMafCqBR440pyavuop8GFE5aFnL
         lFlA==
X-Forwarded-Encrypted: i=1; AL+hErECAYfDscfl/39YsVSCwjXQbS7SkwSUgk1L0vMp5Tl5qbG8DBnA9uW3az5tC0onByG5HAhObnXYAEvCEto=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUv77SEFEOkzcGwph/3fSfGWZhTQzBHpraVbGdS1DDJdfJb1xg
	P6rnaXTNgif0dkbALLv5XicINBAsXurigw9+S1tX4gRBUOT4BaBRMWiV
X-Gm-Gg: AZFdTZdd2pjHDH+tgbLNmy3YErmxWHwCkhhvBTxoo5AwZ/XZvK4T7Pcgkq68vBL+g5d
	Ea077LFfXhyETGtUo6yYQjhg7qJdiLGz1juOvp8yvjncr0tq0VLmS5C5KDZR3dmjJqVz+bBbRDg
	20zr9yiylP6A1+n0UrDvC6y2606VWr4jh5zk46Qk/6uVwuwva4WB6dbJ8rwkIu3Zn50h5gkyoDD
	x8DT+rFhwPkKWjqfY1rh4Mc4TYU4faUtnLqYG0IAexpuDE4QwArtCTc98sjhVkfKp/HsznhLuQQ
	CwhFlII1XzA9fiub2TZqM9+E5nMw7kP2P4GrMaQaku7F3/TMCYDnXXqe8jkMw30LdM3djDKtDOb
	xN8c5BlhMpmBe6VpjnTwb8TcttY2sDJJaEHYzZDAc+y6+WLhrzupEf/UtNgQVFg+rOCcXRUxWwI
	ps7QExbtP8a6mmOd8g4hTpkvkCjZ6rVE6DTnrQshET+fsIgyq0AC/9bNCbYbvtOCgpWhpayTtze
	iXhv7rvt/w+eFZq60AzzBAxamEDEd4puofGEfsNina5C0QS5nSdJsPLc0iKbR0GcMqHC53GMa1r
	0uzee3TBEbuM1M3DYf3gnc25IkGu6rkyxJxxptPAKkle36TGpKgjL47ltIPAZKVIa9Ysk1w+dBK
	FeEwWBE/CUE+bHeQ2SaLIOx4f7A0e4iTlohli282Sdwj5vWrcgjExRy2HA+7ziAFsdNdIbBV8Nt
	/sjb4hyI8BLJbsNhPrHso81Q==
X-Received: by 2002:a05:7301:908:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389bc63d25fmr2549630eec.33.1796823666155;
        Wed, 09 Dec 2026 05:41:06 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.40.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:05 -0800 (PST)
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
Subject: [PATCH v3 2/4] ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:40:23 +0700
Message-Id: <20261209134025.1269-3-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() instead of pm_runtime_enable() and drop the
now-redundant cx2072x_i2c_remove() callback. Also enable runtime PM
before registering the ASoC component.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/cx2072x.c b/sound/soc/codecs/cx2072x.c
index ee6abe6eddca..0ad205dbcce4 100644
--- a/sound/soc/codecs/cx2072x.c
+++ b/sound/soc/codecs/cx2072x.c
@@ -1672,22 +1672,15 @@ static int cx2072x_i2c_probe(struct i2c_client *i2c)
 
 	dev_info(cx2072x->dev, "codec version: %08x,%08x\n", ven_id, rev_id);
 
-	ret = devm_snd_soc_register_component(cx2072x->dev,
-					      &soc_codec_driver_cx2072x,
-					      soc_codec_cx2072x_dai,
-					      ARRAY_SIZE(soc_codec_cx2072x_dai));
-	if (ret < 0)
-		return ret;
-
 	pm_runtime_use_autosuspend(cx2072x->dev);
-	pm_runtime_enable(cx2072x->dev);
+	ret = devm_pm_runtime_enable(cx2072x->dev);
+	if (ret)
+		return ret;
 
-	return 0;
-}
-
-static void cx2072x_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(cx2072x->dev,
+					       &soc_codec_driver_cx2072x,
+					       soc_codec_cx2072x_dai,
+					       ARRAY_SIZE(soc_codec_cx2072x_dai));
 }
 
 static const struct i2c_device_id cx2072x_i2c_id[] = {
@@ -1717,7 +1710,6 @@ static struct i2c_driver cx2072x_i2c_driver = {
 		.pm = pm_ptr(&cx2072x_runtime_pm),
 	},
 	.probe = cx2072x_i2c_probe,
-	.remove = cx2072x_i2c_remove,
 	.id_table = cx2072x_i2c_id,
 };
 
-- 
2.43.0

