Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250993;
	b=1j0hzno65k6vqN6fviJjl2KUsx7KQBHnCOlDMHWmKCzNe/XV//sY/8SxTBVxZRHhvjnL
	 PC2f+aaVDqhc5eXLwvnvK4Q8M966EqpAurTQckauH1uCfCaGsPq1AUdexWlqmYKVVUeAY
	 rPXR7sXpzh07OU87FcgZQ8HsvmrQg+uGIG9FAN43tp+/ScVL9JbvIgu5oKZ42ijF8Sjyy
	 g2pOfGBiI+sAEweX6VFpNVzCSD0bNqzHtXEYRjYhuPKzO2J2yc4pfKmzWFal80OzmwHzH
	 FBvkHwILwTyXmLkl84OCZrZqn9u/tI1I9+4oZlHULkkEEboHkZjkhNtuuw2SVJR0KLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DM3OJUVbmjOAv+ZuqsdxO47SlfGR+fOHrugVLuVolnI=;
	b=zakMjio87b0e/COAStYgFt5/ablsvq7OE+itVBpOspqwezJy0j6N9S4IiP+PBDg7MI50
	 aAjwgeVgsTYqLV9tl3fz+t8vq2SscKfY71T4jkmdYH7iInFHRxDa/tIZp7ghEoIWWtnff
	 M9mRb9YdImGojsr1+vzzEYCxoxgeZ/Cs9Tq7XMU2GFyuDR6eYgXuaRIUwxiPuk5L55jK4
	 DI8RRWZm8X2/AqRzhrkitQyxNkqRP2C88NLbQmgmyAP92AB4XWGbko0UVPBTtOq+Qvkyn
	 YDQ8nn2x0/FKkbPzEPLGkjuvy7mnoKbXQ7Ja6YoXgX5VQFiYFslZXP9+YThGze5/7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7Id6Nof;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D4E606A339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D4E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7Id6Nof
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6798eb0d190so11006679d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250992; x=1796855792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DM3OJUVbmjOAv+ZuqsdxO47SlfGR+fOHrugVLuVolnI=;
        b=m7Id6Nofc4Rh0eDXLzyMryvuDPyzINEyGVeP8hJDgmWVNx0dp5H+LdX6jAW9FaBw5F
         2J08pcE9Hc7zetkNMfhRR01lRTJ8L5bcq600tq0HyuJm921K0OCMesxXUhDUFFbUWjhd
         T8s67dSZnrYtLPsMSSqyvMg34HZhrwUe8/QkPQmm6ZbLfqNPbDx58UGCq2MCUxXXt27J
         pVqzGm7lK3mAhUoUice+m53NcOeitXA1qzQ7bvyKfIx4gvSjbduIUSugENpxOLM9CJ4v
         bLLoRKYNWHVkrsdAOd7ssfeVWdbYqvQgbZ/THeRp4r6j+r2jpsqu6Fqbls6iuY7owRYd
         pHhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250992; x=1796855792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DM3OJUVbmjOAv+ZuqsdxO47SlfGR+fOHrugVLuVolnI=;
        b=BP7l0bUgDoPWfCO5Fanf6lHKy0Y2OIQBhHQdsANKyWIpU9Zhf3QksB7qXNSJqO41R7
         DDibh4Lkwg1NXg19QNLcqv5BgL94aQgmReclez7O08DDU9+TustzU6MeuBAtvdi6SuZL
         t8CIQ6apmDe5urPC0txVfDoVMX8lOdBxSzIUwIylcOBN+TP+sYRu6MT+aceItmX+DN9v
         f563nd0IU3V9aGD0V5jl2gO6hdUZ+aDR9hZViu1c8yH5nfC+i/qGNkHxm5d2+BAh5HLU
         ZmKwxe0Lkt7BMLC4xiiZobyQ11hyWCWjBhrAkdUBSyIfEmpjWs59cHXzScbETu+Q10My
         y3yA==
