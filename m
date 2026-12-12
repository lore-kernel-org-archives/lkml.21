Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111876;
	b=ltUdoFNWsZPzCDyosatTPAdFSs0RfJIBGlqap1QX3iNJPI8mjQAsejjW40TZrEeTUDIs
	 HjyzWXXKntuxU3Ihw2shTlsEclgss6WUYNKbxIWs+5pb/I7ZVb0ZFopxxMVpfP7bAzHeq
	 a0CLXmcihahIdBHkRpm/YDMvxQGnX+Na/VZNhgb7MZ2/3cJv2/eRti6lxSCr9Gv4Lm01m
	 Lo7h5dV5mU4t4sKHOOlubRmvMgn99wA0uHCdUqZ8zC+kqc3FUjgXDDsxkRGlQv5HWhqo5
	 FXXvmTdFVR4bJfeHek8WKgx2yq0Tdp1S0ONQLDtMxSDUZgBC29+MPMFRrO0pVTtIkxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YGVEK/4e12Fktun3ux5p0gd6GahZnu1Qd3j/oSlzD0w=;
	b=taoOCRWOM5uVRmoF9OfFxT+1iZDXPmv2tKehbWKpJzXbsbXJMOOr9rY4sHOF6rB11aYE
	 hgfyy/NHwY212ZadyfbPelKtQ7CDZ/6oqU/Ii8YmLyQ5EH+gDjk1zV32r4kCCaHW6k+6U
	 pj+8NRMew0eXTytcLUooZEBBOrYP0gh+vfgpar5BPYBWp9RdENHcNBG+JQ3yKtWgmOtO4
	 Atrz4WsCvzLiVQ0Sgz0zj6BNQAuoY0rQKhyc4q8zTSS/uuRrAQYZAUm4qR9X5OrIMllPv
	 Qt3PbG6Uj8MmoTmFiWuSPrhDBj+UcsE5eMORjEqP8p15wVko7Ro9r6s1kAbsa304dLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNs9GJvC;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA2E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNs9GJvC
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so3149464eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797111875; x=1797716675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YGVEK/4e12Fktun3ux5p0gd6GahZnu1Qd3j/oSlzD0w=;
        b=KNs9GJvC/049Bfx5zRmEMrn9mJhIjjeyeFuI68rtXtpwXMaTKeXAmtyZtKcuBQiSHj
         gJ0PH/Yoh4GuC9HiQbQ61m/9hPb6vmFliof9fNtzsKJkeAXmIKBs9KtH+sDyJ95v8X+k
         bDfnJPEqnCJ6d/wn05Ci5nUG13/l8S/HFZBbUqHef6jGp/d+wRbWXvikJI9U6DLV96ru
         UZ13VBIQcXavQMrAMvYdA0CE6VkLOflgQE7Td+qjJGyyoOtJ6aceHiTn92xRLFEPOa2v
         yves8+edgghEsO08h80wjxnEWXGqfW7QKDx8Lfq8i9AAEPZrz2k0bNSXwL30Qy7aFCDl
         dhbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111875; x=1797716675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGVEK/4e12Fktun3ux5p0gd6GahZnu1Qd3j/oSlzD0w=;
        b=sgsdH6QHlTDE1CqvmDbq/FvoW1PAyFAEUFfZfjI4NufsjCrdzOe0fHt0OP6zf7VCID
         D914Ih0M9vDQVARuR6btkixTSPOYk/iSh27oMrpBPqsyx5MbAAy6O0W/24vlzperWNIL
         /fV/+5flEjgIvyw5gatzqCqQ6grEdqY7dKp96Umq5f+DQsY/3HVgRGdU1yIFka28GLCv
         XpUO2lNqXHqT/8OJ7w3F/P7Uykf0608NyiF/Q6asfzoq6K4D27kCoepQPd2yrN69f9QY
         XB3TOY77OuRhTb+06FgHYT31IahDGpAMJq3VE3/j7eKjtmvn6fF7UtJ0BAwehHnXXT0I
         iC0Q==
