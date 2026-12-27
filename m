Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370560;
	b=L8ndx01+NATxsHyFUBGkFZGgEuEJ0M1jbIm2VALyjiZgRqxTbCrHu/TMEQk+LDpR5mAq
	 BOjYLfhzlQA0oI8r7SzYMtJi3visxcSIuToZ7yzQKN4eOaJ9gH4gIfySnfqlYeHulKcvN
	 EMzoOgyBpkHVyPkA6uv127GstIRUkf86vIsZiQU5fjDRu12VAjkJJR1e6p5/sNke12JhZ
	 eSSmSsJF2H9zKABbn82cTfaxcVbWenMgEk6WG1riZrOXsUIHRQv/cb0pWAC4xDWgQoZon
	 4ridmAwjjPYFm65x5Ut1rgKn02mIIcuMJ5KZcwsI3ky8JPACHB8y4m4MPl4RdOevqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
	b=U/F28zge2VtTzO5n+M+nJppUfwZZ86RqMESYa1cTm/2Mxdb38Qk9mlleergsSQstbYDU
	 eStTSSpIWbIwnJEfS/qccpceE2o26L0a1NyhB3lXpUlS8A/Jgm7QRE16WbiJiUjhGtwfx
	 EYUdvG4VptR1e+p0cpRsgbY/ZU9bQWiv0wvVm1Fj34FoTiUdZBkrpRGMeTj2zu2I2qTN2
	 NP5kLZ9na3ZxJJAEbfOZdqj+9+Q8vRbskz1pC6OUhA5S8/FWvDcJRkz12P0f9ix6iJ4us
	 6q+20mNXO40fWdsHpdaWd2L2KgtcaD2w7IilK3DfBGppU6TlWRe++jLPjP/0ltBdNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmA9Oukx;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C4B606A321
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C4B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmA9Oukx
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so4746723c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370559; x=1798975359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=YmA9OukxoPRRiB8H/alOdkx6NYn45VjMF8x5NWS6hz31XVpCy6vnhnyxq+z7ZjMBKl
         rEcGF0me46qf0uU8MNyGqAT0OUflfzO+H/TZLHU5Pm/85i2/NHBjcDAW0GN0yb8snnwa
         M3Lm1f+GnQD6t06Srk/rgZqygPkB+4Ly4WtfyjXL+BIPX5dKcbgM544M2Scw7ageh8CX
         eD+SIvFebWkpFmjXKf+4UswDGNO+VGXeVzQxogUo7As/r4Ueq3m3goDhZyrD0pTpRdmC
         Bm0ogykCiern2kU7PnLfVUVa/bfCqBZHQulB9ABuspDEmJRyljC9ZwBgZkSb8WgK9Swk
         Ad+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370559; x=1798975359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=ahTOzbs3GRDVFWu6ZpuUi3HCsn7u6Vme65FNrBLpP3IuHHnmijzsxIY1vwxOkbV5F/
         /to/ZD74sFTrOl0gqfGjNVx7iSvzZxVkBTXTS4Rr6wTr/yeTR9ZdEyB9Ej9pWV1NVKHc
         gQY5CXFRQqQnAlPKMyEYGZjKc9ltDyqMeM4DRnX5/10fV75Xh0pvp+fkKN3iBPVWhgRD
         eydMgSA7ApN2XyPbf4EWngi/7QSEMPKsvI7Q2AZxhD2fT3EU74V50D87ur++X4neO2ze
         xwvK0UsEJFqGgnfrGrjqdTpy3lNqFb2B+MYb7vkVLdo+wlWm0zFodwZznGXOxAJL05ND
         S3mA==
X-Forwarded-Encrypted: i=1; AL+hErG5KiZXVfmC7mtfo1KxLWbjP6gK98t4MkZ/zojemRUq4fsb2NAbWWrMIXq8otFGoVHoiYzlS64XFW3zt/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaVU1XCZa+xQTu57xqPnuVJUqlmOEmzNWFbGGEiQmutKKHQJMc
	GFo5CEQF5mXn1UVg+In4tF/JVApQr3AUnUBABTQrCx67uqV4NVQt8xxy
X-Gm-Gg: AZFdTZdC1gVRW1tolXeeYV9rigFnpZKRivrm1BOlxsWUmXOd+uhpSxGb+Zvi8nzXdgd
	7yUmenrQdgBs7Oyjcy2iv0fldORIZugwrY6pYjvxX1BNCfBdSFonVtm9tCN6EX2GhVV1H5yKsyF
	/C5wdSF0KUdrd5JMoK2l3SR/yqPM8ykFuGaX6DC0p1+vf8StcK8AxremPGgdtmvhJO3tcSQsxpx
	jUvkAhRShf/idqrYG695QGuddz6zLyhWAmNljY0rFo9lDjXm4op/h+W0yHX9qerDfMGiKONJBBp
	CgtQqUT2Wj2PpVSWCgjGZaZJQlWd68Z3o/SY/eJxIqGeTFK0ykzHKEGSo5xwjF3gzWTCgYd1Z5y
	k5bFoVfDDx7otKVmY1Os9IuAAC3nIbN1TFDvp0ar0jTkIn6VTZVrjg2N4LBbj7Qg3yMvUecfSgL
	e3xLY54S4/DE53x2og30HNmeD+XyFz+brdDECzM3fUinSRI0D/VYlR3bv8/0B85BiGzpG1yz1UT
	dLVhbI8aH6SJ9GYS9pbX5KYBmhMHZwwQ/AdEiEyWhpgWplqDV0XujT4ZY8tVmi18VYSE2MQMQ/t
	ppQRzMc/GF73U7k2IgszwPDq/4Ny4gPVgcCk4ng5nZikJXE6zHrQemc9GfzkT6A=
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr14470080c88.6.1798370559333;
        Sun, 27 Dec 2026 03:22:39 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:38 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Sun, 27 Dec 2026 03:22:16 -0800
Message-Id: <20261227112225.32140-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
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

As noted by Sashiko in [1], shrink_memcg() currently scans only
N_NORMAL_MEMORY nodes. This can cause the zswap_list_lru elements
belonging to other nodes (e.g. ZONE_MOVABLE-only or offlined nodes) to
be skipped. This diminishes the effectiveness of the zswap shrinker from
alleviating memory pressure on the memcg.

Implementing the fix Sashiko suggests in [1], by iterating over all NUMA
nodes in shrink_memcg().

[1]: https://sashiko.dev/#/patchset/20261208063714.20814-1-kanchanapsridhar2026@gmail.com?part=5

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..43146c997299 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1424,7 +1424,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		return -ENOENT;
 
 	blk_start_plug(&plug);
-	for_each_node_state(nid, N_NORMAL_MEMORY) {
+	for_each_node(nid) {
 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
 
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
-- 
2.39.5

