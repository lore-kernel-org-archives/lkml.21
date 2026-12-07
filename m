Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667902;
	b=Ry3napTeG3blKcUDjq9pOPnDezrdzRS/FChSXkC+cQidVGwWlQYzb3+rCw6PwHDvlAI3
	 1qXdo7lrrX1fjcdE25PfG65t0Nqcy70kBoWUgJrpDUOzylf3V7mmOZjSoHCMQyFzgHYZK
	 6IAXKNJxH/kLcv42mnHCVsOWvXV1oekX9/M4kBwvNrwlwg4TX7yxSImT/JysD8hguQxIB
	 msayrsQ2B77LkQo8FS2z5W4H1cwFuZJo1rSwKPEi9T/9fimANE0SF+QlBY1OH2X+FHvwB
	 IrfxzkZr0ZZOTsnu1SNZhCLt62b1a6hIw+uCgrx+ZN8pShcDs2OBBDuo1RrSfktYijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667902;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Z5gl8hkOhf5Hd71DDkwosdLPHR8DgIyk5O0s21QoW4=;
	b=Vi9j06WQdDcdfth5sr7LTMwSc8f28gVJDYT9Fr9d6lWme2L1pognpq6+s2I2TJt3OwnM
	 9QorZSiQDdAXAMLsT2pJKWM6LcBlZTNT0nQr0qpaf1rfiE4EKemohI2ffbSKrSeODQ7nx
	 PSqzsju65u0SQ6BqlO9p2KihCIAGXPKkJAWpMVUaUu+lfhCu0LH/ieyX3CjfrmROzbnjq
	 f/i//Er9cpJaruIODaf1r8M8g8Mkf8tHuS8/gKIGs/hVUixw2LeCdM776gus9n1Ig7K4u
	 i83EFRJSMr72gEKNTVqTt5ltI7bSvITWoiBRz0pW+bafa6xzuSTbS4iZtBPgtjxTPSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBt2bgOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEF5606A6AB
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBt2bgOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9EF1F0093B;
	Mon,  7 Dec 2026 18:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667901;
	bh=0Z5gl8hkOhf5Hd71DDkwosdLPHR8DgIyk5O0s21QoW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aBt2bgOrINf4WHK8AydPscNBMTbjpSimh4ukiA39HbeNG0NL9PzLFN7gUVreWX93x
	 N66GMNVfE5eLJVCq03BunIIyh9Dis0/mV6Ycs4gFS+cPWSnAynwcmc3tdwbm3OvmeJ
	 +0C8UV/a/yiuSBe9/OpfUAwGDwT3WbP76s6fKjg3doZ/tr0icUwGT+Y7I2vocMk+gF
	 7SJfX6XF2hTmS2KjPUgu2iHKk7PiIoC22VmGH6JLNM1HV/lTJeu/Kpfl0jm+oYa2GG
	 NZ3xvJ92r4btbW1/LhLnsPNkJYN5AVZXRySoVscJhYKK/xx+8zfR2yqAnrhtSfeW3F
	 v/kUMZBTMtN6w==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.ams.internal (Postfix) with ESMTP id DC56D1980050;
	Mon,  7 Dec 2026 13:24:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 13:24:59 -0500
X-ME-Sender: <xms:-fkWa4li4iFkns3RPE-v-q6qnMDMDRCGwJzzpOnuaPqnfJJiKQFSzA>
    <xme:-fkWa8_-lZDSXqhHJ7MDAh8ow6zA0F0KHtae-zZYmmY_KoGzCKmSGEmbnLz63idVU
    z6LlzrTg7uzxpuuXvq0MgeU6ecQDrciG6DmiMOpv3y7oGUxeUVkVAzo>
