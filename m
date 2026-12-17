Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526143;
	b=iKSKqslA9YlHo5GGHOHdFrWxq4qERLe8odeCcqBniOwXLRySB72pPRPdFVC9CV4H/VhF
	 7l3NPeqfyO4KZ8Wia1GlmHmV49LDoFp/Fslob/Ga71vNLOZS3PCiIqxJbvcp7bdDowqmV
	 93BzjMU/ypDzojz0tZi7DrFjHo7tv301WNahWTZVWEqANBfsLY2VLeF3QLddtzAeb+TqS
	 0Rk7tNBakJHR6No4+pNUg8UfU1rkE8RskC3pbzXkbDoSut5YQqL+yYHOoBQb+v9EH0vBe
	 p0m8hl+8x8k+tzXj6dlkGsr3VnOz3tZSSVsYBZAOFHcE6w7rdbKZu5C+u6id7+0ZOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EvLLbmWRLiws27z09GZ1AVUsr/3nYwi4js9z9h5oRjM=;
	b=1+JS5OUyEE2oQ1ANMHdUNBr1+t16l85DR1LhNP1n9S11cqjXQxGr3C1rZjHi3elNPfPc
	 0LfTCLs8m5nQWmOfAqNiCOpTiJ8gaVvlfOBw2big+RoejJIbvJRAPbFLiv3S8NiTWbn3f
	 PFs60gZWIiWrBemhh8qG55PgZLLPqBvGUj6m04VJYmWx1JP4UlJg3aTAn5KjxY6NA0zTY
	 qBkISYItUhSlcVTNbgczHQe8kbWBuZbGlFmonKtY7y+tvX/iw5SRIHVKtHigzxMqWbMPr
	 wwV4gj2vLkjH8QFkREkvHEkoJ7y+LN8g7iUpjqC924/RSZG0mCeKj0Nrm8cTyzgqq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONeChN68;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52111606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52111606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONeChN68
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1020801c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526142; x=1798130942; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EvLLbmWRLiws27z09GZ1AVUsr/3nYwi4js9z9h5oRjM=;
        b=ONeChN68riuI5P4zlHPYj/GEkgw4Y10+i5Qh9lme45A7rCtPQtk2X1vKgDwmmDw2SD
         rrxEk6OKxrW54QCKMcn6fQgDvn/826b8UXEeRWB/+x1nisobQkozgT2m6cbRP+US19cb
         9W0c+8uvYjCH+aP+2QlNrM3Cn4go+AsJGKXMxeqrgnDNtcK5ryxi/AclMxX3vwL2BBSI
         Uf22iV/Ik+Ymbv+rpgXsL7eCPdhhr0fLD+iOmHsXLk6i/gI+q6pdLT0hcedvuV06oRzw
         3r5eg2WD86aH94otIMcr4ccJWmAxlVK4/HshSsQi963ERhWx+3Nd/Go1Ay7VmGrRRlYb
         CQmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526142; x=1798130942;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EvLLbmWRLiws27z09GZ1AVUsr/3nYwi4js9z9h5oRjM=;
        b=uTLGbQ3D8iwppY2ZSHTF0xyWhwZM6kR1h+OvEaUzMpZzsTjemG1rs8pa7TviyhBpZa
         kqRrs7ODeUpeXSZgWvy5VimCKtBhOWKyt2Invoo+icl8RLlFwoS5Kn6w5CN6fv38sgQs
         JWUOWjXarXeJegwl4NkdDf2NQfqax8i9fLAnZQzF6+nFAecpTSOGDtvu2/RE3AX5DzVa
         jlW8JMzWYKKxiuZoRQC+ZK2Gyis7BZYzPq6u5m5iJ8VMwnT7u41UIlDkdBwGtnlNrSul
         65o0ekg79t8D9p/DNCvCuaDevpKFK98kaAuBYFarsAHWWgb8VzqQ+fBFBZF7HFCLH+go
         0yVw==
X-Forwarded-Encrypted: i=1; AL+hErGBoaMTyfcLckukCMg4j6MwE1jG8h6S8BohlXBIahXFrnBpyEUDTGB+qEMBNU0pG7soPhM8pMkAS8AHbM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uELxx6RI1Q33FvS4GPelb9hr/ao1wyf91tdOvCKRlGLkCJQ08+V
	pEkhxaGmH0GHiP2MhTdc9g0db02PknHH9XYMSsZYGr17k73N+MTWc+kG+OR/HCehhyBpdj7Jo3q
	ikeEwXw==
