Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653187;
	b=Rf7ADCJberlAPYzhrUrfvrXWaZDLbZPiR47duC7xe+zx+rH6DrDrCALRor9bCDiuuX6S
	 t84/pEqnN7sdq8kABwENr/E+mfibJer6gXrsbCVk/MY5NcDAlOG0+D6wlkNOHPjzpZc28
	 9kEipUJp4iiDmTZfG87Qa3Ld06M78GpUZFWnsXRKDlgVKXbN0j0f9zQY2uK87Kc5lHV6V
	 fFMjlBs68nOGNl5REtOBCeTeXzMFw9azLEdgsmsRLploPuFpioGqrSeIxkXwd2kjD5KBE
	 erMFHzfa5MfviOF0ucX0tzPWM5hZKuk8/spulHfoo9WGtdBE1ERrYTTdR+rp/tajvyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
	b=x07P+w65GQm9wIB62TbFT6yDwPYEY4hQYR8AzO/AlbRyqLJX7WNMCvu08mqGv+5nHXRI
	 65x6AMerbp4ZZqUoHGUh8Ogoo23Zdr6zc9PLJVOyDPIcPjIsMFONwpEkyanjTL5CYCAuu
	 eFLodsVJ9HUhqH2wrALggmStyo0Px39ekvEI4P03CJjmWDchCcHYblihMQykYL9JqE44n
	 5/K4EjZmGgiRJ2AuKi+4JcJTsPTXNfoSiEpEVZSSLhJK3G9e+TlXQghNPEiyrYLVX+x7b
	 AOEOylf7qlLkz7cSo7iqivcTdpb8gl0C0GXWSTquUnCfXzOUcsIaARuVc06NHjFZnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE7aTXkq;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C83606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE7aTXkq
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86156cf8a7eso3255613a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653186; x=1797257986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
        b=VE7aTXkq2FalrJqU7foo5xJ30lmD2NNMd/mntHXU/En1PqbmUGm0l7T4RjeRvIgouj
         gkxqUEz61KWFrjsDRSYjTlhR465EsjVYng8xR0rHc7Js6Xor1W9RkRbfR2Jc6eFcAfTQ
         yHtt0SevoOGPzuX1rPJPXXj6RoLhu6SYDuFrlStVRsIFNIuFF0wfxhtIT+OWRDrXWSwd
         WwpA5x1EYonr65aymaLS9Kqkt3ZoitiYldwjIpuQcuxXTvSyhGqqqzs2CzeXpbWQtZCL
         qaowgMCzjt6me5X7BlnB4/1Hz2Ge7mMaSmUfmfAr3GBmPswETJrhViAiVqdbNf1k4Sad
         PoPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653186; x=1797257986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oNcsiwe65f3+YsyCCGP0+6qnV7owMpHT/nGOqEhnM58=;
        b=b01UlfNC+9modEz+cx9+0CQJKMjBg2olbbVt1uuhZpETMB4bM0L+dWRctZKpjffWGg
         7R4CofjhHYPpI1pBoKKET9icKoIG1zY/MaYOnnoRJksKyLIEvzbLgmyWUvEdcQ6Ubw1z
         85aHxNUmYXLXmJQ17/RRkIpQCcbQpDOY0n34dI0JWsNE84VlBbpAOsVIgeknKGDOryYG
         5MW78NMsTZubbEFJvP1/AseY7XBjmviR23H884vzq+EaK/wuD3civbLPUDi4ffpU899v
         C3AzXq5rpRUH5Y/aHt64rd983nVe2gV0oD7Fyu29h6b8r8z2jleRCUUlesUOhLvgS7Mg
         Iv6Q==
X-Forwarded-Encrypted: i=1; AL+hErGilCfqJvk5b9R2nQ4LyVnevud3TvALMUex5csELusodIIzsyMUTcaLd6niKMLzOZHdlPDPUhtdgbZyD1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WZxA3bt5FOM36SnkDKRq5unSwnd4gU53keMdqEqpYjMK8zVU6
	0S3MPAeJA5WR1RBAKwj84yZqP8rmcWxHvQRcOJwnCRkRD32mqdXYYqRi