X-ME-Received: <xmr:-fkWa5lPcTg8UbEgHv9DrpI53azY9_PgNedyav20AyTV1ACKW1HZbQZu1os>
X-ME-Proxy-Cause: dmFkZTGr/KDGB6HQEnBfrcFtrAC0MsOuApo/DVTAJjy7cLwPHpg0hsRyjP/tztOWnXUqEP
    O7l8atitwFylP81vYPmYSJe4EpFdBRbb596eoN+2tRKpzW454mdVHCqPsw3Q3Do3zCoS28
    LUTSbLsSzf/QxEGgjohgLPzmSgUgsFkbp6pHdnROsfuV41eBtrUxx2dbeq2GzmIFkcB78O
    3T9cudjgBjkZmjZyo8Gt7CYSO9FfppDmtxuSZ5v3QP76tnfdAjVKIhqdmwNudIqm4BpjLP
    dej5dzFOrUPk9mDoyIVrTJWvUiVQH5RTj4BaTqpt/54HeFX/lPbA61Uud49yqyOW5MvhYu
    DIycYaqx6Rd4azP7nc92XYECr72KbiXo9BHS1vXamaP2mBZVZDPOrQvxcCA0Y8wblInXNY
    CB0/2v7rkSABh9mgWPLLKa8ZbFq0KfSiKq8zaz/gOrwCHSBzDZCn5eoxYFXh6c8FFyvzG+
    wC1ppPwl3s9/yRpRJiXaMF64e0hixtRsKHAKaEG39s9rFeaOc6p8gxjdwE81Wa0VfLOuub
    x3XMZgzOSQTRD26+LRNIKa7qE2ZLWfFDr+AaQtckbZAOYpq0qOAZpl5p3aUxphnY1EaI0v
    iKFX2AJWKVFWr8NkcRoOXwUPSoatJQSxuVRqNTDoFtv/uzzH9lfeaBzMCTgQ
X-ME-Proxy: <xmx:-fkWa6miGhjzZ1lYebGj4NQ7pH4f4Yzws_SbmB1QqZZPU7r8dcjTyQ>
    <xmx:-fkWa9tmSo_11IZ1igcdoLell2pc8opnsn7WFmhtB0UC3x8gLNTWNQ>
    <xmx:-fkWa0J0DqAklcUJEI3xD0kqX4S3_n8fJFbt8Z-2Bc_fkFJjfEvkGw>
    <xmx:-fkWayi25d4MaHZFlDoawBhtCjOSezAcJjYwnyIHTSpGImAXdFWUzg>
    <xmx:-fkWaws4wmFWd4BJP7ROrFpvmTyu1-qjtJIbEVEtK7C_vC9OrdQ5qjrF>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:24:56 -0500 (EST)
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
Subject: [PATCH 3/4] mm: page_alloc: move change_pageblock_range() up
Date: Mon,  7 Dec 2026 10:24:38 -0800
Message-ID: <20261207182441.2810512-4-kas@kernel.org>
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

Move change_pageblock_range() next to set_pageblock_migratetype(), above
compaction_capture().  No functional change.

Preparation for converting a whole block taken by compaction_capture().

Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 mm/page_alloc.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 0bc2c81fe8f8..bcd984d4ef70 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -545,6 +545,17 @@ static void set_pageblock_migratetype(struct page *page,
 				  PAGEBLOCK_MIGRATETYPE_MASK | PAGEBLOCK_ISO_MASK);
 }
 
+static void change_pageblock_range(struct page *pageblock_page,
+				   int start_order, int migratetype)
+{
+	int nr_pageblocks = 1 << (start_order - pageblock_order);
+
+	while (nr_pageblocks--) {
+		set_pageblock_migratetype(pageblock_page, migratetype);
+		pageblock_page += pageblock_nr_pages;
+	}
+}
+
 void __meminit init_pageblock_migratetype(struct page *page,
 					  enum migratetype migratetype,
 					  bool isolate)
@@ -910,17 +921,6 @@ buddy_merge_likely(unsigned long pfn, unsigned long buddy_pfn,
 			NULL) != NULL;
 }
 
-static void change_pageblock_range(struct page *pageblock_page,
-				   int start_order, int migratetype)
-{
-	int nr_pageblocks = 1 << (start_order - pageblock_order);
-
-	while (nr_pageblocks--) {
-		set_pageblock_migratetype(pageblock_page, migratetype);
-		pageblock_page += pageblock_nr_pages;
-	}
-}
-
 /*
  * Freeing function for a buddy system allocator.
  *
-- 
2.54.0

