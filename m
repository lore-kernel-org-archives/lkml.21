Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823472;
	b=z4gDFIgzkUUr1riqwLys3XkirNaTTolyd/7ZNorZsGJtuJTYOaGOmht5P2bES/B/5Vxd
	 WAJ88wQjwgIITiObM3/op64q0nj2HpfqOzwzogAfKTuh1H87h7ZSCv9Irf27xnDVbl4Bp
	 0zVtK3gpLxGlZXD8uzB1L/WX1Wtb3TZ1vQqFJbCxrLmBIsZsQ626efj8KbeCNyVFBdiRR
	 34lQKAQFt1aQsaMtNglsE7tpFJ/gRmpFEkG1+NBI0QJS4/CmEgRWf7FwSvePmzQn2kIuU
	 L2RDJNCzRCgZ7EqQnl/4wEqlJPWwn+pc42zHKa6jjzCG0j2Ea4mMACmkTV+dg2cKfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
	b=v856ThRMlw/q0f5WqpsGo0ZfPuPhU3WtZMssnkP+PR2ARoBzS3LzWMpn/HEYUWRI+YUT
	 OREo0cRdFOmHb4+3SFVOxiMaP8Vo0t8tk7FSR8a2rAli+6DJBnEjjlMRhqnCpDLoSY++Z
	 57R3mhq5neTF8c0CncNslfwcxnw8jAdMn/DDIxgxZ8GMc6Mc3FdnlqziItuHbLrO3rU52
	 Kpzpm1S0QXKBqph0GVJy0fFCmBZNKEXDwkqL4L5U/WrDLIvzmAHXOKd2F58S2HxDTX8qb
	 wXM9VQf3tTOBwF20wYXzEhTLp8BU7RLRwhp3IkBcTeP0CKsHUHZnL3CtJWohgAufPLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qg3q0O0c;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC81606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qg3q0O0c
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so1349816eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823471; x=1797428271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=qg3q0O0cIFKHQ4gN/ELBFuYd/e5E5GC0/fSI8uMZqmTKJYOr7EhmjIZ/w8L6gJ1/ju
         TupedQfB4YJeiH4l8RMMnxWt5rOxWvuozJ7wESos6NsJxnQ/1BhwnxYG0Ofc0p0pY9Hs
         QlQOB63NPK1gZQig0l8Md63GKW/NyNyNCgJHN/K9uxLS9wt5s2i9Z1KHXsReOaw4mSnA
         1ckc1GQOA62r0hwOatFyXavMNN4iQ9JV3LDJibHvohxoC9IOD7SWeFv/F0aLYsV12cTj
         VmwwhWxsufZFOVH5r6sz94dhGuxWmNuGXR1bjlMKVSmhBXbXe4wnI7E73K9j6m7kOYgh
         QcDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823471; x=1797428271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=Q7GVn7eFh0R7oVmTb7QUZNUqN95mrzL5aTpR3RxxRn1/YvrqcbEOTJqco5EapWx+Ed
         0YYaO1aa+FEv4Shhk61/9jpn03bj59ywhKW+mxw4O80ER50fBBZd8OkSkHLmmCZzz8Ka
         IRBAa118LOiviqerBIOfPAJhlKBHUl8J/RwQJJn8n4Cu1jYlHX6en8LET4FRdEF4w7zV
         68dDxF2bBBmBYNQMcJlYc8iq8raZSy6yM81a/V6nU2VG0iIXRzQHJdLMnctaWgKAWWaR
         tgfwuNtMHG2YOdvdSh8y36GnsNmTwEo6OjSMGJ2VCMv/e839kz9FkVlzhZ8g4J+iEA1r
         smpQ==
X-Forwarded-Encrypted: i=1; AL+hErEVaORhvDm4XdNLbZRau9voJNzGPCYE2Q2q+RmiWx8i6Xj6OXHYIi3P5uEE/LoU0qwiOzT/vcGd0e+Sg2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzTcMxPideh7H/1RV4ng3lrS+7heUxxKhGMT4yYqQkAxclI+/+
	m9cz7w9BIY0XM2RoOMq/YULXctPq1784jepzIjazl1k4tYUyppdW2C2R
X-Gm-Gg: AZFdTZdyfrqFiOd+y8WVNbkz/o0ypGudjeuaMzoXqAy9jA7uD1D6TSjQ9N+O9fmtx4z
	4KoVcfZcvna60zrXyiB68Nl+vubs/o6LhX3QYTzEnOJowmHDXj4KTbJFvNnKqM6xfa8XmBzbgVb
	HbPRj+IQjBBzdDRUU271P+qrFn/N9b8yVUxvW7lWgj/semRrFZr0kP67rz124vIROu3mnBa6R7m
	yMaaje+LMpy/srOYakl8BYHDTQTUg452/zZ6tx7BNM0Nl0m8NuYveqSohhfVDt29Q4Wdt04/EnC
	KY8E3f40jenOBRbfQFfbMzdcGhTojfOZoFRPtbQGSMjrUIU1T1xjbrt3OJXgrwoFIIhjOG2XjIi
	/DedDsTOg2TNVurzO5QHl59odKfhK7s5jeeqELR0iXx6xCySJ2qmP2uMPBQqTiiRhu4PLsEd3pV
	0BLxbmo0ZNXEqK9kaXAsIdKEyi6g3UEMAxSCgPkRcSkCVkeUrGPtr70vQuxLjuwRZturn30giJG
	tc+Brn22vfcjN+BF3msGvEKsk7M5Vi2omGmpbToau8LPF/2QPcub5EdkAl/UIQUvCaaUY5bV+82
	2yTDCmTfa8wXc57p6nbg/kX9IEyvIs8LLbr3qhKSqlAVoFITckuYSzzeG0unIb2BUQIMK0DWqhH
	rVt53K8iYlwQzqYadLJ0IVh6neVBmdpZvp6/mq8QU09/BjVRrO1WsZ8g6HwcMMkqFXjxc8HGz8/
	2duB9biXN+WEcUX0keMuqkGg==
X-Received: by 2002:a05:7300:fe88:b0:367:185e:867a with SMTP id 5a478bee46e88-389bc3c1e5cmr2435896eec.38.1796823471383;
        Wed, 09 Dec 2026 05:37:51 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:51 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 10/10] ASoC: amd: yc: Simplify component registration
Date: Wed,  9 Dec 2026 20:36:19 +0700
Message-Id: <20261209133619.1215-11-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
instead of checking and converting the error to -ENODEV.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/yc/acp6x-pdm-dma.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 99977b44bc9e..057ac5b35894 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -390,16 +390,9 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp6x_pdm_component,
-						 &acp6x_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp6x_pdm_component,
+					       &acp6x_pdm_dai_driver, 1);
 }
 
 static int acp6x_pdm_resume(struct device *dev)
-- 
2.43.0

