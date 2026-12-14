Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243273;
	b=qXa7zTpNi61jI36FSAiI6HZwzppCjpQ9eZhV+m8bD23S8IdVelVU0eq9LWBBPpGSKcso
	 PesMFyO2zHOHFzEySGvNki9SKeT5wT7rtXdKOA7gI5+PhVA2xgula7Q3Yq2GIrRPt3BBq
	 H5sdU5fLPoqHzwzDlmCqqlfzXvhJd4xiFwIzJB4oH3/GHzzhRO90nqkKiPpCaDFGB4Ecn
	 35NSeEuk9MG/B7bFhx9x0eHhtL2bp39+WYA2FN1sWZ8X3rx42Pm1/k0Ik5HvVYfEYqhNd
	 +4coeg4/ufAAdIDCDl/sMoDOrlSvMbDN9UuSe0eQZWWjQZPUD7JCf3QsRAAM7NZ57Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243273;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ta48SyUKui8zX9wu0CZbGnlViR7uBuo98kL4vGex6OE=;
	b=QZKXash6xao6L5vfZFNCkX0DvMMPq5j7FjRQ3YCYRnobraxjZW1JxLLQ8U1M6TxS/c9r
	 AGb3hjzGNgurEkXoBblYLfrETXzVZFYaFJ6K/JRtNVi4DFwaBaMD7+DSyD1uRXwG0B9bw
	 oSsyyPnWAdDmfpUiaiym1qOnB07koAVn9IbgIlNNWizP86W8B+FK4j1YQyf/ANy1L31QW
	 1HKmiSvdezWum1DFkmYmVdT6GF0lh27YQLuTIPFqKw716gP3RhJfPhYZnRAtUauh4QAb+
	 f45MC4KofQaHdMSIjqNF3tWBJZ6wKQ/uCrGP8g8JUA7da2j9HHFSB834mrZieNs3zFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEhg9MyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D63B606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEhg9MyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FDB61F01563;
	Mon, 14 Dec 2026 10:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243273;
	bh=ta48SyUKui8zX9wu0CZbGnlViR7uBuo98kL4vGex6OE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gEhg9MyUiAV6DyXxVrgIhaGHniYm6y1AcRsqgoPJSTE4O45dPAefA9JzgLO7OcbGi
	 bwI08tobi/U/BKsMN7T8GWwnuTs2KvL/+ffIa4D9WOX8SmFDJeUOGKVvACFGraZjwR
	 z6EU4e5Xje13+vj7O/GeiXugg+GVJJCdJ6zzTLLNT6mirP8dssc9FpYAu+RiN18bYK
	 IfDWadrCzIsOblHGYVLuicn2GGZqYU3uvFVw5lGnoIH13MBkzLFZ3t1NROmdQ2MEPe
	 BtukCpsWfh5kkXifR9wq13sJVNdLrT1KvOOgydBTt5qF9vjoPm4B1L9mTZg4g9scgL
	 9t1Jcb/M98OGA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:13 +0000
Subject: [PATCH v2 05/13] MAINTAINERS: remove inactive MGLRU reviewers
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=783; i=ljs@kernel.org;
 h=from:subject:message-id; bh=/hrlM+4ty9xYr4hZmAt5nm/3cfFrZEqlEyhLq+IV5a0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9obqVXt3Fn9YZJ8Bbvk5H+V2w9bLy18m/YhqTwz+
 s+5nV9kO0pZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCR+5cZGa4ZFi10CF88yWb6
 saNeUf81dk5Iv7zCzkldu/rHoWWXZv9g+MN9VEJ52XouvQ9CB+Lnznyqs8Hpukn4Ivbruo3e3Ht
 uLuIGAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
replies.

Wei Xu - no replies.
Yuanchu Xie - 6 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 354239a012e7..022648fadf97 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17627,8 +17627,6 @@ R:	Barry Song <baohua@kernel.org>
 R:	Qi Zheng <qi.zheng@linux.dev>
 R:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Axel Rasmussen <axelrasmussen@google.com>
-R:	Yuanchu Xie <yuanchu@google.com>
-R:	Wei Xu <weixugc@google.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
 L:	linux-mm@kvack.org

-- 
2.56.1

