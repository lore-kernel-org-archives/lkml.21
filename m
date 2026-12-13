Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154797;
	b=Cn2Inx+TSx4148zH+CCUXCucUGMfn6Wl1whwCz+7VZ3zP5Xh21fSDSF6/8oGJ8AplbrH
	 jA2ZTEv1lmd4YsIKB0RcXl7NIAarchNKWrtntnqm6AgSwoAbFdIRAPdyCv5eG1WkF+97a
	 o5jnoF4evJ0nIcridDGqV+xhQBME75652sgkzlhcKRdt76nB0BZ5npXlVF1pQkoXMznW2
	 7q8uFWJV6bgfericztRonxinIzfVRvUJ1PZtUBYDMOk8/agcf+CEsgBfNzslSYIooY/nU
	 tOg5RqKPuh5SzIdjXbVhk77mzWXJweIMOSlSmkRfBDzNz61j2xplRquwmSAa1MKBFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154797;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=X30M6XtIb+Xzym/YYHNZ5T1sh1sQ9Fc+9fSgO/CoBCI=;
	b=aeE3BZYCb6OLnKIJXNq6UXCmdTrq6PZXbh1Qqrqt6xa9HW4IsFLWcFMR1QYj3xisWTJc
	 eZ1HkLGfTYpABhQJt80LoxaqgLLRysZDhiCRL3e6laTkhXOvyS0FpBURGNTh4QsWQPBD9
	 Y6dVruwnMJOa2KnsK54pZUJHzGAB5K5E2pwFT2HopRMrkKPanYkKDNBPr5ZzmSKbKVwZC
	 OX+/t78+Vujmex4rrZpO3lpx+a0cOZwyuURfzFUEcePSB0sQzgI6zv/m+ZDAZ1lhQMA4r
	 btjgG//DoCUpWsWx7CttWC2bLyVmjOi5w+T3c9G5uaqmi86/5PvC/7Os79A/v83TvHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIl3YjEg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEB5606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIl3YjEg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D951F01569;
	Sun, 13 Dec 2026 09:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154797;
	bh=X30M6XtIb+Xzym/YYHNZ5T1sh1sQ9Fc+9fSgO/CoBCI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JIl3YjEgMa/yGgOLoXgfdd/Al6nU9TtYLnfBk70/GEjumOoAaJbTutbVxrTQwXWQa
	 JI7jHHpi+009h+dKdUEI9pg9zlPEq6ieh+5Z254QWQN/iZYVNftdJDJ7DkvKdk1jVw
	 L141Lo2VJia7rpl8otNY1qsXmSK31xuWZZDW/95xg+mbwteZPPooa0TnmoA3EqoHhO
	 DKpBkcpv1FdQBmuTB7nazWy/4E/XYsC2Q5dwyTgAty+DAMDAKMMbDa9JyMafjrdIvR
	 SOP8LImis+ma7mGqG8wIjQFLmvl0rxwTesqY2mLciL2+/sj3jZ89SMBJYPa9NW6fP7
	 ANLB8Y0X3hgzg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Sun, 13 Dec 2026 11:39:49 +0200
Subject: [PATCH 2/2] userfaultfd: move write-protected holes like holes in
 UFFDIO_MOVE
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
Message-Id: <20261213-fixes-uffd-move-v1-2-41bf8de56e45@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
In-Reply-To: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev

With UFFD_FEATURE_WP_UNPOPULATED, UFFDIO_WRITEPROTECT puts uffd-wp markers
into empty PTEs, and so does PAGEMAP_SCAN with WP_ASYNC.

move_pages_ptes() treats only pte_none() as a hole and fails on any other
non-present entry that is not swap with -EFAULT.

For example, moving a range that was write-protected while partly
unpopulated fails with -EFAULT at the first unpopulated page, even with
UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES.

A uffd-wp marker in an empty PTE has no data to move. Treat it like an
empty PTE: skip it with UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES and fail with
-ENOENT without it.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-5f33b673-0c7c-4b59-b85e-71d45e428896
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/userfaultfd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index d445749f97430..2a43d03371d09 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1522,7 +1522,7 @@ static long move_pages_ptes(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd
 	spin_lock(src_ptl);
 	orig_src_pte = ptep_get(src_pte);
 	spin_unlock(src_ptl);
-	if (pte_none(orig_src_pte)) {
+	if (pte_none(orig_src_pte) || pte_is_uffd_wp_marker(orig_src_pte)) {
 		if (!(mode & UFFDIO_MOVE_MODE_ALLOW_SRC_HOLES))
 			ret = -ENOENT;
 		else /* nothing to do to move a hole */

-- 
2.53.0

