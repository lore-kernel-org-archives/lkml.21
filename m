Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047633;
	b=QiOCYlJ6mrgrHYYItW3w9EH/bny1awcFBCNN3jXt+mZup8JrJ1FVKLrPLlp18GCNe09r
	 TbvaCOBQNM+Q0Ao8C4G/Xx7r+pJ47RXM16JpbJjtb/ZoU+7PxsZ9zLQ1YZSBElEZIsGoA
	 dgbhitD/cywd1yskFhiacXStyaiyoLLHNmpKraIGg59909Is9wuQl/y9mtxkKYUbON9WA
	 j9hZ7uuRYKsKz+r70BVmuQwbSEVb0fl9+Y3HJAvZHTuEEHsd28bAulUJsBUhfa0CowKjF
	 YGj0GeuAPcIxoeBHSjAHHmUfB1J1KAJMDH7n5Ndlmy3GFcIEEB9zEtf+Tee4Z4MkkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
	b=cCkvMqheagnO3T1LuKpFtiLG3VCQMlAvuQo/Z0STQk++nQn2Yt5hMGd0XD/OZIhIjTlc
	 SYiHSFXbuCvjrWbkgrGG79z3MLUIQ8reH7ZeQqixP/xCk99xaO8QzgSIth/fM1LJc4Ena
	 f8wM/dJA1OZfo3uahHPwDuOnAU6SV77kEO1X10+zkTL51lQVI7E6biKbUNyzwWbFw0VkK
	 Ufoyi+Zj74NhdrTLBy/11GOnBnZu0KahZyj3AYO76aDecAAF9UjTGD/ic8DpDV+FPT8DU
	 6ofZ2m9lKIvRZYthfC9sxExSrGZX65MX01j5nsDDQXcEXrUaZkTFHgAEhBciNXVE/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqAJfoWd;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87399606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87399606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqAJfoWd
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05bc71e01so9525455ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047633; x=1797652433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
        b=QqAJfoWdp9jkG61EgNRX9lDakA+amqQp/j77f7Pc01gJDtUAnvTQ8OMvfUrsdFnubA
         drsRE2tojUJ9Kd+KxgKnZiWZERWFrDrlIoGhycNJn7cZkas3P3dZjL1HqqCRiq5FZER2
         ueXEGjcLrQ7Sg7AwPLfoYBSDVGIJwUlzCMvBjEnq93IV5HcDj+5RZDn6RmV2jmmrtbSW
         gkoDCjouak266wiO/swDfOqSsD8coTT6Wk/rv7j5FY/SegMJPIGvp4/uQqphBn8HvTpO
         Qn+ODE3M6Y2cnNS1JvSJV0g4KgST4bBbE/nlVOYnxccXE6IDBiv7eX2tIv/638AeTxtQ
         1NjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047633; x=1797652433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
        b=uSr9hBwqjNFj3aG/rPgsbFk/KYPRfcDu2OPEMVX5/cOCLWkchqejwxUKGS/HbUdT7Z
         0ILaQgFpeq1Jg25jd6/HKUcB5bdkbComxyi4yufBsHiE8oEzTQy2W1S/pSErAdR9vGuC
         JaBniMWh/0ShhZthzxbtI9VZ4QEMKQsQndYrI/dM0lopNZea+TAAK43bhDpI9WelFnCj
         IJUQl1lIZelwhTbg+5sTtuwoCDBuAp8ie6zWKqvM4FN9NU3ti5PbF31itWlBT/KwqlAu
         kRl0qB+0JYb6Kz2oZStnf7AIepLjn0vwJhTVRetC/TZr4frG4RxfKDU38eCt1Lu1GRPh
         bTwA==
X-Forwarded-Encrypted: i=1; AL+hErFljFYD3LvT2ofAtdKwP0wBHnb/KvMktu+UhleeK5yLR7ZVMdjRTbw0fGymSKwWO4DgmDTetf6F/Alout8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmgsNp+90vkPPYpGpeM1MZKaGiXc4EjXA0JNv8EPDN3hoc6DTd
	9NAubUqW+NLvm8YU7kqtORUqGK5KhFV0QPy20HnWRN1OE/jhhiPHjCePJW8BtYdX
