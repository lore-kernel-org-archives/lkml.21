Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399461;
	b=gdHlKTWjX8or5SGC7Em4TL9HDQrn2stv47coMoyoC4NXRhwf+iRRWg/gGpAfUX24OC5q
	 vjmsErWd6UEVM3f+6RY4p/2kUtX3PFuNvHtBzjwsY0Ue8yjbtvRlzHdg7JuPaNTHhZz9u
	 rQXK/I0ersZNXAQ5KzgdzG7i6IylKXn1F5acQeHo/OoazSmPzSKMfToeg7tIgc1LjWKuV
	 8LTWOlAx2RCzn9ZVrsaiPOuPq1JqmwJ+dg1jgXlEptJJet0thflxK6boNzGAOIJbinstY
	 VW4hEP9K0gYMAP2BceUa1F5VGUq1QoJAAekwEqJrVUoMi/9kHT/0hLi5/MGHhAlZWxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wM7b+XScYRwj5WqMLt0auh0K/u4EdutNjaMdry25ffw=;
	b=k6GNhVrvWwJ8KAU2zcSGz0Y3c0G9COP8qHo75PbYc4/vegh195AVrgpgRmcNzFiQ693O
	 3SKDJzGGIYVd/MwKJ8jmwIDVNHnPg6iibeya2k85KYquei05aL6D7xhRr/EtL8h17pWrM
	 Vqu1x/UmQVvfyiQGgH1kNwjAP97dgiosx3lKDHdHRfwBrgdllUxcoct2A+6XGa1cXCqom
	 dwaX07/wsS6b00EGxIQUMYzlOGCWugDCnnYKflqZdF73J4hK0ABYP5SFujnFE4hPb5c3a
	 0Ux+4RetJCe0djyFcPnMigADSVVREbjXLMPcMqAf6ktjw/9/9Co9IxYFVYcRbQDE8/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lf7HE8FA;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76D0606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lf7HE8FA
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1d427c42a6cso1817451c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798399460; x=1799004260; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wM7b+XScYRwj5WqMLt0auh0K/u4EdutNjaMdry25ffw=;
        b=lf7HE8FAWbtVt5eDnW92a4wIgzn0CIiLViavjg7dNSUkRM9Sszjr43ZLsPLgIeDEwp
         FsVXRXZ0pRvM53sdQ9Ry9DGuGfmU1aQJZLQHohUCMQcwfvdTVUIyCwOQF0/qt6C1kyHy
         VUUe9XVUCu4a/Wr//odNxErQErMp1XZzlbfXCK/7yT2IoT03YuqUNi5m4Hcq7MV5LR2N
         TzsUY5YF72gPjhgOjqTtDUEfP/XjhvYJbAx8HunI/pgJ7Rb/fJYRcANM2L4/AAfbmz7S
         ssBHVJ30V8Hja3smwDJULJzCbxLry2W4FBxT+P2j3scKUJo2PubBwxBCiYhvqgkN4NsQ
         Jp+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399460; x=1799004260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wM7b+XScYRwj5WqMLt0auh0K/u4EdutNjaMdry25ffw=;
        b=jUsNpFXYUu8qj0oAjaXqT9kFE1JOvFEYSBMi4shROgOB/mDRwdeYiemycrYEMOkHOe
         hboI8gB0S+K6yqhGSj7l/QSw7Zy03MUIrHM44Pr1/jAM5WDb/vm0soX9kWiQfSnGNybc
         LjWDQnyrMPpjWZH7UO8RaXahijh3lj01RJZVJeBd/pKlj1dtmQwoP6CO3j1VCntI5hvx
         ZvUeAlM4bhOCdcR1KR9Cl2/mGNdRxDjxBCDC3wwCGt4xbeBfajgmXiPIwd4rYpAAIBPJ
         ufhZJzd5cg/OFsQ3rAz0O9zeTPWUsIbvqQlvU3ci+tf+Ij3NyUkkdbtRfwGYyZtSlQ6V
         jH3Q==
