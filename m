Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006899;
	b=pLfo4x1CPULO6btHDElO65LolwXiAtKS+uV16rgzj8qoAM/cQ9XACBKo/Mc0ZSdkJUgc
	 EYP4koqC8xuuutJ9uH9GP7mkA79v/acidgKHjoBmfCfYVXTbV/et4QJq33KQ2+8GAsRqx
	 k1eaVFkkMripqRh4MhTTf1Ru8prseq28oT9mupjfUbDswP2YTFlG8PLi0TvxuVT0gC9LF
	 la+b7dWiBhRqNWY+g+9xd4JnQbUWDGraZWP2uqxPXPhBPFG0+xaC5OmFK9pMXru5jqTsw
	 FluGea21KZ1xtAtJxITbRTZ2U4eSqGrbXJNkMbO4i+b0YgEH+ald/xVG2cIRfvmXPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
	b=RcEFnzoIJAjin+SLX2WjiPe25GWJHFwtLwVa8sEzS/N1Zf1l7HFCeJYJIBdgjMwGcURy
	 e88S1YN4mXzqYfndzxGzxOA0C1hZ/oRoyqBBqv9mewPKF9m238WIX7gtcCacQg8I1DSuv
	 JUSfk34RR4/F4FPQb8oX6RxfKaSzSV9YXDGWwpylsWWrcWWvznLxrlKJeOy7hM68EGqt6
	 6gH5o1fnoTLmBPg2/bv/fnCOL8MunLAvvrKBcpVoFSADnkIYxtWCNC2o6/RaKwuUP34h1
	 cxrcD947+VT9bw/15cDSTge4UN3seTv7+tOMnSPJ+2AtDLuXs9uHl0788EYGNT9tb1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DP9Lclt7;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2234D606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2234D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DP9Lclt7
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-716c0217635so1238391eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006898; x=1797611698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
        b=DP9Lclt7FmboIBmdMrw6ejWVO0kNtg+KZ8hZkMDpAN9szJWUj72ykanKqCdSU7Hx8G
         ciiErEXHiWIPYfo0CZlVjUaFCwTRGXRiR9J7IQECDo8kCoBZo8j2rF62kW57/jeKnhNC
         Iu6e3Vc5eJ9xVdPu9rDG0IjgWynlBAyOPh+Qx+hg6cY0txs/17CuB7GwnktBBMGz24Fm
         qSTrXcn+hVI0f8rcKku/q1L7j54xdi+S1mn6hGSPD80DfTM1/oggVDgQe1pW82nB3Ip2
         jOausok4zNYolQuzQT+EhrW9kFDk5LeQyDfRSN45tXIDC9EjjukD9BWp2lIuvleFTIB3
         lcng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006898; x=1797611698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pg6tM2G9LPHCjNjtsbETqe/hzn0tKUO1kuCkuuladLI=;
        b=INbaJGWWYHzgE/vr27dZZsGNxsXcCPjB5n4T6ubc2s7q/Ye/ZGRR9QZBKHzzC+7aQP
         fDzm8hWojfvtjggJ441iNBSBhXPPFa5q1H55hYbR26ftAoXSt+gNGGNRtzsLHpAeXp0B
         2sy+mNhBbq7S/z4Bj3XbBz3QdHx1QMUBDRT+k0iLc2oqAwRp5U9+qjIYnGa4+KNQ5zEf
         Eq1zmEfcsPIIFjcCyjdHDIN/3McvcSoE+Ewyzi9Gz4ycOfwkCea5yIWXQ3dr8HcZuXWh
         F8YAiTCF0ItJNznwzG/0TCzYxC1y/sZJJI8kHtZy4C8xBxhfHU93eYeSyMfUAfOI8phz
         wQ2g==
X-Forwarded-Encrypted: i=1; AL+hErFtx7PHrLz/5CS1AtW8OvNq4sJi/XAxB06IfZv6jDlGej92lbcJ1F6FQbsgdum/WHZJslxLnWI8e38E6x8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FCV4n5iFH7QQGlNaIqOTrF3XALIEKnpyya+4f9QBRFIng6nkV
	mgC344ds9l5qpD4pyzywDfAD32YvvFgAnGUmZpBa3nReehB7EfN4q5r8
X-Gm-Gg: AZFdTZf5aRFyUJkhmrGBxBsiH2FBVlPwetIrEi+zy2z7g2W5cVUFKPrMpxQw4Nj3b1Y
	sGcNE4b+wp7YQNa4A2AR+AnE/OhfBQkHxQMDytVkdS3pTAf/O0U+ZFmjYxk+sxa+Bqc81UPI5SW
	/n4PJ7IRL1BmnzVTff5Kqp/9FyIeU1w+WeJYngLi/0OG5twGRQFffTgHgyd2euzVA1CCXGu55Vo
	8+5Ezdr4+EpqZwpLLlVFvG0jV6ATPc5hFAeM5jYHnZtVF+AejRFlxdfVSE5aYIssoIgP2UbqlzA
	gbGlKxUh4liPD+JseOhDehfo5XNp2tBp9TjYbpPG5T4hF1yfEWZ/8uPHAwj+U8zu2kefd/rL+pU
	L/9j1u6/Up2Hmi3ibJ39QL5obSl0yJIAdG2egb/3ptIlIjR+X3vs+4Z61oYBjaoDw24nldjJpRu
	cWWfF0VP9Rx1EPCY4mIzo+6q+cSsWHz1gtZzzIecJxKJnhHcxWWi2Bjp/QwzHJMiVUDPGknyskN
	ANg9+Oih5EZmshzt6ryWAQZGHze74MOl+V+NZDFs+irnKtlDGcEHnrWIhj9NlhoawNtkkWmeS/C
	kXDXkbKJjUhoTvdT1h98kVdeFK479tQcasEr/av77UEbZ4X6/9WRmZZfaKzCMc1+kHIrGchzXPM
	freBCFQ==
X-Received: by 2002:a4a:ee12:0:b0:71a:f65d:315f with SMTP id 006d021491bc7-71c517505ccmr1101468eaf.21.1797006897822;
        Fri, 11 Dec 2026 08:34:57 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:41::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d0f995sm1766700a34.12.2026.12.11.08.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:57 -0800 (PST)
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
	Chris Down <chris@chrisdown.name>,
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
Subject: [PATCH v10 1/7] mm/memcontrol: flatten try_charge_memcg control flow
Date: Fri, 11 Dec 2026 08:34:48 -0800
Message-ID: <20261211163455.2088401-2-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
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
index 51bbe2ab2ee6c..926511a664130 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2861,18 +2861,21 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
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

