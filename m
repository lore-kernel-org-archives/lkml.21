Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823656;
	b=emPlLhDELecKxwwFUpBdofN8UvR9abMsnHiP1DAHGCsuNcwHCFS5bA/YTD9TUc4miQZo
	 XdEhOhRm+qtf8iNTksHtPXVOh3nZ6iC/4gaeXUcMphSmJoOvACcNHcGQPxpCBSiVmGLjj
	 lvUmPdDwHdSXW6mcdVv2ZQVkL6zxMStnLtoDkvvct4kQ25BcFXoJMe0LOrz7XMINXzQF4
	 yy6iMG5LmrBm/H6YQ4g4JUtfF0TbBD1yAoY+nSXzA03MWn4ownYHtDtQ6Ts8pQGJsIcn0
	 7I0NSAcVlXcbYZbDcNzjQV+M5cpxYmeJaZiqHs5KwFNH6mcTectXUFg5593NTJcFclg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
	b=oXKj7syft0Tp7B4v4GrYc7nQLugzlNucWt5f1sRSYJijHf/6EWV216iZTBbFg9oxKQ39
	 ZfFvfQhFKN3/h2BXI66nVvlpFYalHUl2I9zHUFdFUS6iormriEoo4o349+7ipiW40Noq2
	 urOrtdyj0W/nzY6TGvvXXjfhmGPhXpKUqdUsCxh3E8YgAvNlASvoy8vA8fw2TRPWx01bK
	 Yy76Q62MImcyPn2VhW5ge4fSPFp/4F/aP2cq83Sm2SFDWsVMpt6vZ+BBQ8o6zWxUyV5LN
	 vINVJyVoN5DBtRedzDXQWeE6nZLPzZtbs53VZJaSYo9jT9XaxnWON/sCxZsqEni1oIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1RQQd5v;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6CC606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1RQQd5v
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so2096355eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823656; x=1797428456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
        b=H1RQQd5vTpKs+xwBFcrZ2q9i5pgfxerrJUXGG6hJxRWM5weATAPMuNCFyxEKShvXfo
         1+0ajc49M74yXfeXtVF8mrSEmmKCJrfHD+k3iU17oA+VyUCp/RPESiQaCiZljczv5uvQ
         bt0A3sAr7BdMW8lJbzHjX2fNKSfIxHk6+OrfHN8IaNQ94i6e9zNiBVXJoGuOKytJVOAO
         BUJAxAzNh/KOb5tMTlzhKDZRrDcgRtPgj5jNMWidVETvb5H/La+zBvGfolA3OoLAobkQ
         o6FJEUAQlHmBuuTAJbGuZHmOgIJMbH5mLdcbLMftfvn2fdbv+96ZCeaF/wWo4cM7D+P8
         uRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823656; x=1797428456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
        b=yuSGLX6m17ANzrbSBq7G02gh8eJmqkId4ES7tzNWC/YZpFkTX3s8Uor6HmbhJKA2if
         W5MWu6sAa4nCC3UYpJM4i55OSKe9VyrZczFjTr0lQK82j99WtxcZgGhrmm37dNKYRl26
         cZB7SbnFjrywgwR2nCh/eDZUCiomktQoxUrbkpEkjcw5CRDcgaSRD668+iDBnpzaMrXM
         aL/zuzu9DQRFWV9epiexhN52vfLr1o0YFpJNySOsQzHE+T1TiFimmchr14jzvz+AHlFh
         KFR284gCQpIUAY90S2/bBfyJ0KXwUL6V/67jaSq8cp2RLdyNCFQhw7ekT0POHS17YxEA
         TUxA==
X-Forwarded-Encrypted: i=1; AL+hErHVyD7aT32VbBwrV6e0gBIFXW2V6j2/0PyFk/HiZVrzC+GfizymPGJU+Ei2RN1m54jc9mhloeE7CIhsl3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOpqzk5SJxstvC0ZGAMoYYGYlfDD78C3qgJI/zBna7pCdRJS/o
	eOyEB/f9J78T4ZinCG6u8J/8oVDPMOvWygfVi42/caAVaC9gGNwji0KQ
X-Gm-Gg: AZFdTZcK0uH6HLcB1dPnzP7LiuQtbeLByUuGcEOhJDRPX/5t+lz8vftx9+nCISsksSN
	C+QC0ZqTDPwLzerL6RmNqh7KXCLF6il9BHs6Au/ZKXJfprqDdeGLvPMUPdCTejD+kai+GBhmVib
	0HfGEoOYScqxxZBHNaTrfcAq/vQ7RYOqJx+8tQ65Zl0QSjENEU+VvomE3cyA8nbMKa2iyv3Fmgr
	AX2Lq6vwswRgX7+yta+w9qHzJFUBJgxlHd81ISobQbOsgGD1NGHHBlZgCA0kiEz6jKUovF1T+Jm
	iuTkkDIag/ZQtomRkgK+2rUIsPd0ii4AnJE1J4tfi8WLLADUNVXruZyB5E9NubwB8EMD6BvSSVH
	0e2ol0SECiXISMBy8Wcs8Svz5CBoPHEKpKQIEqHJQq06X57ceGGWizjokxbal1oIWxm/wITpf1M
	U1DR3VEz+uDGKG7AMg+xXwTcvQILnZ1KKhqRkouqXxC5C4Ml96P4aD157eweyENAUbbQmuvdLZh
	3EN5IOA4rvM5teXyQhmlHL36QxtI7Fe5HhobU5t7ZNICbaqNRNGGo3NEY5olS8bhDEsJuNmACxL
	G88awDbDpEQe+1CfXmHWz0BKeaqFxKRPnmrNM/4r9FBSTjrCH8jOD7kQglghmzesK4UDRX9eBre
	T7EtgLgA4UhTLAH4ZslmJ/XUKNZpLAhGtC4IN3gYx4VviM/QZt7jMAbB1dvFF9mDVROzXEdoB5P
	/0
X-Received: by 2002:a05:693c:87cc:20b0:369:21a:dcca with SMTP id 5a478bee46e88-389bc319597mr2404435eec.10.1796823655681;
        Wed, 09 Dec 2026 05:40:55 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.40.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:40:55 -0800 (PST)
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
Subject: [PATCH v3 1/4] ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:40:22 +0700
Message-Id: <20261209134025.1269-2-phucduc.bui@gmail.com>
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

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/wm8994.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index 8134be7277f6..77bff17147c2 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4738,20 +4738,13 @@ static int wm8994_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return ret;
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 	pm_runtime_idle(&pdev->dev);
 
-	ret = devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
-			wm8994_dai, ARRAY_SIZE(wm8994_dai));
-	if (ret < 0)
-		pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void wm8994_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
+					       wm8994_dai, ARRAY_SIZE(wm8994_dai));
 }
 
 static int wm8994_suspend(struct device *dev)
@@ -4789,7 +4782,6 @@ static struct platform_driver wm8994_codec_driver = {
 		.pm = pm_ptr(&wm8994_pm_ops),
 	},
 	.probe = wm8994_probe,
-	.remove = wm8994_remove,
 };
 
 module_platform_driver(wm8994_codec_driver);
-- 
2.43.0

