Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052518;
	b=ONly7IhmpBMr3wiTeC26ZQEafsj2XtqN6NxxdyjlgA71nFDIFgyyV8Zn+hqo8qlW3/Vd
	 daIlNo3+QPmeIYp5JR21Efkl38d8XRTe7I2od06cSmElfKM3c79h7N35vAk6t+dsx8EBf
	 Sb++ljqC5sHk5qQDL+YenFFXD3jH3bi48EMHuDyftbAWeHx5Sz4/steA7Q0Lw3L58kB+n
	 3c8bTCQxO8wNh4YPT/z8WKLWQ3mgmfrbhlR7KxWbLmwoQ6V9pEtzO1UQ7OGxTdnmlIyhS
	 etqiUYJQNKi+9qs23MDagpSKtE5qxjCo5rjRxI1xaPddDOsVeHya7AGjdhrByTRS0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yvflPmTcLMJ7VdLMWEO0kI8sKFSUHOMSPbFwlIm1ddg=;
	b=k4M9IIu6UUSugUakoj32nMVTbY5hFJjrBBdXjFIzQICEQzhPjSAQ7ukvuWVmRufdhKbw
	 TpB8VjiSclztGvYHaNlhdlCxXKmhe2iG+gpb/QGY29EH7AoVJr+2fZcCMln2s58JoMk3a
	 Yxlqlvgg9Z7IBV76aHaXTk0WbeO5fEM3vu431olNr4Rrs1daZboveTpI33ITgPXHkH0RJ
	 As8WvduPNHNUgBbTzRHE6itERM/uK6C2oxThOXZovQZp5+NqZo1pMF8nkKYFgHXVpFR0I
	 zoqz5RRn3MUoY9YhgRGNt/iZ2ODPArEFGSfZuYwNrf1Oo1YkuUnzpGWxHp2ex2W6OxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7tzueGd;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41C4606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7tzueGd
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e154139479so194076b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797052517; x=1797657317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvflPmTcLMJ7VdLMWEO0kI8sKFSUHOMSPbFwlIm1ddg=;
        b=J7tzueGdcdAzqa/gq/HSxl1TED5RuLkTVHGQlN1xT8rnCe8hvE1+GOe74VhDLzGX5L
         ETxxOlEaEz+3bsUlwurHdT5DKsujgG8MhNXSMdRh+bYx66pm1eRV4TZSMrbx/C67GPXv
         C6+MuKWOyc+EboKr93jgzqbXurKxRgNre/8C9eKVacHt5leMlW3PDTYJuGQPF8r8cX7Y
         29jzFXPZqqilmfhrJdWqlK3iSyM+G7UhFsbF/m4xDDGfgwbpRhkXHOqy2dPpeQVYeK0e
         1gXCoyYs2eW0XfE6GpRQAdr5pUAoyJ6MiVK0j6isu3mkvcLqfDLp1XFFYor4wNyaLiMj
         A4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797052517; x=1797657317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvflPmTcLMJ7VdLMWEO0kI8sKFSUHOMSPbFwlIm1ddg=;
        b=kh66dx0QMlGXVw9Nt3i6XNxRA0jla/6X/8co2R0WsDTdbmu/CCet4T0/JZJvOAvy9C
         e0pMWlVyog9cglMJ1R/AO1fUEHAAK3kAeutEDw4liyg9E+Tzrl5HxYgoxqa/0D+NpaCT
         nCcq0CxbC2gMgzc7D6vKqmCJ1G1yy6yCm35cF0IgV6ZVBp51dp9nwClMnbKMFmT/NovB
         IIKbeNM7GSItpX8oF8/67GnTjjvpMJKRyezTMgyAHTsX3RBN1SjWo/9XxINpfDIJ4tWs
         KJh/w4b3ZF2cLxnGuRpqkKlITNtuBvp66rYMqJ9GAUsrOuzLtHBh56dc6Q1hYB0Xt9gp
         gsRA==
