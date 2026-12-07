Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658158;
	b=QamnNILJ2VYOEBEMr7o+Vigo76O4XQFrRj5U2GhCAIuO+HARFGQTMCt4i+aPuCBuLT0l
	 /QkWdnNP7vUmSNDvqWJO5ucv9to+YYxwyVMCkQWi943yDKzng4Qn3lfU1SagFXLo48B8x
	 BHW0HKA0lzCJHlLQUirJEosoPZbN9x3M9pxtYYvVJLVF9ZZQkoKfw39of6H6fruRuM8kQ
	 y8HMGixDY6VnQH9IX+XJyyaWS7jIjN5STRT00zKGAG5HBst2spaT6TCjBte3WdgHZSgc8
	 ltpR2kNquuLV5FEpolp9FlNfPnWY4Hxo278ZfsWl6ye5AYo0Go+AGnRnMxQASdImlQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
	b=fpx11QthtbBVyLLYNxbRgf9W6HP3nOXPTFfmspDSWx5HelbFqate16FPb24uZfphdwRx
	 4hNDYmT/KpxAmMHeybaoGl5z9NZxW7dwIUsCCb8nIRJoSqdwABNRIikQf8QULsWVMAzRt
	 +xpmoFk04qvaO572MswqSElczkIWpqU9tNu7d3ON4TlmlIlMhfD3x2BAL6q/xtjcrd270
	 I2RAgSDJcwe7xQ3/1gQcUQWbrOkvBNpUgLXpawXf/pUyYG7clZA5Hy0ndowsVTzckCsRy
	 k+hYU/kccevIEZcu2QoaT2JF28Pc4pCQiyETdhjhTGNJ4qicCkiRWq3rkqNs5CkH2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJqbX7E;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8351F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8351F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJqbX7E
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso2146749a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658158; x=1797262958; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
        b=FYJqbX7EFKrprdDwy9kqPmNKuH6M60n1wP0kW8mHcFwuM4lTtLSrEUDeNERNKVtx89
         Joo63O8s16E/WMjV21b/QMFatYQm42+agD2mH6gsysVpEeJk6BBCKB2SgVbKmqCfBSlg
         WsM1/CyMKdg788IwUq/PUfarC/RrPcw/z/9NYq1P4NDFIKdthbs4r2VnnEWpwE8M8kUH
         dUrtbSYW29jiBJQab9RTgYrhMGos6olfbFiBSSyjtHLMhZoTTPHFW02dK3DTEl9VkNj8
         hnQoBGC7UH9v9xdzhATR3T3WUR9DeUwaGFzJ25+zn/8qdnJJi8wko2fzsp30QFAUmv6p
         N+Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658158; x=1797262958;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQHAPgvqi94dbOyG6GAA6C/XjKORnXbJrtb4SK2+XfM=;
        b=lo3z5qSw53g+2TSJAAj+t+0kg4MgXM3i4NhBoO6tUt7Ml6PRl00qcXmrZep3VdQm03
         MFWsYxBSntzXOAml3o+BrjArlG2r6K9Rg520hiERc+h501+d0EIJ+5SycMt2pLSPmca0
         ixQji66BFmrEypD4HoF2arooqXuCFpZ3gMLGbgaLySwugFdKgnAusp7BVNaioCYIUfln
         srzAaGEiaeHZHWsvk/Q6qqYxdW2yds/4ib6NIzqxWJbZvwLw67xr5YYy9fNTQocMzsse
         2XH6+ARA2D0LCoXUjtS4/ydDysZ+Iv3B9KPseEzVaVOweO79J2ABFPpuEHdkuQI4AfhQ
         CGBg==
X-Forwarded-Encrypted: i=1; AL+hErG4XaYKw6CQpwexULTHbP1e23U4PVRhVp+xdXif3D4dbftzm9E3vowWD2QHuvJT5KCaR4yXQ8QOSSw7D0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuLdbBDH0o647QplhmYKL/Fde761bMtZRkzIzLbprAXjeir5pW
	SaCMrqVcIzSrppH3AJzFFwLj9udhUi0vAGacTHHEBtl4TDycxFCqJFKm
