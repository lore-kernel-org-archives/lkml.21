Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399456;
	b=RyG78WmRFRPV6T2D+mdQNy0xJCf+jfJoNKuD+SWvrlNMNA3+SYFUoo5WbFdZ8FyQyZX6
	 5HlIL047JHfmz5Umv1e6NeXx/5KrVfTZL7E7P5CtqWRRI2mZ6ukB3z3Zy8Pxvv6giK6DQ
	 4gDRd9E/p/MyJJ5IOpRD9ScR0EzhniPF6SGM2CQ5msyg+jMNsHIRt2u4XA5xpSIvJbIc+
	 FkEFjey/NcSx3XIrFUVf5vCDsWAzqSG9AAMjOMaoB0xrsm64Fk1gQKLyKO99v2+KQeMPe
	 2bOLOrqgpouW4ht1JgY1EgWV3VguwK2i8BKO3zn1UVp/1Nmhf8tQ/m5UNjCv58/omUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tMKrlX4UHwFei+z0saUx8sDpDJxce4FqvU7A06Ohe+0=;
	b=sFjvMpo07z3Qi02zocfD/NNL0PCYG/CA/CSDU/6RKNJagVYdzFwuz5Ph1R9DsUbiRoX0
	 JDwFq/BnGU8DAL+Y1dUBUaGi6r1Gy9T9yc0m0iec9QSRinHMzHYFOCVxCGD/w+jsQTP2E
	 cLkM1UDf0dyWx2dFwxjfLmtFWNIlZxej5TmwOAu0qozHoAEnK/55lZDYv/3h90QJ/WGvl
	 N/aq2b5+WpugliFU0VYdVasA6AS6uwQ2opIg0AbUMxc2F6tA9Ji1Zia7E9emNax1DQD3V
	 YkJBra5kTjorfwWWxn/fOocwD0s+5dG9VVDxCm5fNlgSLJBLFBLbw+l99+TppOwku3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UvU12mfl;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D645606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D645606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UvU12mfl
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so4635843eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798399455; x=1799004255; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tMKrlX4UHwFei+z0saUx8sDpDJxce4FqvU7A06Ohe+0=;
        b=UvU12mflt91T+y5YjNk9V6n9PtAGifqvTq9Brt0jKrL7a9Dv018Ipuo+OBZtbd7yFc
         jBPeOIOHsmMYXd5mmRvJrTB1HxvIetAKwd3DakzB7EcKug8GfzAsdsosTGEwCeWFzXl2
         Uy85g/A3CIcZSi8rCFbXeZ+yLJBwslSMTzu6uqA7/ewagE339D62mc/7f8oJMbjEPA6h
         9zz7dbq09O/ClbFptDKddQ6SF12TvGhcU5pY4t3t092jlOWaCC/dbbLykwx9Al9GWwPT
         yNTBQ1KFbih5etU+iD8f/jAm24yb+l0KjnBzBqP999Z0cJU3vxRPpAPnngP+hs6QKfKS
         fUPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399455; x=1799004255;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tMKrlX4UHwFei+z0saUx8sDpDJxce4FqvU7A06Ohe+0=;
        b=K+0V18WAVfAxHiErz4YMiSedlw0m0NC7Vv597XNcuL4Z2zxXLVvk0oEXHk0q7HVO6z
         gG3nxnZbbdO6ICh9d/pxiboVuTyAMwPdeNvZhD7v/m5EoovHw0OSKqXjwVjvEDxfxdcz
         jvC84lPyzyOoELdM4i4dRsJ1TvF91L1XY4h8BIEA9ANAF45HQ5O54L7Vn7spnIP9ztlE
         iNAyqFqjsFywiVxcvAvqEdkO/64mnSb6s4XOJDcjQ3z0ATZYWrljOtuH5pzz7nokSBij
         vBBq646h7EiQr+0UFW3pmM7uKSwMgPNj7SjKT1qZGpA1UbqXH+UcRvKftnED1fJdotZX
         Is9w==
X-Forwarded-Encrypted: i=1; AL+hErFvmkZc2rWUVQ4Z7ONZEVKcKBUA15/0IVqgz/aHLtdqSysjx/MZ2eevvPiFjLmc6RSG5GXVrCMOuHVJbBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1zpsm6jLYOwgnxBKb3JK+b1bd4i0ZR/mg6B9BLPVlcT2lYmT9
	2VmeLg8FJhryrI0nV0ccKdqLzcqdwMfVrYeAH8HfYMNALvtAcq5SiJ58fBXHqSEHT0FjJIvERZW
	/FPtxKg==
X-Received: from dybrt1.prod.google.com ([2002:a05:7301:4701:b0:38a:4753:749d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d709:b0:389:cc82:330b
 with SMTP id 5a478bee46e88-38b2782e54emr23290437eec.24.1798399455156; Sun, 27
 Dec 2026 11:24:15 -0800 (PST)
Date: Sun, 27 Dec 2026 11:24:07 -0800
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
Message-ID: <20261227192409.3379080-2-surenb@google.com>
Subject: [PATCH v2 1/3] mm/percpu: move need_pcpuobj_ext() and clean up
 obj_exts ifdefs
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	SJ Park <sj@kernel.org>
Content-Type: text/plain; charset="UTF-8"

need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
there from mm/percpu-internal.h.

While at it, wrap obj_exts initialization, allocation and freeing into
helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
Reviewed-by: Abhishek Bapat <abhishekbapat@google.com>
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
2.98.0.rc2.307.g244b56dba8-goog

