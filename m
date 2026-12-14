Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243297;
	b=yrC0sULz/+NkoEFc5UqR2sSyZZWN6y9Aq2VwtXo4azs+PjTcHOpw/JFRer+CRAhKgTi4
	 5R2iU+tajdyLdQYzaNmebNfLcXCVTyg83/opS0auVR3j5/41iQ7vLZzr4l6kAVDouiSuX
	 g9HHqJ8Y+NF2GwlC7d9wKGgln95VyN8IRnfqKw0zKXiJ/VzjX/c8TG+fXeTKOCYNKZPQu
	 n4dbPS9eYMBL/I695fN3if9SdPdWZA6Q/nwZ45EFB0NjeXwN5ikjk4xqSH+ZahuCR6Eji
	 hjhQ6/ZgXcF/MAKxkL69e7BMbKh89eCtXScYGM6DRjLZDQz1iv9U4JEOTt+391YKrqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243297;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BTwlZeGeDFybi9U9PV6nArTTRM0koZBjgvgczfR8LeQ=;
	b=K41zH6FQEzLSH2gJ/OYgty093JozNwZwq2WAVkGiMzssz3CxiKvwW6HREgY8NHlhm7BK
	 WnGUS60yKIldWbKesgDd5/eNnWZ/9h0k/TbWIPz6MEOxMdbWUZbtbZuD+Hl2NXETqmw4s
	 zI0IdUsXK28AcY8sId8F0frrkpk0qg8BDkNpFm6Gz6OuyHlmEh4QXM41lijiofG3+ngSp
	 ReEiQxgqp99mTH+GRfoRaWHl9GfYQlJgp45kKMMCEBOOG3bNvF5KSmH5o3N5fwaReJRAP
	 HhFyHMRcd2/SruwPHX4MZMBVBytXgFf90WLT4qoaG9ZzowlZEX0LqTDD6uTehLxbeTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIy1YhMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A40606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIy1YhMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CE2D1F0156C;
	Mon, 14 Dec 2026 10:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243297;
	bh=BTwlZeGeDFybi9U9PV6nArTTRM0koZBjgvgczfR8LeQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nIy1YhMRQWDyZucVfnOiLnlIDE6/WJRVYjYub0tHiUN08t1WURVOiuLXnEjNwicnL
	 U2oRHaZLQYPdvsGsSUDkm/T82lkhw/K2t/XCueIkJ2gHdiaf9m8y1rk4+OStLo4JdD
	 VbAv9NlUW6Z6hLgvSOtYTxHLM3dryajaiCoinBBENEabXja2Ij6QYVKWVynENDT5BJ
	 gKwhfnqGDRJMxT00RRnWvv4FKqjraZvWNpq5aadcpGfMBCKZ2E3KKwWh3LtilzmMJ/
	 TcSZLwNMeZH/5XVtMoomh5gjHk/QWG9/KkXzX1lj436FQtgC+TVdqAcs1bU9WrcSt2
	 TIUgcF0XHqrJg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:15 +0000
Subject: [PATCH v2 07/13] MAINTAINERS: remove inactive KSM reviewer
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-7-01225afefe67@kernel.org>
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
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=748; i=ljs@kernel.org;
 h=from:subject:message-id; bh=DmgNyFPL9q/w7GaQfoQEMOltoHUuI7/7Bcinu09xLeQ=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzrIbW+WqfLMeSItyb3+/Jzd+2Y4r34799HLyfsk7
 S6Wz3Ga11HKwiDGxSArpsjy/Iv4/iCRsHmdF/zdYOawMoEMYeDiFICJfDRk+Gey5Vcm9xXJnR7C
 B115cq6vnrDmmGD7DRbn74eNHz678qmfkWGzffqyritC7bLHeB9+mOF4U62m1kt5h1T0+7vxElZ
 7p7ACAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 118 series touched the KSM entry, drawing 483
replies.

Chengming Zhou - 1 reply.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index e7569cdce0e7..8da1cf9230b0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17576,7 +17576,6 @@ F:	tools/testing/selftests/mm/gup_longterm.c
 MEMORY MANAGEMENT - KSM (Kernel Samepage Merging)
 M:	David Hildenbrand <david@kernel.org>
 R:	Xu Xin <xu.xin@linux.dev>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

-- 
2.56.1

