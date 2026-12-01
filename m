Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118297;
	b=uXIuFVF5vpQwrEowzQ+suyTI7E9JBzGu23q3f67HwWCYX3G/fTTHm36bO2n0kYmi365B
	 l4aUJPFWyYKh62JUqrvPWirpAnSvZx/A/MEWbCMUjhHXi9DUUpEOjWD5S9F05Vi58567v
	 BSFfOXDlj4lwBKhPtrZAKlp1/y1C+VMd0aUdiJFj1jVEaNAC4W+a/9hzMQb9Hw2UbRAPI
	 N4tJi96uzwX3hzohf6+ImvLQBzhb+Dn6zLfShLAmM3MpzJywwAlY5U8/Lv+7IShcG5Yge
	 a8zODmR3usn3SVRDkEz9bLTY3qcMGAJU9W3P8d39vFZaK0VO294jdRx/2pa0t8mFyfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=;
	b=zG7K3ro9TDf+jJnVCJqgc5NGs4BdAiu1a/3e2qhJ7f670PBXN38ZicvymAw3y8BESuFG
	 ZzR+A3/BaysUypk+olShFdD69uH5Y27hxX1mnRAoHapjRboSul9yT0y106yvKhY8H9lZ7
	 cxjul1FdJy3/RZ3MBJDLa6YeCo4CE0VbaWjoIiXQVzAL4xbg5G3Ke3mpMg+dqMTs8/JMa
	 lMxIAfyxsy1HMX2ch78/Oa9VpRQtMZA7/7ercmAhTvbJ2Z+aBdHuqDb456wxCe5tkjvTH
	 +RMi8yt7v6feroLFW1bBksh9PGk9zQLlHpBGo1Lfsqsl3uLOZsipFnu3xVYDi0G49zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6udD6ql;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35E9606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35E9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6udD6ql
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso4714324a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118296; x=1796723096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=;
        b=G6udD6qlQXF085BMMjOIl/KrB3nsKBJpcEsVgCeS8G8nzy4ur+pWrMDKxnoR1RWMky
         PSfQ/5gnBbzAC6G4yEvYGg8kdqBkSmuyyIUiyhprUHeBRZJS3SdGczZQ5QDZmsOYbiug
         JtqxQ1ludaXsM8szucN1L0iFM/mIO9UP0eFaG+YPjT8QtSotQGDfM5yRaZmKnne8BvbM
         ZPMXCcJXjc7foe9Ny4+bOzuXr8trpdB7CclC4r4pTV5YsZN9Qr7SdWaEhF4JMRzqenDP
         9z73bLNWQR8hFVl7PQbZXuO7wY4JjP4Ejzo/QpJwpl33OPa0hhD/0ig3hfyQDs/Pps9f
         xhIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118296; x=1796723096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=;
        b=DHl1jGJYe+LT0am337U4XG6/lwy4v2fyDSUtMd4MDknQ2PQDCz0qDffyy7cZKa9h4N
         CjdtSiNAjxXc7XxSgadl1rpZA3mcKH07ET2r0f0h9Pl4mt6rkXrc0GIpe8wfbzmkuGBK
         IcDjFMAOfwUIh+n6HKC4XZd2fKUlJWYwKnChRNNvz0aqZ97HUluaNSgT+3DQrKf6gyJZ
         zWn9YwkS/Mbs5BFx8ZEYuQrlAKTr2EGFRg/1AwlM41nuSFCnflu7SYZG6AdQ7x+RmzSl
         n1QfGuqzl120keo1hJoi/48H1XaY4m2gOXYKSMVVVa1TRrK528XqDqVx0cvpk+XFct60
         a55A==
X-Forwarded-Encrypted: i=1; AL+hErFyRncn9iELjpA4p8gu9lPTl1w6DzOGw8em9U2XYaHxKdxb9CP5gA+6Fs9SYPy3s/vthLHqaHt1pJe8Cqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zE04x77sv484cQqolMRuDDl0Q+r1Ad/eKl/1VowA1actkVrUV
	w71JiGjFcv3qRhL6sO4dBqXUHMoJNdbpUXNVckc4REKkQoyu2SB/xU1j
X-Gm-Gg: AZFdTZebLKxNdG4qgR/zDKYWUE1Co4F6AFqCofqrbqDqKPDFMCy4pniNFMU8N147C8q
	mefLpx9gcMPdw2OrWA+H0wtvD85buXAifqA56DqAxEsg927wXBwx6uaM0L9n14i7ZiWCDq9bylZ
	0/thB+cENsx87gtlDIFqgUV1Ue8L/MR6T1XSoUSDV0Q5u/NTHY0KquL3ncKvgjrd/44on1rAMDT
	nl2uD4a9A7DrfgLLIHW5N9NU7tHGpvyzPDcINt5i3v2MC5sWSORvezcP9eeDkB+GELBcL8GB2zE
	4P+OR/XJue0lx0B/0/epgw5BsZ3VOpG8ALQTqJlkAK2bcTVGiGvcb9iqDuNBi0dwz2mfOWJgniD
	WeMbKwQUPQlcSfi9jFlq7g39gXPNzKAsOcSogdv7JbwzEE4EFIH1PdcEA77EmTSsBawsEJvOOiE
	ZPNdW/W8P+iNIprCaFzTmi9mvre8TlYZAo34qVe1OtOfFy+ERznS3ek/ZWDa0A5O0avy+rnPEXo
	hMxARNME3CALdXnGoOrkmHpVL/s97joJS5dCuqJzexJmN8NvD9H4aqJaTF/kd9HiesXCLL9v8RS
	ut/xk7T9Tpka0POyKpxFU5BTMH5WiIcbgmC5ozAp84c9Hftfhe84Q77B6HvMxbE6oEslUthZrsv
	h2map6dlhhqlyV9Dsii/9A4jOYlfHSBTmgnqll7e1V6kazfnhrgZOtOR1XkUDHTPa3A==
X-Received: by 2002:a17:90b:390f:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b41c9aeaa6mr38082469a91.63.1796118296016;
        Tue, 01 Dec 2026 01:44:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:55 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/2] ASoC: stm32: spdifrx: Enable clock before setting substream
Date: Tue,  1 Dec 2026 16:43:43 +0700
Message-ID: <20261201094343.26675-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201094343.26675-1-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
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

Enable the clock before assigning the substream to avoid leaving
a stale substream pointer if clock enabling fails.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/stm/stm32_spdifrx.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index 467c3c583a00..f594634c07c4 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -747,14 +747,16 @@ static int stm32_spdifrx_startup(struct snd_pcm_substream *substream,
 	struct stm32_spdifrx_data *spdifrx = snd_soc_dai_get_drvdata(cpu_dai);
 	int ret;
 
+	ret = clk_prepare_enable(spdifrx->kclk);
+	if (ret) {
+		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
+		return ret;
+	}
+
 	scoped_guard(spinlock_irqsave, &spdifrx->irq_lock)
 		spdifrx->substream = substream;
 
-	ret = clk_prepare_enable(spdifrx->kclk);
-	if (ret)
-		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
-
-	return ret;
+	return 0;
 }
 
 static int stm32_spdifrx_hw_params(struct snd_pcm_substream *substream,
-- 
2.43.0