X-Gm-Gg: AZFdTZexAuzMJyRYze/B1x9tnJhMEDv3DtFLlKdMLEXwj+KC/FvDEO3dc8lE5DL4Qqo
	RKco7izS7ZQafwYBkvo467c3xlKNqhZIXzA1d68aTAkx3AxxW1HGaIuxKGooOTcXm3ld9HpxEu7
	t3f5SGRl0Gg0iWjUen+jG4BJnYPARdJIBiFpRXVC5H/CpqHYfRqeQYrrI7f7vu9RyKiZI3BP43J
	PjgazhOk37i4PZXo19LvQd4q9fYvTcGkUJRcS0Qwkz6eundef4GrSARrFzcMIfGXagsaEUQlOCV
	27DnEBkpnZUm1u0EdFouJrFLPIJPdPibzwhcQ2f7tNUz+p8eenchXdvz1lmPJn40/b8/FBcD4O3
	GReoCyS9Exb5RaKJy0lQ3dweBVTK890spUFCWxS0bOaJ9kNWD9hf2RzDRJXvRxZ0O+bGv34ioNz
	7BqCJlz71aKsxILJCNk3w7tH+zHzs2swdtzIOKspR3I3gzyWEdHI76/c4UYunkToHji4etNV2Yl
	bIkOe/4HfLlrKCdj/yqeeDYoY34NC6CfnSpY6A7+rvb7/IUHf7KtrcbuiCn/ZVFRd3uqlxENBpm
	hSLoGvtXn1IX3Dkx9XxrBX+lw4VW91Qd7pC03mGot7Dboh3rfEzM8t/1oIsBu0MbSUSY+ozAF6m
	dJI45Ew==
X-Received: by 2002:a05:6820:16a0:b0:6d3:abd1:9b87 with SMTP id 006d021491bc7-71bdf6ffe12mr9276879eaf.45.1796653185783;
        Mon, 07 Dec 2026 06:19:45 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:72::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8350fc2sm10602515a34.24.2026.12.07.06.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:45 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 1/7] mm/memcontrol: flatten try_charge_memcg control flow
Date: Mon,  7 Dec 2026 06:19:34 -0800
Message-ID: <20261207141943.3506310-2-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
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

Refactor try_charge_memcg by flattening the nested memsw/memory
page_counter operations to separate the logic between the two.

When page_counter_try_charge is made stock-aware, this flattening makes
the control flow easier to follow since each page counter now has its
own success/failure paths.

No functional changes intended.

Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074ac..47747e3c96610 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2859,18 +2859,21 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		batch = nr_pages;
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
-	if (!do_memsw_account() ||
-	    page_counter_try_charge(&memcg->memsw, batch, &counter)) {
-		if (page_counter_try_charge(&memcg->memory, batch, &counter))
-			goto done_restock;
-		if (do_memsw_account())
-			page_counter_uncharge(&memcg->memsw, batch);
-		mem_over_limit = mem_cgroup_from_counter(counter, memory);
-	} else {
+	if (do_memsw_account() &&
+	    !page_counter_try_charge(&memcg->memsw, batch, &counter)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		reclaim_options &= ~MEMCG_RECLAIM_MAY_SWAP;
+		goto reclaim;
 	}
 
+	if (page_counter_try_charge(&memcg->memory, batch, &counter))
+		goto done_restock;
+
+	if (do_memsw_account())
+		page_counter_uncharge(&memcg->memsw, batch);
+	mem_over_limit = mem_cgroup_from_counter(counter, memory);
+
+reclaim:
 	if (batch > nr_pages) {
 		batch = nr_pages;
 		goto retry;
-- 
2.53.1-Meta

