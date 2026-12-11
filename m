Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998628;
	b=IXQGtjQ7cMYmaDUoown1oInIxX5SFH0lb/XIhiejk3TXvi+BVaby+6u7ITKQeu61TGYR
	 Y6H5R7zxINllKW+cKYnEVjPhrmqpcz9TnHfHGTsPOa3fFyCUz9zyXxwFRVIUkrtOdSVVg
	 jYcP5Q/XdEShY0sn4pOkl1mPFoyTJcemdw3dgpxjr7HdOjmbycLSkXLVHkqmr0cYl+i+n
	 1gR3lQ+SKOYKbs2k408hIytSyL4efkHLb8AWESD6O5M9ANFQu3zZvJbozbx2GuFOxTDWv
	 F93OXfSp5ej3XJ4Zn6vlrFY7pq+Eg4ehxwHbMo5CnxyvH6+4DPbxXo3HTfe1zLZCiKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998628;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=Jz+bg33VyuzfL2nxupsS6t8W2dAo5oOtvyuCm7EBiiU=;
	b=LGdlquPWilqH3FGrkVNM06DmX+bekWasWCgbT9kZvaAxMJkgesQMZyIyCy3mk6cDoJ4d
	 eh4jJZKKZH2Tl4mNuIXTUG7udzmlrrFFSOYUn1F0b7/hoea7FDaiGrCUBQn0f5zl6NIx3
	 78OSSDvjFnGmXHJo1//w7p0LuOeknHqm1yEk8YmXzkBS33x62O6CS7AhZLzk1TRE2gMsi
	 OWMS2x1htD3vIlV/iCxAwCVi5jN08cBJwOZiRy9yRUdmkzza/AUXNKDiVJoaSfCeSGk8Q
	 OXu0kRQSdwRNoNprHNxXgjacO6VzJIjZ/QfLmNQBN8sv0XSED4i2UQB+qKIbXg1iewA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghiti.fr;
	spf=pass smtp.mailfrom=ghiti.fr;
	arc=none smtp.remote-ip=217.70.183.193
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01FD606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ghiti.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id B277B3EE4A;
	Fri, 11 Dec 2026 14:17:02 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [RFC PATCH 1/3] mm: shmem: don't leave a stale ->index on a replacement swap cache folio
Date: Fri, 11 Dec 2026 15:15:46 +0100
Message-ID: <20261211141555.1093608-2-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211141555.1093608-1-alex@ghiti.fr>
References: <20261211141555.1093608-1-alex@ghiti.fr>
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
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTGuAau1pzDza6tvDGAEs1BweTkyoXemeWyZD4kCaWydsEKvO3ey4CCgSyiEuEhUytC5NsiUZR7nXelCeBjiWA5Nak4AdjidAMzivYuo/h3bMl4i4bpzsvWHAQZJUiQdcHZqHizA/wEHxc3pjHKM3FbBaA2+L/B6pi9xEiFI3lFc8i/zJj3IjOA6XHo42ZiSxTTbiKl3QwvqiclgWwRcmQs9FqBhm3aEQpgvhvgEkzDw8rcs1rOHqIQFUsBUOr+lax3BOTPlfNsLGZQAUX1R2pOhF3QxiOYjB7XRlraWxnPU0iWwjB42rNM1aU3uZEY31LPqz7S6TWw51jbVIct6/vehIe4BRsKdUf0r+nyfmQKGso7nnwfmTaLo5pZSPmiCw2Cm6VmDv68ndPNCiKQfhH7koQQh1tYTiSiz0h9HliUMJ4zqekMUOM1HyDirfwqd32Ms5iYAzNnivcTat2CrmYwzbdIGFdshcvCPUvxrcZf0lgNsKE5x8WF61IT1ICnxVG+/cr/22nTuRhyY4+lxf/qf1cuqAVSJY0wb0tkOjgqlX+lKbMGrrcmUR7DeIo+PxZN7FMwdSEj9z866p8HMOcm55iR8gZqIePsvolbYkk4b6A+FlcYmgIU7C8uZBdlwEgR+ogpb0l50fK/GJi34X9UZUoyfAJ6E2SujgYTmeb9lpQ
X-GND-State: clean

shmem_replace_folio() allocates a new folio and puts it in the swap cache
in place of the old one, before shmem_add_to_page_cache() sets its ->index.
The page allocator does not clear ->index, so until then the new folio
carries whatever the previous user of the page left there, and keeps it if
adding it to the page cache fails and the folio stays in the swap cache.

Copy ->index from the old folio, as folio migration does when it replaces
a swap cache folio.

Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/shmem.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/shmem.c b/mm/shmem.c
index eba2a22af9a0..2875c90db9aa 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2394,6 +2394,7 @@ static int shmem_replace_folio(struct folio **foliop, gfp_t gfp,
 	__folio_set_locked(new);
 	__folio_set_swapbacked(new);
 	folio_mark_uptodate(new);
+	new->index = old->index;
 	new->swap = entry;
 	folio_set_swapcache(new);
 
-- 
2.53.1-Meta

