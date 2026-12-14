Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243237;
	b=v0dkOx5VceJF3U2FmXYZupxCX+14FtGVjJXONQUD2ruXD70xIiPOF0J9BKu4Wc3yZLdu
	 i3Xlx2lvUH9mdOeNWHrfwJA6xsuqDQfT9oAPpO0UQstL33SER3/YSy96F/Fl3oluhXLZo
	 ywpVqz3+azK3fkos6xNsIH86pYzy3X4wjF1N2ZJOCh9dFnXOWtGXZP+SNuaV+1XScbgfx
	 2XAKteq01u7krMb+rLAQdQZxo8q4psdAVWPb5Zd6hA4ooR5YPqvlOFWXHg2R5ddtujUfb
	 UgiLwU4vr77Iw5mQlasYDsqOExhqFQ3m8YICmzZmzfTQwiXvqKsqrBU8fQJZQn9qpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243237;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6xp212yWkhKRBVEvIXS0ZYOmXiebp+iEapK7xLOGqiM=;
	b=rEXv3HlakkKVqWCPGt/01RSqGmAmYlRsafhn4BK8w1s+vpz16n3+yS3KPEUi9zyTCwLH
	 wAOyzAJI6EQx5n8S8dQrV8L8QTHUqCOn2NGQSQmy4Bc4PfAMzHCDs6HNJb8idXMfvHaUc
	 G2jBTRaoxNjWOnS2a4bl8wlbORrbshgPp/EM6YpcTLSNmkMkL482XzYD4AFOQ7wGhRSmz
	 Elk6BpJuGndGezlb7PRiEYtSLy6xgwZgqoXmBp0YVXOgyL/TAkQzj1OFqtstAeD+qt0Ab
	 wF9AfR1U9HID6C6bvFKO6x+dVM0VEscNL5EmeiMFnpVSkOBPLIbp9kUJkl/GzKz34VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcmYIlaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D2E606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcmYIlaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E651F01563;
	Mon, 14 Dec 2026 10:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243237;
	bh=6xp212yWkhKRBVEvIXS0ZYOmXiebp+iEapK7xLOGqiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EcmYIlaKBc9rRG1LQKl9SXhS2NOZRg3T0PRdinhs5G3djVF6NTHnmUpir6O+QQ4FU
	 A2LimPkQeTde6NidvslI11mNsIUOlkIWW0hsXnE78x28csgTaSDp9By5+6nYEhopHf
	 Yo77+P8p2lQC6VmNQiygSFyOQZyV17nBwsz7jerwLTe836TCfglRYNCrHegep22jr8
	 cRYybRhspWrCDAmXLbMwurA7Z6zAxvd+oRKiDcVft03v4pUx85Bo93fpB+YJMb3VoN
	 XFmugu6XF9K9qgaYIX+/GH7DhhQEPI7IWKpD+3oIDjDG//2KxOthtnIvRLG7ajinFO
	 O9VZVkSM10HOA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:10 +0000
Subject: [PATCH v2 02/13] MAINTAINERS: remove inactive memory failure
 reviewer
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-2-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=710; i=ljs@kernel.org;
 h=from:subject:message-id; bh=PIAKLLrDqOfjkKk/XQyKAw0Adb2KmjXl42o6KZv0loo=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9r3MzgZGDN3HorQPNoq33rUUWn/XS1BraJvyvmr5
 b5ONrLoKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwET+P2Bk+DnlnO1j+ZwoE9dV
 Jz3rt9s0PBLu2Nb+kW+XxY8dLTxC6xgZJkxNsPhygu/f1YMCs/bsDBVKNT/6J7F2z3+51ML1L+8
 ysQIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 146 series touched the memory failure entry,
drawing 643 replies.

Naoya Horiguchi - no replies, last tag August 2023.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5bc0167f1a48..3caba2d6204b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12406,7 +12406,6 @@ F:	drivers/media/platform/st/sti/hva
 
 HWPOISON MEMORY FAILURE HANDLING
 M:	Miaohe Lin <linmiaohe@huawei.com>
-R:	Naoya Horiguchi <nao.horiguchi@gmail.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-memory-page-offline

-- 
2.56.1

