Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151617;
	b=s8jAm2lUpxnRag+yHOEy+wp8OOmioE74G5aUhTYKJ0hvVusgnKrhotzz2hGpjfJEaWr7
	 SJbZeDanWoQVIGSrTBxrkvy0eRls8xqfN6D9P7N2Zj5aWPf2TWf3YG+V1ZXp9lOj4/n3T
	 mC7JriiRODyzAcxOugFFvEXZVsf3c579czbXAXEEDnn5TgPK1yyALeTvyw4n3QNfPMEVZ
	 5hBUkDGulgLM3UoYxBuALsusHagOKcxuZgn0CRiQr70VXVKhEH4rnfPZc68F011qoaf1P
	 Hrtr+duvKqwGqmheEJESM6UZMoC27rmvy29D7YKWw28n+91HaLzOBRB2JBM9Ta8XenA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151617;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2p5JFHdICjpruFKCoSwWZEz32f8zw2cSKW7Bb+nl3/Q=;
	b=O5ouGjFGYoBe7eS87O6ll9drV06TL4LReezLc231v9gKWm/fqs+acj/Er85A5LEhAPpC
	 uPDFSjDpc2fB4urdt4WUAs4aCg7waDkVLy9L7cSQ+7aTvyzhTEKiPIj+YSeMX24Lv+Yv2
	 QPSkKrYvKhP05oo5xiaB+W95dIHGrcPk9iSbgykMBZMFmHktiWMabLG5JJ7DlI/gwibgw
	 gJkmU+V0e4o3SSJk+QQyY1nbX3liBq2fh/2RywJhnP5jo7VKnS2u0R5hgc9bY9Ec6BeQy
	 S/N7znzp7lOQuCTCBP8F9k38pQWrpjBZtJPRFimvpcpdsr2RHcnxePGmcz62fib2UDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmZRf7o6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E47F606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmZRf7o6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9581F00893;
	Tue,  1 Dec 2026 19:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151616;
	bh=2p5JFHdICjpruFKCoSwWZEz32f8zw2cSKW7Bb+nl3/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YmZRf7o6QBDdZOJKF3My2APXMjpIM9PHAbtOysmmnvuND3IMFzhn8gq0p1l02d976
	 Rtwysat+3PwEG2c2qmhXdJnmH8WQtLaP9AYr7djRHWp9ka4jV+tNxiMhuAyeXAv00k
	 auBUs3AkGiN5NoE9AewhOlze9pVXCjvG+6GLm7r8ohMk1be+gNbvMm62vmpg1wIOG0
	 8+i1nmeXRzCP8vSmSwvyRqnbVMY/WDKEepskGfZFyoS9SDIV8+MSVu/OLpoe+9bL1g
	 zu6cTVSvR27aNCqQiqhpVT2ZYMBiokvpzzXZbn0FAXtaWgKzel/3DXMrdc/xDv35+n
	 6/pFDT3o3vKIw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:56 +0000
Subject: [PATCH 04/17] MAINTAINERS: remove inactive GUP reviewers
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-4-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=ljs@kernel.org;
 h=from:subject:message-id; bh=BjlAsKmuKbQUli6FIN2pS4oXD9kxUYBtequpofi/C7s=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5Y/ROd+q8iUmJ2rNbVzeml6+bvU/xstsnhw6zsc
 6JlZ59d6ShlYRDjYpAVU2R5/kV8f5BI2LzOC/5uMHNYmUCGMHBxCsBEHHUYGTZN0jld+kojsfFh
 ra91W3dioMDFIs5pP30tNpncbJPlmsfwvy5hesFx3f7b0qqfvvSonOrwkgirbzpzkmVp85w54v7
 3mQA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 133 series touched the GUP entry, drawing 584
replies.

Peter Xu - no replies.
Jason Gunthorpe - 2 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 11c114ce425a..e5163bfcc858 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17560,9 +17560,7 @@ F:	mm/execmem.c
 
 MEMORY MANAGEMENT - GUP (GET USER PAGES)
 M:	David Hildenbrand <david@kernel.org>
-R:	Jason Gunthorpe <jgg@nvidia.com>
 R:	John Hubbard <jhubbard@nvidia.com>
-R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

-- 
2.56.1