X-Forwarded-Encrypted: i=1; AL+hErFs7i/SdJYLqAtq19NjhY2tk6ok/NluAK7/KDSfFo620Y7VkCjIQVlwdvqjWAmMtP0pcBRATToto/hZAZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rlSY9na1p2VrMzohzX95PyCmAm74rhrOJh4VDCe6cbAeOIMsb
	o2bzPz9ykFfJH6SqXbPl4FC9oaHe94kuJGQpA+uf0Lg/xMAK46jiHL5f
X-Gm-Gg: AZFdTZcR2LMPPOsUrRbFsfmVyZ7WG7wKCMQrlD7Oat0aKKQuqumVkVo7l/C+BM6lQqT
	sTV5f4hNtWOZfaKJCc8/1sjY62CJj1TibrUsNr6lQSNIyWfGtzbwX2oPc9I9ISHFyyrN3szbSkF
	PhGn4ipOMhbvEUU18L/Pr3gBcvb0NJQbOUYUdQusRkspwmORW6X0zLm4J9n9lgSy18Kpg8I7UpC
	JWbZ06+ZMIifsX/sj6MF+hVBUNHUomsEoUZeKwIjXrZnMi/091B63EyuqD8GkqyE+LPuDxrlOpK
	80Eh9Y/VQQi7osynGlw8draa86JYaXSm6qSoNIRHVtC8aXfNUasHNbt1wbSxY/9qhFdtBddAffD
	iCKJlSn/225cART6c/Yg5eLK6twVAqui+/oK3rQDPRkS6jYcHWaMbPWLMywrHr30zZco/08hTri
	es/XUi+hkN3Jpw6h2RoST6z5LwYeoHE2IDt2tUYAQA+Fnh+zlc/AVqEOqRpiplitc9jh4R5YHIV
	kJ6rW0ntX6qjpM9377XbvXVv1rjyQy8QhU0Kwv+3GeL2/a0Pu5pUhbEjMxYjvle2ri6DoEQShDO
	EfvOHEB5zE7qt9JJCuq6n6EXObmQsCnVQsZvBAcr7BEk3S6soFcnDKSIp/k7zF666FOyUCyH5jw
	kxGdyJAa/TWpsjJwJOm6DO8ReFfMVRPie+mTQpRm2BjLkrwYQIh2lwaREyAaIdIQ6TQ4XK3zty+
	UO6gnFWE8//aMi1h7tKU8=
X-Received: by 2002:a05:690e:438d:b0:67c:2491:3754 with SMTP id 956f58d0204a3-67df4457d52mr11518792d50.81.1796250991874;
        Wed, 02 Dec 2026 14:36:31 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm18008139d50.14.2026.12.02.14.36.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:36:31 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:16 -0500
Subject: [PATCH 10/14] drm/amdgpu: dump the unsignaled fences of each ring
 in the coredump
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-10-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7473; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=8COZy3ITBs8e6QlPKtgDQvQiEDoxZPuaB25jblwzmuE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kaI6061LbQ7vLUx5tvEOze+7r0f0uO1wdBblsnkt
 nTusdBjHR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHPNik8M/5RL58hJ7u
 7VS+H9wS6o8u7+YrO1JXN2TTll+/6b55KN4cUM/4v9zefz2PJbJj//lFqvleH6Yf5KmSStj1OfC
 ntN+bXsKSsA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The coredump has the ring contents and read and write pointers, but
nothing to tell which part of the ring belongs to which submission, or
which submissions were queued behind the hung one.

For each ring in the dump, record the last signaled and last emitted
sequence numbers and, for every unsignaled fence, its fence context,
the ring position and size of its commands as recorded for queue
reset, and how long ago it was emitted. This is captured along with
the ring contents, reading the fences under the fence driver lock into
a GFP_NOWAIT allocation.

