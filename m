Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667909;
	b=cvaoL+/sGudGv7C2TGSWfOu5Cpg8BdKV9JSWNGkWJTsEIr4DBvKAkp8/7lhfMYoLUAWQ
	 t6OQeWgR0Fi2b1fVkhO80lxf+vf7R8lH0Kgh8xH3D2gg9JxbwS6hKmzwOU2gr3jYnzqXm
	 SYtUScamYxnvyRvCr5zGhZsDo8s/n0fUHEO7CzS54jlp95tzqKdv+PoMVX1em2R0nJ9MI
	 8in6HLDQCviYsZ2q/HvK1X4hRCG0KWqA9T1vLU8H/yiYsoaYY+AalnLtjUi0p6YteJZPP
	 Tgs8h78eXsr0tfHo6XxXnPfa7SzLacyPaipI8lb6yBJd0AjD58B7oFSHCo+tzud+XOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667909;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GpTSUdj20FovK0occ/Q2q9g8z86JTcODrwLKaF+v280=;
	b=CWzn0SU1oZ5Y7//SdB8OvbCBbgIJ2EtPAH5obVBjcuTjCIBi717s5tsUj92TbmZlgQSp
	 h2zDM983Oxu61AbAxUZw3IoZsMl1XzET1g1DcwsWEBHmEKKX5gPR/qdtGgLXWkTPsSRCE
	 YQjhr2n1NsU4DuXTbQDx5Pj0TK7VBvOv+6Uzsb1V4uMX7w+qTNEO4XUUdThFypjQOk6gt
	 TYz3F60RxeYXqJ0VTGeP5sB+QIJHAhZxyjlVZXKhfwUalaqzBXs1jampEIZuUnT+w6bAd
	 4kUxQltGXtz2sY1gcatqTYxxMSWT+z75ZmwmYsiez0U7c1MNPl3nUuzVlTywNGA4Wrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdn1CCw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE88606A68C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdn1CCw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 916DA1F00A04;
	Mon,  7 Dec 2026 18:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667908;
	bh=GpTSUdj20FovK0occ/Q2q9g8z86JTcODrwLKaF+v280=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mdn1CCw9lKsellQavyookiBNV/DuHcES4sb6dnSprFrOaluyiWsLHNUPwV12C2jQH
	 1lo3skKxEAfxFC06e/3aqnMiCUPL+KFlne1Dig+GH88KxFJiVPUrkqht373+EsDZ2R
	 oiutX5n2wp/kdpWtWS/uKMK9t33lH9mM9GjvwZnnwBI5HAMuavAhIjETFTuPcGNGNk
	 UDWnNR0Eopszgf5iSuL0+GaBLvRuIJOcAmNmMiYBoU309ik7xqmOESX2AL+srabHGv
	 aKrVux1/rw8Xb3bMDeKgMFZeWeSl4O+88G3YAGgKOPy5eWeeCs0SgywXTdQezGkNz3
	 M+0qMz7scaQwQ==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id 74664198004A;
	Mon,  7 Dec 2026 13:25:03 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 13:25:05 -0500
X-ME-Sender: <xms:_fkWa6ZUAsougB6Bi8WyFRIa737CgZnxy3JCUkOjaw_rQi_aBaBwCg>
    <xme:_fkWa8pmyTwA9OuoduG__FDU6liuarfWJVCPR5IfT5XwDwDgoO7dkmljTPh38KOsJ
    9z_MgQGEmRVklAGgqMpyuVhuLJXhVItta_86YWdhE3ZfTHCxbM0Pbo>
