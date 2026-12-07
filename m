Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667889;
	b=5fio4FD52uaPHgM9+9eLFLPc15uB3iRd73LMmkIBhKjDPeg2e+EQmwaR/INwgazVordH
	 T2QISBFWaBELrGRPp7vwkuYAnsZP/HRetboNGIobV80EsKrixtSlMjTYB0r88n2GZG75C
	 SDjkKuQzVLVnri4L2Wve4I9prZJ5+ZT2qUoa6pnh99csMhfiiP9HbomQsXOXtMf25hfRV
	 MbUFGolnR0ASZ8zcuCxkDfI+WKqWHYeEooKgnVZGRmOkqn41EJmocP2tu4jH5Eq5Qb/Ue
	 2c+iYHDupsKFWh7HulWQ74Mle6mdMUd/qtRKRIo3/HgHmL2yZDybs3HHZXFIWo3cU0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667889;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5tyNLFz1+xuEAaqvAgYqtqvPXiaYIdgJ83NTy3mC0gE=;
	b=HC/6XXPBrNPHPHhKBmeH9JJxqNlTecnsU/iuJgCl913eghQdNqNoTn8JUZxaTvztpzVV
	 dTEO2E/PQLRfpSUryDQ/abWY7DO35+2nZhVeQSBTkViGpkGCOHu49c5JrOBArBwfFymjw
	 kHrZA7FRl4vDRZ9zszZSJAN5wWveC9BdffDOYSG975QNy8RJcpWN04PIBkGsa06XSWvdQ
	 S17as10Pe7PtZ40AdY6TxIsbS74M50Rx6uXu9eah0N98RA3iZB7Zm9aAefmJqSvQJXnp3
	 NHtt32WHHdvTSjhPQRW+/mPY3K+Q/tcOBkNTpLE6dwyyJG3+j2WbnpLVdWWLJ2zXuWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcvBxisi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910CE606A688
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcvBxisi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF181F00A06;
	Mon,  7 Dec 2026 18:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667889;
	bh=5tyNLFz1+xuEAaqvAgYqtqvPXiaYIdgJ83NTy3mC0gE=;
	h=From:To:Cc:Subject:Date;
	b=AcvBxisisyHGrGYotuc5kje+NXJRbZAsEVkmOj2w0GEuUab6cY0hmW1be/7ZqxJ+A
	 NJqC1J7alpw15qT5HKlNw0L2hlQ1MOpDXomtgfFWLv99wgLk8YLKLRVzi2Cdib5/IG
	 yfG5s9FpKlp3qUEv4C7dRXsv5G4CdSkED4IMVEBJf4XOdhDwLK36l8noAqT7RAAbX/
	 OnaEIK54ReOqZJBOBcevf2IabJcnlJzAkdM8zrbFalWWt+ojasdetZsWMi2weRMbDZ
	 hoBqtnKmxu1yWJIpRAtHAYBNnK2M9VwvOIWPEvsTiHNgaRRJ+eh6/m70Elh95Azww3
	 BYwWht7kJNhLQ==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0B45D198004A;
	Mon,  7 Dec 2026 13:24:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 13:24:46 -0500
X-ME-Sender: <xms:7PkWa5V2ko6vI9FRh1nCnPyOeuquR7yA-SCyogzSC4kdvNyOnaQVzA>
    <xme:7PkWa42T-PaJwSE-KHUBItYPkHX3v-tmwDpVi4QDc_6GGTn2ihmc5L9uB56KgtErG
    umgI5N6YnedxDg-YP-XHb8g7V7UARMO_8vtY_cLAc75DD8HcPOr-FvZ>
