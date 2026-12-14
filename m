Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214894;
	b=4Dx84MFBkt+f8Se0iMKs8CNSKDsAjriE9rZN5KaRtXhaeVWBaljzhQoRf6ee/Ui8uPS3
	 WCJHapOh/0d9LM2JQuqN1uXZXixkGfANFf9Mwxprd48UXs976wZnlCLlJ4XXOWYYhAFOY
	 YoDxPEahY+iUHYLAtkaFTeIbGIoEHIemXiJbmDAuqj75LCuFVJysgZOeGNENVrgHTOVoR
	 bu32wxxiPRT4QA978YSVJxe6zRPaSpXOyMWFizWxMYrAjwQ8rQAei1Hw7Jy4uO2Tvjlqc
	 3ylhqP93GQzABRrBkURXKO33pavocuu+wZIfYwYYU2bLfofXh779sEQvsWpyozY6p2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k9coxOw4f9teGvzjAa6ph0x1kXzOcLNdri2z0GKmx4M=;
	b=SVY2KnG6Sc9WJILvYAO0YRJFfMqtiGYQcMakkm3QaDC3YImqw4ZJ9CRos7UruyB6kqCf
	 VVQdKlcjb+32Dwx5FqMuelqT2Sfy8v8VZDzinIGqgPFHCNYqZ31ZlBW13J8gSsYsW1/tc
	 il5IcQsHcPxu1O9HShBpuu3vtbu/kKCWitI6wJFv22xN8BRv9SP/DsychL1/Qfc2ZbTU0
	 ivVeeIcV2aA4qZZarBeiqu8N3ahT7Y9+gHBCxzpnWAxp2WGBE699Tjl7KuDqBHYd/VnQh
	 Z8kp+OXkfV7cLpvgdZWiIKwLCtT06dW8VRqruRsSRU3DMe0rKuXbAf28kD6uYXNe60A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R65TPetm;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4637B606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4637B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R65TPetm
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so7023779eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214893; x=1797819693; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9coxOw4f9teGvzjAa6ph0x1kXzOcLNdri2z0GKmx4M=;
        b=R65TPetmY8OAFXg5ROB1393JwIjcTfXsiagcLwOeNy5EQ09ZuXBTs4Npt28HxVCIwY
         LZ5ImA0xOv3ECA2hpspB8TMpmMRTrIvx+ehOW3YHAWRz4FdJcRXk7jmJitNALGD9Dj15
         oGx18nNlJayrGVmq+x91GezPI5OS+0AwiqCMJrqlwR05cayy1D//tI8DP5WpoOefiVmb
         RaUuUyaH8CxhBqrRE5wCGXo/oooBo5uNoZCEMXkDYrr6KwzxwQeKUYTZMGyFfvrY6QLE
         1L+PLbDRSh3uNP+50XeNK1qH1Mg5M2ORVocNo5DwaRyDE4Og1pKGsDZsc4fdnrXWMdjg
         dVqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214893; x=1797819693;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9coxOw4f9teGvzjAa6ph0x1kXzOcLNdri2z0GKmx4M=;
        b=eirgfCXW7TmofSyMklL236poB5iLD2Le2++cS9hMOnc2zO5ZnbglbeVVNoLEeZ1ZBD
         +qixvGarMhf4i7JQ+xXxPMPsTtRq8CJf6Tb8gFvOGJ4NxlvBTVZGwwzenE2SqGS3D8MB
         FAj3cJaxRBemlvj20qfL6vAbxHTEXQinw3/vCRqey+g7zHIrFZB9Ez1GtasDQCF1d7yg
         l1ZY5PiPtqAo0G31MdZQfuyKr7a4GcTWNsNLSOMLYA6J4RmFa5QVm3TAnkhJzgZncrKX
         SWK3JRx3EP5pDGmWdMaRRaNpO9kkw8yqvA7S9eJRHVjtQIopH5hz4URtE6e/YR2iA0wl
         x0yA==
