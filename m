Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151576;
	b=g4YTqhSjsMM4Ci8n9oHRJfSSRzyE7pSHfwNRkL2VXXNxh9chyIcIxvTtwbKEjas5Ug3G
	 pPWepGdXcKLFSBF0Fuj0DgxoYLmVYPjRKh508q6q3rPliN6r2MQbFsUC/Fy+qLradSMDm
	 xGTlueJp3OJ1gIp0uO33nv2OUPFAGyf0kNxWKAobeNFPXt0tY6b7fV/pRmCkPXm/lsZiy
	 tpXKRFzvzqsbMezzo+pJ5LQ+m5Lgf5i5m+uvxgx7dYxsM3sNg8HPvvX7V8l/JvOtyI1mg
	 4vB4XAKAJRLZ+WtKqeZSqKBjc9q30kkduw/01rbPh7bROYaNVcPsllG+BNkGHXdQWVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151576;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MB0SoL4+u7E1LGNh5wEGQSeeI4bjcM1SDFYcqZ+DW0o=;
	b=2/Kau+CWF6CiEdItZNPABDRB9i7DAeKDRrYt6AmKd/WsMXknv8WpSL52Zh3ewFnM6GAA
	 VMvzESnvJUeiEKw+0bFyIPL6MIY4BqVcxlnUtKCOO0uy3aKw3Sxweb6XGrslfYVq/ljNw
	 sxQtU2pZlwgqCA5k55HQIoo8rybgTyJIKRYcteZAVdHyTwHBudlwZWs+Hh48YjYtvJe1g
	 sNwesMReD4wKUdDRvR9KqOdIx4FjcETvW47QqgWVHHeMnF7vLeJNXIzhQMhEzTWVj/gL5
	 Xg+4rrtEa2pHlPdD6xkL1E4rGk5WxyvT1Z+aip8UO0N0dLSMdePtksxGPPs+O/QJWYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdMR9lTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AE6606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdMR9lTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2011F00893;
	Tue,  1 Dec 2026 18:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151576;
	bh=MB0SoL4+u7E1LGNh5wEGQSeeI4bjcM1SDFYcqZ+DW0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FdMR9lTnLgZLu9XOZcIH6iouEh1yK7FneqwFvUG5V+ZVUjiHjwV7Te/sGy+yu08h9
	 YZzF4AnXllAtwX7luerCxnzXMeIJwvdnHQ6b8dBrVHX4BdcZMRTvaE+cjmH0eFdOvo
	 TfBR+QbYrvb2+kfxR9O40Do8kJg72drLEBkcobhIqBFdglwKoKtGaxo/oR4XZbc7Pz
	 CCk0rNXg6/HCycaBcZ17hIKcLpP/iEi5Fnu33Jfb5oc6JEq29rUcXN+bb3p0Qyc9XR
	 zYDIrhy1vFXf5NQa78o5r6RFxrJ23xNQEbRBFJvkSXzDnVWtmmdllh/zNHs4jFqlLH
	 qNvwHtz8+WHEQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:53 +0000
Subject: [PATCH 01/17] MAINTAINERS: remove inactive per-cpu maintainers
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-1-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=758; i=ljs@kernel.org;
 h=from:subject:message-id; bh=K/o1BBiS+sIl4lQse5PSYPbe7+efuFwBcI512xNRKFc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5JX73c3z2OLnB4st+jlgvDRG7106qCz9J6D6LuZX37
 GvmRDOZjlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEzE5CfD//gVE7w6TortlPed
 xtVRfV+6MWDz+SclE/8eZZZaNavRW5OR4eEFifSlOa9VN3zYtjF3w/vnJQ+nbbdyORIU5sGZKLK
 ghRUA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 137 series touched the per-cpu entry.

Christoph Lameter - reviewed 1, last patch December 2014.
Tejun Heo - reviewed none, sent 1 patch.

Remove both as maintainers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..5bc0167f1a48 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21908,8 +21908,6 @@ F:	drivers/net/ethernet/pensando/
 
 PER-CPU MEMORY ALLOCATOR
 M:	Dennis Zhou <dennis@kernel.org>
-M:	Tejun Heo <tj@kernel.org>
-M:	Christoph Lameter <cl@gentwo.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/dennis/percpu.git

-- 
2.56.1