X-ME-Received: <xmr:_fkWa3w0sdwNgKQP1lUoo3441EyLtCLy0lZW5xsHF7UCT5es9HNg1V_XiYY>
X-ME-Proxy-Cause: dmFkZTGr/KDGB6HQEnBfrcFtrAC0MsOuApo/DVTAJjy7cLwPHpg0hsRyjP/tztOWnXUqEP
    O7l8atitwFylP81vYPmYSJe4EpFdBRbb596eoN+2tRKpzW454mdVHCqPsw3Q3Do3zCoS28
    LUTSbLsSzf/QxEGgjohgLPzmSgUgsFkbp6pHdnROsfuV41eBtrUxx2dbeq2GzmIFkcB78O
    3T9cudjgBjkZmjZyo8Gt7CYSO9FfppDmtxuSZ5v3QP76tnfdAjVKIhqdmwNudIqm4BpjLP
    dej5dzFOrUPk9mDoyIVrTJWvUiVQH5RTj4BaTqpt/54HeFX/lPbA61Uud49yqyOW5MvhNS
    amkwDAphc9D+YyL9GHqVvWX+vBLwlxW+CWzXMTs/m0nc+xHSa6cCVmPJ64wzHV9LK23JqV
    T8iYCYLdzBJjIJ8lZQ3XAL+A9lGmyMBBRCJHgb90wvNPPHWrm1K69ho10MNFMw6FUwNxO8
    D9XhOlrB95h28e2x4ys8SW/08TTmtzMMmd6eLlxaQGJ8A2wAFASsKlBHLZHsrE53leBNGR
    /P6oywmOOWvbsWmbA5ly6hglw7XmaR8N7xYljP2RxsuiDDsCMahpZSKXqV52vRB3Qk2Gz9
    2XVSU8FCGosEReNLtV5h8ZBRASrFjBtTO8Bj/9SFF031B9in1BKhy2dFurmw
X-ME-Proxy: <xmx:_fkWa0KYvJOK0ZjU4o5gBtihkFnwoj59AriqkkKWt41yiwGEOLFaYQ>
    <xmx:_fkWa55oPCSoNmYmlf8B8a1ECFAavVQsCelXdaVHLI5wdBVyGZa2rQ>
    <xmx:_fkWayzOYQVU-8C-AkEqWCEx8klglIoozJDIHCaA9talQkRyjrK8tQ>
    <xmx:_fkWa783hGsBz__XZi1ghHZdZXu7v9xKOO3bqPJjr90bXrCo8wO1qw>
    <xmx:_vkWa2FA6Oq5ojtsbImNjdD8EQmi6Y0hB8TC6byCklr6poe0DNHelFOx>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:25:00 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Dev Jain <dev.jain@arm.com>,
	Rik van Riel <riel@surriel.com>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Mel Gorman <mgorman@techsingularity.net>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH 4/4] mm: page_alloc: convert a whole block taken by compaction_capture()
Date: Mon,  7 Dec 2026 10:24:39 -0800
Message-ID: <20261207182441.2810512-5-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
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

When the freelists give a whole free block to a request of another
migratetype, try_to_claim_block() converts the block to the request's
type.  compaction_capture() hands out such a block without converting
it.

That is harmless while the allocation is freed whole.  A partial free
puts the pages on the old type's freelist.  A THP that captured a whole
unmovable block and is then partially unmapped returns its pages to the
unmovable freelist.  Unmovable allocations fill them next to the THP's
remaining movable pages, and the block can no longer be compacted into a
huge page.

On a full 16G VM with slab churn and defrag_mode, THP faults capture one
to six whole unmovable or reclaimable blocks a minute.  They take 67 to
171 such blocks a minute from the freelists, which convert them.

Convert the block as the freelists do, for any pair of types.
HIGHATOMIC, CMA and isolated blocks are never captured, so they are
never converted.

Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 mm/page_alloc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index bcd984d4ef70..be4f1c07b5c2 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -774,6 +774,14 @@ compaction_capture(struct capture_control *capc, struct page *page,
 		trace_mm_page_alloc_extfrag(page, capc->order, order,
 					    capc->migratetype, migratetype);
 
+	/*
+	 * The freelists convert a whole block they hand to another
+	 * migratetype, see try_to_claim_block(). Do the same, so that
+	 * pages freed from it later go to the right freelist.
+	 */
+	if (order >= pageblock_order && migratetype != capc->migratetype)
+		change_pageblock_range(page, order, capc->migratetype);
+
 	capc->page = page;
 	return true;
 }
-- 
2.54.0