X-Forwarded-Encrypted: i=1; AL+hErGIOLAz0dxDKOm4hl88xV1TcOx1dtH3imGtvL88tIVx6WtIPf60Djp8zsc4K6et/sS7hA+yVX0Y9fX8NdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWJ1Wimk2hdRMLtSBMmzA330Gy1fThbXf3ppdZDTneaJU4Hw13
	nuBmsZJiEsCuoMoByMTJAqzSMTjR2eTvzTQw7hw4fx562Xd5jcNyYCqq7JAo412W5iadVPtSsJG
	eiSLKDg==
X-Received: from dlaf25.prod.google.com ([2002:a05:701b:2419:b0:1be:3ceb:c9ad])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbce:20b0:1c3:7255:fa4
 with SMTP id a92af1059eb24-1c9b8372191mr15105741c88.28.1798399459604; Sun, 27
 Dec 2026 11:24:19 -0800 (PST)
Date: Sun, 27 Dec 2026 11:24:09 -0800
In-Reply-To: <20261227192409.3379080-1-surenb@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261227192409.3379080-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227192409.3379080-4-surenb@google.com>
Subject: [PATCH v2 3/3] mm/percpu: shrink obj_exts when profiling or kmemcg is disabled
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When both CONFIG_MEMCG and CONFIG_MEM_ALLOC_PROFILING are enabled,
struct pcpuobj_ext contains both a struct obj_cgroup pointer and a
union codetag_ref. If memory allocation profiling is permanently
disabled (at boot or after a runtime shutdown) while kmem accounting
remains enabled, or if cgroup.memory=nokmem is set while profiling is
supported, every dynamic chunk still allocates the full struct, wasting
half of its obj_exts vector.

Mirror struct slabobj_ext by turning struct pcpuobj_ext into a union of
the two pointer-sized fields and allocating one or two entries per map
bit depending on which features are active. Wrap the definition in
NEED_PCPUOBJ_EXT so builds with both configs disabled do not declare an
empty union.

When both configs are enabled, record the active entries per chunk in a
u8 obj_exts_flags bitmask in the existing 2-byte padding hole between
isolated and start_offset (so struct pcpu_chunk does not grow on
architectures with 4-byte-aligned int, leaving 1 byte of padding).
Storing the layout on each chunk avoids changing the stride for chunks
allocated before a runtime profiling shutdown, while allowing chunks
allocated afterwards to omit the tag slots as well. The bitmask is set
once before the chunk is published under pcpu_lock. In builds with
only one of the configs enabled, the helpers fold to compile-time
constants with no extra fields or runtime checks.

Fold the availability check into alloc_pcpuobj_ext() (removing
need_pcpuobj_ext()) and return true when neither field is needed, so
a concurrent shutdown cannot produce a spurious allocation failure.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Suggested-by: Hao Ge <hao.ge@linux.dev>
---
 mm/percpu-internal.h |  27 +++++++---
 mm/percpu.c          | 120 ++++++++++++++++++++++++++++++++++---------
 2 files changed, 117 insertions(+), 30 deletions(-)

diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
index c9cb948f13f5..d55d7bb530f5 100644
--- a/mm/percpu-internal.h
+++ b/mm/percpu-internal.h
@@ -32,17 +32,29 @@ struct pcpu_block_md {
 	int			nr_bits;	/* total bits responsible for */
 };
 
+#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
+
+#define NEED_PCPUOBJ_EXT
+
+/* Flags are needed only if both configs are enabled */
+#if defined(CONFIG_MEMCG) && defined(CONFIG_MEM_ALLOC_PROFILING)
+#define NEED_PCPUOBJ_EXT_FLAGS
+#endif
+
 struct pcpuobj_ext {
+	/*
+	 * All elements of the union should be pointer-sized to avoid memory
+	 * waste.
+	 */
+	union {
 #ifdef CONFIG_MEMCG
-	struct obj_cgroup	*cgroup;
+		struct obj_cgroup	*cgroup;
 #endif
 #ifdef CONFIG_MEM_ALLOC_PROFILING
-	union codetag_ref	tag;
+		union codetag_ref	tag;
 #endif
+	};
 };