X-Gm-Gg: AZFdTZfgPZuOkX8x2daDKYxi1xJiu12m30Sa9WFOrojqsR0V9wRyy+xftT8L5JsVeAc
	jrXKjrZ9Yf/1Mii4jAttYEwPcqXlr4bRC6XnFZ5JTJZymkuVoS36OB8umLHH007xNd2Pg2imJd9
	R4+1n9A4zj/b7yEnVlrACUSPtdjh7uTN7UXxDuX5dL1/2kbw9Uuz9GuCjddtGPPXP/26eefwYvf
	okb4Rv8SMTa7gGc20bNgAxErszhArlrU2VB+cW3EOCSTExQJEykBnsk/02WKgqb450SX0I23eqG
	06gRyr3AFRNNq5vcrloQ/kVmIg9vN5Cye5EyZwGHMrL7sduyj/L8wtuQrbPgT/Fsjt+LSFDLkHT
	JgZiq7LSfApe41Q1wrfffVP9a6AhB5UpvKMpGk1ZOCeuSbSweOQSy+erfpYc7fsYn3+I4b2Orut
	jIqaD3wxRpgXehnA1YPGMmxK2DeQ5KMXRuskeicMfnqTohltBwMx31yRoagxtmZcXYfGtcvBQ5p
	r49bUitekEYgPfub6r8s0rIzqsmNHvOzfTxTcfh722HXSJDNU/DGHRgYWK+gPqYvuxuFq+rYKwg
	0hFbhZJLLMcYxbReKvV2Jrz6DtA6qQNRIcNIu35B
X-Received: by 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr9811474a91.26.1796658157591;
        Mon, 07 Dec 2026 07:42:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9c004sm23058918a91.17.2026.12.07.07.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:42:37 -0800 (PST)
Subject: [PATCH] pinctrl: renesas: checker: Fix OF node reference leak
From: Alex Guo <alexguo1023@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:42:32 +0000
Message-ID: <179665815240.1185095.1617059190294491019@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

sh_pfc_check_driver() uses of_find_matching_node() only to test
whether the system has a Renesas PFC node. of_find_matching_node()
returns the node with its reference count incremented, but the result
is discarded without of_node_put().

The checker is built when DEBUG is defined, e.g. with
CONFIG_DEBUG_PINCTRL=y, and runs once at postcore init, so on every
Renesas DT platform with that option one reference on the PFC node
is leaked at boot.

Drop the reference after the test, as done in commit f2642d97f210
("ARM: versatile: fix OF node leak in CPUs prepare").

Fixes: 6dd169fc201d ("pinctrl: renesas: checker: Restrict checks to Renesas platforms")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
Similar fixes:
  f2642d97f210 ARM: versatile: fix OF node leak in CPUs prepare
    - of_find_matching_node() reference not dropped; fixed with a plain
      of_node_put().
  27b98d331f1d ARM: vexpress: fix device_node refcount leak in vexpress_smp_dt_prepare_cpus()
    - same API, node only used briefly at init and never put.
  7c6daeaf0a72 pinctrl: nomadik: fix possible object reference leak
    - same subsystem, reference from an OF lookup not released.
  core.c does not use the cleanup helpers, so an explicit of_node_put()
  is used rather than __free(device_node).

 drivers/pinctrl/renesas/core.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/renesas/core.c b/drivers/pinctrl/renesas/core.c
index bc735422971e..44f8b435d4c8 100644
--- a/drivers/pinctrl/renesas/core.c
+++ b/drivers/pinctrl/renesas/core.c
@@ -1261,11 +1261,15 @@ static void __init sh_pfc_check_info(const struct sh_pfc_soc_info *info)
 
 static void __init sh_pfc_check_driver(const struct platform_driver *pdrv)
 {
+	struct device_node *np;
 	unsigned int i;
 
-	if (!IS_ENABLED(CONFIG_SUPERH) &&
-	    !of_find_matching_node(NULL, pdrv->driver.of_match_table))
-		return;
+	if (!IS_ENABLED(CONFIG_SUPERH)) {
+		np = of_find_matching_node(NULL, pdrv->driver.of_match_table);
+		if (!np)
+			return;
+		of_node_put(np);
+	}
 
 	sh_pfc_regs = kzalloc_objs(*sh_pfc_regs, SH_PFC_MAX_REGS);
 	if (!sh_pfc_regs)
-- 
2.43.0

