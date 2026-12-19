Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706208;
	b=UWzXPJ4TOF1opyVENYCDj7JMLIMewynAezDcrWxNggZbqQ4rASg0O9bTStWlvSlV1AxV
	 nn/pRv39kQgslBg2pQWAoUc5ejVyUnlPch8YzSiyCr8fVnIyQ9l8msvh/F8KmYCOpfpoe
	 wExFeYmOh3SLrjH/4IpTzxYR2fuobpt6cAQ1jI+wi1pNsJV0mBojOahjE/Jdqy2sNBXGH
	 A/wdVmLVlTjmwbtgWFfVECIReV+RXMEnzYxeSrjuajtYWdzS0es6J9C0+66MvSMyMY2A6
	 Pom/sXfr/LXxVHPvW4ZC0prfnFr8CKb8kliKSotYwKou5ErkjFTEKVdSor2LXbS1XqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
	b=QdJrSnEaEh+/gu/aJGoB3YUeN+2KrP5qMxL7zT6hG+4KzYK06RRViZQqx/X9MFD4JYsm
	 W4vdvf4Z5v84ZzeHquvBLD/B6P+JENNNsWfXjJ0D1ejumY5BrN7lbrx5zKaXdvPZjy+jV
	 zGhk6wvBZq4Twu42h5Nu6mzDNPIjZYKSHh3xkLr5OY/wo/czbTzB6tKf8FnLfAxERKdIb
	 jS6O5mPzm1jVFPZcjFZI15LlQeRLSiIQIwT4ugBYIqNuoW3OaYrIkuTvYdkUqubDE7h/L
	 3Fzk24BmlfRnMj2N1YmOtHuQdo6ebeFqSgxEDKa3XYLSQN74yfT2lBxgJ8Fc9LTlKcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4dg1+K;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCD0606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCD0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4dg1+K
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so141750a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706207; x=1798311007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
        b=MH4dg1+KRiC/yMgrXg2TOF2ONff9o7BgSjP//hIRB8gB55nizw9g4NsdbDweALPATV
         V3pWPxokv/EjLn+IaNoSwwfTZebJKfLfDZsS1P/cMH/zxH2HhdosUAO/c5W+ltuZZ1By
         u9e9r02lDS73tRX453VFSuUKHs1FN+twqPY/TrOlwl9sFv9FdnxfCmDf13X2/nRuXlhO
         4rS0Yy5u615OR1lIHxRQdvLuH9etZTjHJYTfCEN7scJNfUUM2ZCCOuBrqn5qP1Pfzcve
         ELThy9YwRAieoChFdXoGyW9IF9xGErDcWpPSJKl+ToD6QSSJo8NPNuAa8JoFMOw6qXMF
         sriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706207; x=1798311007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
        b=2b3j5OYXJvjy3FQHYNwGzLDkJnGRLg7MfqCcFW8GKC4FC3duZbApBnQwRzn86sCR6u
         mKn+ZhFKgEQobvFvVc/WVGt/8+m2fTalFlBgInbgrXO4VqeDeXi4I7D945lvGWI00X+e
         h2QnDHXsCyS2jQRSvef8dmvqv9ZuAvCD6+gkSpHO2u2Ko/t+Vo0S2f4lUrhI5h1fUV+k
         92xpf+8Ck/Xu6u+TK4GrvrrauFIYWCL+MY4fZY7US4WQ7h9S5X0EqIESUouk0WknIFIK
         Pf7tDa2fXWLs2IyVRI++nat24mIIpNocUfTGBwrTgHuOVU1o0lspnAy2ln40ti1RK6kx
         E9lw==
X-Forwarded-Encrypted: i=1; AL+hErEHO3OtXWrTjdtmZw09mEPFzPB0Ev1A9SBBqyCCTZK+cXyqUGDRi1nKf8KWBtFc438+m06pHXK+628gsz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uELl6eQ9G1YC+5DPe5rcE3/7MdTvOgO5Zy52TCYoiD1EaBBBYZ4
	/YjmXOnndG0yMlhlO6MBVJ+/J8UoMqoXPZXczu92rv9MR/QnrWkW4OF7
