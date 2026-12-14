Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243261;
	b=B3GQUn4r+n/0AO1EEuyKJ7Mo+rzHq2AKt/5bfT6OSrWEneh7p2rrNr2Jgps3mVTBtbcu
	 BtTc06DLRbmJb3Y2y6ZU1crgGbYEP13ZCzPR9vFliu1W6xfak05OWDKeXqS2tj4UGVoU6
	 wnO8gRsC2JNtCwsHnYQc7AvUFCjFnU1koYVIvLijHi6iy3ZBJz9kT2jHJY7f3IGpLud0f
	 UsH2Z0bHhp9jiz4VgllQbn9lxtk84v/b7QE/vqj2ySO7CcbwprF42yRI1DGk34PPhtzxJ
	 mbqzFe9ix9J1yHPLvTM1VZ8WrRnJgMzhI0/qWd2w+cqQvBqxK9lZi8H6WHRIXe4kzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243261;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IMaFYVemf3X4bhIrxIHP/kTc1+zR+GxI2P1auPYFWcs=;
	b=xz6RQNhMaX+oZmDtOPqW0jNPxedVZqVX4EVihtJBjPX2q02157n3EyhMbfzrE3sI6Zq8
	 bmJSqVBJ3cleYJ4Mo8lHnifj7NoQUrm8IN3+s39aDUwmsM0+sdeh5HnYYPFeLvwI4MXf5
	 5mr9KA7Kb7RDysyUd6FOUMrOAJup/iCEayJPmyPyVDbJxs9n7Cyxd1BJHZbM7Aj650nmN
	 dnbLv+5uXVuVhr14Csa562Ckct5V72B5+cB8L1NpN9v9HDxESgb0/JtpDRM7QiP2CasMc
	 fHe32II1PNrgwDAWo1+S9x996LoYrPxzX9rYsJK+Jcsuz0BOs3BQgMYaVVLluvqNUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dx5k1Tcy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B7D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dx5k1Tcy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00581F01567;
	Mon, 14 Dec 2026 10:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243261;
	bh=IMaFYVemf3X4bhIrxIHP/kTc1+zR+GxI2P1auPYFWcs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dx5k1TcyieEab/3EJpry8tjbRjDvoFRCdTiGV5nzFT4i1niLxI5wn0dQTqB7elESZ
	 1h+xUQXxPdWVaJyxH19LaUIQS3frhPj+D36vBhvtOLIsfCUe2NTeyC00YwzzR/SqJ6
	 RTAbfGS4I5Ve6nAnno/RDhtR3cGiNDAD9GRkFoFeZ8I4JdmWDsBNIsjLZ89yHzseVb
	 A+VsaGecSOjIcLwAT9qtCXAoQFYL2tdhPGZQh8fJAuHcd/xR0luzPqs/V+6V4nHiJB
	 Sk4rZlv+STs1BplSJIarmQmExo+8X6Qj9L1M0ywHbKvkug7+JzM/AkdcoRdReS6Pzl
	 1zwKMJqEkPuFQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:12 +0000
Subject: [PATCH v2 04/13] MAINTAINERS: remove inactive migration reviewers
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-4-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=861; i=ljs@kernel.org;
 h=from:subject:message-id; bh=OuzbjkM2VLfxzkowj7vsjB6UKqYQDDORVG2nFt2cHN0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9prtuc9X/Vp1+rZ6sdPKah+28D4rPJt7gbjCpM1O
 ybN3xRzqqOUhUGMi0FWTJHl+Rfx/UEiYfM6L/i7wcxhZQIZwsDFKQATYfrK8FfgwtUNLj/Npltm
 P1hrE/nDdke2u8tBdUdT2etOn2avP9zNyNBg3+F9uTLRu8pj3oftBissNMOrj1tr554rPmbd99T
 uJA8A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 282 series touched the migration entry, drawing
1,328 replies.

Byungchul Park - no replies.
Joshua Hahn - 5 replies.

Remove both as reviewers.

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index a379b622db5c..354239a012e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17646,8 +17646,6 @@ MEMORY MANAGEMENT - MIGRATION
 M:	David Hildenbrand <david@kernel.org>
 R:	Zi Yan <ziy@nvidia.com>
 R:	Matthew Brost <matthew.brost@intel.com>
-R:	Joshua Hahn <joshua.hahnjy@gmail.com>
-R:	Byungchul Park <byungchul@sk.com>
 R:	Gregory Price <gourry@gourry.net>
 R:	Ying Huang <ying.huang@linux.alibaba.com>
 R:	Alistair Popple <apopple@nvidia.com>

-- 
2.56.1

