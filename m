Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800284;
	b=BXpi1IDrHP5d9PDlIKszpknv9VzMphZvhmF9tpJPRjenT++vuv62aNIm/2QDlUXwD31r
	 jtNhQyJTOiLVNt+EdAdeebFazTMd/frBenq+FUXlZgU2wc/NlQdu1C36K95+647MmGxUn
	 wZdG4ru24RTaiNl0J9VkaCBAIkduXGV6/EATiWj3OwwKRM149tSrFLESU6tiWdwnvOiIK
	 1yYD6mnzIh7jBB8+cvOzpF1UkBqn+5CUWeWiKOFa8SQwjvikQP0NVMjNatNCXLMcZtvpV
	 lUgFBDyLJ10NGYMdzXHIvKWKwQHqO3a0z1cxt25Kk+ofb974Q4qORaKPGjLhuPVurlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800284;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XXllWJYWFWtk+Tl3CsOCl1xhH7BVeicrqy86ooa5E4M=;
	b=o61RG33Rvm6FB9lEvgnWHcLAIvhd2UCI2OSt69gTrNWUt8U62NbJL05O34rOChPdcytc
	 bsyN6OyxgxN6R1VZQdJ+GfvtHW9h5IHKZYgVfu/C7qZb8gl7PlCj4CrTgP9I9wMy8mBMa
	 OMkrWIb6QCGGJE/XD9Eqv4ti679NXKvItRd9gFIxupB9U4NCGYh1iJZxwboSkMCnyudSC
	 wAkS1FiLEgnLu3xnPj2HHj1mFkGxH2WWXYD6LgY+nB4PJ/4aaNlrN5+BaBUJQCF72cLLK
	 mOaIODcR1mhl+5k+Mb/c8ayG/E2Iq8s17IT9vZs7HeU7EjAvw1TFiGOO3B1Hax5rXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YqXYimEb;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B52606A689
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B52606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YqXYimEb
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800271; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=XXllWJYWFWtk+Tl3CsOCl1xhH7BVeicrqy86ooa5E4M=;
	b=YqXYimEb/78kvMSnugsYHH6w5K0nZ9tsFu5iUQoe5Z6Xx8Z+JFQbxxIfxypFRiGAE0VhyV4wrqAhrLkZFmbQeV6Jf2K/qZIfwXk6AJt/dxAOE8PNbyYlqVRsa5u43uNALECcSkwH39FyVj3l6SvoECP7GYTsQvV35SbKzpZPDkg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgN._1796800269;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgN._1796800269 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:11 +0800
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
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/4] mm: shmem: retry swapin when the swap slot disappears
Date: Wed,  9 Dec 2026 15:10:49 +0800
Message-ID: <53059419f90f43fcf1a1a0380f89b53d7a071c13.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 69e77cbea3cd..7d12af659f62 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2752,7 +2752,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	*foliop = folio;
 	return 0;
 failed:
-	if (shmem_confirm_swap(mapping, index, swap) < 0)
+	/* A freed swap slot may have been reused by the time we get here. */
+	if (error == -ENOENT ||
+	    shmem_confirm_swap(mapping, index, swap) < 0)
 		error = -EEXIST;
 	if (error == -EIO) {
 		int ret;
-- 
2.47.3