X-Received: from dlgv4-n2.prod.google.com ([2002:a05:701a:cb84:20b0:1b9:6547:32d4])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cb96:10b0:1b5:6e71:3f0b
 with SMTP id a92af1059eb24-1bc0aeb5237mr2180942c88.18.1797526141983; Thu, 17
 Dec 2026 08:49:01 -0800 (PST)
Date: Thu, 17 Dec 2026 08:48:52 -0800
In-Reply-To: <20261217164853.3671152-1-surenb@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217164853.3671152-2-surenb@google.com>
Subject: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
there from mm/percpu-internal.h.

While at it, wrap obj_exts initialization, allocation and freeing into
helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 mm/percpu-internal.h |  9 ------
 mm/percpu.c          | 68 +++++++++++++++++++++++++++++++++-----------
 2 files changed, 51 insertions(+), 26 deletions(-)

diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
index 8cbe039bf847..c9cb948f13f5 100644
--- a/mm/percpu-internal.h
+++ b/mm/percpu-internal.h
@@ -87,15 +87,6 @@ struct pcpu_chunk {
 	unsigned long		populated[];	/* populated bitmap */
 };
 
-static inline bool need_pcpuobj_ext(void)
-{
-	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
-		return true;
-	if (!mem_cgroup_kmem_disabled())
-		return true;
-	return false;
-}
-
 extern spinlock_t pcpu_lock;
 
 extern struct list_head *pcpu_chunk_lists;
diff --git a/mm/percpu.c b/mm/percpu.c
index 9cae47e985b6..3a42265a79bf 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -1301,6 +1301,53 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
 		pcpu_init_md_block(md_block, PCPU_BITMAP_BLOCK_BITS);
 }
 
+#ifdef NEED_PCPUOBJ_EXT
+static inline bool need_pcpuobj_ext(void)
+{
+	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
+		return true;
+	if (!mem_cgroup_kmem_disabled())
+		return true;
+	return false;
+}
+
+static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
+{
+	chunk->obj_exts = NULL;
+}
+
+static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
+{
+	chunk->obj_exts =
+		pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
+				sizeof(struct pcpuobj_ext), gfp);
+
+	return chunk->obj_exts;
+}
+
+static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
+{
+	pcpu_mem_free(chunk->obj_exts);
+}
+
+#else /* NEED_PCPUOBJ_EXT */
+
+static inline bool need_pcpuobj_ext(void)
+{
+	return false;
+}
+
+static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
+
+static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
+{
+	return false;
+}
+
+static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
+
+#endif /* NEED_PCPUOBJ_EXT */
+
 /**
  * pcpu_alloc_first_chunk - creates chunks that serve the first chunk
  * @tmp_addr: the start of the region served
@@ -1351,10 +1398,8 @@ static struct pcpu_chunk * __init pcpu_alloc_first_chunk(unsigned long tmp_addr,
 
 	alloc_size = pcpu_chunk_nr_blocks(chunk) * sizeof(chunk->md_blocks[0]);
 	chunk->md_blocks = memblock_alloc_or_panic(alloc_size, SMP_CACHE_BYTES);
-#ifdef NEED_PCPUOBJ_EXT
 	/* first chunk is free to use */
-	chunk->obj_exts = NULL;
-#endif
+	init_pcpuobj_ext(chunk);
 	pcpu_init_md_blocks(chunk);
 
 	/* manage populated page bitmap */
@@ -1422,15 +1467,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
 	if (!chunk->md_blocks)
 		goto md_blocks_fail;
 
-#ifdef NEED_PCPUOBJ_EXT
-	if (need_pcpuobj_ext()) {
-		chunk->obj_exts =
-			pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
-					sizeof(struct pcpuobj_ext), gfp);
-		if (!chunk->obj_exts)
-			goto objcg_fail;
-	}
-#endif
+	if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
+		goto objcg_fail;
 
 	pcpu_init_md_blocks(chunk);
 
@@ -1439,10 +1477,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
 
 	return chunk;
 
-#ifdef NEED_PCPUOBJ_EXT
 objcg_fail:
 	pcpu_mem_free(chunk->md_blocks);
-#endif
 md_blocks_fail:
 	pcpu_mem_free(chunk->bound_map);
 bound_map_fail:
@@ -1457,9 +1493,7 @@ static void pcpu_free_chunk(struct pcpu_chunk *chunk)
 {
 	if (!chunk)
 		return;
-#ifdef NEED_PCPUOBJ_EXT
-	pcpu_mem_free(chunk->obj_exts);
-#endif
+	free_pcpuobj_ext(chunk);
 	pcpu_mem_free(chunk->md_blocks);
 	pcpu_mem_free(chunk->bound_map);
 	pcpu_mem_free(chunk->alloc_map);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

