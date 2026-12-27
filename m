Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380055;
	b=kcFTGYS3JITPYq9xOSJ22JV9ZbdmTDwjxkzkTNWnLJQdEk/HXJrpE0fKRiJlf0zV2GlY
	 Izryb9HnZnfkm/PmCjZyAtu+LxatjsHgQlfx0XK0+ttPJXQfoXKYW6ISFk+Aer5lj4nVQ
	 hhlX/WffjRheDkSiysFSu75e9bdetVioe/oHhOYIJmYkyw/JwVOLpaZagGfukxfsQMama
	 e6MFuK7ZHr4wLIw3nvP18Whpy/5E4nXRTKU4pNiILjyr0bMNYfcAVVOSQznlBEHGg6Mba
	 5i+D2KoT+wfiWe8mgCwYBussF5IvYK3Au/pDe0aCeFqCWDUXyUs1H6b30bSTIQ4TlRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swh/hjlD24HMXoLkmPs89MDvLJrNl7YuN+pj1eA2h1E=;
	b=lfK7Ju+A/EJep6yaHXIsMOuRzoNO2qHSvr9tilrEOtzmrCqzFFLXymLg2+enou6ipX0m
	 JFVNkO2YA31hGc44us8+i1j7IHaoQdBZPI0qDAaYgUqvuCMfwEHxelyoTNHv8Hi/sc8SW
	 q84fwUgxTKbZhtLO5jHNvISkLYcRcxiMewzovYESQZN9syCItmDrYfsJMRFX0vQdpFhk0
	 64md50bk0lHWhbC5WHRmJZUgspZ8z0oESMvxqeAt0OXMgpHeFlxWL7U9K72dZv6xXppxK
	 xO9/snALUwQCBCIwneOe/7VFQ0tjYY0L+HSNKHHbO7XVHYoJQO58ctlJPKzM3B7iDzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k57I2PEn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF22606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k57I2PEn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38A41F000D9;
	Sun, 27 Dec 2026 14:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798380054;
	bh=swh/hjlD24HMXoLkmPs89MDvLJrNl7YuN+pj1eA2h1E=;
	h=From:To:Cc:Subject:Date;
	b=k57I2PEn4WWcnEq0HgqrbO3pUNXtRafDO1U3N89HEzttEeklgbJgfZS1zwHRKcQir
	 wF8pGjv+CecV4QqFkSI+PSS9d9ugNgIy7Coo8SJrr56pj1hVrUD7WZodw7GtqBKWRc
	 IcppxMs4LMQfE5gkUaYSznUIejzHRk+8/bhyMTxzgvAaMlRnq9lAigy0GFqc/zuzvP
	 8m9XeqxWf2duf5Lg78VTuEPkkwvHDIUL5Yz3DS+df9Of7+YMKREnfiAM/S70TZTj4W
	 37vPncABthvJfqcgkhHoACyvHsTaPsA9TUpK5rl0qGwWZzIauwgS85gomfl3aV5kDo
	 00OSoFkjHfC5A==
From: Sasha Levin <sashal@kernel.org>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Sierra <alex.sierra@amd.com>
Subject: [PATCH] drm/amdkfd: keep an SVM range whole if splitting it fails on unmap
Date: Sun, 27 Dec 2026 09:00:52 -0500
Message-ID: <20261227140052.3384797-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

If an allocation fails while part of an SVM range is unmapped,
svm_range_unmap_split() dereferences a NULL pointer. The task dies in
munmap() with the lock of the range held and then hangs in exit_mmap(),
where the notifier takes that lock again.

The function runs in the MMU notifier and ignores the result of
svm_range_split(), which leaves the new range NULL when it fails. After
a failed first split it reads tail->last, after a failed second one
svm_range_add_child() writes through head. With the first allocation
failed through failslab:

  KASAN: null-ptr-deref in range [0x0000000000000098-0x000000000000009f]
  RIP: 0010:svm_range_unmap_split+0x124/0x6c0 [amdgpu]
  Call Trace:
   svm_range_cpu_invalidate_pagetables+0x856/0xb30 [amdgpu]
   __mmu_notifier_invalidate_range_start+0x31f/0xa90
   unmap_vmas+0x16c/0x380
   unmap_region+0x154/0x260
   vms_complete_munmap_vmas+0x380/0x8f0
   do_vmi_align_munmap+0x3d3/0x460

The notifier cannot report the failure, and a failed split leaves the
old range unchanged. Keep that range, with the unmapped pages in it. If
only the second split fails, add the range that the first one made.

Validating or migrating such a range fails with -EFAULT at the unmapped
pages. Without XNACK, the queues of the process can then stay stopped
after a later invalidation. The range goes away when one munmap() covers
all of it, or at exit. Dropping it instead would take memory from the
GPUs that the application still has mapped.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 4683cfecadeb ("drm/amdkfd: deregister svm range")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index acc7689ecbd11..c2b6c0faf0024 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -2676,11 +2676,21 @@ svm_range_unmap_split(struct svm_range *parent, struct svm_range *prange, unsign
 	if (start > prange->last || last < prange->start)
 		return;
 
+	/*
+	 * A split allocates, and a failure cannot be reported from here. The
+	 * range that was to be split is unchanged then and stays as it is,
+	 * with the pages that the caller has just unmapped from the GPUs.
+	 */
 	head = tail = prange;
-	if (start > prange->start)
-		svm_range_split(prange, prange->start, start - 1, &tail);
-	if (last < tail->last)
-		svm_range_split(tail, last + 1, tail->last, &head);
+	if (start > prange->start &&
+	    svm_range_split(prange, prange->start, start - 1, &tail))
+		return;
+	if (last < tail->last &&
+	    svm_range_split(tail, last + 1, tail->last, &head)) {
+		if (tail != prange)
+			svm_range_add_child(parent, tail, SVM_OP_ADD_RANGE);
+		return;
+	}
 
 	if (head != prange && tail != prange) {
 		svm_range_add_child(parent, head, SVM_OP_UNMAP_RANGE);

base-commit: ae2f68e630bd66053222e7b3400ceed79586b381
-- 
2.53.0

