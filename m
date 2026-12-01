Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151766;
	b=eywxUH0dNzIR5eEsNBNHgFo1l006Wg8c8W3JjQl8XozjRr/o/w27sMoyQKreMvxEXLUT
	 0E7Qsj3vHJQ/ZHpZUYSuWj6EtGftluZIj49UzFam3ncx8meYtg3pDoKNpTp8WR5x+WDKk
	 RuesdEUbTYgSDPg+Ui7VyIwr0tlWl5LpQ1Hsm8skiXKvWAdVMPfxcTQ73mB/l46URbMVU
	 fD9tCUZHb9ynMYAdciSZ3bs6mW0Z1iB1UIOZqiaAm4FjgiEZyX+mPPVZrg6R9Isyl9lDI
	 JbfoHZKF2yGC7aQTXDqnrU0C5sgD6M2cQkmDKtKhRe+kTzbeFuyTS7af6UKE67LsOGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151766;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lR40CeyAlwYSE4KsFHjcRFZqLsxV/+sPZkIbDVzicyQ=;
	b=l7HjhAJG0upiCKiE2CCM20GUjt6QAql1dkNxFgGLXKeys5b+MIIEsdy6JGtFtbwKZWHF
	 x08MXMTtqQqxZ8iboCn4t+kZGX2oUH+N7lCsteeQjzq85CXtSPYxGlaH6S5ItPFyt+Mhd
	 9XHe5P1rmi+GMrptjo30+sB/Um/dichm1mg+ThtbGaoZxfav4MIVLcqmutMLXbDqmctg7
	 gkSFBAPglx3N9KlNH339s5nafw24dUZL4kdLbI4asl1T0UspzBV1/1NU25TU+Y8S8yYTC
	 rO7YnmiYCNttWkzhln50WV4FUHSPJu4qjKe8m17cLJVBF8o31rKbtvDG6JnAsvvcRew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT+vwW3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7EE606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT+vwW3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44EB91F00932;
	Tue,  1 Dec 2026 19:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151765;
	bh=lR40CeyAlwYSE4KsFHjcRFZqLsxV/+sPZkIbDVzicyQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YT+vwW3qpaH6trFbxq9TwKWfZyHCZJLqz3ddiiqUdHm/KFLgMFoEpECf4Tw5zb+xI
	 CoKopvGNqd0ZEZYgxnm7J69Ndn15ohPyT34MtWikjBUbfi9TNS+EXHrGtFlhpL4nKu
	 7SWSDo1WTO8Js/r3pr/GNBaj1szp8/9FEw0LzxHtWwiW0mhjkwV3uerZAyDZ2X2FwS
	 XkmYY/OxvBhc28NXx5yMZLDZR4MhIOVbqLSkT1rK9Q3+ne3jGlZVIn5ge4i4AfL7j2
	 x8nRtoqEIgoTvoCSEriRPJMFP11demUZPRQt8TpO7Cz8YyP8y8Hfvbtguwg2V9PRLU
	 bSj5t729AbcSA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:07 +0000
Subject: [PATCH 15/17] MAINTAINERS: remove inactive mm core reviewer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-15-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=749; i=ljs@kernel.org;
 h=from:subject:message-id; bh=PPLLJWsZvkf8SFV/hgMsTWVvlUXwYKgf1hSfqkhtc2Q=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf7ZrK8WnCpwI1nN646dNaff4W1zLrgI1U66JpmRO
 +H/h6a4jlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEyk4T0jwwwuzSPFz5/U+SR8
 ndxQOlE8XvPza87b3OuTety+Lk/x1mX4n61/y8A8onS/4cNTNaZmegYbjgosS/5xWPytjt5NuaW
 /OAE=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 1,636 series touched the mm core entry, drawing
7,115 replies (974 series, 4,149 replies over the past 6 months).

Liam R. Howlett - 39 replies, 12 over the past 6 months.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index b96f7e069603..f0f7b723edc3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17494,7 +17494,6 @@ F:	mm/balloon.c
 
 MEMORY MANAGEMENT - CORE
 M:	David Hildenbrand <david@kernel.org>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Vlastimil Babka <vbabka@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Michal Hocko <mhocko@suse.com>

-- 
2.56.1