X-Forwarded-Encrypted: i=1; AL+hErGDsxsMfekiNQJGO2szqOmxPvdHcBR02NLxPDFRFxcVOEXaGQWAvnoSKNz9CR99G2+98gqY2eeGniZuxNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmPjm1+ohSAUHsuJAnWPsf1wga5hWIT0LctwCRLKXmhRl0mWtf
	2H5L/PM5hNi29XnU1UYW0Roi/bLoFmeHU17YlvdcgJXjmwVeb+ibZTbN
X-Gm-Gg: AZFdTZfPMqoDtWSfTC2JpsTjmvTDYXb8p8RgtXiwfARJyIl/qa5Q51m4KDMyIaFk/7U
	IegitVEHsY5rE1uolewRS1EpeAKRyyvPxkF63Eh0ArRitSJxiIzRdrRVKt9i9MR6SxBz6RaDu21
	WdLZ5G+jzmfECGd4s5yPFt5W+VzMSbXQUnPT/TRMVD5efL5+dfqIknb6KWKUKioHc3LEtNHelB7
	AV+VVd+lS+9noALoot363tEBBne/jnXgTh/QXWhQVuw67v4J3QI8T0ArNBw/D51YO1hqimnoa2J
	052vQ/Q8r7S6luV4GMerKpkhiumKCv+vXiPIDy7hiD9HikKGZ6xKF4f+h/+BMjY+TKPN881h8Tt
	bShT//hJ4+ELy4L7ZB6baWUqciRFE0oVdMHN0OsLEZ/tDdAZ6lRlKjTepiXW7anZIAdJ82AXGMN
	ohDlA2F6xnDVus/47zWurMhwjsDISVKetgtcHzKGi/QxRdwkRj/XwOQY6PnlUTv3yRYJfXeVsGV
	fxM0qG+E239e7IXP7UZ+6JDqf1tWVejjg+/TcAabph1UnKx/GsX/X1QKfZ7/unrpjPlsr0cVwCG
	RMW7BQ+3VlOlgjSyYCQBBuaLkjZUDmXIahcgnA2AIFc8ega3p0Ec/zAkzka9kzMIu7Qk++KoZTK
	SrcLuKHsdfZasLEXrY4jHBU2zJ0byL57RQtNR09Vfi/CSUl5EnHVdW2hJaWUvfkYHIWyXSTHHL1
	GriFBjvIrC8OszFSLVavvCLN9aKHcl6xvLL8fRgP3C9mE=
X-Received: by 2002:a05:7300:6da3:b0:386:a16d:1bce with SMTP id 5a478bee46e88-389f64733d2mr2940904eec.36.1797111874917;
        Sat, 12 Dec 2026 13:44:34 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm12440884eec.25.2026.12.12.13.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:44:34 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Waqar Hameed <waqar.hameed@axis.com>,
	kernel@axis.com,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: proximity: d3323aa: reject negative threshold values
Date: Sun, 13 Dec 2026 03:14:24 +0530
Message-ID: <20261212214426.20708-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

d3323aa_set_threshold() only checks the upper bound of the threshold.
A negative value passes the check and is then converted to the u8
detect_thresh parameter of d3323aa_setup(), so writing -1 sets the
threshold to 255 and writing -200 sets it to 56. The conversion is the
same on 32-bit and 64-bit.

Return -EINVAL for negative values too.

Fixes: e3d455def515 ("iio: Add driver for Nicera D3-323-AA PIR sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Compile-tested only (W=1, checkpatch --strict clean); I don't have
D3-323-AA hardware.

 drivers/iio/proximity/d3323aa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/d3323aa.c b/drivers/iio/proximity/d3323aa.c
index 1f43c1fed342..b53e21779e6a 100644
--- a/drivers/iio/proximity/d3323aa.c
+++ b/drivers/iio/proximity/d3323aa.c
@@ -541,7 +541,7 @@ static int d3323aa_set_threshold(struct iio_dev *indio_dev, const int val)
 {
 	struct d3323aa_data *data = iio_priv(indio_dev);
 
-	if (val > ((1 << D3323AA_THRESH_REG_NR_BITS) - 1))
+	if (val < 0 || val > ((1 << D3323AA_THRESH_REG_NR_BITS) - 1))
 		return -EINVAL;
 
 	return d3323aa_setup(indio_dev, data->lp_filter_freq_idx,

base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

