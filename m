Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151658;
	b=YO+RmF2DNxbyOD2o3C3Avfc2kdSxojRlIzBAFMLlguoT4L1gbzFhG7IX4Bkf7tWKvruB
	 iwUxx8TZXp7SbdBDtVfqq6Emxu7HH0KO41EjtrVkFEV/NOMZcfGpMiHCuKTYHaZGAQOqL
	 zVUF4IkU1qFjsSeg2e6TrbSzeO1eYv2J6grh6YNsmKvTy60bY1k5gPt01KDKJbytSrYPp
	 Q3S9JKBYDWosmhy8yFrxvQTni2qczTX4dC/9H2vEuk/MaU/RU/r2H5y8gsUGmg2P4Wdpi
	 Lvrd+bmgAoSISCla1/ajIJVC5Cvsp8VhDR6RywvY3SLMy5kH1NHXeJQm40cxDp1LEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151658;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a+7WiMAR/kUmaY8YZ8s6GR+Xf7ZIZIT0y9G+ItAUjSE=;
	b=soOuNmsHxRz1tNX4K+avc2zyFderkrvqpIA/o46jSHcinPHJL9PofKQtZHueC44etYuz
	 gLUtc5XNHzJvuDJrcsf+gBLZe03VzHGkzw4C05qebIlgJwomWR9OZcVDSN2x9/Qrnlv4H
	 Lsa50Q5B65u+HI9/vpgaqrJJ1vMlVEe9Qh17WN48Z/eYIYZ1PNBTCbbgKv56QETv6Mtwr
	 BTO9fRemzCruVfxyfiNx1+zXKBlf+TYtQIo5WKoA/w7oEIXls+RHdZpvuK/UWH6mbECBp
	 T8IRyEHxmIK+nXhHTZPy6VwzaIGlwl1i1rFPzhX5YkiiayihM5fc5lIT0R98cKzFVdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHI7+N0m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB5A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHI7+N0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6BA61F00893;
	Tue,  1 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151657;
	bh=a+7WiMAR/kUmaY8YZ8s6GR+Xf7ZIZIT0y9G+ItAUjSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cHI7+N0mMzD8INEY0kZPkmIUlRbKxWbqrbBW9/ht2qLa0IanFK0GpomECDhe04iz/
	 t0CKysZ3VaQZ8eeoirqGfzq5q3grGDuiYICfEpOizWd8vcfyD2sbnR75UMUMt4P3f/
	 yhJIrXqqjSBdmQwmx3/8PIZwDECX3gP12NjY978+5tHUJQhFXc0Sb75HrM56RDEDal
	 lJ2u9d02aYPT08sgyzN5AYhSza2xUmQypN6Mu75LtUCs2E+EKonpOChrkDPuznyypU
	 Y5Tco2cCBOH6BS+ecVT5H8USAJjKsqH9kXZt2I6/tHk1ANBlxzcDSImy0gaNkspsa5
	 26XviZj4FR3Lg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:59 +0000
Subject: [PATCH 07/17] MAINTAINERS: remove inactive swap reviewer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-7-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=715; i=ljs@kernel.org;
 h=from:subject:message-id; bh=a05KaPUdhVMQVCz3WRZ+Gw+vpdQs5Dn2dllt2qq1C4Y=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5Umc9f+FaJr9buZVG/ZW2xwYbks0V5x5TzncwjJ
 KetLTHuKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwES+fGJk2GnxpEZKcGVcboCK
 y5yrXP5PNnjx3XwgqXOp6nr95/tpDowMGysXnn/GfST0gGpf2r+E7V4f89bkLZwRcC3HKagsit+
 FGQA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 354 series touched the swap entry, drawing 1,568
replies.

Kemeng Shi - no replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f18bc3cf07e7..09c169c86b72 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17874,7 +17874,6 @@ MEMORY MANAGEMENT - SWAP
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Chris Li <chrisl@kernel.org>
 M:	Kairui Song <kasong@tencent.com>
-R:	Kemeng Shi <shikemeng@huaweicloud.com>
 R:	Nhat Pham <nphamcs@gmail.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Barry Song <baohua@kernel.org>

-- 
2.56.1

