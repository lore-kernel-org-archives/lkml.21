Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753554;
	b=DWrLjKrWogIRE96hzIyP6nhMskTuXXjlrcAN/PLdegOofHv6lrWaCYVHcRicZOgg/XxJ
	 YziLvJb6t0O56y1wKS0QI4kYDQ5Xq88k9QLztWbIxxopINhqtM6zfPVh7JQ60NFpwi+zg
	 oKYKtVHONBwINxAAOsTz1ChnNCYB+YrgELwKwU+c0P5aQoM+o8bSJylNfM2yvQVU1rROk
	 Wtic29RqXIRuJe9rvrKsTkin52hgZ7eiHOcklIcRKcvoEFVCa/7cYiDDT6Cn1wizS74Oc
	 PcWFoDQbpJLTVbyCp8KcOSv14W2AVn1rGwsDMUEPXuUc6O+uNnwGWfq5XehV7c5dRkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753554;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ChO2MuHbVwMwZXVidD9Oa9K3wwRq3CSLmepy45Ne7v8=;
	b=dVlvswhC5Sottd1J2haNzn/q7naow4z3H3m+7WpoDqbhHCAgICYbGiSrrdAWHFsJulkc
	 QtIolKQ65ojmA7rOOeyd4mXTl5Yf1kJ03/990XFlWXnm+6zuOrcU+WX3RiNBhNmU5d8Kl
	 YV7rbYRm3r44j+O9XGZ4Vvq/+92I7JxnuK1hcjxuIis8DkqiFymhLusKQqOEDxQX6RL4u
	 JlzM7Rafk0kl7a5mLyVxXjGDb70lmE/66IhAzDbVfVwc8k9saYcaqBDP49LwDi7Tpc0WT
	 nsbOAdrUWZThqn0lFxKe1gY5NW/NiQ0UHtaG3vtjUtwQ/e3tWHsC0iVKOQl/wAzt+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9rPsfyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F6B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9rPsfyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777171F00A04;
	Tue,  8 Dec 2026 18:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753554;
	bh=ChO2MuHbVwMwZXVidD9Oa9K3wwRq3CSLmepy45Ne7v8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=D9rPsfyTKTe/+Ug3OkeXwEZQ5qHwlizkUOaLs46ezRAOOj4WsY3W8PdyprQuhqvIi
	 ITfFll+xjhL+MucKM5EwHrfNi44Qpba17dWSk7t4+h3JF3D++LSRNOIETr4ksPM+j9
	 7QHlTA7iZKqmu19U8xGy5boBwEp/KMtHpuxq6u+j3BWfNeoUogNATXhIlTU6ZGIsfi
	 HX4pbOou0X8QbhWg3hx3+ConvU+maAM17woEmi1vhOpIJDsnQkJ28iNUkGpy8HhZN3
	 A1BAERwZeu1i3HYX+Ttd7Zh7Qk5KNOc0JIu5Ng1xrvG7irLyMkwqB1FWA5Abf6/Hja
	 b4xiXqOtwL0jQ==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 08 Dec 2026 19:12:04 +0100
Subject: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma folio
 when pinning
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
Message-Id: <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
To: Alexander Lobakin <alobakin@pm.me>, 
 Mel Gorman <mgorman@techsingularity.net>, 
 "David Hildenbrand (Red Hat)" <david@kernel.org>, 
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0

A local LLM review of the fix for [1] flagged that with hugetlb_cma we
can also allocate a folio using hugetlb_cma_alloc_frozen_folio() when
pinning, but these folios are not pinnable.

Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA range
succeeds, the pin also succeeds instead of a previous -ENOMEM.

This however doesn't address the case when the folio was already mapped,
so the pin will still fail in these cases.

There is also a user visible effect where pins can now fail with
-EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated or
hugetlb_cma_only is set.

Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE mapping
fails to allocate for COW, it calls unmap_ref_private() to unmap the
folio from child processes and then retries. The comment there notes
that a child may be killed if it later faults.

Before the patch, a pin-triggered COW in the owner allocated a CMA
folio, so that path was not taken. With the patch, when the allocation
fails, the children lose their mapping and the owner reuses the
original folio. The pin then succeeds only if that folio is itself
pinnable.

[1] https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b

Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic hugepages")
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/hugetlb.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index da5d04edf7c1..664bacc41d59 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1364,9 +1364,12 @@ static struct folio *alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
 {
 	struct folio *folio;
 
-	folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
-	if (folio)
-		return folio;
+	/* CMA folios are not longterm pinnable */
+	if (!(current->flags & PF_MEMALLOC_PIN)) {
+		folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
+		if (folio)
+			return folio;
+	}
 
 	if (hugetlb_cma_exclusive_alloc())
 		return NULL;

-- 
2.56.1