X-Forwarded-Encrypted: i=1; AL+hErFxXIeBgpbiOUwFGbCg/+hCv3VHY7kv8eVoZQ8QKOgi0JIVYiyyY4hR7c6RrZNJegy8PFaSDlVJClpB08w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1QHGN4RekyJtBUpvCvk5KZPf2z7+Vqa3jpY7/7kPefQZsHJnK
	nbQtlZGmsySt4YBuxL98IDmv4MLNSrzeS+jo3vuYkpzvuL+ml8HaJDsp
X-Gm-Gg: AZFdTZf48ayMTppkmAq5blvcBwMWtDDiJdUG8YcP1Eh3opB57m4bc1V0HC7GMBMZr2D
	P+OQ8ro+r6jRB6pYB94iPpXsEOKFEpni7W0QiHFfUE30xc882At4L1JJvoZi5atp8D1CAoXzEGL
	kECs1dWo/ifiR/3Or04tD4ChuqHca6OL8AVQ7TlR5am68rSohuQLr4OLLZqs5uefA0YLmMugspD
	IiLrLjL3PyBBEIe+LQUu9VTkFRflHjimW5/Qw4TPRS05FJMvJZugixm8MtT3cue5IemlTn4MkhZ
	Fjbx1EX2pIxiOLie8E8trfiwn2uXYqaV0teNxCrqVnALBPmMb+IXEQlRB+Pb6ezFylIYry6EkVp
	uhpRUABjm8hhbIpL91ydHOH5RSINuLCGqklCe/0oacMYQaO/ARa/x/+BNtILNf39iB7ZmySPTcD
	f80QyfJ7MRbVAuU/dkO5ytbkOYLRuDWEmE0trKG6dHgmCCpgYWvmhoRggRZfrUafnrCNmL+TXYL
	4MzUJcSI4czRSVbfmysdtg3OceMBawOqmhtyUavn9GrU1eUecCV9R+zRd32Fa95KrZJENhQY1wn
	XkSSGCrdy5HbfizzIpjQolz3/g==
X-Received: by 2002:a17:90b:2e52:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b8dd48a59emr1394849a91.4.1797052516954;
        Fri, 11 Dec 2026 21:15:16 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm3047778b3a.52.2026.12.11.21.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:15:16 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] drm/amdkfd: protect SVM range walk in kfd_criu_checkpoint_svm()
Date: Sat, 12 Dec 2026 13:15:11 +0800
Message-ID: <20261212051511.208514-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

kfd_criu_checkpoint_svm() walks svms->list without holding svms->lock,
while criu_checkpoint() only holds p->mutex. Inside the loop it calls
svm_range_get_attr(), which calls flush_work(&p->svms.deferred_list_work)
and can synchronously unlink and free the current or next prange, leading
to a use-after-free on prange->list.

Flush deferred_list_work and snapshot each range's (start, npages) into
a temporary kvcalloc() buffer under svms->lock and svm_range_lock(prange)
(matching kfd_criu_checkpoint_events()), then drop the locks before
calling svm_range_get_attr() and copy_to_user().

Taking p->mutex -> svms->lock -> prange->lock matches
svm_range_get_info() and svm_range_switch_xnack_reserve_mem();
svm_range_get_attr() already flushes deferred_list_work under p->mutex,
and svm_range_deferred_list_work() does not acquire p->mutex.

Fixes: 9d5dabfeff3c ("drm/amdkfd: CRIU Save Shared Virtual Memory ranges")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Compile-tested only with W=1 (CONFIG_HSA_AMD_SVM=y).

