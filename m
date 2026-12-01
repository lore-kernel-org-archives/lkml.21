Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151684;
	b=MqisTw5g2L83IzERz4dxtT0P/rSKzhZ+g9B2GGHx8KiJa3kgUjNfUvx6bgnXUn9swqOS
	 aT3MDQR09fYgsTHIVK0FxmzKcdJHj0q82urkKUGDDykkuX+5aVW8dqwQLZ3n+6BBaLfC9
	 rEPeslZLy9c/iEc/Zm35rDKuB036Pv42KfSr6SLaU7Mvdyzvg9v9E3K9kng7UxfUKudER
	 sjdKukYo/y2RJYjatYpD2zZqqrdDHdqe9COHFORgBAWsnW6BButiRvTghCbR6gAMw0n9U
	 Sfo9Q11QZt+ctf+PThkl8+gTGmfv2KKpZdUteoi0jg5KqenTpMzxUhc1QdcHplUJHrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151684;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s1xHbeSPdadS5iBVUdK3H6uQf/Ad5LGbcmjsHH3g/G0=;
	b=dHBgeH1+4gM+hjxdTtsUsOv5rsXpFemMrMAp59mTmjNKQDk0CxlKGf2afGT9OvmHc/N0
	 Mp9Q1GEZjJuEjf2uvivnVDswr07F47iQKvdtYziXka1qi8u92HIcsj59NL9hR4oBGOwoQ
	 H7TfwEGja8wCxdKmio0Sx7ij6CBEptLS5s01vd8PzFtLk712e3AyKFXT8xVFvsWn2ZaLV
	 06gVegKoo8aucFdO7RGzMvQQzH5hXebLSpRjvJk6yjLgITqaWWU5KVsJYq9XnY88b2ytW
	 vzsBsmJ74sCqAhGToeHQsi5P/ao7bzjwqnk0XHMSh+vqbJk3raDV2HblGbGchEuCrvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5PjldL1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4CA606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5PjldL1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F751F00893;
	Tue,  1 Dec 2026 19:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151684;
	bh=s1xHbeSPdadS5iBVUdK3H6uQf/Ad5LGbcmjsHH3g/G0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J5PjldL1zt3JiML6XuqOVR/emwrGx856bHP/OYuySGj9g+/rfqoqaq3BpNYepq/bq
	 LMoHlmJlPsxW1RzAmeyxbL4E2kSl6rDveUPGyifvG2EyYH3YUARLD0iPR5RyM2IszT
	 OrUc8As29VKemchEBtF+D0ExPZ9TvJTVA3rYZyf8x7jZdTKFhSuPDrvP18v5v/NqIJ
	 qr2Kde0Ih6vrtjdCCAQS4PR57psjHFTfFw9+2ZzHP0MxBwYJhOSf1qe2r7tvIsW2j9
	 UdnbvpnFTO0K3DgmLtxqMCLa3EWlsZHf0DlfM36sUx8Pbb6Sh+9sn2K2HljwnDpNgm
	 3gjjxVn8IuzLQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:01 +0000
Subject: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=878; i=ljs@kernel.org;
 h=from:subject:message-id; bh=54UqiIUTdde5EsxNtGhMYoSYxNZZCbmeTbnVv+jLVy8=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf6uCQiUmbA1Saj0mYAUx/Id25WPtk0oTOL2FL/TU
 uI6WXhmRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACbSJcfwP3MpX2aYSkInQ6p4
 qczf/4HOZT78G4+faclh7GXc2jzXheGf4lLfP9rBORudLz84u2+tyTXjhe9l/inqHbATUAhdcNe
 VGwA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 333 series touched the slab entry, drawing 1,487
replies.

Roman Gushchin - 2 replies.
Christoph Lameter - 7 replies.
David Rientjes - 5 replies.

Remove all three as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index a4843d383a39..739c3c142c63 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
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

