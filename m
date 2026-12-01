Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151739;
	b=E3NnlXQHH/dAHgW2VTyqMyU+4E/ZOtAgEHbVRvkFPRmI4J05zACUhxO8IaLapx11Dc5B
	 D4U8OR62kpDUToyjZmfoQvgizqQ9wo274WhXR8V5oD50O0W9NxQJsV1Kty9qiKMYOuXGO
	 IXGlQ52SGcyAiA6cI2SgLidGeDdZ9RWwXst/gkLVxoFhmM/h+rWcJ4gz8btGJy/KBuEGB
	 k9sJV+gGfWcc8EOE0oj0MsWDn7yjAvk8c9WnSbHmN2JfjFVeilYC3Z/hRKUDiVK8IGrNV
	 60eNtUgIiB0qZnHWhsj7j5LVgON74nqTYrmZrEetDxTNDe0yhVmaXbx11nNeXQh5WGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151739;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WBN4knXPOSbh/ZFRhIJzrCCyieA+RFIVnGMfmGH9xfY=;
	b=F0k7RpDpbwjivE2017yYVtZUeKjIT0K+fTrorPJ+nqo2dqRhTTSy1nS3mGM54adxVfpX
	 MgXhr8L4rKyvY7svvG8/iKvr5aBwoiWad8A7ipwzZ7yWpaaPfyr14aydEG0JiH/BeDrOg
	 8U280pA4Nx/7UkLTi3cv4C5rSxyoW4923QM+G9Jb0m1fq7j/yUhrCjr/z+IlGKgrezfGG
	 fCx9Fp+dmcnEGIdWlScyX5qHcfCcXEukrRkor2yA5aNFdDXNvmrsTRe4oyjGxyIDjVJtI
	 zj3CymvSE/zPrtaVZDoCgTGNm7cobMjFTW1kfZTN76JYfT/KdKoWUPok3cGkgr3V/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSrJffMw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B75D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSrJffMw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400771F00897;
	Tue,  1 Dec 2026 19:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151738;
	bh=WBN4knXPOSbh/ZFRhIJzrCCyieA+RFIVnGMfmGH9xfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eSrJffMwooG/o4XvEVNds9dlfrTqvCt7EKRQlx43vCmv8K767aVQdtQLanI4uLWA0
	 hEg1PbwnGOWivt9Dn7lE1sbPyOKiSYJbKm454rcF4rB+ToY7fiEBRQZPPbFL4ZE6KF
	 unwm88j6IbJxxSUupt8BCU/WUcNPxDf8FgtXPcN4j92oRngDYA8J+etY0la6oJWQMO
	 yvDuHNAQx6kRkYpFY5Fc9ZMloR4pvWF40YgFiht2w8UhRnKjxwvrk9OzvL5f1NVbG9
	 GiXksVyDtTuyG/4rTajPZEOEBvGGIv+26QjjDkTNMFrrT8h7JNBl0RjxQljK+uEsOW
	 +JUx0FCJwD5Xw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:05 +0000
Subject: [PATCH 13/17] MAINTAINERS: remove inactive userfaultfd reviewer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-13-a20c7610600e@kernel.org>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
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
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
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
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=786; i=ljs@kernel.org;
 h=from:subject:message-id; bh=2on/dmcTCYClTUnwbPWDrFVGeIlDs9IGbRtTQ9YHYiA=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5Olwpl4yrmlnitcCw+8LVzzPkf3Vcl7zVf0s/t2
 rF2q8jBjlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAExEu4SRYeLjx+Vy9emrv4m4
 3bxrudlUStrz59vn1y6dXyTdeDjVoJXhn8aXxh+qvy1vhDhaSx87maZwZ0L4gfJLKx0lazYsWe9
 kxAkA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 204 series touched the userfaultfd entry, drawing
709 replies (136 series, 420 replies over the past 6 months).

Peter Xu - 36 replies, 1 over the past 6 months.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index c0419f751b9e..c634ce9eae18 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17918,7 +17918,6 @@ F:	tools/testing/selftests/mm/transhuge-stress.c
 MEMORY MANAGEMENT - USERFAULTFD
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Mike Rapoport <rppt@kernel.org>
-R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/admin-guide/mm/userfaultfd.rst

-- 
2.56.1

