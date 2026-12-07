Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643618;
	b=Wb2TQOVryk8Z96VgDqKC8tK4Xh6kPIizzmOs+hoMCNk2CqMaKnYj6l0240oxxuXwXufu
	 eJpvtRCE63fCau6lzLVZirmG0VWJHB3UindccdUq0KjPJKrS41xs9R/TDnNZE7iNknAzD
	 c04uDLqF0dN2Evo1+7GSBVNE271mHdqJwklVJN+n2DXkFr014hkjO4QR8e5RLuLuSB9M1
	 HTMOd2sDxEinyad1FkMokqqTAaIl7I8H8cBkv45StECXZljRF4PcyI6zPeNx0nxfz1XcP
	 0yzhLB5wrJCMSnqy3YjUWbSUzYz+BA1Pn4bHKhAr6qToBTkpmH1i/i6iZEj2HY0GZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
	b=15FURT9fA+nT++Wa1GIBzhhhL3XBPVBfm1YGfRUBTkY06OI4/6FQwpLYJHkBR0O0nvfu
	 D9wg85XXfEs9Nu14MCC1aWxfn63fpEHAukB4MyCJG93+T3rx+aw31oUO+fSYkRm6zRUxV
	 RzhTB071AJR63BuJSQgQ4tVbLGyOYHKSL90TcqSt4yz2dYvjwdly55OwOyiia1wWDZKC8
	 ZTrmOhJA1JrCXiU3qZOuH1n66grUSav+FG4rN6ecEZUQoUqbRmn2rdAYuw/duS5eSnrJ9
	 1hg764sbfCe9YDZ9kRq6vucb9RfqTuOcV5V/2I7rIIwkGc77eRMy/E21OJS5SDI+DpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfNFka+;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44ACC60A2609
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44ACC60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfNFka+
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so1462225a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643617; x=1797248417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=VQfNFka+SeLvRZ0YWik33A+V48u+RUkVpZozFcT2L3LolDXdCPOiTK3/wQx2P87U2V
         PsXBhkYPwUnRFdgfJIjQtdkKxImn68MDvZw7Ia9j+ZgjHd3phoGdegmc1YLHAUTfsgnz
         hfJ0X/H8WOtJ/Mz5XqqwjDTD9225k8IvapzwXfbNipn6BgW8A3OZCrBUWUuEyVys9W6a
         G5gwozysdqKTmX1ueL1SzXIyJUmSivNa1P6lvPfTg26FQKYhdaeSCT2gRWilYhzFe1C9
         ONYevE4dZWtlju7pPGJHRxDuvCxWjYqvdNnNooVIZFZFR5JvcYHO6gsHxLNHSUVhi6tg
         6zxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643617; x=1797248417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=rCzz3X9kYxS67d8kaLUs9c/6ZkJbt72Q/NCHveTUQAxaLQEC1KMnAVkUYvZTbaEirf
         z2Jh3a0Kc+4koJUDDglCthj70o+Jq/HaVVTTUyQKnAs67f4dmQsiOt10gASH1gE+iqRu
         OozYdIgtDkji4g21hGLW7+haNJ8h4eFDqLg9kIqVKxTscraG9J6bBMur5MtI+7tvZmtg
         +8GNNIVGNcoF8kZmfd7GExaFdO8kH+Jvq9NcK0yO+m5HBOk6bdrhr6viMvP9BWvJZbrz
         XLMzH5N4QtdHrP1tW5xsibzv72FkBv5NuIhRPLqy3848N13h7MuQmfPVIWzdE36EQ1f2
         KTVA==
X-Forwarded-Encrypted: i=1; AL+hErE+8cnaBPeMYhqorcD3AZz0StNwxxez2I6KcsejxQq1C9xbMcy2ytU65icRCEXo25zDQUXv3yhWHoxw/ps=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSUX3Aj+5l/yzFrV4Qw2cReyVQ9b6D+VIdYT9aVOBmPbzCQEFy
	X2cuycgr/VDvkpz8vOAmrp/ggtALF4eymFuywxWAT1CviLKVfcMbqTQY
X-Gm-Gg: AZFdTZcx7lR8UmpLLXHMSDrUWZp8mRvaCJ7WHiLGGkWWbFhsQEt/m4J9A2bdGjnSAL/
	X8H7FZ7LcASXkDYx9xfRMdNXHkdqISTLMOOo77+RLY+S5Nn+uLn9wbSr4y4KYP5B2b7OWExPzqI
	1/Ut2iIkScirH9oB0CaOgW++RBbklMAFQRcVol0AuTLPuvUscU7gQ0Wtk7yPUh9B4P4ZVCDC9eW
	qj25H4g9/gw7lHgF9Rz7UA3iht8Ym0Z9yMQkvlDADlJN78PFMNZq0c42ksDcqdOuhBNPcTK37kg
	AyDGagDhpQqpYuB/FlDMeF9RiL2g02O/UmeLlZ+0FMrUWZXZixEbSgb3wMJtpOzobzS2z6hTsis
	KngMzCmvfyUbEeHnVkiUXaDBWr1d6dE9pstxnG/dZUdZVIpin72xeGwOfAWkBMBVedXuUZ13A/b
	5dRw5FcUqP9P/cj63JepHZZy+fzxtIwMX7R9jJ/erAz+b/6eRR14J71dLmyWMJHrOeCwQFvrsjc
	Fa9v8+RbFWuxWwXEZrUsv5JwfJ+TyN4bKeFXfx5JWZ9U+FU4AO/2SJW3TbTMMiF4NJAgQFJNlxI
	zq9XFf/rM0vJGBqMdeCHlnIcw345gqk3hs754PpIPaqY04Ujme/0m+y5CPiw82oB0mwAhgBYpL8
	U2AastcNZMd2W1OlSdTPvQTXQcyEXDdfqcdtqyoD2Iwxk
X-Received: by 2002:a17:90b:4ac5:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b5e0623a77mr8346162a91.14.1796643617490;
        Mon, 07 Dec 2026 03:40:17 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.40.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:17 -0800 (PST)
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
Subject: [PATCH 3/5] ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:24 +0700
Message-ID: <20261207113926.491450-4-phucduc.bui@gmail.com>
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

