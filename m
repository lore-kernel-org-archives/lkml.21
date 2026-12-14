Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243309;
	b=Hxe/X3JRBo9RmiwvWnx4z3B4ZdhBINT5eO29O4v4ldqvDDeH0hUVnlKEdqzOUDqpig54
	 Y4bb2PXIDOEY8imxTY+man7EgYmATgWB1qobZlTRkJcMzus0FMgJzmebgdDDITpEtMr5a
	 xSJZwmfvga/ixtgdN6ZR3GBkX2obukuROrWmqjVCfRW9QL6n0jyxAKT3bd4wF6GPsfUBf
	 w8O1hOZlEpJ0ZzbTuoaCE8WbmYI9Ja+FTyPaZEWTXgCCVxlUoLBJvryBhdh72cauCU6px
	 9bZrdijJSI2/dX+HZC70I/6FUrSwWjtd/bmv8zRTOesvjCm4e8NcNBLzbi1YisCDEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243309;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tLBD51HjWYZZ2+ILJDMfk4Mrv8RR4E+2Z+M1TZKkkeQ=;
	b=rbSVD5a2FZC6aFUARSwIybaJOk9aZ5e4XyxJWJIslmBmF97lanIzhA/YVbCKy/2TmqAK
	 wDCiO+CEFCWu2Pccx38mHyA1NGSEOwxvP65A6YcleEnYS8nyn/C82vthCEHqs9coEFUoL
	 5Fkv6EGgjfR9T6aN3aqr++z/RZiHLopGB8inpGerRHMTHGxT4yKq5PvjWbjqeVqaPK3n6
	 ZdR0hG22WvlHcf/qa/t2+JsYmD5lIEMb3eHFIemdqkqzoRC+gUc+QMpeNkZtcaa0raLwN
	 cDJyDEmb59WoZdGbpNlsVZKlTBR1BB0ITpBDFzkkKqMWjV+oafaTksZwWzbqN3TBpMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEm8zZ5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB05A606A695
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEm8zZ5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AA351F01564;
	Mon, 14 Dec 2026 10:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243309;
	bh=tLBD51HjWYZZ2+ILJDMfk4Mrv8RR4E+2Z+M1TZKkkeQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LEm8zZ5t0c8l7IJXUd0lFItFGv+EuHJW3DgMzsGXyzqKBLRQ2uXy40toHqPAT//7V
	 yTiYSSu6C3Tfk9OJLlI0iSuDFPHlEPIWZ9vuahfBYwBDlpKQZdS4JxTrj5TBi9Wo4n
	 RwHdeay4g4esECNS2on3N5L3CzlPxUf4uQKyzPfnSuaOluJmfSwzMsvXghbRCfWAOm
	 szsrEF12re2fkRb6lqYxjCFyG90J59mOGyxh5rqL3aJdu4cXpbhG7vWtGOoPPzQ7v6
	 +21SMEitLkYXqUbXaHoLUC0fmyOaBj1yxdDDi8m2TnCixPxSTnEf4zB8G/kpsBl0+y
	 qejxMTUeOzTfg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:16 +0000
Subject: [PATCH v2 08/13] MAINTAINERS: remove inactive slab reviewers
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-8-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Roman Gushchin <roman@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1072; i=ljs@kernel.org;
 h=from:subject:message-id; bh=CT4KulkH/E4rGr8Z5Cw/Pe7YGnPR8s2x1XwxPBqeL+0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzrs//c2PDbrk/un5JmVOmvef2OwCFWwslL+blz+4
 n7Hiq6UjlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEwkdRbDP8u7bOZe7aVTrmwV
 yBFnfW2bbldnlVn4kXnr7B5duWsWjxgZ7j+/aOub/urfkSUPXvWezL40Oefn9jaTkBTpzbIW8lf
 vsgIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 333 series touched the slab entry, drawing 1,487
replies.

Roman Gushchin - 2 replies.
Christoph Lameter - 7 replies.
David Rientjes - 5 replies.

Remove all three as reviewers.

Acked-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Acked-by: Roman Gushchin <roman@kernel.org>
Acked-by: David Rientjes <rientjes@google.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8da1cf9230b0..e980e1ad2a9e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17847,9 +17847,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
 M:	Vlastimil Babka <vbabka@kernel.org>
 M:	Harry Yoo <harry@kernel.org>
 R:	Hao Li <hao.li@linux.dev>
-R:	Christoph Lameter <cl@gentwo.org>
-R:	David Rientjes <rientjes@google.com>
-R:	Roman Gushchin <roman.gushchin@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next

-- 
2.56.1