A few related issues I noticed along the same path, left out here to keep
this fix minimal and focused on the UAF (happy to follow up if you'd like):

- Unbounded user_priv_data copy: like kfd_criu_checkpoint_events() and
  kfd_criu_checkpoint_queues(), kfd_criu_checkpoint_svm() does not
  receive args->priv_data_size, so if svms->list grows or shrinks on an
  unfrozen process after svm_range_get_info(), copy_to_user() can write
  past the caller's SVM slice or leave trailing bytes uninitialized
  (returning -EAGAIN on mismatch would avoid that).
- Synchronous mmput(mm) under p->mutex: kfd_criu_checkpoint_svm()
  releases mm via mmput(mm) while criu_checkpoint() holds p->mutex;
  mmput_async(mm) would avoid running exit_mmap() ->
  kfd_process_notifier_release_internal() synchronously under p->mutex
  if the target exits concurrently.
- Stale count in svm_range_get_info(): svms->list is counted under
  svms->lock without first flushing svms->deferred_list_work.
- Post-unlock attribute lookup: calling svm_range_get_attr() after
  dropping svms->lock assumes a frozen process (per its existing comment);
  if preferred, I can serialize the attributes directly under svms->lock
  instead of taking the (start, npages) snapshot.

 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 42 +++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index ed5e33188..ad055e7ad 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -4337,10 +4337,12 @@ int kfd_criu_checkpoint_svm(struct kfd_process *p,
 	struct kfd_ioctl_svm_attribute *query_attr = NULL;
 	uint64_t svm_priv_data_size, query_attr_size = 0;
 	int index, nattr_common = 4, ret = 0;
+	size_t i = 0, num_ranges = 0;
 	struct svm_range_list *svms;
 	int num_devices = p->n_pdds;
 	struct svm_range *prange;
 	struct mm_struct *mm;
+	u64 *ranges = NULL;
 
 	svms = &p->svms;
 
@@ -4380,17 +4382,38 @@ int kfd_criu_checkpoint_svm(struct kfd_process *p,
 		goto exit_query;
 	}
 
-	index = 0;
-	list_for_each_entry(prange, &svms->list, list) {
+	flush_work(&svms->deferred_list_work);
+	mutex_lock(&svms->lock);
+	list_for_each_entry(prange, &svms->list, list)
+		num_ranges++;
+
+	if (num_ranges) {
+		ranges = kvcalloc(num_ranges, 2 * sizeof(*ranges), GFP_KERNEL);
+		if (!ranges) {
+			mutex_unlock(&svms->lock);
+			ret = -ENOMEM;
+			goto exit_priv;
+		}
 
+		list_for_each_entry(prange, &svms->list, list) {
+			svm_range_lock(prange);
+			ranges[2 * i] = prange->start;
+			ranges[2 * i + 1] = prange->npages;
+			svm_range_unlock(prange);
+			i++;
+		}
+	}
+	mutex_unlock(&svms->lock);
+
+	for (i = 0; i < num_ranges; i++) {
 		svm_priv->object_type = KFD_CRIU_OBJECT_TYPE_SVM_RANGE;
-		svm_priv->start_addr = prange->start;
-		svm_priv->size = prange->npages;
+		svm_priv->start_addr = ranges[2 * i];
+		svm_priv->size = ranges[2 * i + 1];
 		memcpy(&svm_priv->attrs, query_attr, query_attr_size);
-		pr_debug("CRIU: prange: 0x%p start: 0x%lx\t npages: 0x%llx end: 0x%llx\t size: 0x%llx\n",
-			 prange, prange->start, prange->npages,
-			 prange->start + prange->npages - 1,
-			 prange->npages * PAGE_SIZE);
+		pr_debug("CRIU: start: 0x%llx\t npages: 0x%llx end: 0x%llx\t size: 0x%llx\n",
+			 svm_priv->start_addr, svm_priv->size,
+			 svm_priv->start_addr + svm_priv->size - 1,
+			 svm_priv->size * PAGE_SIZE);
 
 		ret = svm_range_get_attr(p, mm, svm_priv->start_addr,
 					 svm_priv->size,
@@ -4409,11 +4432,10 @@ int kfd_criu_checkpoint_svm(struct kfd_process *p,
 		}
 
 		*priv_data_offset += svm_priv_data_size;
-
 	}
 
-
 exit_priv:
+	kvfree(ranges);
 	kfree(svm_priv);
 exit_query:
 	kfree(query_attr);
-- 
2.56.1