X-Gm-Gg: AZFdTZfggU9wu3RlxCo0CbPtcjuoscbMVBHLYAtjWZH5r60RHymrdlpgZ6w8wPt1/wM
	gy6m41CvZHnkANnUibbcTbDsC0Opq1Mr9sjEgkUYfoQHaF/cEn0h0rDOGqsGHzyvCUeJua7Zg/M
	DMbgI0mMntGEojXgUweJKpUoZUoWfEuVfc31v+J07bWQ4/i7/aeMw3CW/EZ/ZXy1Bg0pFncZuag
	6Hclxp2KJujeMdJMzbAdCxey4NxpQ6x3/6tyDBtFoh+Ed2SH55ESKwUnMeZhUzFpgeWDQSSS5Tj
	f8WF//dCckaDYGdHdSS5kb+9hkqtCLOlFzHzsE3leqWTmasP9V3JcfKS5JqhvdKEt7o3Hb6R9j5
	xfq2dgwXd11HfoxOtylidt49nTGo/lSkYJfeyp4xehurnnYcVdVuACObHZJMi2cdpz26z8RnePp
	FBI0K1pMfswMEBBTmoi5c9rA2b/vTZ4I7ARHvZ6S/JBoBCdWDWn/xYsXammf+XuHrojjPZ7XPi7
	KhQdIM5wdsGkqPPPzAD9Qa5Q/HeBF7GkK8Ci2c+C1yo0znpCjzW/czdJgqKgc2xjH4bwVTYA2Cz
	K8r7IImhJ7PGU/vGOW0CAbp8ekxNJjBRMnJpk84PsqQ8lWo3OLg3Wa/4TE7o7ngX8Muo9fEdXcA
	3lKKi7bujrks+3UP+j94nhdCJLjfG1w==
X-Received: by 2002:a17:90b:4d0f:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b9b6900146mr1716989a91.10.1797706207169;
        Sat, 19 Dec 2026 10:50:07 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:06 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Sun, 20 Dec 2026 03:49:48 +0900
Message-Id: <20261219184950.913310-2-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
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

risp_io_params_buffer_prepare() fills the ConfigDMA buffer with
address/value pairs starting 8 bytes into the buffer, the first 8 bytes
being reserved for the header. The bounds check in
risp_conf_dma_prepare() compares the size of the pairs alone against
RISP_IO_PARAMS_BUF_SIZE, so it accepts one pair more than fits and the
last accepted pair is written to bytes 16384..16391 of the 16384 byte
buffer.

The number of pairs is controlled by the parameters buffer queued by
userspace. v4l2_isp_params_validate_buffer() accepts repeated blocks of
the same type and a header-only block still results in register writes.
For example 171 header-only RPPX1_PARAMS_BLOCK_TYPE_CCOR_POST blocks
with V4L2_ISP_PARAMS_FL_BLOCK_DISABLE set (1368 bytes of block data)
produce more than the 2047 pairs that fit.

Add defines for the header size and for the number of pairs that fit
after it, and use the latter in the check. Also correct the comment
that says the buffer holds 2048 pairs.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c   |  4 ++--
 drivers/media/platform/renesas/rcar-isp/risp-core.h | 12 ++++++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42..611dfbea52ad 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check */
+	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
 		return -ENOMEM;
 
 	(*desc->buf++) = desc->base | offset;
diff --git a/drivers/media/platform/renesas/rcar-isp/risp-core.h b/drivers/media/platform/renesas/rcar-isp/risp-core.h
index 627a762d6b19..5f9364297393 100644
--- a/drivers/media/platform/renesas/rcar-isp/risp-core.h
+++ b/drivers/media/platform/renesas/rcar-isp/risp-core.h
@@ -23,8 +23,16 @@
 #include <media/rppx1.h>
 #include <media/vsp1.h>
 
-/* Max 2048 address + value pairs in one VSPX buffer, increase if needed. */
-#define RISP_IO_PARAMS_BUF_SIZE	16384
+/*
+ * One VSPX buffer holds an 8 byte header followed by address + value pairs
+ * of 8 bytes each, max 2047 pairs. Increase the buffer size if needed.
+ */
+#define RISP_IO_PARAMS_BUF_SIZE		16384
+#define RISP_IO_PARAMS_HEADER_SIZE	8
+#define RISP_IO_PARAMS_PAIR_SIZE	8
+#define RISP_IO_PARAMS_MAX_PAIRS \
+	((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / \
+	 RISP_IO_PARAMS_PAIR_SIZE)
 
 struct rcar_isp_core;
 
-- 
2.34.1

