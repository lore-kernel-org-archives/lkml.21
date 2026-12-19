Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686445;
	b=Z7YuZwogiqF5Er3v8PQ1BsIIT76Nfo16vp7eIe2rtWDbQnP1MC1GQhodIpqOupYfm640
	 J3rRFTZO7GsNouVe/9hBmWjHosJBNPfWZSp8dh3+hQVK8M+3LrguedqrFYYMCsb1cEVGO
	 HYEKa6c10nVcK5xwrrCD3xzIgTo8FEAL7BwK0vlW854I/r4S/SwsOUXpF5a0kuDxdDdT7
	 KwzNP8ayQWH3frFj2tQrbdU4LpSvGKoXNUYlUdIxWp0or8JrJez3vX6zOWprfaFOamuCe
	 FoywE46x+yYu2aKGyjOiNcN8+dNptpjtQq6LsvTnLXJRtW13XBMoS+PoYnT+P0HZLNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
	b=W2ofaiUocwkZa+lV+fzg4oeEAUSDrWZDuj5UJuGnhhaFNvZxLG+WrsD323qvvDfndNLh
	 926B0rxh7lnPXOvCfGvkBksnw1oDuNgtPjtPfsStU4/BJdOGg61OcBLVTFNe62CXNQgMo
	 7B5QE6ICb6oNhKo6tj1fr/dSruZPo+YgLvQ1g+AjT4mNMGDYwSSY4Gt1QbatfRvDp/t1p
	 lu5RleyboyRRe6dXDTXMdal4rOm3fGYv2ji6t7e4TSOeWlEC4GzWwy/uaAFpdCa/MlSKq
	 uWgyc0kKv+mwC74pREUIhwXy9v11UKEG+KoHh/Q70TFxJbppUSinz08ca+7Yzb9wpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Buotd/61";
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981DE606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981DE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buotd/61
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1babedddaso1141655a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686444; x=1798291244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
        b=Buotd/61HnQHzl8NyFyBWIS9zc01gwnTTvMvQIBh7wjlibZIn4/leEelBI4F4zawIQ
         7RTFtr8GMJbLPHt3LiFPiX8I4nQhfQi3By3hB2LRU+ajOLmrTFo8xU315qtNN5ngWlSF
         wHhOFgkWiP330o+Y5od5ASTcl4JK1Fn4tAPuSqJGNeBYwAbdGGZZY0THC4IyhzDFHybY
         qM3wVYPa0+kBdgQ47sQjYyliMtsFUSW+ByJFpmaTJSGNNAvhwQt9AFFacXMsMdeIEnPu
         1VoLu8DwP45Wvu16LiDF7xrOvKWAUNtJEZLbRHVLvPznpCR8UJRnhxsnwDOZv/0CygYC
         aqdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686444; x=1798291244;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
        b=kUTH22gImB7rxECaKAPQ8VcANV0zdyaxY13jNxJsHFjduNm0Ud1CojytqAS6ytJYQD
         lMlZgiSv4/pinmuaK9zcXmX9jt9NDb+Ftm1U82KvhW/9CIuk9udyOd1br4b5ZxVHRZ1+
         djEcVDmF0aiAuhBgXQke0Sv1MR0fut9A1S4ZdfNHwVA5aRkZmILjYyULRt9sqoiyEEwS
         tWQH2NvFqFnPTMi6FCG1AQiNMhfedTXe+WvtADbI6CSJSS6wmHYaO1z22NH11EQY1ziz
         g4faEVqe6LVkQXzWYixID8HcTLipdAKOBxDyP5ArgYWbAs5Ybxldivvj8XdfDPDDy2at
         HFGQ==
X-Forwarded-Encrypted: i=1; AL+hErFwnUQWoTMlH3Z3ISb3cJKsPTk4GQw7tf92mINEGK0rwtqalLH7jk3ktkKY7NKJvTk6DFNhu56YUZuoC+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf4fhb53DACLb6HO9xAZmbdgrpHnDAtykDcWc3+VyGPIUXT/fe
	5oZqvwyeTrbwM3nBuxTMWiPPqYBQ+zeUjJqVFzGlUGPGyiYJuiqFp0R/
X-Gm-Gg: AZFdTZf/cHWwwBfGR2C5HATO+HeOgbGaSw8bME1jUJsumJJgf1nQMDf42Ixj1GE/kbo
	REvhJpvJcpkFC4jqZD6ncLNc+M1HCvRLy9ziZUCQgNsYKCFmGc2d819VNAab4X18u1NjtAn/KG1
	zmd89cpmzaEp7gv1qYMVXhOuLncCF6EXVh6/xCG7/cn3QYLhyeQ70fc2tLHAm7PyvhGFlsktrAK
	qnLqieUTgQn55Gzlp0xv0Uqb1qHn4bQOhjqcUnYf+rPfsz0vdMHMhxnw47+F5tcTizkd1NxbWKN
	gacQHp+MIOTCLUoeSm0Nmi75W4IozDBDaJDA8I4Vb0PE4aDMioTB0Sek10LhUWE1VuqWXdr/ZSz
	5q8NZ2v73nFVr2rhpPvS/+AreGOF6FeOsFuBA6Rd0v3bdk8T/d5jqk+dHwYa0j+z0ULCdW6qbeN
	y6zaf8cl5oh8R52I8J2JQP1StnbPe+QGGBRGV8VtSZh9slTFMlxMZu9OBaN1d8qwZHeaQBOhrhq
	Elge35UKGHVhKeyiZ1mv90WNne6Flle8L5/lUjats1k8eCJX2qhjwDXDAIQUfgZlw7DIB+37/vS
	5XntUxl4Xj1vPVQqItPccFdUgfqgI2BA/3KSEHr59Ob9JxCCSupHWEMHQwU=
X-Received: by 2002:a05:6a21:ed0d:b0:42a:36fe:7377 with SMTP id adf61e73a8af0-42cd19959c9mr1524007637.27.1797686443941;
        Sat, 19 Dec 2026 05:20:43 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm1540019a12.22.2026.12.19.05.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:20:43 -0800 (PST)
From: l1za0.sec@gmail.com
To: deller@gmx.de
Cc: zenghongling@kylinos.cn,
	kees@kernel.org,
	linux-omap@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: omapfb: account each mmap only once
Date: Sat, 19 Dec 2026 21:20:35 +0800
Message-Id: <20261219132035.2168821-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The region is already pinned before vm_iomap_memory(). The second
increment on success is never balanced by VMA close, leaving the region
permanently busy. Remove the duplicate increment.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
--- a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
+++ b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
@@ -1119,9 +1119,6 @@
 	if (r)
 		goto error;
 
-	/* vm_ops.open won't be called for mmap itself. */
-	atomic_inc(&rg->map_count);
-
 	omapfb_put_mem_region(rg);
 
 	return 0;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
