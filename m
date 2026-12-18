Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566989;
	b=BPsX3oPq4MZqCe9mMvgHcknf31MOJBrzG/ISI2Zfw+12ymxCIdodWY4RUzGfrv5Ey0O2
	 CHBswxwEa+FAWH2OqmwU6rOYcwfNiWrzii+GiL9yxKU+ujCDGNEy0bs94Mhd/+QyrOW9b
	 HIk0xmaohh7d7jqqtPfhhiQgV3N1JxVqmrC332o8kjDLEZb+Mvks2YWIQXssJNF0ltIyS
	 rfoZTgF2Y4kmnK8Sug8iTf369hcjJSWP7cvbW64SkTCy1fc8HCRBLpuDm/E06go56oadi
	 /4/2ElRaZYWX4Ly1/wjMkroVsfCInbqVeKIsqtrdBjaUtKSn40serD8TIzZW9i0C7dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
	b=C1f0rcV8mroAEzlvEjrNnLgy5m+mW+c6aFq4JD+LYkuOhjpisSWJ2Uui8cR+i9KfDFuM
	 C8nLLB+YB5SUEcLidpIk4J6jwdhD4Wyf7l26mZm5g1xdXkmF9e9yUBo0eohmJUUT7TFvq
	 tO6u3S6wn7Mrg5UWgMSowoK0sfxuL97B7cb5iqj6tpb2t2luK5llQy1h1MXPxwyVydk0p
	 9WEqKMrA/iWipNpa4+OaEovndx2+njjPvMmF6EcbnVv0Ae6Xg0stNZ7d7W02Kh1msJAHQ
	 bPXwnUR+Ekrx1sIj8f9AV7piixBHiXigdVrh53F6BpGr+GdaQVJPwDS+fLbSE2T8yZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0d/ZyEsK";
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C849606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C849606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0d/ZyEsK
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-58041c193fcso687030b6e.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566988; x=1798171788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
        b=0d/ZyEsKxw/FcwtiiVHnZosO0G1y8jP2tZMkA8fQnyoAUyNay8SdtNNyfjeP909BgT
         pj470WzIeCNzLz/J6wwZLiZYIxfLSUbr+1JPAIcW13nBE1RfYixh9MaQ1oy9eOrd+Q9f
         Yx8Oc37rdIbYnUWT3zeBVpm0dq1PavHJHWwvDh6t/gjBmMFE8qZDgpMMVAhZND3Ac7xq
         Mz4K/cyFkqd9b2WQ8z30OQ94dBdbVdufN0pK3+O9dQCPnHHnrcNwlO22b+IYTTSiEmxR
         KuT46toH2O5wpko8bn4OSh1PONxIvpWdrWdJEYD1V2Btaed25oiXE9XV7N4nENwvxiXh
         lX1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566988; x=1798171788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
        b=ohoD3lVuUdhrtaHdZIjWcm+CtQyF2uKyqPjsaFj14vPd4x0gDX/U+4JDV8m83DB3r5
         knyXWZR/efj656jMPWzJpemVmPYQyRcEPDLIE0futJXPtr/AdDEhIkSjCpFuw2NKWsME
         hce3U6UJAkfa6u3dxbln7VWP3lMd8rpYOm3BQV8HTtjrYh+hS5LleY9P9w4LiwBJ9+NP
         PsGk6hq849Kv84FIi51FGrlCKon7w7mke8F09VuojNe0bgwVY5IT4VOPhLZH7mAmfNOn
         XEB9GV8SjYnuda0cMPwWUS7wnwa6BahYrFTDbKACqMaQlYPg7P5A7FkzwNE296UxnHvk
         a8lw==
X-Forwarded-Encrypted: i=1; AL+hErFO8BrwCUbA/DTh0m3UDqODLQxtYsgYiP4Y+sDXfyrvbDh8D0Z0oI/s3wL+JTUpuPAm5I4OBYfQH+0Lh4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFYux5X8MLDJIbfHlGkuZYW31Wwn1CiR4/5KNubipFurWpKIfr
	7mDqR7cUHcsZGqwObTBXzUMixDEWU4abvERYdij23HI48GEbR8MsbIyi
