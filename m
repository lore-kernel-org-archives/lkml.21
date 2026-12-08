Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728444;
	b=mGwfXtCp3o1rn+VAPbWXtHqf2UlrXDUxeLdpvn/1g82OkEnk/vKS2F6PG3p14++yenKT
	 zeoDppQeThXOKISRpMR8b7gZVLSj4C/f3qWFMxJIY5QnX6gkTorJ0HDgBmcnuvWvZA/tc
	 p5m3iWQnjV+Foen2AEZuWMdYnrwvM0cbYWClhpThHI6YV8j5ZRLYcTvkjIvOzxI9anoTy
	 xaTlIBicFWmaZCJjbZNqVT1J+NNC89rHH1ZqxMFhgMEPJq5c3/iRhxGfBMcibe3YVNVjL
	 w0IWU7G+JUb0ZmG5anZZ9Gn0FUxHk61DE7MPYsLcLm2rLCP4zpFzOhyWxnCihC+eZ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
	b=Pb1eWCVfhTZ1vGelIBnopjYbdsRUbLkBddCsa3/VwLBwiX7SICiVya4jVPeDPUL/O2Lj
	 hLlUecur/dQfjuYdgWkp8jzPKUIdVPzxxQqut7tyP3Mj/y3oYJUGnDVXh5QHMxI+im/1Y
	 AZJCtc5CLPpz4BZCTOajMDG17kw8lX3/u43AOu0bA3Ex2WtdaPazqxW9SJq8SC+0vWWee
	 o7+58FnvUFPYvaqx9pwuAfZX8CwQc9rEtjweYexBWRAruP6sgz4nmWKCUtpH11S7LZifV
	 8ee4mrPvZWa+H3CBoSrlD93Xp5qgwtjTmvsoNOIW4578sJinenYgK9EnGLEZcq8ShqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmaVMV1g;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0A8606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmaVMV1g
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1033352b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728443; x=1797333243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=BmaVMV1go9TW2DOXdYdbfmsBDlqwF9iKBeexeuijZbSQ2lksreau7r0UCr3A7MYU6F
         3edSJBZRbQl/PxjClp6+WM4MGqAA6Uotq79tJJ58Rfp21Hml0EihPdGLIO9biTuuQWu+
         J1Yl56a0+ySivJqIHNoMec67HbF0eHEOf3qbhyT1bgjnNmUg0G79nPMUerUVGbvVhalu
         hLBCu06yTMjCl5qWOfIGpB4iNiMzrJ5fea7sNkqmJJhkR2aJ2cuHsFmL86lu3RrnmdHv
         v0eOwbtUJjIvxtU4zYgBWpjJJloEayABBVZoYrwODiDt7/z9MSQ2j2mcIsfqSOc8VHGl
         CSCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728443; x=1797333243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=tLFIggyUuZ5HBL1iH0Ne7IOuk5C+1l7f277z5GZfCe261Dyu4dkfnJ/QSRD8Yke97+
         yxjsrLO9H97XQXCav7fsJjswEcWny+Fligycx/a2kpcVvY3CN2kxVcxgry1Ef8G7Rxzf
         TA25JNQ0CSVgJxjMoTX6R9zjHhWUDXXEZFA7+zabugPVsxOQKxXlmUEZsBFL6UamFZpx
         BoMktIc+etEBn9B5wtdrFIjj2VtKa93/ERqjRR4dZClhdmGVRqfyD00wUhj9ckZlPb9w
         o74vmUkeiCVjP+OvJb9sSECqMyod9AtgV9kooc7WXzu6iauounUMI15TtwMQNWb4Eoxp
         Ve0A==
X-Forwarded-Encrypted: i=1; AL+hErFn3Shf2B9bmiFRp+5UOtNR0rdaCWWfPHwH6e5WB3YjWBgLz+wqJMFSXupcD4n1xBPqMqDIUhNpvKZQ0n0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmEViLZ0RLvVDbRKdVKlW/2XpW2S3QMop0JSa8fw8LKEpF4Bqn
	BEjxNvIT1qSL3lF8DQTd3UDkM/4nI1GEAen0MGzQOUHxrUquZ9uTu9Jw
X-Gm-Gg: AZFdTZcnhgUrLZlJ8OUObHY6GEHPM6VY6Wv9neMoPLkik8lG+5Pz5pRMM6s0k74nEur
	1ZrzM29nAdWT7R5zaZ8r6SrYTSimXazD0hRyASSmhh6fdBMjxA4SzInHcxQ7iSNaCT8RXcFsURc
	TqvPPUnRCwHajp4JjospSph+ufMHhNdQQdfArT6D0n+t5R6arfXqQQJITp72e0YT3GSxPoAtadm
	hgcDaBym5wb0Z7tfqmUJgNXxjiCDyGKsYks5vJ+PGfPDOqWm+3LsEM8KFXlSGr1HVaFjda3Y4KT
	dSvZiGdByk8Drh8AC/5UI5eXCacG/cckk9HYHbQaUc6i6FKOFkJMiju+beAnTn+0EdigkI2v8T2
	sluC8bsojEFudGK4UosKG+hKI6kiEEyfOFS/Oq8nwrqZp9Rk/lbdNm0+8IowRQ2vZwxNaFNxXxY
	xH/0/ZWCeLLBHo/VZO4ByhBDe1rzrHib1noEzSrxS98L9xRPhA2pg2S2bkZ4jslmON7dizPjiuH
	kpCR0qjq2rqFtAzLtinngcuo4M+Hxp7H98McpUt12CTGRXbe6E8SQa/FCCNJYyvaFpIem5CoTIO
	Az52PEWz1354MWDPXF6YNXIwQ1CdZE8H0+zVd/fQmRXAxeR8elFVULslvPcKo3aT2tsTxE9rqBx
	60mIeQ/wI+tWUQG4po68G91VYAOWM11zdv/rw7kHBH5FOAvOUSzcz176z92B5cVZ+MA==
X-Received: by 2002:a17:90b:2882:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b5e0699432mr11851274a91.46.1796728443613;
        Tue, 08 Dec 2026 03:14:03 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:03 -0800 (PST)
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
Subject: [PATCH v2 4/4] ASoC: codecs: rt5670: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:15 +0700
Message-ID: <20261208111315.58981-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111315.58981-1-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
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