X-Forwarded-Encrypted: i=1; AL+hErFH/Sl41jkxirSf5622LiaqTmW57UMyxNggkCDXk4Iazcmj5uJ+z4jctJC6/4BGq/RBAYQiRG2ySLaMObE=@vger.kernel.org
X-Gm-Message-State: APuU4Z90GF3CoIADto5bH6Kyu0j0Vp8vJpqYW3k0WIbqR62jereWQlhE
	LCv/N3wrAaGkPSTLQrhex0ACqCgTd/QORsCjmNJeIIWlYpv6tRiUX5peRJJvn9U1Qhl7TK/JNwJ
	i4bM8Dg==
X-Received: from dlad28.prod.google.com ([2002:a05:701b:221c:b0:1b7:7751:f9])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2391:b0:389:ae9d:d3dd
 with SMTP id 5a478bee46e88-389fc9a2c06mr6804009eec.40.1797214892966; Sun, 13
 Dec 2026 18:21:32 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:23 -0800
In-Reply-To: <20261214022125.150073-1-surenb@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-3-surenb@google.com>
Subject: [PATCH 2/4] mm/vma: return distinct error codes from vma_start_read()
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vma_start_read() reports failure in two ways: ERR_PTR(-EAGAIN) if the VMA
got detached, in which case the lookup should be repeated, and NULL for
everything else. The latter lumps together a write-locked VMA, which is
worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
which is not going to go away by retrying.

Give each failure its own error code and stop returning NULL from
vma_start_read():

  -EAGAIN     the VMA got detached, repeat the lookup;
  -EBUSY      the VMA is, or appears to be, write-locked;
  -EOVERFLOW  the VMA has too many readers.

Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() too
and update its users in fs/proc/task_mmu.c accordingly.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 Documentation/mm/process_addrs.rst |  8 +++++---
 fs/proc/task_mmu.c                 |  4 ++--
 include/linux/mmap_lock.h          | 19 ++++++------------
 mm/mmap_lock.c                     | 32 +++++++++++++++++++++---------
 4 files changed, 36 insertions(+), 27 deletions(-)

diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/process_addrs.rst
index 04b649818cc1..e2f00cf3f12c 100644
--- a/Documentation/mm/process_addrs.rst
+++ b/Documentation/mm/process_addrs.rst
@@ -801,9 +801,11 @@ reference counter and sequence numbers belonging to the containing
 :c:struct:`!struct mm_struct` and the VMA.
 
 Read locks are acquired via :c:func:`!vma_start_read`, which is an optimistic
-operation, i.e. it tries to acquire a read lock but returns false if it is
-unable to do so. At the end of the read operation, :c:func:`!vma_end_read` is
-called to release the VMA read lock.
+operation, i.e. it tries to acquire a read lock but returns an error pointer if
+it is unable to do so: ``-EAGAIN`` if the VMA got detached and the lookup should
+be repeated, ``-EBUSY`` if the VMA is write-locked, or ``-EOVERFLOW`` if there
+are too many readers. At the end of the read operation, :c:func:`!vma_end_read`
+is called to release the VMA read lock.
 
 Invoking :c:func:`!vma_start_read` requires that :c:func:`!rcu_read_lock` has
 been called first, establishing that we are in an RCU critical section upon VMA
diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 1a3e04c4fd78..c7394f80157e 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -219,7 +219,7 @@ static struct vm_area_struct *proc_get_vma(struct seq_file *m, loff_t *ppos)
 	/* Store previous position to be able to restart if needed */
 	priv->last_pos = *ppos;
 	if (IS_ERR(vma)) {
-		if (PTR_ERR(vma) == -EAGAIN && fallback_to_mmap_lock(priv, *ppos))
+		if (PTR_ERR(vma) == -EOVERFLOW && fallback_to_mmap_lock(priv, *ppos))
 			goto retry;
 
 		/* Advance to avoid spurious buggy seq warning in dmesg */
@@ -541,7 +541,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 		return vma;
 	}
 
