Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151630;
	b=tWoDTh0MRB6Tb1++/NJfhyit4DB+oqS8pPMJW8/ZiEGzvZLNhlKHq9nhf7M8c3unKoDI
	 p/SupaJ5lEvZLaOOq7IhsKZmSNx5Yj1jf3vFv2p9cCPStpd0PKVybnSMTl21L2LtCeU6S
	 xN+h12OBQNbQtY/zWBMLmSr5AJScDb2hL+2ngbeo8HEjfHnpPM7CYErxf72qF+hcXee7T
	 P1Gxj6TqoDoyqESOzvip3k4/goqeXjTYxbTP0etcVLDDt8fACfNnyShKhWd1yfntFcHnG
	 LPVfEaWj32Zv2CPN+Gks0n8i5HtooHnnJqgub76nkxe+q9KpWVEaaei/eHimHDmnXhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151630;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=U8GIfih6rSFZ+2EwyvpnbKkgdQf4mV0SnR1MZPkcjnE=;
	b=mKeH7CREi8G3Bb1W0eUbzDZSHZUHqC7DcvxwS04EEeAO5DBufXnUpmWGQQupObvOYR6S
	 rTTxK7vMQ1yPMcJTxIda8v5YdbW/z8OGmqkN3M108vqx4lqLB/YNSf4XDM39UJkZ+Wj7W
	 3CH2uSAEpPxxGz7dtlkDocE0gWz2FTzsCcTNiTBdpmqeMLShBdypyTp4dAHET7XzD5DqY
	 g90nOEZVMJ4T0OWcteQuG5dtrrFiInGLY/nK+NEjQlieCpas4hwiz8v/cxkO5PcLk2RGU
	 98xugtpMRxXY0d/63fssEnsKDi0NXn+Axwma9s+9JXWEH3QqhMUMCzKud0gNlo1eRFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv0RIzD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DA4606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv0RIzD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B6B1F0092F;
	Tue,  1 Dec 2026 19:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151630;
	bh=U8GIfih6rSFZ+2EwyvpnbKkgdQf4mV0SnR1MZPkcjnE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mv0RIzD4GHMOdt4+VrmRPLxlvavo9nzgYMvNSGMTEU1cBwzc5mLTgiSNFBa8p+R5h
	 3BrbskUoIOqaBht1ilrw1JzG8BSW6KLbiw5HYM+eucBNWdr2k0k/KirPyWo4x5jwlF
	 PxnOopXuYFRBub56O5MLqjOpQqEx97047vSgfDrH5OzZI8TVXM1l+rbp4eBVNfeNft
	 ax2qYvmBIFr863cwdnvBhMGR9H+EpeDPyiTObU47wim0GLFSX+/BKjBMUq8pmnZoye
	 xwF8YJZIbrgM3syMdX4oLrI4HU2Xiz38JLcdeuy42F9kwzVEUo5FKV9ZX+xe/8vaZX
	 Io/XTPkN6cPPw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:57 +0000
Subject: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=940; i=ljs@kernel.org;
 h=from:subject:message-id; bh=e9g6aUU4SQSh+dcKPCqaZEe84eYsTY9DxNmDO1I6wYM=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf6cVVqQoOyQ1CO7xG3/5c06fddfy/Q+LZm852vjm
 rs2vM7mHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZjIaT6Gn4yld9/8PdX//f+R
 N1ETFhvpCevcuxh1NvXRun+lEw9N/7aAkWHdHBH2xVN4LS5v2JHokLlEqzy67K2iWJFhwYE9207
 cn8ENAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 282 series touched the migration entry, drawing
1,328 replies (182 series, 772 replies over the past 6 months).

Byungchul Park - no replies.
Joshua Hahn - 5 replies.
Matthew Brost - 23 replies, 3 over the past 6 months.

Remove all three as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index e5163bfcc858..64d95ecca4a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17644,9 +17644,6 @@ F:	mm/workingset.c
 MEMORY MANAGEMENT - MIGRATION
 M:	David Hildenbrand <david@kernel.org>
 R:	Zi Yan <ziy@nvidia.com>
-R:	Matthew Brost <matthew.brost@intel.com>
-R:	Joshua Hahn <joshua.hahnjy@gmail.com>
-R:	Byungchul Park <byungchul@sk.com>
 R:	Gregory Price <gourry@gourry.net>
 R:	Ying Huang <ying.huang@linux.alibaba.com>
 R:	Alistair Popple <apopple@nvidia.com>

-- 
2.56.1

