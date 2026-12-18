Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555051;
	b=xQJlHNVoHFEYs6Gpja0RKHepKllk+bETjKWczqFDxD8d3Q8RnF5Ljpr7YyeXAEXH7U6w
	 Ea+w/Ni2d7UUyIxY2vtJhWHGGDimx6xBlulTp1hi3JhES7oc9aAlXwZ93f6VDsyPJNI3b
	 vOXUN3Dx7enntwNDZMt1xlEAsfhg0xHPAtqpXknZ5l5joRUDDQocRk3kzs81ExgJS84jB
	 Fwd/GJ5B3G70uX/FwN1ZzNdO72dzLPJIXiBN0iYFhRqCk4ZhNmk/IEBMgXzf4DlBN3WI9
	 OnG1HLzFIokIlJhL2PQoX2JJkhWNGnjNjiGVstnQOLakgMooa348AG2agn221sbgO+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
	b=Wom/HcyMlxTakiS7uNO275fZ4NczP1Zl978Z1Yh95C8Ch0cQvSijIc2cPJmvA9jPh1Sg
	 wZ9eerbNb+GQrdFI/ybD4hxADLKMrun7xHfQkJxkjKXMk8UM8n4BNLi5A2bBJ/Za1O/DU
	 KCHiIt/XoOCowO5Mf9+7JTux/weetBge78Ymwe+ifmAiaMzAcE2gGIQbq0SZmTSMXVNez
	 G4PY6XEuRJozcpWWgj3bBLouFIe6C2MHuAaVaheVxtz2IBViwSRmfgNM8uTUbS0Vk67X2
	 9MUsg+ZC4qeYLwp6rm9Ug6JK5Dr+U6tUsVxUPaW2DZWJpCMnSKc7JwerxZLOQ6j5MtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBjwjZCj;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0E9606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0E9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBjwjZCj
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so2751319eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555050; x=1798159850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
        b=tBjwjZCjfmD+8Wd7XesBdFsCIstj1ubjMmQ+zgbTfvj7dDal87XtEwtt95VbL97Mc9
         arIYiH1lOfP+3lfARVCE+waXbLykLN//6t5cKP0knBC8si0mZfcG61JAfCYa/oQFRWgw
         6xs7oA32+MYl94X3LKvAfxi9TQFw0rJn481nD3kXZb87g3fr1pSz837az4+MNwcu4LDV
         FUsD6rLDNy1brjoSRuNAvqBar6Vx14pcpzCxuEnbGahG86Q/OoALuCTnLbcg0t5TrSJC
         nDxm8EppcXd6kBtyafth2s6y9pGPkXZc6crjZAf+zfrUuPEFJUWtKldxlQ8cGaIHjCYx
         NjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555050; x=1798159850;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K6n1IkAI63QM5W4JxaJi4+RPUXrAImG3iHGEpt2F+oE=;
        b=jsRAbke36zRGY3YdtFMbSwzv+dYCd85+M4NWGZGza+io5Gg6Oj50DCrq6llOIqrRWo
         q3ZlDEKAnl8zOA8x2fu8jvDe4ThlGrUVAfX5OYcvwzqYn2dyr+jNdW77xIbJtJ7dmo9n
         iKwWS3mXVz2AEffNWEQeDSeY8WrOhz27p9iIxEzXvs20z/DIfNiO2wx40BmZ7SaDcTiS
         HoEvr21BFBboXQZNCwa2Wb5Z7JzjhlOeCmaa/f63DgZO/cpfAD+i4X3XdgqKcCXHAVGD
         vRJlDx365BaYJkc4buED3u2MBJxR5UxCxdkdKoRR4ztyvMXRbIlzkbNM1idOCYHsV7G3
         W6TQ==
X-Forwarded-Encrypted: i=1; AL+hErGaWEzV42yXSF25F7VMDVJIoGb+D6R8oSs2DuDyVUNgzFgmGmNTZTIDgoyxsiwjoCWKZP/AetHdvg+fDh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoVOBhYTTQzLMjcSbSeWR8V3UZEVofpzc0lBl8X81sNuMpwNHV
	e0nIaDks0loDt6B6VWgGKF/IdV7x5P6HKRSsP46d8r6dftZjaVGHQSxP