-
-#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
-#define NEED_PCPUOBJ_EXT
 #endif
 
 struct pcpu_chunk {
@@ -71,6 +83,9 @@ struct pcpu_chunk {
 	bool			immutable;	/* no [de]population allowed */
 	bool			isolated;	/* isolated from active chunk
 						   slots */
+#ifdef NEED_PCPUOBJ_EXT_FLAGS
+	u8			obj_exts_flags;	/* PCPUOBJ_EXT_* flags */
+#endif
 	int			start_offset;	/* the overlap with the previous
 						   region to have a page aligned
 						   base_addr */
@@ -81,7 +96,7 @@ struct pcpu_chunk {
 	int			nr_populated;	/* # of populated pages */
 	int                     nr_empty_pop_pages; /* # of empty populated pages */
 #ifdef NEED_PCPUOBJ_EXT
-	struct pcpuobj_ext	*obj_exts;	/* vector of object cgroups */
+	struct pcpuobj_ext	*obj_exts;	/* vector of object extensions */
 #endif
 
 	unsigned long		populated[];	/* populated bitmap */
diff --git a/mm/percpu.c b/mm/percpu.c
index 60439d34040a..fe5a277aa802 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -1303,27 +1303,82 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
 }
 
 #ifdef NEED_PCPUOBJ_EXT
-static inline bool need_pcpuobj_ext(void)
+#define PCPUOBJ_EXT_CGROUP	BIT(0)
+#define PCPUOBJ_EXT_TAG		BIT(1)
+
+#ifdef NEED_PCPUOBJ_EXT_FLAGS
+static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
 {
-	if (!mem_alloc_profiling_permanently_disabled())
-		return true;
-	if (!mem_cgroup_kmem_disabled())
-		return true;
-	return false;
+	return chunk->obj_exts_flags;
+}
+
+static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8 flags)
+{
+	chunk->obj_exts_flags = flags;
+}
+#else /* NEED_PCPUOBJ_EXT_FLAGS */
+static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
+{
+	return IS_ENABLED(CONFIG_MEMCG) ? PCPUOBJ_EXT_CGROUP : PCPUOBJ_EXT_TAG;
+}
+
+static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8 flags)
+{
+}
+#endif /* NEED_PCPUOBJ_EXT_FLAGS */
+
+static inline bool pcpu_obj_ext_has_cgroup(struct pcpu_chunk *chunk)
+{
+	return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_CGROUP;
+}
+
+static inline bool pcpu_obj_ext_has_tag(struct pcpu_chunk *chunk)
+{
+	return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_TAG;
+}
+
+static inline size_t pcpu_obj_ext_stride(u8 flags)
+{
+	return !!(flags & PCPUOBJ_EXT_CGROUP) + !!(flags & PCPUOBJ_EXT_TAG);
+}
+
+static inline struct pcpuobj_ext *pcpu_obj_ext(struct pcpu_chunk *chunk,
+					       int off)
+{
+	size_t stride = pcpu_obj_ext_stride(pcpu_obj_ext_flags(chunk));
+	size_t idx = off >> PCPU_MIN_ALLOC_SHIFT;
+
+	return &chunk->obj_exts[idx * stride];
 }
 
 static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
 {
 	chunk->obj_exts = NULL;
+	pcpu_obj_ext_set_flags(chunk, 0);
 }
 
+/* Returns false only on allocation failure. */
 static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
 {
+	u8 flags = 0;
+
+	if (!mem_cgroup_kmem_disabled())
+		flags |= PCPUOBJ_EXT_CGROUP;
+	if (!mem_alloc_profiling_permanently_disabled())
+		flags |= PCPUOBJ_EXT_TAG;
+	if (!flags)
+		return true;
+
 	chunk->obj_exts =
 		pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
+				pcpu_obj_ext_stride(flags) *
 				sizeof(struct pcpuobj_ext), gfp);
+	if (!chunk->obj_exts)
+		return false;
+
+	pcpu_obj_ext_set_flags(chunk, flags);
 
-	return chunk->obj_exts;
+	return true;
 }
 
 static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
