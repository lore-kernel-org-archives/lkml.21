Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243333;
	b=mcbnVBFgEcJWc5OS2ds14nVIIWqGMG+Yv6dmeMaC90k/iPqhUEvFBJBpnudil4O4SjZo
	 BvZCP8URNFgICF9DHp8sugGe2bD1ieluTM/By6UBMHaGN7xbLjYVcyYIrkJLx4suJyhcN
	 0xZNO1tdOZ+MoAcnYl1oPgG04d3gmsQt9rEsqGHQsXGGnBJzKtlbx3RKc60paKopo6BfK
	 LtS+1MLyGG0re6ye404HpFhAastL5tWiKcAE6nRJQECrbe3Wc8ALBrPtOBcTBLudiUEBQ
	 Qmj4neNT0x/2/Dt6dpOfP++Dg/BAiTuv0nzIOpneHtRiIQU3ii22NE9DgLIX1PhcaBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243333;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o8TYFGv10BhMfQZzSZtmQjUnuQjiYGHh2U1yiTEr8ig=;
	b=38r+43WHwA+2MGHBO2omekH/5I3R57QdS+YtJY0VjBcN4sypz7KgvAn9+1SGzrZuA2P8
	 Iul1bvvbgncRw3EaqLMVcYpN/dOyLZc6UCnbGg2OVAxrjn1F6UDyvA0WR3U4yOw4b+v2n
	 zd+7NbhhG9PebOxkxjbCGTBeGTR3rSQTz2zlitVbEnX2TtgnJeCE+TLoTLDsKRCQ2QfwW
	 4eeAHjklk2tjiYHKl0m9WHOAkivo9La+8FG/JE4aOqTc+ucfc1YTLqBSV+0HjQt2QpCxo
	 xCX4hWPz0kdgLPXiWy3/SQlb3/fxPJDbgzPoK5otV7kVE0YRIcCxiNdYnR9NzsV3+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkj7HykV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACDF606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkj7HykV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0D91F01563;
	Mon, 14 Dec 2026 10:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243333;
	bh=o8TYFGv10BhMfQZzSZtmQjUnuQjiYGHh2U1yiTEr8ig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kkj7HykVVMK1TF2MgjaI1U6J6a+wsRFp+TsBOxy7P1EhfEJSKGkvCNGWud+N9926o
	 H0A/7DLg55VHMk/m7H2dO5c0pWaf5/X7fAWjVdj/tRa99seFS2VFUcdWzb6Ag6tGY/
	 koZq70eQs3VmNUA1SjQ0H30JfRJ69ZvjnwrUssn4riTLUp0l45za4lo4Z1+7/b5bZ+
	 8dxboSLAe9LOn+wywl3+t+EhplE4bb8yVSw2J8mez+rINQDhL7FtMaim0wtwPnEBin
	 Q9/b0f8ZcaTC5UcV+ydrHuzu/aClpzdonCGtpOv7LhUvA3GM9pdCxS0cYt0j7g5ZcN
	 DFuEUG4bQ/nbQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:18 +0000
Subject: [PATCH v2 10/13] MAINTAINERS: remove inactive KHO reviewer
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-10-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=721; i=ljs@kernel.org;
 h=from:subject:message-id; bh=mvzE0nppAw1fQZPaA1D9gLTKATEDtobxkJeTqjm5N1M=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzrUs3HEPeHefu6LT2WftHGqBafOvOgbJS9WGR9XT
 jEzsCnvKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwET2vmX477LvsKA92/mF0iqx
 cZf0zJSiG+5e1vnj7zM3t089+31pE8P/OrbkU5sYFyqFbjN/qRFfP3FuUuWnmBnSs1ImypdvqCt
 kBQA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 193 series touched the KHO entry, drawing 906
replies.

Alexander Graf - 2 replies.

Remove them as a reviewer.

Reviewed-by: Alexander Graf <graf@amazon.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5886e17e8c49..2a4c25b31a9c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14784,7 +14784,6 @@ KEXEC HANDOVER (KHO)
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 M:	Pratyush Yadav <pratyush@kernel.org>
-R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.56.1

