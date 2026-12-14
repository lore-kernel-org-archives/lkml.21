Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243225;
	b=dtavSJ7y3A3pVT+z2LIKkdNKQvvqYXtAFCYUxnK1F8ljc+0yqvFYZz/DUsiQio/IRTYh
	 fAyiAxiQ86Gfo0N5FIimOlsMbBcuh7XdaxS5y1rheljSq/9bk/xeR65P3H+j6V94IUnhm
	 ddlSRTVtSPc5YInkwve6x8Q78ddX8PGQ/PTWohD9+OLoSVFsyu72B/dMAdiW82Q5VS8/x
	 52iHPJivufZgi8WxL3qhnpTKn1NVVA5loAYK+YCKG96jmYaxXdkHa9PZvPJMkvAeV2vpM
	 FDBWTSU+xgPp6JRtqWHOZm930EtrVE3FEM8/ANFBv72CDwXrDnXAjDgFrjpfqG9AkWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243225;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/k1697TujFj4T0hilv679EDYNaHTRVd7wa6hSrGcsMo=;
	b=C9aYfsa4+2fXFh8MJfjYsr9oeibU4xZyai62+NEZ/CJzSY+OHQkd3/SqnsNsVpBOQbux
	 yqAzn6z1H6oemeOzJFCh2p+CiUaqpd0sW1vHs2z9VwUtbevtOAOOJIa/KrrzHYqrb7OG5
	 9WuzjWzjZM27nXEYY/WHYEOPsXp8JQcjiWu3nyA13vqxUC6vv9C4Dn7I7Mv+TOLp5GZ8u
	 7u5zDMgEjWCNDHEFPnfKGelESG2PxreEG7tg/CjEXOQJV5mmZFXfW8PnMuhnNgB/zVMER
	 tWxlAItWOW2Xa6Rf0aCLMZXWMErrqVRc8LR9ZVXQbQxjbLzMqTmbAi05glB5N4+lCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTvUN8qm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99163606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTvUN8qm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6D51F0156A;
	Mon, 14 Dec 2026 10:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243225;
	bh=/k1697TujFj4T0hilv679EDYNaHTRVd7wa6hSrGcsMo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MTvUN8qmf4dO3mGchH+TOllGV5+hXJtTouJzdS112D7Us5V++vDoXAABIMW66Z5FQ
	 aPoERT0MeACri8gEgGUSIjchklKzQf5i5vmQl+vvOcbhMC/jQpz6V/F1reuQGDoCVH
	 OeF2KB1JuHmdlTZydFn6MHfa0nHI81JIwCmJypLw1rLTaNLJViXWKz1x3hrOIGMQIq
	 kEgIxUZGVRU+3rA7ySA5TqA3aYtk+Ib1IRCjDLp5lUy9O8nldLJwPXayh2vee8gSJ5
	 XPIFmIBwOJYKfWkiOokKJ/W3feSFR40+IGuWwzlqUxBuSE5DICrzGZzkE0Q6sLmqhF
	 sN/nEp+eliJ/Q==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:09 +0000
Subject: [PATCH v2 01/13] MAINTAINERS: remove inactive per-cpu maintainers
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-1-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1524; i=ljs@kernel.org;
 h=from:subject:message-id; bh=JDeQSNsZdeiCWr9vZZb9nEJ78j90aQAlyGNKEAI+u60=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9rf72/I5OBLy6jfXLv77LUDrxIXqB1Ueivw5ZDRm
 vvycnw1HaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhIRhojw8PE6+xxV+sT2m0t
 NC4tmnxOtc7y93QHN6vabw2bXeU4WxkZZp+2k5j4+ln4iulCe80e/eLovSQ3OTnBJtVV480uETd
 1dgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 137 series touched the per-cpu entry.

Christoph Lameter - reviewed 1, last patch December 2014.
Tejun Heo - reviewed none, sent 1 patch.

Remove both as maintainers.

Add a CREDITS entry for Tejun and update Christoph's to reflect their
contributions to the per-cpu allocator.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 CREDITS     | 5 +++++
 MAINTAINERS | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/CREDITS b/CREDITS
index 226a71e45edc..06d8af83a21b 100644
--- a/CREDITS
+++ b/CREDITS
@@ -1677,6 +1677,10 @@ S: 1668 California St.
 S: Mountain View, California 94041
 S: USA
 
+N: Tejun Heo
+E: tj@kernel.org
+D: Per-CPU memory allocator
+
 N: Benjamin Herrenschmidt
 E: benh@kernel.crashing.org
 D: Various parts of PPC/PPC64 & PowerMac
@@ -2391,6 +2395,7 @@ E: cl@gentwo.org
 D: Digiboard PC/Xe and PC/Xi, Digiboard EPCA
 D: NUMA support, Slab allocators, Page migration
 D: Scalability, Time subsystem
+D: Per-CPU memory allocator
 
 N: Anders Larsen
 E: al@alarsen.net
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

