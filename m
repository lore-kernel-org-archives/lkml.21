Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151753;
	b=k9NOEOYfLLpXbmULDMAruY82Kv+9SCEMvbNqWV9TcZGUdpue6pxrCBbnk8Ovb7Z+mGIH
	 93U67q6eR36ELGzzYXXSqu5sb+2avuCXQibaPygb3P2/XTU3JFCA652TAGl3DTLRhQ0D7
	 8lGVpnL8eQDA9Osc6od2b1hPGrdsSSGRHkAJFqIO4tbI6sObVZeLtqh9jJHnXne/vLVcZ
	 flOyJCaVp3iTIbJhxB6GQ3nRePr/5MwWVyOCou/FyLV8BDVmbMlqMigZDLTiVJBM+z176
	 E7OT3qih9lIz4W82ZNX1bkhBZ14itijUmBoLH7GmwkBeYf/jUmv/NjLYHC9ESqlNuLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151753;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4VYndIXpUISo0YoEqKm8NVAzKImTc9ZHJHL2J4tKPLw=;
	b=FAGQIGYFR+dPgGUrbBJeMz1eJTn8tr/Ciuqhfr+9CXnzkOswadlfPsEjXGwVo0gYBv2X
	 bFpFYzsmNEkw/g8Sh6eAkzOirTRCWv0+tYiDzguO8HbjyVI6zNQy+BgdHj3u3m3D59Jz4
	 onNPGHOoKnMM4rARpd6dHJeNW7nh8mHrd/tZ3UXnrFTkadHNa3AtS11kNiN1Cl+6XQdJv
	 Pa0Jm/7Z5Xo/1bwbCJPe8oKJ9e28JpvIp4Lo4ssHOjmRmCjdn1APNHKrqaz8zaEyTCZyw
	 3E2yRQB5YRLcj6oQ9MvKRLkhM66hymtNZJsluUWPLMFR6niUKC2QPANeIjEmrcexsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1NdH8lV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E142B606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1NdH8lV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC9E1F008A0;
	Tue,  1 Dec 2026 19:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151752;
	bh=4VYndIXpUISo0YoEqKm8NVAzKImTc9ZHJHL2J4tKPLw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=K1NdH8lV9oQTN8W6AORiwXpzuN1CdFlyXPdyWgXghUOcD2Hn5Yxg6oaIU1rj7it1K
	 wgjL7vvWetoIz+InpbRlxURpolvhgGEYHFuSrbDao3IODYv/bV3st581KDJ2pNriin
	 J0kAqrI+oYLig3uHey0qWSfWNG61W9vPXN6rYFpPRJR0f1RzzYj4IEbbvfC3XLeWfZ
	 ZfuDWN3pJVXIJuNSAQPcXklEQBH+p/W7tmxLa8osh49lmr6ME+4/2ApmaDN27Y1i1x
	 cPv3ddxlFfxCdYgrCHDBpnFTOAKCjLQXyGkWXClhRZ+Wra0D/e60bG1aeGKdGDD8kr
	 LTCkkArn+CSBA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:06 +0000
Subject: [PATCH 14/17] MAINTAINERS: remove inactive VMA reviewers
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-14-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=983; i=ljs@kernel.org;
 h=from:subject:message-id; bh=NH/d4wxcuBEAjAdMwYdcG/0z0IA7UWkEmCMEiXHIhBI=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf4Gshk8W1lzi7WmRcF3k2XhrWnrv8tGJ7gfre+0W
 1oZFBzbUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgImsDmf4X54l9f6D6KlzglFT
 VdPkv+7j7cx5sTJuW8Dki0u/Bk+NbWL4pzjxcIHws3uLP2X8XudqY1Klrru6sqEm9+615za+Jec
 vcQIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 526 series touched the VMA entry, drawing 2,558
replies (342 series, 1,675 replies over the past 6 months).

Shakeel Butt - 12 replies, 1 over the past 6 months.
Jann Horn - 10 replies, 4 over the past 6 months.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index c634ce9eae18..b96f7e069603 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17946,10 +17946,8 @@ M:	Lorenzo Stoakes <ljs@kernel.org>
 M:	Liam R. Howlett <liam@infradead.org>
 M:	Suren Baghdasaryan <surenb@google.com>
 R:	Vlastimil Babka <vbabka@kernel.org>
-R:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Pedro Falcato <pfalcato@suse.de>
 R:	David Hildenbrand <david@kernel.org>
-R:	Jann Horn <jannh@google.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next

-- 
2.56.1

