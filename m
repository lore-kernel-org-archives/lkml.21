Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346252;
	b=HZAR5K4AfvFZ2X//EPKBWv5oP3crvTr+4p32X2AmMbhFN+cIptzhbL88z5uFbtd3U+F/
	 6kUT5bPWUMKr4vNIV+FwXlU4gBck1NuXiR1yX7oS9uGSXTymTu5Ec8ltLkJpvwkmlNLQE
	 ptJCqUYO7l268tKWjvm+n06yhoSDtQCXCRsbm6USp0fsRG3OJPc9p+YkLlEvmK0Mlc2mE
	 L/eqeDe5T03bM4WItgzMhMt7/9rGBMb20xjhvt+/Aa9Jf/fNny0aRh1eia/vxtBtmBALx
	 kYvfevgPRa2s8g2haQt77UyEjOHuM7+R1qQV9F3t68Y22BeiEo6gQyEVyVjl9ixB2FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346252;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=4QKY80qeExuJcvho5IBHtjliRgOHTfnjLdII5XcM7d8=;
	b=3u6vzCfLp8fDZTJ8n9XybGdTk+UkojOSftlaOQGkrFu9C1G3Hv1OGAf3sU7/AQ0z4fcN
	 RcvgrbpLEuVbRlZk7QnMMMbvr6ESXOCzxHhtO+5d3v/1RQJczHDdbi+Cr1S3iBbbA4Cwr
	 YV5wsQSVVpfZGTNGWKrjPkQCg+dlzmA+pRz/24ZlG+svm7V7uFLly3vRALBH6j0F0mb6T
	 8jDKuO5okIVxgLsbHM4E1vKnjgZQFOacqvd5rwk9u07D6Z3LvcGPd4E9Ix3yBBXKyy8iI
	 RJXK/Kydxd2nSb6TboEVVp9N0LVc7m4ChoaWtYq8x52V09GJ6qVGQMDEhax22OOSMNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJyFi+q9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26E4606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJyFi+q9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0C91F01568;
	Tue, 15 Dec 2026 14:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346252;
	bh=4QKY80qeExuJcvho5IBHtjliRgOHTfnjLdII5XcM7d8=;
	h=Date:From:To:Cc:Subject;
	b=LJyFi+q9c48XjH/IIO4Yn+UaUk2ZX8SNHp5zpCrRDfr7WTCxq1nuh3bbEemtIbARP
	 OOjmSKwkR++OqsNjIYIt3Q9Y/lF4aPisXftczTGAy649egBZGdKCknjNNglNSOMXmL
	 mIB5rtjVAqUlPerRfjvV+K6ucF70C3KB+VSRoaULTGsW2wOGX2zsSpFXqwM6QeqqPc
	 fR0xOpGOH0BZyKQjOC9NJb5b9ANBZeo5nA4CMnGrEe4A3to93un+YsKzjPJwVIMdum
	 yewWMB9FLkDHmSjHIJpghjFfcJuexXKV3oFSdYGC+DCh/T+Duev8paD9fFrBhcHDNk
	 TO6AYYx3m1aGA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A448B780043;
	Tue, 15 Dec 2026 09:50:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 09:50:51 -0500
X-ME-Sender: <xms:y1Mha2ykZVSeiWNqlMmK7YG6pZKFv1WOQk3Q5C7OPcUJrtpOmGtsFg>
    <xme:y1Mha9HdHlg42XMvKPxAUTyoVm5vJyWipvno7gQ15HxY2LsRKGaneEOzbANLGfS6k
    p-y_WFTlyjNk2CR92Df8KDuwp9UHBtWqRVyHKpyh90csyRcXnf5nA>
X-ME-Proxy-Cause: dmFkZTGPwmWA/2b+nkJsbll+FJZvNL+FOcYDHJBnVm/NeJEeoersBS904mFd79f5kLS0dE
    MRcS0kMhUYu8D9FuC7BinwJjJrKJFwjoYCPjvwqSRiiD5I9YH7NMzYzudUePtTkZRF/tdE
    TO8BJIfNjht/khWzHzc1Bt54JADMf/4Yt3kYkXrKJczYhVSvnsoKTNnDm9ZHnbn+Rax4je
    a8OAiSokbj28tGRGimiFLXN7wd3wxkoIr79/qz9eA02wIYRfttAJBy+ECd/2HomiC8he6Z
    UrhJaRBS42frclio15QXRFB0836+4QUmp4w+nHBIsVu2MFOaeeP++XCkIM4KN/rv7KRCkH
    QdhovnM4O/XzSXIaWyAsP1Irzawol6rpJ4DJxs4UChi79dvlb7QIkr4AA3Y/tw3wYzBlRv
    qH9ejAZyus1auWTSSHUOac1aRZ8e9O1VOzkdz1B74naCYPnRCLfWCBb0reVJ3XBWcjfTJi
    lyZIXCVP6PqdgJeYSlhdjuNrlUdOkps7qBtZD0uogrkb/o5q8Bost8D2U87mAybvG0xgc2
    sSF3tfipK7CiaFB62179WQswio8zZP/s1YQdwWaXdyONzk/qmCMhzyN7HlxiyF2wiJVXQx
    doGYMgFTD0fY+XY43poqqyZUYHTOweHj9P08tdVli7lUnL8qXzTumM5UPopg