X-Gm-Gg: AZFdTZdiw5iG/7Pdv7ylat2dz8flRKVb5V4jPvVq41empSwNpcA3EU1w3m1jy+5jQH7
	OzQSJ7ayLjWIFp1PXe/jz7HuGw9hj/mvcCKpj6Nb86Gu9ayHSp/8akabc0U0Jv21P37+8K33B0G
	5g4WUpk7RAQ4uDtWo/Aqtv7k81UOagf6sh1V12kg9doHSqWujwWcRctcF0rMysHkaJ7aLdYNj6R
	7E4Ma9I7nwTdWMG3/m/EzOaImtQyG3NFS8cS0wbkub/CmJugIFYOHFlxhuceDB5sTwgdWFjqeua
	6OGwl4Z5dorTQs7397qq7jbSSrFnK1UrWYFUUfpWmWUoQ5itrkn3RZ3iQZC6Te6k28cpvFMAeNd
	ary6OJfKZMR5sZ2MoaK1fQTvd/qDqa8b1PMf/ONAUwTE9rR/3f8Pt7mKvGaCrKS166yPDFI+Tbz
	11g0h6xa6OsKqsunYS9RxkmHTb58X0UTevbqigaPL7GAG9uQoBNBzsWtMkb0Imb56Zc3f9BDaNA
	knYdcDceBnm3pC0ZZmNu3oEMSGVW++BPhh6VFFFt6H22MzPZnScndyI85UoQxU7h9yzGK7G1NvW
	E/Ya2CeKkgnCzg9+E0Xt+1XSbBVNM3UL/ZtVMfhjbDR8Q2gdqWNNUHznHrwmDn6ydQbrXx5iHm4
	NkjEOFWmbZE5C9aoeRskYOZj7WV8GDCU/+I4j1qYJJFJLb4tZd32U4dx8Mw==
X-Received: by 2002:a05:7301:5f89:b0:389:ef53:aa29 with SMTP id 5a478bee46e88-38a72614622mr5015995eec.22.1797555050095;
        Thu, 17 Dec 2026 16:50:50 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:49 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Fri, 18 Dec 2026 09:49:14 +0900
Message-Id: <20261218004914.72493-4-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but none of the rppx1 block handlers that call it checks the
result of the write callback. rppx1_params() then returns 0, the
remaining register writes are dropped without notice and the truncated
configuration is queued.

Keep counting the pairs in the writer once the buffer is full, without
storing them, and fail risp_io_params_buffer_prepare() with -ENOMEM if
the count is above the number of pairs that fit.

As the result of the write callback is not used by any caller, change
rppx1_reg_write to return void to make that clear. The rcar-isp writer
is its only implementation.

Not tested on hardware. Build tested for arm64 with W=1, and the writer
and the prepare path were checked in a userspace model built with
AddressSanitizer.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 .../media/platform/renesas/rcar-isp/core-io.c | 19 +++++++++++--------
 include/media/rppx1.h                         |  2 +-
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index db741d27b844..d5a5790ca1c1 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -503,20 +503,19 @@ struct risp_conf_dma_write_desc {
 	unsigned int count;
 };
 
-static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
+static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, the pairs follow the header in the buffer. */
-	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
-		return -ENOMEM;
+	/*
+	 * Bounds check, the pairs follow the header in the buffer. Pairs that
+	 * do not fit are counted but not stored, the caller checks the count.
+	 */
+	if (desc->count++ >= RISP_IO_PARAMS_MAX_PAIRS)
+		return;
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
-
-	desc->count++;
-
-	return 0;
 }
 
 static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
@@ -541,6 +540,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The writer can not fail, check that all pairs fit in the buffer. */
+	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
diff --git a/include/media/rppx1.h b/include/media/rppx1.h
index 2e761046db38..0ea4c7e41265 100644
--- a/include/media/rppx1.h
+++ b/include/media/rppx1.h
@@ -27,7 +27,7 @@ int rppx1_stop(struct rppx1 *rpp);
 
 bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
 
-typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
+typedef void (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
 int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 		 rppx1_reg_write write, void *priv);
 
-- 
2.34.1

