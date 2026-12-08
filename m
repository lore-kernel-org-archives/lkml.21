Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768495;
	b=OhnIwdqQ01jpaK1fIKGqbdM1W3KH9dPqF5G/44ZaW7SxUIuRBKYoMYBIRDhNHr9r2z0P
	 3MzPNxwLeekye30jW9W0B3tk/LR9wANc2JQPKZk9GeZu+a1iXTspwHBjR6C2Hd5mCIVlZ
	 4RvzI4Hs1Y15l3kGS7QP3yaOUtv6uTjBZaZFWjYmqThgx60UMFnunrsgB2ob7iYkc0DV/
	 eNmadP6JmSJTydNtb0Q4zVTpCc5LNR+jMz0unAilp4XH1RioDCP0aIBXErARZA/AIWHow
	 UXcbVVtGOYrg2gxkk6pCQ54dws10lrRB1tKWupGRIPgSz3QcYJMf5wWbmdxJ7lQiTjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768495;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JlaqZ30Y8g4RwuMYlAwBjJQCUPpXrMYXj1n2SEuQNQ8=;
	b=o8Bny90zm2IkJViBPkDXTqVTfXQq4wBzSs5Ei7aObMesu1F3cb2UCE04v7zxl7ii8H9B
	 xyANOTFYYJsv/l1aW5BJjWv6eV8YUviJHF87Cszb2UmGUGgFiVlRZdtDAqAIZEWbsEJx5
	 lKxi9gCbmyGv6C0UXCrXWxOvuh5SUJfP7kCUfZYEtM1wfnrVb1h4mGvRR5mcdnuRN/RrB
	 K/WeBis9OhU91QAR0awrt2wNh+y5jaafk5tb9WxC8SrITTtJwIpHc8YJuCeRwyYqwhba6
	 9ih3cYfqMlz/ajAXmALum+rplS7Ldj+8JrGPAk7p1aUxy/R77A5A7E5zKIilGiDyM/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1X55AOZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA16606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1X55AOZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87201F00A07;
	Tue,  8 Dec 2026 22:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768495;
	bh=JlaqZ30Y8g4RwuMYlAwBjJQCUPpXrMYXj1n2SEuQNQ8=;
	h=From:To:Cc:Subject:Date;
	b=j1X55AOZLjZaavdoV74QJlpDGQFkz4KVdcxJdw4s1hs+NAcYt+hGKl0MnawhRTQPr
	 rxs/4anM4RCmMLm8UplriOmNfOWezf2UUWhyuWcYkBU5lvBWhzm5+TFfGFmQDs0Fq7
	 ZkdiMCz+zgAmc8YuJzooJAy1B/VrXbBuS+oIzlNanFfFIZBqdH27OSTLyNOkp5BUwy
	 +BrIR2kdq2lQ7JYKd2ikZ1GAzUPVWBIfhr2/YkYUXzY7uTiFJBntVewxK3eaFi6ON1
	 Qj49DhL0RchMrovZe6zLFMM65X9lrFi/QG7SXaXJholjePGDc4y9r2DXNOHxsf0vhw
	 rkdTcfbToFpLg==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3EF8C198004A;
	Tue,  8 Dec 2026 17:21:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 17:21:32 -0500
X-ME-Sender: <xms:6oIYa5z8vwtJqh2n5qVtuz_ufjD7vTa17Y0sZXyBZSH_U2WeXOUApg>
    <xme:6oIYa1EhtGJQkNXTtc90ut8AGJH7gdMWSLIl1iNHksYbDQG2wWcdWKisfoSs_O1kr
    12TOUXZKLb80FsbVVEjuWayQM7UgZAZVud2VYsCg4nYSRImPalQBLs>
X-ME-Received: <xmr:6oIYa-sunpnA_o3KO9mFNh7Yeai_RICLYdgkR7yHoVH-4CH-987AsY4uCgo>
X-ME-Proxy-Cause: dmFkZTF5iNIAzOw8NsU6UZ6mLVXEU97g7+RKunyrbRvmj6gv1+qNzpC5rQoKyPImPAL45E
    /qt2O/kPjcs+WcwGHHHK62/j7dreYwbJQPAXyDYFJi3voZAaFEPZzRf/+e3F0ZwNIdVzBn
    Q4L+cgWPfhZjGZgB0fxbbxJn0dW4Y27fxvdKznjsHsreoarRY6fuTrBZvCl9NdOcxchebB
    h2vprrFH6pfK9Mf6MZIVG93wUuNXJmML1pHt4r+iqzutDadKVSBJT9xaSQnWnBlvK4d/f7
    xA7eyqEkmxbBJHQJmf5rV7+MxTlmFHTBl+HMwZ0t2cSPpXDED4H2KMB0Y/gSuCyFWHJKjj
    JvpIOxx5JGFhBE4MAwkJefAIZ5DZtEt7QCsxbvxBLq7vczD04YgRTjXCCcLqSi/BZqbZXB
    AlPbyMcI6KJNn03D6N2Law82KZuqTejkoxhGP+piOApz/eGt6jxsAutf48epQjSpSH7Md4
    017CGuFhFnqRfASe4DVp/I2M4WiXfr8JzIesiZt0lXuyKSVrsaqrxHwqsU1kmfaDpDLinG
    2NKnYkiCbn9tla7KoDmGqblrKJbHATas3Jz8tOvFUZNPxI3aGsO6WsGO0VkaGAQI5zKl4s
    tCoQN/0uLi/ZGF4V6q+syCao+SBQVqpFlRyu6Xlfo+ctlX+xfaAZFeNKPRMw
