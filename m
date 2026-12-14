Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243345;
	b=Yd41QPIAB8C+q9fo9hCt0i2B66WPD6mmIDehAW1NdvcSArXMFIO5o7z7529FdrXGIJ67
	 xA/VoR2AzMmUQXlGCZ7mWC8ePEdcUfP5NlnY4+IW1UG4HCkJuMKu6ICGO/XfGN9GDXLlh
	 ZF0UOBLB4iauka5Ghyfu3tSHr8BJ6IK0/YFPfaXDC8XCWVZ7WZb6iJdCqJgmfDl2KxYGq
	 3I5IKfeyLgddRNRoivLbREht8ILSBAm350ImD3JnpjEtaTdlrANEF8TsC6clV5CkmKxZ3
	 U3kM0s91VLG77NBf4ol6j7dBxo++q42ECKAZZFw5r2/RaY/p721FKBzSfjZqp+IgKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243345;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=axdWZ/qBnEVmm7C5Kg++x2DQcUObY1h1A9oSv5ZjhkM=;
	b=l6Z+BBBKYfHMcidBiYHd466Ggc+jsEAHInNsTmgSqx2g05Z5oUuNLJpu7H8qzb9EhOIS
	 fTJ1bBhtY+EAWZLhn1fA3hiemnEryvIoReZJBSAD3yRT3JgVc7aFVfiyL1Lzl4ADQFcI5
	 7Rmn0HdQFAij19adSaKAwu/KsxvDPfEzRcRaRImb3oKeTht/SJC3JpfxKqKe/zFVdLHiH
	 kS6XOBqoSmClS4pq3NYQcKKorOUzkSPyK6wS2wxCPkNarWWBZhtq1zYkhANN15fYUhKdH
	 J9sMMvrtE+GhN9iHUBfcv4W7BQ9WIkzHytmAA/vyN2jIJF191h51mS/dnbHh2pqPZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNKGGq1U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D48606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNKGGq1U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7C451F00936;
	Mon, 14 Dec 2026 10:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243345;
	bh=axdWZ/qBnEVmm7C5Kg++x2DQcUObY1h1A9oSv5ZjhkM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CNKGGq1U+OvrcDouPEXZ+H7ng4tqfGQL8LjzqADq8DmeNO62auppVMLuxX9jqzo83
	 EM67KEOjb0nYgXy9ebcOixHUASdkRhSpCiZ6EFShnxfGktWDnfkURtaXwsmKkqHu1T
	 T9cgSowULsukQEjk1PQHyAsx6Kq9uN/cokiONWhPQL9+gA2Pyaz74jlIiy09Q7LmZF
	 P5P1Wxsl/jLw6OprXXTIF7OmMn6HdMU6Yr6W3eknnQNy7O1FQOqJJznBmFUn7Hd6G/
	 g8rVUmaTRgab1BL3oRaD5v2jrubjiEMLX2/p/4ZtFVTPOaoIAWbjsZ1Rk8nyYj5jgc
	 83GmXtWlVwjQw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:19 +0000
Subject: [PATCH v2 11/13] MAINTAINERS: remove inactive THP reviewers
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=882; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Pwlumr465opH1TBqW0nF5W4BgIfz28Vv/uXWN2EnE6M=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzoEHWD68MEnQezdPk/2gl0+bCsNL1+qkj1iz5qeM
 NN6t1VURykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACaiVM/wP+dx9P+pV0pVO+5N
 MZ68Y8GDo9sue4Y1f3rNYxuRLh33+QfDP0vN46vjnjNuVT111Hht8ZRjeXWZ/sHzDifrZsk/vyG
 QxwgA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 624 series touched the THP entry, drawing 3,696
replies.

Ryan Roberts - 7 replies.
Liam R. Howlett - 10 replies.

Remove both as reviewers.

Acked-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2a4c25b31a9c..9a0fedd51f5f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17894,9 +17894,7 @@ MEMORY MANAGEMENT - THP (TRANSPARENT HUGE PAGE)
 M:	David Hildenbrand <david@kernel.org>
 M:	Zi Yan <ziy@nvidia.com>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Nico Pache <nico.pache@linux.dev>
-R:	Ryan Roberts <ryan.roberts@arm.com>
 R:	Dev Jain <dev.jain@arm.com>
 R:	Barry Song <baohua@kernel.org>
 R:	Lance Yang <lance.yang@linux.dev>

-- 
2.56.1

