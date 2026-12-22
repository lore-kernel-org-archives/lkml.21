Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908738;
	b=CEil5UW0hvSpgz6t+H7AmRJy3trpDUG0wKgSfMGq1szuZlIsJlvH9AEzuE2DdgwXeWa/
	 GYc01rGfKmY2Qry6B/kG9p1sRM1AYzI4EeTdUPawUvhr+PIHHAqiehds12hiMxUHtlwNe
	 fPrw/0VKuIBulBKtK7nT4myP11WLpRGX1VQe+32y4gNzLiuK7R6s0dLLCm9HUJ3ZP1zvO
	 X2WAbun8WyvlTpQgqOxOJwZHa7YnTLDDCObcgkaO4cuZ8w9qbnF4BoXuSZYbF3RC8VYJ4
	 FZiPMak4gfqKjBzZsQWLxsMe5vWaz6iIL7GnkzsZvfkFNTSZxLWKsz4FYvQWSLCMisw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908738;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qzudK988S6o4dbD3DbvnbX6nLP1uYdwnjCEBlNeMZPA=;
	b=4UINx0ZLZMtXIpBjY4OT1tS9h3t693OuQeX6mS9HbvsO0SgNrbTpmqMcqRgCC8TmDH4K
	 CINnzzk912KgA1sgQq8AMUFHdQog8a0fgbDvBg59Y9w+J8+EAeK7WQ3IfM9uf2MBOVNDT
	 yku2TYFrvcrTHsR5yc6rQkzJ35saj5HpcvpzixnvKMTzyrtAqa1iekt5rNhuQArC9COND
	 xl7/M56+YSnb8ffJG4QMBILkWSetZiDZIK9rim3BlUdDkeqbubpbgkHK32ujrdgV8DWw0
	 kL1iCFUh1EfRucwCq6VxPcRaKKKImsroj9EFbyQ4WrkFF+v6stM4sQs1TzVch3ctPTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.53
Received: from out28-53.mail.aliyun.com (out28-53.mail.aliyun.com [115.124.28.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53473606A31A;
	Tue, 22 Dec 2026 03:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53473606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06713223|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0101623-0.000530725-0.989307;FP=12552196531744951978|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=16;RT=16;SR=0;TI=SMTPD_---.kTCF8jv_1797908726;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kTCF8jv_1797908726 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:05:27 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	almasrymina@google.com,
	josef@bacik.io,
	wangxiaolei01@kaihong.com,
	arnd@arndb.de,
	wang.zhan@smartx.com,
	nilayvaish@google.com,
	daniel@iogearbox.net,
	fw@strlen.de
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] net: net_test: fix skb_shared_info alignment in gso_test_func()
Date: Tue, 22 Dec 2026 03:04:40 +0000
Message-Id: <20261222030440.2331389-1-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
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

The gso_test_func() test builds skbs with build_skb() using sizes
derived from the logical data length.  For the frag_list members, the
non-uniform layout uses 1- and 2-byte members, so build_skb() ends up
with skb->end == 1 and skb_shinfo() pointing at page + 1, leaving
skb_shared_info unaligned.  The head skb has the same problem:
sizeof(hdr) is 9 (including the NUL), so sizeof(hdr) + linear_len is
9, 17, 1009, 1509, 2009 or 2010, again misaligning skb_shinfo().

This is normally harmless, since build_skb() only does a memset() and
an atomic_set() on skb_shared_info, both plain accesses.  But with SG
enabled, skb_segment() clones such a frag_list member and __skb_clone()
does atomic_inc(&skb_shinfo(skb)->dataref).  On arm64 the LSE atomic
requires a 4-byte aligned address:

    Unable to handle kernel paging request at virtual address
    ESR = 0x96000021
    FSC = 0x21: alignment fault
    pc : __skb_clone+0x4f0/0x6e0
    Call trace:
     __skb_clone
     skb_clone
     skb_segment
     gso_test_func

Both sites allocate a full page with alloc_page(GFP_KERNEL), so pass
PAGE_SIZE to build_skb() to keep skb_shinfo() naturally aligned and
make truesize reflect the real allocation.  This also removes the local
shinfo_size variable.

Tested on arm64 and qemu x86_64: all gso_test_func cases pass, no oops
on arm64.

Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---

Changes in v2:
- Also fix the head skb build_skb() call in gso_test_func(): it passes
  sizeof(hdr) + tcase->linear_len + shinfo_size, which leaves skb_shinfo()
  misaligned on every case as well.
- Pass PAGE_SIZE to build_skb() at both sites, matching the other
  build_skb() callers in net_test.c, and drop the now unused shinfo_size
  local.
- Reword the commit message and drop the Fixes tag.
- Link to v1: https://lore.kernel.org/all/20261217065700.3594950-1-wangxiaolei01@kaihong.com/ 

 net/core/net_test.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6d7f..fbea10dea5b1 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -374,7 +374,6 @@ KUNIT_ARRAY_PARAM(gso_test, cases, gso_test_case_to_desc);
 
 static void gso_test_func(struct kunit *test)
 {
-	const int shinfo_size = SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
 	struct sk_buff *skb, *segs, *cur, *next, *last;
 	const struct gso_test_case *tcase;
 	netdev_features_t features;
@@ -388,7 +387,7 @@ static void gso_test_func(struct kunit *test)
 	} else {
 		page = alloc_page(GFP_KERNEL);
 		KUNIT_ASSERT_NOT_NULL(test, page);
-		skb = build_skb(page_address(page), sizeof(hdr) + tcase->linear_len + shinfo_size);
+		skb = build_skb(page_address(page), PAGE_SIZE);
 	}
 	KUNIT_ASSERT_NOT_NULL(test, skb);
 	__skb_put(skb, sizeof(hdr) + tcase->linear_len);
@@ -428,8 +427,7 @@ static void gso_test_func(struct kunit *test)
 			} else {
 				page = alloc_page(GFP_KERNEL);
 				KUNIT_ASSERT_NOT_NULL(test, page);
-				frag_skb = build_skb(page_address(page),
-						     frag_size + shinfo_size);
+				frag_skb = build_skb(page_address(page), PAGE_SIZE);
 			}
 			KUNIT_ASSERT_NOT_NULL(test, frag_skb);
 			__skb_put(frag_skb, frag_size);
-- 
2.34.1