X-ME-Proxy: <xmx:6oIYa1BZ08MZeWJKY6IfWqM53SedGKkKtGHEalqRsi4zXo0bnY9DcA>
    <xmx:6oIYa5B9hT-8INsFDccwXpwVhfIDj0Ws09o5dDsjg0MSmAKJhX311w>
    <xmx:6oIYa_qnZMbLygb2xn7klI4_wwPjakAwW35EFUlUoIRftOaLerXnag>
    <xmx:6oIYa0Ev11d6sLYpRPZuXEF6u2vZPL0F5vedT3GZNwepBLtxKGakXg>
    <xmx:6oIYazsDavsP-IhfvwtGWgJiloSAWMctxmF3eCrYggkdwCYsi34cBaUx>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 17:21:30 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Dev Jain <dev.jain@arm.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH] mm: page_alloc: add no_partial_pageblock_steal()
Date: Tue,  8 Dec 2026 14:21:25 -0800
Message-ID: <20261208222127.3297234-1-kas@kernel.org>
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

__rmqueue_claim(), compaction_capture(), __compact_finished() and the
two watermark checks all open-code the same test:

    (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order

It is one rule: under ALLOC_NOFRAGMENT, a request may not take part of
another migratetype's pageblock.  Give it a name and document it in one
place.

No functional change.

Suggested-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
Zi suggested the helper and its name in the review of [1]; Vlastimil
asked for it as a separate patch.

[1] https://lore.kernel.org/all/20261207182441.2810512-3-kas@kernel.org/

 mm/compaction.c |  3 +--
 mm/page_alloc.c | 14 +++++++-------
 mm/page_alloc.h | 12 ++++++++++++
 3 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 7312f7515c53..aba9f274d847 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2366,8 +2366,7 @@ static enum compact_result __compact_finished(struct compact_control *cc)
 			return COMPACT_SUCCESS;
 #endif
 		/* An ALLOC_NOFRAGMENT request may only claim a whole block */
-		if ((cc->alloc_flags & ALLOC_NOFRAGMENT) &&
-		    order < pageblock_order)
+		if (no_partial_pageblock_steal(cc->alloc_flags, order))
 			continue;
 
 		/*
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index cd2c80343778..0598f66cfc22 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -755,8 +755,8 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	 * pageblock_order only its own migratetype, or a whole block to
 	 * claim. Do not hand out what they would refuse.
 	 */
-	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
-	    order < pageblock_order && migratetype != capc->migratetype)
+	if (migratetype != capc->migratetype &&
+	    no_partial_pageblock_steal(capc->alloc_flags, order))
 		return false;
 
 	/*
@@ -2415,7 +2415,7 @@ __rmqueue_claim(struct zone *zone, int order, int start_migratetype,
 	 * i.e. orders < pageblock_order. If there are no local zones free,
 	 * the zonelists will be reiterated without ALLOC_NOFRAGMENT.
 	 */
-	if (order < pageblock_order && alloc_flags & ALLOC_NOFRAGMENT)
+	if (no_partial_pageblock_steal(alloc_flags, order))
 		min_order = pageblock_order;
 
 	/*
@@ -3694,8 +3694,8 @@ bool __zone_watermark_ok_mt(struct zone *z, unsigned int order,
 			continue;
 
 		for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
-			if ((alloc_flags & ALLOC_NOFRAGMENT) &&
-			    mt != migratetype && o < pageblock_order)
+			if (mt != migratetype &&
+			    no_partial_pageblock_steal(alloc_flags, o))
 				continue;
 			if (!free_area_empty(area, mt))
 				return true;
@@ -3726,8 +3726,8 @@ bool __zone_watermark_ok(struct zone *z, unsigned int order, unsigned long mark,
 			 long free_pages)
 {
 	/* Serving an ALLOC_NOFRAGMENT request needs __zone_watermark_ok_mt() */
-	VM_WARN_ON_ONCE(order && order < pageblock_order &&
-			(alloc_flags & ALLOC_NOFRAGMENT));
+	VM_WARN_ON_ONCE(order &&
+			no_partial_pageblock_steal(alloc_flags, order));
 	return __zone_watermark_ok_mt(z, order, mark, highest_zoneidx,
 				      alloc_flags & ~ALLOC_NOFRAGMENT,
 				      free_pages, MIGRATE_MOVABLE);
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 58386512ea03..3ea75a1225c6 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -63,6 +63,18 @@
 /* Flags that mean GFP_ATOMIC */
 #define ALLOC_MASK_ATOMIC (ALLOC_NON_BLOCK|ALLOC_MIN_RESERVE)
 
+/*
+ * Under ALLOC_NOFRAGMENT, a request may not take part of another
+ * migratetype's pageblock: that would mix types in the block.  It may
+ * take another migratetype's free page only by claiming a whole free
+ * block, i.e. at pageblock_order or above.
+ */
+static inline bool no_partial_pageblock_steal(unsigned int alloc_flags,
+					      unsigned int order)
+{
+	return (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order;
+}
+
 /*
  * Structure for holding the mostly immutable allocation parameters passed
  * between functions involved in allocations, including the alloc_pages*

base-commit: ec6c8a0ab68ef39ba62c8965c25571f34380797a
-- 
2.54.0

