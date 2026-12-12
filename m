Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047643;
	b=FwfItl7ayOVvdbgUr/xx99PFdYhndaJSemQhDpX+qJaia1JudcL3m02jAya0diDjUzLz
	 5Ql7NJkTnfucP3oUG/CA1LwvTTv/1ceAtJAJon08SqAlNjpWpo80J8NnZV+O6vIotVZ24
	 8pcxlFm9XJMshWXhaoAFdbqRsbzfOcRRtD9RtT4vvbAynbGkBUMCnTQS2G8MyEXmpySVt
	 OhLnTN89tWz1+b+GqLqPkPJzk/4fUMnE3Z6Ajdy9M4daxxkVwbRi5cu8e8N0lNRn/o5gB
	 TRiTaz+hCFUNnDMRXgI4h+ijr/wvv9n+jBCuuks0UA8F+Cff/7x42VPXD0QvZT6xefA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
	b=2T4yQJXEwTtSVeN5orGMgIUZO8fiK0Mtm51aea81r+lGS58RZy5Grhhx38uYYV55DN6+
	 pg/79xp/ce5kS4yWaKSve/2KnRq9EzJQb1xtWdk/2YmH05ZDXAHHJE7y1092YOjpqjH6j
	 I2KCzJDkc2/8YFBJOHuRu984mh+2JS9MBKs6m5R/TfFRlEt/5bMTO+F28JokmBoFFQIqJ
	 2ngArBD6UYAzRMqo87SoCt6sqBixxmKZxPv82+4joBejpgT8iQM8Ry3GMgN/JuR4iF3tD
	 v62gayuFe4lj1p24LvpJtsLg8tQbi0/R7etVKtIBcR/9ufOyLTavJvqeGIbv9iPnjAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvGXPABJ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB33606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB33606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvGXPABJ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0213202fdso9630395ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047642; x=1797652442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
        b=AvGXPABJrMMvKD0+LLijgR7N9bhsVd7c6tnF9MIOJ01XGoAytm2wcm11puAhC2v9G2
         dYHZtUPCKJonrZDuFLbj5Jg9x1k4cvNEfs6nN8T+LrKfVTJ8oCEbZ+y2ycDpSxftOCD/
         D1rXPkoBIAmewQJCNc4zdkYHr1k8DuiAxIVLgVSv9bLUuxOe5lmLWZPIdtQqyPDcxRZ5
         NHCB7aIg1pE6XMIRj60s3eNfTT4NaINQDFcdFpviYWxCII9K2SKIlKBHjbJ4Xi1IoQI0
         vU3RFwDTKDwyxNw4+PZXOwmuPNZ3OJ7nR4RnMFhcRCDWn3c2WFgg0omDrnf+VlcgTCCy
         1wpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047642; x=1797652442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
        b=xyWQmkTFecR25qlKkgRofKrJLayMnaxat3Wk0A3UUXa2AXXH87Q/7kzXha79Ijl5pC
         Yq7gcbzxXE/QmP+9O1Ll9pThv0C2ffe7MA2wx85OJpJjv3dpgzkP2TomraHpSg5VamQI
         yv4yMW4otA/5Wy6fOCGsKvlJQeKeGnbv+kL2Dm4slD9FeHmHmbMNzjgLtxJThYHmu9Hi
         F3ZoivY3qlp5HWvk2reEilw+QzK3PjFFXJp+5+lHQd8Nr7RN2FU3MJILwvq90taFr1TO
         aCJoHSvVkkXWP1n7gji+pIynqfW4fzwhXsnqvBKbFzOWnPB+pApWi3r4ZTcjy4jLIqF5
         WJIQ==
X-Forwarded-Encrypted: i=1; AL+hErGuv4jpXCkYDgSwLACdjD/IYaoVrxmvFuJZ+v0AD1t23YDjUI9mdIE9YruurRda1RbP8LTC4NUk1vN0ouk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYowfsmVBJqNw9dlAzKFgMcS7EsuqbNL1QHfi9y6sTyzt0qd8k
	z1Fru5aYOu1nlJBxbujVCcm/eUTQ5max+AiRxwNVA+2Vy+EFbzV5GLBp
X-Gm-Gg: AZFdTZe38TSbA1EgyMkxz70BxkF7qw1kgNhjK572oZQQu2rZtvazDBG/TXyCWLihFFt
	ZVhxTMxn/BMQG+fqdKns5wbMz+nIooB7NgxfDz/U1xUqn7t9+7eUtpnsei1cNpS3ah8ZnKVOqAi
	UTOt3sxJjWHDmHBYn4nc2pJbvNS8eyTPrYhDNW/0fzipiyoCSdEFkLU87xH+cBaLgCWQX2UPzon
	ne2/+9TMMYpCTgN3YOzSOyvrh/ZCRpKJfdaxCmnBPlftIlHIr67rkT8Ytb1m5G3N8Vb/7NiFZdh
	8a4jnW8NtwLua3I6Yg78z7Fh1L8wuE4rDM12Cpzm8TrRHqCueMhiqy83vYd4kfxT2zg5BvkHS/n
	BUKWQRG4ZjrqDfzaue222gSf4pH8lY8/Mx2Uv9MsDDLmwrnBa6UsxwrvtsTva/TtApNF1fQ0vIJ
	OD9McjbNlZ3at6JQ5cJasgl5sQuDpxHMPf+96EWsbVu8OzojePeD3yPcvxUILd8yAntdZgkdAE5
	COt8avo9mmnrltiv3V43db2QRiBFkMkzfRjHb3l+Ye3Ax1OmWOvcLza5MrIJo5tJO/39yvrbtPt
	wT2aTQvjHwdJtq2yUyDEdIQhJq9b1SRDp9V5kk7UFuzRjHinaJylqIDz1Z6VD0Mq
X-Received: by 2002:a17:902:e944:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f49f5ab013mr5356015ad.35.1797047642017;
        Fri, 11 Dec 2026 19:54:02 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:54:01 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] media: exynos-gsc: refuse buffers before a size is set
Date: Sat, 12 Dec 2026 12:53:23 +0900
Message-ID: <20261212035339.4046385-5-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

gsc_m2m_open() sets a default pixel format on both frames but no size,
so the plane payloads stay 0 until VIDIOC_S_FMT. A VIDIOC_REQBUFS
before that gets plane sizes of 0 from gsc_m2m_queue_setup(), which
trips the WARN_ON() for a zero plane size in vb2_core_reqbufs()
(v4l2-compliance does this).

Return -EINVAL from gsc_m2m_queue_setup() while a plane payload is 0,
as it already does when no format is set.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index 9ee5500c7f58..28beb38b180c 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -238,8 +238,12 @@ static int gsc_m2m_queue_setup(struct vb2_queue *vq,
 		return -EINVAL;
 
 	*num_planes = frame->fmt->num_planes;
-	for (i = 0; i < frame->fmt->num_planes; i++)
+	for (i = 0; i < frame->fmt->num_planes; i++) {
+		/* no S_FMT yet: open() sets a format but no size */
+		if (!frame->payload[i])
+			return -EINVAL;
 		sizes[i] = frame->payload[i];
+	}
 	return 0;
 }
 
-- 
2.47.3