Emitting a fence reuses its slot without the fence driver lock, and
polled fences take a seq without a slot, so a slot whose fence has a
different seqno is skipped. amdgpu_ib_schedule() sets the size of a job's
commands after emitting its fence, so mark that store and the read
with WRITE_ONCE() and READ_ONCE().

Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 84 +++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h | 15 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c           |  9 ++-
 3 files changed, 104 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 62a0ae0aff87..3cb1927b0f47 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -571,6 +571,84 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 }
 
+/*
+ * Record the unsignaled fences of @ring: for each, where the job was written
+ * to the ring and how long ago it was emitted. Together with the ring
+ * contents this shows which submissions were queued behind the hung one.
+ */
+static void amdgpu_devcoredump_capture_fences(struct amdgpu_ring *ring,
+					      struct amdgpu_coredump_ring *cdump)
+{
+	struct amdgpu_fence_driver *drv = &ring->fence_drv;
+	unsigned long flags;
+	u32 count, seq;
+
+	cdump->last_seq = atomic_read(&drv->last_seq);
+	cdump->sync_seq = READ_ONCE(drv->sync_seq);
+
+	count = min(cdump->sync_seq - cdump->last_seq, drv->num_fences_mask + 1);
+	if (!count)
+		return;
+
+	cdump->fences = kvzalloc_objs(struct amdgpu_coredump_fence, count,
+				      GFP_NOWAIT | __GFP_NOWARN);
+	if (!cdump->fences)
+		return;
+
+	spin_lock_irqsave(&drv->lock, flags);
+	rcu_read_lock();
+	for (seq = cdump->sync_seq - count + 1; count--; seq++) {
+		struct amdgpu_coredump_fence *cf;
+		struct dma_fence *f;
+		struct amdgpu_fence *af;
+
+		/*
+		 * drv->lock doesn't keep the slots from being reused, and
+		 * polled fences take a seq without a slot, so the slot may
+		 * hold an older or newer fence.
+		 */
+		f = rcu_dereference(drv->fences[seq & drv->num_fences_mask]);
+		if (!f || f->seqno != seq || dma_fence_test_signaled_flag(f))
+			continue;
+
+		af = container_of(f, struct amdgpu_fence, base);
+		cf = &cdump->fences[cdump->num_fences++];
+		cf->seq = seq;
+		cf->context = af->context;
+		cf->ib_wptr = af->ib_wptr;
+		/* 0 while the job is still being written to the ring */
+		cf->ib_dw_size = READ_ONCE(af->ib_dw_size);
+		cf->skip_ib_dw_start = af->skip_ib_dw_start_offset;
+		cf->skip_ib_dw_end = af->skip_ib_dw_end_offset;
+		/* Set before the slot, so it is not after this ktime_get(). */
+		cf->age_us = ktime_us_delta(ktime_get(), af->start_timestamp);
+	}
+	rcu_read_unlock();
+	spin_unlock_irqrestore(&drv->lock, flags);
+}
+
+static void amdgpu_devcoredump_print_fences(struct drm_printer *p,
+					    struct amdgpu_coredump_ring *cdump)
+{
+	drm_printf(p, "Signaled seq: 0x%08x Emitted seq: 0x%08x\n",
+		   cdump->last_seq, cdump->sync_seq);
+
+	if (cdump->last_seq != cdump->sync_seq && !cdump->fences) {
+		drm_printf(p, "Unsignaled fences unavailable\n");
+		return;
+	}
+
+	for (u32 i = 0; i < cdump->num_fences; i++) {
+		struct amdgpu_coredump_fence *cf = &cdump->fences[i];
+
+		drm_printf(p,
+			   "fence seq: 0x%08x context: %llu wptr: 0x%llx dw: %u skip: %u-%u age: %lld us\n",
+			   cf->seq, cf->context, cf->ib_wptr, cf->ib_dw_size,
+			   cf->skip_ib_dw_start, cf->skip_ib_dw_end,
+			   cf->age_us);
+	}
+}
+
 static ssize_t
 amdgpu_devcoredump_format(char *buffer, size_t count, struct amdgpu_coredump_info *coredump)
 {
@@ -701,6 +779,7 @@ amdgpu_devcoredump_format(char *buffer, size_t count, struct amdgpu_coredump_inf
 				   ring->buf_mask);
 			drm_printf(&p, "Ring size in dwords: %d\n",
 				ring->ring_size / 4);
+			amdgpu_devcoredump_print_fences(&p, &coredump->rings[i]);
 
 			if (!coredump->rings[i].ring_dw) {
 				drm_printf(&p, "Ring contents unavailable\n");
@@ -766,8 +845,10 @@ static void amdgpu_devcoredump_free(void *data)
 
 	kvfree(coredump->formatted);
 	amdgpu_devcoredump_free_blobs(coredump);
-	for (i = 0; i < coredump->num_rings; i++)
+	for (i = 0; i < coredump->num_rings; i++) {
 		kvfree(coredump->rings[i].ring_dw);
+		kvfree(coredump->rings[i].fences);
+	}
 	kvfree(coredump->rings);
 	kvfree(data);
 }
@@ -946,6 +1027,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 			cdump_ring->ring_index = ring->idx;
 			cdump_ring->rptr = amdgpu_ring_get_rptr(ring);
 			cdump_ring->wptr = amdgpu_ring_get_wptr(ring);
+			amdgpu_devcoredump_capture_fences(ring, cdump_ring);
 			idx++;
 		}
 		coredump->num_rings = idx;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index c0192d0c583a..6a51fbe357dc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -31,11 +31,26 @@
 
 #define AMDGPU_COREDUMP_VERSION "1"
 