X-ME-Received: <xmr:7PkWa4N1wuLDULC4El4ayaZoHNfuap5jbfVxj5BJOHv9uCohEkBlrgxwtxk>
X-ME-Proxy-Cause: dmFkZTEF+lOazBWB5qjU5CHvcilJ9Hr3jFjWQygJ7aeU3tU4rzpscJcKAOxydNfT1/ifC7
    PkHg/8wnV7AsMg2pXHNB95qMigfjK8o0eG4eX1DlfFfcR/aql+wZr7aS9+biWyG0b7HWzz
    kCSetCI4aOq/jrv58xTXxiaFziSAWCiR/wwLolMjWUIersCEnZD9MGaApE/SXvmSAHT/u/
    0CnhE15d9HsM3X7YOe5cUTsXMZgFjreruDwuST7Q3RbaSFZNe/TmBADWOOeZ46e1EZdAPk
    soWr/Lus9NHLLrprLILnd6QtWtGZLnTc3cwDWClheKzd7GCXPTTtXazJO94U6Wd6QYjDUk
    Hv6hWVmDzLm6get+a9thVGNndBjiIb+PLSaFMa1A1lVOrbkqrB/UUocDm73JwAl50CHNjp
    wPcBIag3+kOak+ZicRLJ2lzjKt6FGO+QXs2ImhyvIQ+PxiMNTc9bBrenxmoNMHix0iBlW7
    OmEdDsnzp4GySMXIAs17XxvZL57p/jyPmp3VlODn3usHSxZy+M3dpJTMB9GnF/ZGtbSkqo
    SFDUy0LT27oPoxPDYBocn4cDS9LyxB0gsz4wc3cLmibpkOrefqyBlUCtmZBZoM7lk38gsT
    /yVBPI8mZEDMLfxQKGGkddkKeH1zDqea0fFr1107K0p4O10cc8OGbr/AVfzg
X-ME-Proxy: <xmx:7PkWaz2S9a32hR8pwkWkHhNsKYhNVcc-YtoloiEYhvSwZbU2OOeQeA>
    <xmx:7PkWa31aepwXtNXGmi95f6WJJYgUZ4s0kZGEi-tt8MKXTN0p6pujmg>
    <xmx:7PkWax8kpDpWuSoTE2kb_RgOv8WrVvtcVoyRN7_BLxWQI26xY5lUqQ>
    <xmx:7PkWazYi_6eOD891pwABHagbzhMwRZiWRBH7a4rRBAaR3N75DKZlBA>
    <xmx:7PkWawz_mHGjW6PnlgXeCCQo_7EoMa9mQI7AaAfS6wd7nbcNElw_0BuJ>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:24:43 -0500 (EST)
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
Subject: [PATCH 0/4] mm: page_alloc: compaction_capture() fixes
Date: Mon,  7 Dec 2026 10:24:35 -0800
Message-ID: <20261207182441.2810512-1-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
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

compaction_capture() gives a page that compaction frees straight to the
compacting task.  It skips some of the rules the freelists apply to the
same request:

  1. It hands out HIGHATOMIC pages.  This is Qi Wu's patch as posted [1],
     with Dev's Reviewed-by and Qi's reproduction in the changelog.
  2. Under defrag_mode it ignores ALLOC_NOFRAGMENT, and gives an unmovable
     request a page from a reclaimable block and the other way around.
  3. Move change_pageblock_range() up, no functional change.
  4. It does not convert a whole block it gives to another migratetype,
     as try_to_claim_block() does.

Patch 1 stands on its own and carries Cc: stable.  Patch 4 depends on it:
without it, a HIGHATOMIC block would be converted.

Rik, patch 4 also covers what your RFC 5/5 [2] does: a non-movable
request taking a whole movable block.

Based on page_alloc/for-next (3a3f1990c9a4).

[1] https://lore.kernel.org/all/20261129142350.123923-1-shijing.wuqi@linux.alibaba.com/
[2] https://lore.kernel.org/all/20261007021250.1665929-6-riel@surriel.com/

Kiryl Shutsemau (Meta) (3):
  mm: page_alloc: make compaction_capture() honour ALLOC_NOFRAGMENT
  mm: page_alloc: move change_pageblock_range() up
  mm: page_alloc: convert a whole block taken by compaction_capture()

Qi Wu (1):
  mm: page_alloc: do not capture HIGHATOMIC pages

 mm/internal.h   |  1 +
 mm/page_alloc.c | 44 +++++++++++++++++++++++++++++++++-----------
 2 files changed, 34 insertions(+), 11 deletions(-)


base-commit: 3a3f1990c9a48692390417564353039996709381
-- 
2.54.0

