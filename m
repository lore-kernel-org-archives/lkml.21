Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243321;
	b=XQ7TrX2xHoBsjsTEo9OCzC60MZWePEx0TRI5fr7M0X70/G9HSqxoatWEkTqqtm19kR1M
	 Ni0K6p+PunkrYzAB4/sS+BMDpqZX5ibqsNlZAoQ2KlUQoe8Vt4NRkv1u89dqXlHVgL1MH
	 pZf0nEYqhS6hRFFnRcuedUg/+UWUw0lTEaSl/cHsAcGffH2EPZYIEyziemaM/7lrbpGdQ
	 RGzkW+adsjQjVgzR2sW6AwTl0Hz7mXmsc5a/llI0isKbviZOdjmgDJeLqCwHqcZh6Q6IL
	 ettCkgMry0WgO01E6tjah2rRHwDnldTSR24hI26vwGLeyxuW6by5vvrMgR1HxGbbFLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243321;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FzWBJH1W2qIwX6V+rliHkUYKPccICO7r6Mu2qg7XU28=;
	b=ezTgXn9SW3LD5mrn7B4Ml2c+oP1B/ILzvRRy2NkaYwcPsTC+huo2eWo4UiFOwPqctLcj
	 0ujO2S9HXmFC30EdTarsJymbvCIE2PB8zahydPxOu9qzEjOeDY40elHIVzWWizyPkEDU+
	 I1vXoLD/Llt67vbyugvXscN8JsYbULkErcTBA5VYPlXzIg3M6SHsFrYYXTDx7uEP/yoCQ
	 2scgN/8FpAb/60O7olARfAUOZtgXBtivM5TH+PE6JIzIST8vyzNULi1KCchRKRAhnqJsI
	 xTczfTK+uVCvAx/Qu04Ox8oe+sI5ga9WikcReT2CHoAqNb8ggjrPiFoTU+RM/cpsRBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRIzcuuV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF65606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRIzcuuV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2301F01563;
	Mon, 14 Dec 2026 10:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243321;
	bh=FzWBJH1W2qIwX6V+rliHkUYKPccICO7r6Mu2qg7XU28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LRIzcuuVMquuuxHJIeZ+KuGxaQJnV/NljDxcE07vijiAFKUqXGz2fuWZkU6Bs0+2i
	 IhdecUielv6dASrG24Gqc9T5NTJCvexEaarXTWlEiFpCzZrdblPwTnBv26j4EmDx6v
	 2GZFdNJhmMlsJr7Mlf5kXQ4QTAnY46W6na12SKetHdEZd+njIJ/zF/+QnvFYiBlYRZ
	 1hnLeuz1X4rJWlZ4zvwlnTRqqPkxIGBIz5S1P01D4t8tf+ZH86ZhEjokSDjOPpFIs+
	 Y38AeiIHMmJJA2/VxSjFyz+33o807UJi59Li0kjShFqWj225LThsgKMiKoL9Fw+Czv
	 CcMsQFat/RPrA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:17 +0000
Subject: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=693; i=ljs@kernel.org;
 h=from:subject:message-id; bh=6Z5gljvY9PychLSfZY98ct4hTE0SpmI5oNjM+cIA7VE=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlDzqcsUxRUq5LZPacy3HrZWzzU0MtIVfdmWZ/bOPlD
 cPMrOI6SlkYxLgYZMUUWZ5/Ed8fJBI2r/OCvxvMHFYmkCEMXJwCMJFLDYwM3TEN38tf9NXN9hNz
 CpFcO2GSf+iaTYI9j612P1eXmXpahZFh+5/w2RevFLpd+/FKR3JCpOW2yS0eJQrifbFrHZZd8PT
 jAgA=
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
index e980e1ad2a9e..5886e17e8c49 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30953,7 +30953,6 @@ ZSWAP COMPRESSED SWAP CACHING
 M:	Johannes Weiner <hannes@cmpxchg.org>
 M:	Yosry Ahmed <yosry@kernel.org>
 M:	Nhat Pham <nphamcs@gmail.com>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/admin-guide/mm/zswap.rst

-- 
2.56.1