+struct amdgpu_coredump_fence {
+	u64				context;
+	u64				ib_wptr;
+	s64				age_us;
+	u32				seq;
+	u32				ib_dw_size;
+	u32				skip_ib_dw_start;
+	u32				skip_ib_dw_end;
+};
+
 struct amdgpu_coredump_ring {
 	u64				rptr;
 	u64				wptr;
 	u32				*ring_dw;
 	u32				ring_index;
+	u32				last_seq;
+	u32				sync_seq;
+	/* unsignaled fences, oldest first */
+	struct amdgpu_coredump_fence	*fences;
+	u32				num_fences;
 };
 
 /* A range of GPU memory copied into the coredump */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
index ae028eeacaed..5d16d6f5f9da 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ib.c
@@ -199,8 +199,10 @@ int amdgpu_ib_schedule(struct amdgpu_ring *ring, struct amdgpu_job *job,
 	/* VM sequence */
 	vm_af->ib_wptr = ring->wptr;
 	amdgpu_vm_flush(ring, job, &need_pipe_sync, &emit_gds_needed);
-	vm_af->ib_dw_size =
-		amdgpu_ring_get_dw_distance(ring, vm_af->ib_wptr, ring->wptr);
+	/* The devcoredump reads it locklessly once the fence is emitted. */
+	WRITE_ONCE(vm_af->ib_dw_size,
+		   amdgpu_ring_get_dw_distance(ring, vm_af->ib_wptr,
+					       ring->wptr));
 
 	/* IB sequence */
 	af->ib_wptr = ring->wptr;
@@ -318,7 +320,8 @@ int amdgpu_ib_schedule(struct amdgpu_ring *ring, struct amdgpu_job *job,
 
 	amdgpu_ring_ib_end(ring);
 
-	af->ib_dw_size = amdgpu_ring_get_dw_distance(ring, af->ib_wptr, ring->wptr);
+	WRITE_ONCE(af->ib_dw_size,
+		   amdgpu_ring_get_dw_distance(ring, af->ib_wptr, ring->wptr));
 
 	amdgpu_ring_commit(ring);
 

-- 
2.56.1