X-ME-Proxy: <xmx:y1Mhazkom6XFp4J9PT9o2lM2276qE2C9TF_ZkwTOhsp3O7fTAM0bRw>
    <xmx:y1MhaziiaXm0d8y90TADtwj8W8zrYBWxmMVvWKiUEjxiIpIA1HlOug>
    <xmx:y1Mha9hERi9lUoG0jAuWpeeJC_J2bsiEGPmnqdHImf9V6y5boHsGQg>
    <xmx:y1Mha1tTq6cEv6PQg885MokYcHpR_oGPWXF9bqdr4VMQS5MOyuTKOQ>
    <xmx:y1Mha1uNMdrmXlYcFfBlBjhDb_Z9sqnx0CSBi-NNCTOLtUrVJJOgGL6->
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 60F73F6008E; Tue, 15 Dec 2026 09:50:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A59Lru3cptsw
Date: Tue, 15 Dec 2026 09:50:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Kairui Song" <kasong@tencent.com>, "Zi Yan" <ziy@nvidia.com>,
 "Yeoreum Yun" <yeoreum.yun@arm.com>,
 "Matthew Brost" <matthew.brost@intel.com>,
 "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>,
 "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>,
 "Alistair Popple" <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Message-Id: <20261215141331.35341-1-mason@kernel.org>
Subject: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The deferred split shrinker oopses if it races with the migration of an
unmapped anonymous THP.

A THP stays on the deferred split queue when it's isolated, unless
migration manages to split it. If the process races in with an unmap,
migration sees a refcount of 1, and drops the THP without putting it
back on the LRU. A shrinker that grabs the THP in between is left
with the last reference, and splits the THP as if it were on the LRU:

  migrate_pages_batch()         deferred_split_scan()
    folio_ref_count() == 1
                                  folio_try_get()
    list_del(&folio->lru)
    migrate_folio_done()
      folio_put() // 2 -> 1
                                  split_folio()
                                    folio_ref_freeze() // succeeds
                                    lru_add_split_folio()
                                      // oops on poisoned folio->lru

This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move
anon_vma handling into the anon split helper") allowed splitting an
unmapped anonymous THP.

The fix used here is to test a large folio's refcount by freezing it,
and to take the folio off the deferred split queue while it is frozen.

Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix for a regression in v7.4-rc1.

I do have a repro for this one, happy to send if needed.

 mm/migrate.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 7841968dd1f52..7a6d2115b1c53 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct list_head *pending_folios,
 	list_splice(pending_folios, from);
 }
 
+/*
+ * Returns true if we hold the last reference to an isolated folio, and may
+ * drop it without putting the folio back on the LRU.
+ *
+ * A large folio has to leave the deferred split queue for that. Otherwise
+ * deferred_split_scan() could still take a reference, and split the folio as
+ * if it were on the LRU.
+ */
+static bool folio_unqueue_if_last_ref(struct folio *folio)
+{
+	if (!folio_test_large(folio))
+		return folio_ref_count(folio) == 1;
+
+	if (!folio_ref_freeze(folio, 1))
+		return false;
+	folio_unqueue_deferred_split(folio);
+	folio_ref_unfreeze(folio, 1);
+	return true;
+}
+
 /*
  * migrate_pages_batch() first unmaps folios in the from list as many as
  * possible, then move the unmapped folios.
@@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *from,
 			 * was freed from under us, so just drop our reference.
 			 */
 			if (likely(!page_has_movable_ops(&folio->page)) &&
-			    folio_ref_count(folio) == 1) {
+			    folio_unqueue_if_last_ref(folio)) {
 				folio_clear_active(folio);
 				folio_clear_unevictable(folio);
 				list_del(&folio->lru);

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
