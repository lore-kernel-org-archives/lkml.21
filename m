Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707813;
	b=H8+09nufllcJM6QLNx8HmDl3pqCV/Tt5uq/1MD+eyoK4tTPbehI+ISV2FXUJTIcCHayu
	 YAiGLyyBdV+6fjKWJzWRFYgMwfW/vSTWWUtkLsnDoiZjywBG1CR2/4Gorx+1vLr+kwblO
	 bIeHe3oqeLrPcjM5TesScYpfRBMJeeLto4bmHEHtsjg48d5jocgwX/ZTonZj9/Vt8DqSr
	 Q6WInhsXmDsiRVqA6C9Zy4gUOh0DS5yMaHQxE0WlqsmJNinzRvFLbNKp3maX/J4q2BJno
	 +SOUBCf9kEFiEm+p42IqDzgEQAPh5pGhP7IXdizHrnMo7JptL34q7hslKFrNvS5RVCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707813;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sfmpjasGXIzlNuFNYfU0pcV8Y2VYbtLL07Kp92Gx5zQ=;
	b=mAr9KrqJvrtuil3a2F3WslAzabAn+0j8PJqsy4FmEsWehaZFtbjJ3GCgwJ6fewAoEqQU
	 9jlkF3VMfpdQyJyikHq5ICD0QlkJN4ROq99P3noUdsdlrtU1EUnZws2hC5H02kP8JFLcu
	 liBoXlAf3FkxgAH22ykHqfS/0TIesbNs8+Qrt/fXgICjb91WNC8Xn9fVRbCCCal5fuS2U
	 j8574ry7TmIHyAi70ioU5mFuC09wZA6X7NkMtw+fo/ab93Fu1whglzPe3Hp5FzdC5UhLN
	 g+Gtj/AFN8dg0YtKher8E6PtRuJcMh9OiiFNDEMChrXxRQZpnIi4TWlSPfl9dgb7qyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gnsbee5C;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3F9606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3F9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gnsbee5C
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707804; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=sfmpjasGXIzlNuFNYfU0pcV8Y2VYbtLL07Kp92Gx5zQ=;
	b=gnsbee5C28hsgl890rFHu5UwwYQWnUqlEEAFa1fxemuFdTCyF+6N048zVm0zIGsHN/wLE83ml7kO27KMwKByaLsSxBg43h56LZWrsUrL+gNC1El4CNan9P35rZgKBz4nvBGQT65xsF3XKpVtleazoVhXyT172zCqzXk1h6VxH2c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixOp_1796707801;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixOp_1796707801 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:30:03 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] mm: shmem: retry swapin when the swap slot disappears
Date: Tue,  8 Dec 2026 13:29:43 +0800
Message-ID: <6f0900082f2c2a65b3045d565141cfde1e527c66.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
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

On SWP_SYNCHRONOUS_IO devices, concurrent swapin can free a slot before
swap-cache allocation checks it, returning -ENOENT. Reclaim can reuse the
slot at the same shmem index before the final mapping check:

  CPU0                    CPU1                    CPU2
  shmem_swapin_folio()
    shmem_confirm_swap(..., S)
    shmem_swap_alloc_folio()
                          shmem_swapin_folio()
                            ...
                            folio_put_swap()
                            swap_cache_del_folio()
      ...
      __swap_cache_add_check()
        -> -ENOENT
                                                  shmem_writeout()
                                                    folio_alloc_swap()
                                                    ... (publish S)
    failed:
    shmem_confirm_swap(..., S)  <-- matches; error remains -ENOENT
    return -ENOENT

Callers retry only -EEXIST, so this causes spurious SIGBUS or skips
partial truncate/hole-punch zeroing. Convert -ENOENT to -EEXIST even when
the swap value matches again, forcing callers to reload the mapping.

Again, the race is hard to hit in practice, so it's not urgent.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e239709d-95e2-4d9b-bd59-263488f32879
Fixes: 02d733a7ec1d ("mm, swap: unify large folio allocation")
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 315070c33e6d..074f2ef36281 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2745,7 +2745,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	*foliop = folio;
 	return 0;
 failed:
-	if (shmem_confirm_swap(mapping, index, swap) < 0)
+	/* A freed swap slot may have been reused by the time we get here. */
+	if (error == -ENOENT ||
+	    shmem_confirm_swap(mapping, index, swap) < 0)
 		error = -EEXIST;
 	if (error == -EIO)
 		shmem_set_folio_swapin_error(inode, index, folio, swap);
-- 
2.47.3

