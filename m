Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151698;
	b=h4/MlPmorzpAAUzZ4UgSdLb5ZR19jgZVcXXd5WYLteSjj4ndjnARw1nCIHehSaUUym4p
	 tvXCLaBOM76YXliPXP6MHRnjxAr42wsPZvWjil2BI/LMJ0H+qUoOK9FvkUcuewSwOIKqS
	 N0Rd4oI0s8hYyOy3+M6WCuEu7wteMwFhOtKjUDgNI/q2Ggu+LbROEDbzhpXE/ZrXYK4x6
	 Myz9ZtWxYjiM1hVl9WcCY7fl5ywrzNI5ahGTJzjXGI7KFGKy5dyRCMca+6ljIUgUxHMGU
	 aaWkioDILYqbavpAPZE1owizrEeBXEwIT/a9UD2yqZ1SL5kWtoIXvG9sDQYqnLaRPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151698;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DrHXB4TcHG2SWxZQBVrzmeOS4Kc1ve6W0KgUHn/O48E=;
	b=2YaZNBQzB3srWiZ3VDIAggS37x7aa7AwQQIpu3AgSrcqVbXYVF8mMDwUbwxi4rGWr2UN
	 6OHbgADB+9J0fh/mwe0XgBVFoQhjMEt1SV6ha53g4bmILplW3TBYx5IyCXj66cwIq44Td
	 qnzLxjM05AXO90BGBuQX15oa6pLENhE2t3m4cI6exscVFGAfXYEkqZZZ3aEIBEtZNxcOR
	 ONAk5yS0uvp/vZJ5MF9gytbq3DIWX+sOPxj45osfjrTygQMF4yKTrztp8RXqhRD7SG0N2
	 tDVrhW4RRLk4CGYsfWud8g7yigEsYig6BR9Dffrpq+qWq8MNaRbXDBT2jnrZ++U7Apg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPCysLjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B644606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPCysLjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B6F1F00898;
	Tue,  1 Dec 2026 19:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151697;
	bh=DrHXB4TcHG2SWxZQBVrzmeOS4Kc1ve6W0KgUHn/O48E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fPCysLjPi2dAgWR8mVr+5FkTvl+YoW6U6Nve7dxRhB/+mx+dy/ys9SucO2d9Tootc
	 zMB5Ma1fCmnAHyLhHG+6EpoVA7ZcxOr+fPTulkISCk/OyqG0iW4QpDYhdLmURcz6wV
	 m6Watopsxs3wohv+pOgVX5aQ+f/m2RL4UkWAkzmmk9s32NG7mF3gRFGv0d3AIxXEiV
	 OX3ls68cPviMrdTe8CoI7kKEWHLN1MwgbcyQZHgh3dTTysf5ntwibIUri5u7H1tMDk
	 8u/gwVitsuU01cVwyVhjjYvih5Pl/Anr6SNhyYtZVqEgM9NsRD5FezZ85BolpbXE4H
	 7aFvVS0QOTh2A==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:02 +0000
Subject: [PATCH 10/17] MAINTAINERS: remove inactive zswap reviewer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-10-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=693; i=ljs@kernel.org;
 h=from:subject:message-id; bh=aYLx6XekPjLjdjQubu5XPp02L6vpB3gxmv1f7uwu9r4=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf7yH3RKutQQNPs5w3s7vzXyfULbVqk/Dz3ks0z2d
 GzrRs5DHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhIASsjwz/588uvPv956Zp5
 xSuJJuO1wTzpW+sD5Qprds38MkVXLJLhf/Tj/Vv5Tx3zlygLf9qVX9Yu+tK7cEVNuoPqA7UTGs+
 mMAEA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 189 series touched the zswap entry, drawing 893
replies.

Chengming Zhou - 2 replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 739c3c142c63..bd5abf76418d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30950,7 +30950,6 @@ ZSWAP COMPRESSED SWAP CACHING
 M:	Johannes Weiner <hannes@cmpxchg.org>
 M:	Yosry Ahmed <yosry@kernel.org>
 M:	Nhat Pham <nphamcs@gmail.com>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/admin-guide/mm/zswap.rst

-- 
2.56.1

