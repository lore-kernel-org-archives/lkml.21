Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643633;
	b=uM0tbXhOs5IHGSmp8AwJLPUzAlG7J1BKS2NLHUWqqOIr8bwOON3VULJuLOO58PIF5FWV
	 xAMZiBn+qpeicx+P430yT4LFjgV9s8nwb4xhrWJK5sdWQjwujNoarQ8FyyqI8T4i4402U
	 CD85iBLuk6PbglDOEqfyTKVaLtd0SjVlVdAGM1JTSwMNjhq59iY0ymW9p8wd1FHI6ExW2
	 g/EPaCCWGwfGsyDyHCvSXdTkfENrDSzDpRaRWay+TSrWpKLhqrF2vS2qKzhlc4PPs2kvB
	 XMuOwGPzsV7ICfAm399WYlagmUlzdb1gfd0BC0cT8uYrkbA3Usk22dTwcEVEYgij0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
	b=5HIfRFs5EqaQAzE0NTcbYUcCJhe+at3MBGp6xZaxQtKlecQ1ocRZx4nJrjIKVwYCdDZ5
	 vLoAwOlfIKow2xdOo7DC3n5TpKOdnNJX4+Ib2pyMemOnaDxsQoTgiBujm9Xu3V6/mIHmH
	 3bvjhhsFAN71tEmh+Ncr8M0GkulK1H2AHiYSNBof5JTK/o0ZmwqByF4IDNB6othbLim7p
	 SURmUsqJdwFYxyzsgBOhOOyZ388Yx52NZGBvQWY+g1aae6lKnGDDorMKRIMoIEPX9SzA6
	 gSUHdTRoidWRgvAIM0b3fNOZtAvbBeJWcl2bO6VbCDP6IQYKfZ38OGjPPrFSvUJTtKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbV3Y3kD;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BC860A262E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BC860A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbV3Y3kD
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2133605a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643632; x=1797248432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=BbV3Y3kDkc4R+pXnfCYCC09MEFdRmyozuSAMxT5WSy+ZUmlTJlQiR9t4LpPhk9FOFe
         SxVBf0SAk25HJ398EwtqesTQDL42cVkrmgYC9TpOYmlBhsv62OvPtaU6D6slnDIgv0GY
         RsBZL2DhRgrks5DXr2AdvJ2PAEup4oWylalyAymNWKbGa8QEfQotiumV+6YdhSobYS7l
         4GS3D+hoI4BVo3KX47NJcllYzfi/YpP5I0W0vmAWuV5dauHxltJmyUqwI0b/h8/Wl/Bb
         L4gU+3kqreM2dkE+irCOgCb2IVBPM3o6XaeI6r4hrX1waADHP68qIytL56XQZ2UtaY0H
         oYUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643632; x=1797248432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=i632X35P/G/Wbz56wb0JKQL72Sc68K+c3r67DQcMmwz+WGmcqF6/lH/eN+gt+1vjKf
         74A5LE3+MsX+gfcTyhIqUk9s9ZsIpfIO77z3oTr+BwYvTCJ1NtgKumIASLWlaOg8xf61
         divvoa4ekrgkQYkkDt3LEJ6eFgRSQ1CEjKcjqKxj9f88zDAxuntKmuCaYHI5Yr+C3vXV
         9XcgYqCc+C4D0yIex1dHr7Vdk8id+FvEOYd8g1RRirrLck4f+uDmt3AyeV5C4v09A9z+
         bkPAMiA6ueb4yUiR3+p0JGDfQT2rAuCd0ws3Qtj1AdmXDdbswwIp01rKdHGFO05/X8I7
         OHbg==
X-Forwarded-Encrypted: i=1; AL+hErFShyWCOYBKDmjOZ5bbR1QZX5fuvr6VR52p8lKiCyI2fieGxr6MAyKmSXuf+vl6gzc3t33Nknso9ga+GXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjxadwd4CWM6GdcDAUv4rsAOYeVmTxCmKH6uC9keaTx3xvV+M/
	wEvirFAvaF9347e9FZ67sMW+PdrkB6P26c6e6j5xNoFb3iVnxszgkqvQ
X-Gm-Gg: AZFdTZd8rXwXCaLWHddbtqbPkcPcisda9rKnQq1N5ZNshtbQJmCQWxhPvx+Rn0nS3sJ
	MnVOQTZgLIJgn4mTPbbofSma3KdnlkTdqUH7LdhIsD1bAx3ush70g9gIXJcafqkqvBGajcgFoGk
	+hDSBxNELdpE4DVuuiGWd7lEZ7JmkXj2sLIx3EwDQBbQBslPq5jK0l9wM0JtZ54vZt7Oc7Of3nG
	ieHjm+amW9zTq6y3qSsW9XtJzWUoiYLDJx5l9nnd5HfYwmSoWzdb16SYvbX4soyyRQYSZDppMRZ
	4OdRn9Teg2bR4Ce9CWI89+tonZZT4MUjXWhXv9lFB0FD1avRreYUcQgk12NHC8seCgc3Wvn22W6
	v6WbSIQy3RLZvoJFCFlpuZ996iiJt2pVfHUWOrpXduqy3da8bCuzsTw47MdLKhyjR5Cy+Ibnp7V
	WPTOcci8ompCpjI3fSL0j2bw/eB+a2017Lesoh2IfDlYfJaRS+gL+yLh7a+ld2xy6FIlHLst4FY
	Ct8YB4VkwkvhGAmtkv4WlLzj9pk74eClgpcFLq0tN1UxiAnOAGhb05eOSRoKHrc/OQEpxJcHypM
	l6tQgiCgngkAP1JLVEWTSefNpp3VifDykYJsbc/dDrxFRzLPNcAb6SGq2AzQbXgzt8DWQZJHxnS
	9MEq5H+HIdRljRrL86RJO5UhYyh3QsyZwBgx/WxJWSYJA
X-Received: by 2002:a17:90b:2c88:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b5e063ec52mr8750349a91.18.1796643632342;
        Mon, 07 Dec 2026 03:40:32 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:32 -0800 (PST)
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
Subject: [PATCH 5/5] ASoC: codecs: rt5670: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:26 +0700
Message-ID: <20261207113926.491450-6-phucduc.bui@gmail.com>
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