X-Gm-Gg: AZFdTZfT32GSOZXLF8gX1Npre4A9AqDhVazNz6tfbqjhSpFnSCQ+4u5nnsIEvYHkBxa
	6gJzP3VVXVMRsj/QLZ+h7qu0SytogssxWdiDy4Y8Jt17kFDJBLK8jPfBS9pTexc80IDhrrmlXed
	bx3/xWDhA/y4wT4nZClMwSLiu8jRsQZfK+O1JKFND/Ubu4m5r8vBsL60f+s0kkOhtbfE7x586Qm
	SiIm1HIHGXn600dLAZUteZbRo6It107uH+S9kn7d2tngQVIzbDSKf5B7hMkHpw3KmRpJZJacSmc
	6AdsrKZ7nyi6tY2IVCLqkxnHTxD5CMeZj8pEwNgujEvG60v1B2Wd/H97i9gMpwsGDcmzKD+eVfG
	w3XpXpJro6FnlbJWIfjlzTfBv/A7E1P3Dptb38xuYhXL7iNtjf1/AbnFBJA+SkKH6LwPsDbg22K
	mRmy5FoOEAfjX2kEgAjl9ZeY8BVABbahWTBC2AVq9XwNj7u+tTqbmWLWtrCdkQ6oewEtwnq89V9
	qOHsc/yd0TXk2gIL4tf/uYHUvZfDR5RKhBGp+bvCz/S9KEEPrU9Oa/sOX4fa4ofPb5OHEeUuYt6
	8IKBbYTqK2cDbU1ElsxGHMu6QD4IZSShZKB2CdlgpIQccHiXfh8UKy4sAUpYuaDM
X-Received: by 2002:a17:903:3c2b:b0:2f4:7991:9dbc with SMTP id d9443c01a7336-2f47ba013dfmr41844645ad.42.1797047632713;
        Fri, 11 Dec 2026 19:53:52 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:52 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] media: exynos-gsc: use the single-planar selection types
Date: Sat, 12 Dec 2026 12:53:21 +0900
Message-ID: <20261212035339.4046385-3-nirvanahyj@gmail.com>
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

Since commit eaec420f530d ("[media] v4l2-ioctl/exynos: fix
G/S_SELECTION's type handling"), the selection ioctls pass the
single-planar buffer types to the driver. Two places in gsc-m2m.c
still expect the multi-planar ones:

- gsc_m2m_g_selection() looks the frame up with ctx_get_frame(), which
  only knows the _MPLANE types, so VIDIOC_G_SELECTION always fails with
  -EINVAL and logs "Wrong buffer/video queue type".
- gsc_m2m_s_selection() compares s->type with
  V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE to choose the direction of the
  scaler ratio check, so a source crop is checked as if it were the
  destination.

Pick the frame and the direction from the buffer type with
V4L2_TYPE_IS_OUTPUT().

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: eaec420f530d ("[media] v4l2-ioctl/exynos: fix G/S_SELECTION's type handling")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index e8bd4d82ba3c..d873ea53baf5 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -447,9 +447,7 @@ static int gsc_m2m_g_selection(struct file *file, void *fh,
 	    (s->type != V4L2_BUF_TYPE_VIDEO_OUTPUT))
 		return -EINVAL;
 
-	frame = ctx_get_frame(ctx, s->type);
-	if (IS_ERR(frame))
-		return PTR_ERR(frame);
+	frame = V4L2_TYPE_IS_OUTPUT(s->type) ? &ctx->s_frame : &ctx->d_frame;
 
 	switch (s->target) {
 	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
@@ -519,7 +517,7 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 
 	/* Check to see if scaling ratio is within supported range */
 	if (gsc_ctx_state_is_set(GSC_DST_FMT | GSC_SRC_FMT, ctx)) {
-		if (s->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
+		if (V4L2_TYPE_IS_OUTPUT(s->type)) {
 			ret = gsc_check_scaler_ratio(variant, sel.r.width,
 				sel.r.height, ctx->d_frame.crop.width,
 				ctx->d_frame.crop.height,
-- 
2.47.3

