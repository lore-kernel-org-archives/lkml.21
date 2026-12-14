Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243249;
	b=15nS4OuIVlRtJjvgZ8gF5zFcXXMHFfYSvlqlbMHPjcI+7MymPEXQejgDEU/lvh7ETF5A
	 5rvdtRvtkH/v4wV1zmATMYihJZwZHYvgZXCL8q2qG0265wejA1lbdjNcuIu62xr/M//j1
	 PP+IvfWZf525DfaCE4BpZNTzP7X7KozT+R3e2SSdpuN87+glcVLZN8aaiUHz+50D9afH9
	 tDKiOLD37o8PnNWlexzPvk2wrqv6TdKUnEBUx5pZzlGf0MiYMgjEELMFZVqrYdwtF6AKD
	 VV4TqPbc2hRicsXfLPsBnkRRE/14hku5k3aIY/sR5HWxq/yCrt+9g4kOKE+udkQilnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243249;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=i0njMC8vpDWj0fugkZY7YEGzAKNkmbjpe7rPSjwJxnw=;
	b=W54iasuZaZLP4B/EbLIxo4Yagyw6hoG/BFskB8RDNx7wiPiOirG8/u32dOOu59xy66b5
	 nInuvNcub904F8ZAirD45zLtkZm56P7XgO/ufQIbKfPhyZYaGgAhMffcDPYW89ZSDRimn
	 gUwwzhJFmC38LCmVtx9tSCWt0yxe7xUBpM4TWUdignZmwaiUOLxVhC9BkgpY8vQoqXx8F
	 cmws5C80aOIUErTOW1vDDFv+FERK5oOvBPQ3Kt2Wtm4qVrL255Zy0XvDrQmu/IvQ0akDX
	 /nSm8U8SbtCydQj9uPprx+JOeuWfc+/YfpjRHTWJUbXL9BYqDm5Z7tz+Vex3WXPXJlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdvN5UiL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA1F606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdvN5UiL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CBA61F01564;
	Mon, 14 Dec 2026 10:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243249;
	bh=i0njMC8vpDWj0fugkZY7YEGzAKNkmbjpe7rPSjwJxnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gdvN5UiLmWkmqjb2xaBTZsMj9L9xTcG2PZ65s4tPcs1Ld1xhENfwvX9ybWabII3Cj
	 MsS1DO1+6l1F62L97eNmEXstC71wIySswgLGKM2F1EQTmOQ+ISXAbVbyKFCvMvHCen
	 rHPEAAmqmvIyfDfZxaBBSK/MDF1zYCIlE4oqT83XrhmNUwn+XcXpIvl/Npd2/eIt8y
	 Q+FGsQWegauPnhUeuo/+fQ5+1jUR2WH8EaciqP8NcBeMMFMusXJ9ZpG5G8pUOBzs3C
	 meIRefWpKkLgiTJMcue/6LK+kV0zAk8Ec5HRj9tEZmAyVxvXwViZojFaGsrqEcXS5h
	 Fpe/fxFm9Gkgw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:11 +0000
Subject: [PATCH v2 03/13] MAINTAINERS: remove inactive GUP reviewers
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-3-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=ljs@kernel.org;
 h=from:subject:message-id; bh=bqgQqhmjmDITNur39i6+QFi9BOMxVBdImb+UYZvRc3U=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9rnbPm/4wbvg3UpO0/MlUxgU1TW85vqdiy54cF8R
 g2zx0pbOkpZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCRpTMY/so2SAg4aq6q2nyS
 f5lGYkZZQdzyro9ZBz7/LNrLuEZA8gAjw+fMHzxzZjmyL2/gEtTb6b3zqazw189ni8WOKIjzvy4
 T4wIA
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
index 3caba2d6204b..a379b622db5c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17561,9 +17561,7 @@ F:	mm/execmem.c
 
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