@@ -1333,16 +1388,11 @@ static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
 
 #else /* NEED_PCPUOBJ_EXT */
 
-static inline bool need_pcpuobj_ext(void)
-{
-	return false;
-}
-
 static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
 
 static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
 {
-	return false;
+	return true;
 }
 
 static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
@@ -1468,7 +1518,7 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
 	if (!chunk->md_blocks)
 		goto md_blocks_fail;
 
-	if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
+	if (!alloc_pcpuobj_ext(chunk, gfp))
 		goto objcg_fail;
 
 	pcpu_init_md_blocks(chunk);
@@ -1614,6 +1664,13 @@ static struct pcpu_chunk *pcpu_chunk_addr_search(void *addr)
 }
 
 #ifdef CONFIG_MEMCG
+static inline struct obj_cgroup **pcpu_obj_ext_cgroup(struct pcpu_chunk *chunk,
+						      int off)
+{
+	/* If cgroup is present, it comes first. */
+	return &pcpu_obj_ext(chunk, off)->cgroup;
+}
+
 static bool pcpu_memcg_pre_alloc_hook(size_t full_size, gfp_t gfp,
 				      struct obj_cgroup **objcgp)
 {
@@ -1640,9 +1697,10 @@ static void pcpu_memcg_post_alloc_hook(struct obj_cgroup *objcg,
 	if (!objcg)
 		return;
 
-	if (likely(chunk && chunk->obj_exts)) {
+	if (likely(chunk && chunk->obj_exts &&
+		   pcpu_obj_ext_has_cgroup(chunk))) {
 		obj_cgroup_get(objcg);
-		chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup = objcg;
+		*pcpu_obj_ext_cgroup(chunk, off) = objcg;
 
 		rcu_read_lock();
 		mod_memcg_state(obj_cgroup_memcg(objcg), MEMCG_PERCPU_B,
@@ -1656,15 +1714,16 @@ static void pcpu_memcg_post_alloc_hook(struct obj_cgroup *objcg,
 static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
 				 size_t full_size)
 {
-	struct obj_cgroup *objcg;
+	struct obj_cgroup **objcgp, *objcg;
 
-	if (unlikely(!chunk->obj_exts))
+	if (unlikely(!chunk->obj_exts || !pcpu_obj_ext_has_cgroup(chunk)))
 		return;
 
-	objcg = chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup;
+	objcgp = pcpu_obj_ext_cgroup(chunk, off);
+	objcg = *objcgp;
 	if (!objcg)
 		return;
-	chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup = NULL;
+	*objcgp = NULL;
 
 	obj_cgroup_uncharge(objcg, full_size);
 
@@ -1695,11 +1754,23 @@ static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
 #endif /* CONFIG_MEMCG */
 
 #ifdef CONFIG_MEM_ALLOC_PROFILING
+static inline union codetag_ref *pcpu_obj_ext_tag(struct pcpu_chunk *chunk,
+						  int off)
+{
+	struct pcpuobj_ext *ext = pcpu_obj_ext(chunk, off);
+
+	if (pcpu_obj_ext_has_cgroup(chunk))
+		ext++;
+
+	return &ext->tag;
+}
+
 static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int off,
 				      size_t full_size)
 {
-	if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
-		union codetag_ref *ref = &chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].tag;
+	if (mem_alloc_profiling_enabled() &&
+	    likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
+		union codetag_ref *ref = pcpu_obj_ext_tag(chunk, off);
 
 		alloc_tag_add(ref, current->alloc_tag, full_size, ref);
 	}
@@ -1708,8 +1779,9 @@ static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int off,
 static void pcpu_alloc_tag_free_hook(struct pcpu_chunk *chunk, int off,
 				     size_t full_size)
 {
-	if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
-		union codetag_ref *ref = &chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].tag;
+	if (mem_alloc_profiling_enabled() &&
+	    likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
+		union codetag_ref *ref = pcpu_obj_ext_tag(chunk, off);
 
 		alloc_tag_sub(ref, full_size, ref);
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