X-Gm-Gg: AZFdTZepDe/5YkrgKxo1P7DXsrKkcCxF5SeT6R16BSNEvQLl1MFF0pt64teF7fzZv14
	Uu1L47ZS4eGm9a5cvDuTzW2gU1Nn3v3zk1Zv8hTQ3HTuNMiH9dtksfB8BBqrPlZkdTsK7rJiA5v
	f3f4QJgLx+W/QMRP+b53t4BaGruL895BQwvbBcfH5A0W9fsp9SYFK5wfn78GCjuAXDwWq81V7RR
	iuAW6jXaBgZ29OuUGlWoV49Mrr2WrG59eaVOM5+Oa9n/FPxBBvHtI2I8j5s5ODjGlvbhA75x+xg
	gkSbV4aXsrrmLtNi8sJu2jtjXyuyL7E1FtgvgZrYaE6yrgG3mhGi3KnLtKDUCi9RmObuo14ZUUA
	OFEXprMliywHcfjf8jdo4pm2o3Q0uKomvsw4RqMm6E5g5dmoN6hxn9JKLvs9/6WxpP1Wc6LW992
	Yg78vykA31y6X4WqiiHgWNXDfGg+aeOPsmGSQP7yankNjM9UAODZNlOCh2+ZHQzNwMndrtZUoBx
	hmDYpBdOeo7+W2e6u2tYrlt2CG1bTOK/Dtl9xPtm4/1qs0TE2+ephIA9gDXSZgKDaLFEEZX4gBk
	n9yH+1dB6J7jrYbkQYzn/cvHz9VYKoIYf5MgmC+iIYGsf0vbCC2fmWuk+dUhU6IRDZyAM1pPXfF
	lE9BKlv2SrT9+M9Z5PUfhMkw3fQDMhBHdAw7d5BQx8/YtaICW//HEMkriejjFENZoz1wOJd9Nbi
	aAEQRhubkzUeh9
X-Received: by 2002:a05:6808:16a7:b0:581:d85:61e7 with SMTP id 5614622812f47-58272665fd9mr2969924b6e.60.1797566988040;
        Thu, 17 Dec 2026 20:09:48 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:47 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 1/7] clk: ti: omap2: Put the clocks used for the boot rate message
Date: Fri, 18 Dec 2026 04:09:19 +0000
Message-ID: <20261218040941.1617552-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

omap2xxx_dt_clk_init() looks up sys_ck (twice), dpll_ck and mpu_ck with
clk_get_sys() only to print their rates, and never puts them. Each
lookup allocates a consumer handle, so every OMAP2 boot leaves four of
them behind, still listed as consumers in debugfs clk_summary.

Look each clock up once and put it after the rates are printed.

Fixes: be67c3bf382c ("CLK: TI: OMAP2: add clock init support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-2xxx.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/ti/clk-2xxx.c b/drivers/clk/ti/clk-2xxx.c
index 363c4fdbe01f..6a07a5082d91 100644
--- a/drivers/clk/ti/clk-2xxx.c
+++ b/drivers/clk/ti/clk-2xxx.c
@@ -216,6 +216,8 @@ enum {
 
 static int __init omap2xxx_dt_clk_init(int soc_type)
 {
+	struct clk *sys_ck, *dpll_ck, *mpu_ck;
+
 	ti_dt_clocks_register(omap2xxx_clks);
 
 	if (soc_type == OMAP2_SOC_OMAP2420)
@@ -230,11 +232,19 @@ static int __init omap2xxx_dt_clk_init(int soc_type)
 	omap2_clk_enable_init_clocks(enable_init_clks,
 				     ARRAY_SIZE(enable_init_clks));
 
+	sys_ck = clk_get_sys(NULL, "sys_ck");
+	dpll_ck = clk_get_sys(NULL, "dpll_ck");
+	mpu_ck = clk_get_sys(NULL, "mpu_ck");
+
 	pr_info("Clocking rate (Crystal/DPLL/MPU): %ld.%01ld/%ld/%ld MHz\n",
-		(clk_get_rate(clk_get_sys(NULL, "sys_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "sys_ck")) / 100000) % 10,
-		(clk_get_rate(clk_get_sys(NULL, "dpll_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "mpu_ck")) / 1000000));
+		(clk_get_rate(sys_ck) / 1000000),
+		(clk_get_rate(sys_ck) / 100000) % 10,
+		(clk_get_rate(dpll_ck) / 1000000),
+		(clk_get_rate(mpu_ck) / 1000000));
+
+	clk_put(mpu_ck);
+	clk_put(dpll_ck);
+	clk_put(sys_ck);
 
 	return 0;
 }
-- 
2.56.1