-	if (PTR_ERR(vma) == -EAGAIN) {
+	if (PTR_ERR(vma) == -EOVERFLOW) {
 		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
 		mmap_read_lock(mm);
 		vma = find_vma(mm, addr);
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bada7a03ddf4..e42f391a8ab7 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -246,6 +246,8 @@ static inline void vma_refcount_put(struct vm_area_struct *vma)
  * VMA can't be detached while we are holding mmap lock, therefore in practice this
  * function can fail only when there are so many readers that vm_refcnt overflows.
  * The failure case is very unlikely and is already annotated as such internally.
+ *
+ * Returns true if the vma is now read-locked, false on vm_refcnt overflow.
  */
 static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int subclass)
 {
@@ -260,17 +262,7 @@ static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int
 	return true;
 }
 
-/*
- * Use only while holding mmap read lock which guarantees that vma lock is not
- * contended (nobody can concurrently write-lock the vma). vma_start_read() need
- * not be used in such cases, as the mmap lock already excludes VMA writers so
- * its sequence number checks are redundant.
- * This functionality is used to obtain vma read lock and drop the mmap read lock.
- *
- * VMA can't be detached while we are holding mmap lock, therefore in practice this
- * function can fail only when there are so many readers that vm_refcnt overflows.
- * The failure case is very unlikely and is already annotated as such internally.
- */
+/* See vma_start_read_locked_nested(). */
 static inline bool vma_start_read_locked(struct vm_area_struct *vma)
 {
 	return vma_start_read_locked_nested(vma, 0);
@@ -551,8 +543,9 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  * Locks next vma pointed by the iterator. Confirms the locked vma has not
  * been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
- * Returns either a valid locked VMA, NULL if no more VMAs or -EINTR if the
- * process was interrupted.
+ * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if the
+ * process was interrupted or -EOVERFLOW if the VMA has too many readers, in
+ * which case the caller may fall back to using the mmap lock.
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index e2651ebfd689..83dda71b59c4 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -217,8 +217,16 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * using mmap_lock. The function should never yield false unlocked result.
  * False locked result is possible if vma gets reused and attached to a
  * different mm before we lock it.
- * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
- * detached.
+ *
+ * Returns the read-locked vma on success, otherwise one of:
+ *
+ * ERR_PTR(-EAGAIN)    - The vma got detached from under us. The caller should
+ *                       repeat the lookup, it will find a different vma or
+ *                       none at all.
+ * ERR_PTR(-EBUSY)     - The vma is write-locked. The caller may wait for the
+ *                       writer by taking the mmap lock.
+ * ERR_PTR(-EOVERFLOW) - There are too many readers. The caller may use the
+ *                       mmap lock instead.
  *
  * The RCU read lock must be held by the caller.
  */
@@ -241,7 +249,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	vma_seq = READ_ONCE(vma->vm_lock_seq);
 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
 	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
-		return NULL;
+		return ERR_PTR(-EBUSY);
 
 	/*
 	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
@@ -253,8 +261,14 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 */
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
-		/* return EAGAIN if vma got detached from under us */
-		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
+		/* The vma got detached from under us. */
+		if (!oldcnt)
+			return ERR_PTR(-EAGAIN);
+		/* A writer is excluding readers. */
+		if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
+			return ERR_PTR(-EBUSY);
+		/* Too many readers. */
+		return ERR_PTR(-EOVERFLOW);
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -284,7 +298,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
 		vma_refcount_put(vma);
-		return NULL;
+		return ERR_PTR(-EBUSY);
 	}
 
 	return vma;
@@ -301,7 +315,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	vma_refcount_put(vma);
 	mmdrop_async(other_mm);
 
-	return NULL;
+	return ERR_PTR(-EBUSY);
 }
 
 /*
@@ -410,7 +424,7 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
-			vma = ERR_PTR(-EAGAIN);
+			vma = ERR_PTR(-EOVERFLOW);
 	}
 
 	mmap_read_unlock(mm);
@@ -466,7 +480,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	}
 
 	vma = vma_start_read(mm, vma);
-	if (IS_ERR_OR_NULL(vma)) {
+	if (IS_ERR(vma)) {
 		/*
 		 * Retry immediately if the vma gets detached from under us.
 		 * Infinite loop should not happen because the vma we find will
-- 
2.56.1.987.g2ec0ab4260-goog

