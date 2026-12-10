Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866619;
	b=w9tObjXJSJBtZpFb+SMIY5bTRtENGG3kZvHvytq2oRVjY65pb4SdMUDqegs+81HbetvQ
	 k7LJ285UGEH+jhdgrCE7BIo4+JLrdNCj+NpQ/FMG1aLLppHuuAO5ClDyb5w39dkFe0BX9
	 mlmshdK4gY0VhoK4EkKKWBwOyDYuj2oSJDDtDjs34WufLDMzxDua3/LMyyrYQ1025MqsG
	 xGsg54KYHq2f6ou3LYQXpNzCkeyrzg8yjk5qJ5ENewpsNwiXdVmuy40pFti9r4hoBfttR
	 09b1UQYJug5QSxSLBIDduH5yeeq535gvb7mib8RYMfbcj/vZTaDiJ6aO+uVgAifI9Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866619;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AnVN7Abdj8MRJud5XkUQqcTUyF3XFKfwYcKz2ytpyT0=;
	b=ucmhnjCLA0YMrhBQ9O+dGWtwg37dCeD6uWyCPFALdjViV5JcO0mxxkmsJhAc0GD8sDnL
	 lBXSxXQdjVsTIDLxTJitZFUeRfeaoHNA3trcR5CZuhUZ8loy7X8/WbjFnqztERwBXSsXi
	 ytjX4Zv2EgOwe5sfatP6q04a8F9ZKvlgrKMbdT9A5Umly3haYg3ylZUpo3Mjw5pesvqs0
	 Dboo517bJe2qowgMBdduWOui4Rg6QQZEH9NlhSEoUvx/UxVJFuwQ7u38dYan4QjAlyXlx
	 ZXDGY8C8ylthFXTp4a/cZCtQX1ZUisMtQqTMzT1psZTF1KYZu/eE5e5HcolfUn30Nfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="paD/eoT6";
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DC9606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DC9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=paD/eoT6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866615; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=AnVN7Abdj8MRJud5XkUQqcTUyF3XFKfwYcKz2ytpyT0=;
	b=paD/eoT6vaD32dWECgPPkAW+DNLpKB0j54XPRtKl4gqHtFtO4zLUusZDO78tNfbXKL9K71vn8sT0GvL9Im8xd7tmSuw0IsDrPSsOLo0t5zNLRnhvHD93dVtWKRwZ3JcIB84Na/53cSXwrceYCeVtuhwxCVY0w+SFeBse0828lu0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxupp_1796866613;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxupp_1796866613 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:55 +0800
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
Subject: [PATCH v3 3/4] mm: shmem: retry swapin when the swap slot disappears
Date: Thu, 10 Dec 2026 09:36:36 +0800
Message-ID: <1b57d2173d15c596d205b357d582165c20d27fdb.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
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
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 50ebd49a0cc7..e469ead6f860 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2760,7 +2760,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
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

