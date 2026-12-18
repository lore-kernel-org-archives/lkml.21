Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555044;
	b=EVETB8xCxaj1dJRIYCgRklH59YXoBYhs+NvjObmG/xFTplbXhoF2fUq6JWGQc2XLcpOI
	 m/oOBTROCKpDIE18lex+Zlr3VeLfgVQ3HjbDrgZycRZc9E+hG01rTPmqZN+5joGavy7AI
	 D2TRAron7lVpssI3qHsZilwlpb7lwDwwcfizFZGBZ12B3oAPi1jdKQZ6PZ/YQBXcPrFtk
	 LCxYLEgVMMDlbhJAxZgbx3orBEPEcTg83nPOG/fZfdtfMZOxT7QUuzr4zJZSJ2k114B0u
	 yfmzz6LQp3RMY1ghQBGa0XeqvjbkHbf/xX/sCgPVExRMkGznQbLOF5eNzTc4DXU+2Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
	b=4r8pbG+WEfg2J9jWqdT4oGDZ8IPfW+ZipnjTUONKsDPflONc82TrJC3XN7RahnR2FZN+
	 S/u+lI3dSeXjsKXK9bg7qKayXQOApkWRwhfAF6ATTIS5NYzqxJNaP1PW2VzPCX64GL3UW
	 B7k3LZzoR16M1eHovnK6eGFpqOR9xerKGbM38+JZsm+t0QrEqPJa/ZY64aQTMWR5X3jJS
	 lIQC+pSgFrpHGmqXik231gQr5pVOWeJw1TyFK5fwYMyww7kKWUwJnK41GPUDcSJZSDSel
	 9BDuzzOxtfWgRCjyje/JyvOGaKNTG2zi5pHEBNllMxkwz42L7jfukeVSnFjLliTJDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHFdMwsU;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59719606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59719606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHFdMwsU
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1550658c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555043; x=1798159843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
        b=oHFdMwsUukJ7Bq0x9pnlELfGpM0VylEXEJIZbdSMRNPvP51gsX6yXnPKJRfdH6/V6l
         bIB2eCOd2/UUkgP6nOCKyddkN8hsacPbkY+yGmIq/0BBfi6gIRVWLgf96j+BqR5kyxBe
         dpmF5gC9YbQLjwZyeyOOR7D3mDZNrD1Got9Ujg5zsiJNRjo9V2aLZeyLnAHTnPtvKSkZ
         lBiVrS6mFx15D9aPfQFou0mBgBv6l87CsnlL2qZ5eL5jDl7vhkjLB0yMD5/B439LRqhd
         kh3c1TCK74SWqURE3+LgLnAQKZD/1Wzafl2PDPKPte9S//h4u0KiXRCb+ZE0EWnO+LhZ
         3Afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555043; x=1798159843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
        b=Blw9RPtyZYG1cAOp5k4YwaDbaMI+WVv4G/S/aQ0HptN1FuWY22pY39jby2z5HrWh71
         p5MID5LiAe3Jvx7umhceEzAfcfJbWavaa43nMZnbXsjhj13bORJHC406DMJ7KVgrRn4B
         5jxZI0VdHHIIc9Vn/6HHCtjVAXHTIKI34BWVMQ8DDOQPB/1moqINwol8w1bRqmgK9jEo
         xaieciRmunFXrl2z6WwNtdIJ2brJ/Vzp0+OWTKrYMWWsAmUPBiN/CGRSVAD3RfzusQuO
         in4LcZ5JjETmHCzIjKBauk2Q/3B61vc6lU/YGgqRII4OXpHg1QZUlLHR8cmNsv0Qyd7L
         uTxg==
X-Forwarded-Encrypted: i=1; AL+hErGwJqD48EORDx7hQZRQWzIzVH6VPmnN2aFbgaDg3aWR7fiGjnhw5AWPMDMe5wxEhaXAPUFEZD5wZSW7D7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf7kYm9kcAWlL+dIXZaRxplWRXjvjKBSLyG2sdPgUxhJNdomfB
	m17KTvSO2MQbb1eWERzfy4YcKdtHNW9rKKtAXHcbkgixQ+w9F7+0K5Ne
X-Gm-Gg: AZFdTZc7bfv/jzQwLpiv66rIJLa+qHHVax/lhPC+GZ6sxaIQ3HqwD6LHGt5kgfI5X9f
	wJz8j5xBN7JotEOlD/IjC6m1Cy5RWaZR+gUTJM5zBpS1JiSmumVrnxAXXCyDUkfKARgIw43jSvC
	522oQXDbb0/5a5FSlG1XsbTSDIOnjju/c8rz2BWqANgYb/fCj7EixObA+gqcT+31hPX8fE7+QbB
	r4ssmlOGu/ufPkFsqdDTiuPJbnrxDrozkhWt0Bmsk72MNYlne/1nnSrCB3BqIultvAUV2lXdx5I
	Phg56CUQSA6vvzkVeMvZ2D+urIDIkufj1lVSYtawUyyrHXTWjL+tGZlSDACkyBDKqkfxqOQvMs0
	x4CgZGxeiHAUFVLf+c0+E62/Xt02l5Ek6o/oA1V36vrL0id+FXGai4EhNJIuSf4UbnatsoKW/2w
	XbZLB2+Y6e6wefPDmfwIBznDareDrUphABuJas02QqD7UIk9ofzZODF0K91VrGsnZbe26tzFcbC
	8FzkGfARp2q1OKoJ6xuJ7sDUSZbhM95qkgDW1/KkKuOruu70e2QziavIFav+mhSv6ApSXHNDpm5
	LP6FtirQ617Nf1jOuWgoLzu7fStN9FTHhl7SseQDD+jNxGNKdAIVfkymcYU5U4Yn8ysRZXXU05C
	9YNVBtnhesObv+RxOaPKVGMGWuwBEf7Q76h1f
X-Received: by 2002:a05:701a:8145:20b0:166:b307:5855 with SMTP id a92af1059eb24-1bbffe3335emr3691447c88.0.1797555042937;
        Thu, 17 Dec 2026 16:50:42 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:42 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Fri, 18 Dec 2026 09:49:12 +0900
Message-Id: <20261218004914.72493-2-hyeonjunhong330@gmail.com>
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
index b60b91f43d42..db741d27b844 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check, the pairs follow the header in the buffer. */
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

