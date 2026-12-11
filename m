Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998571;
	b=YCMyxLzlzOxlwj407fc3NtDzUg6dDfNNE2zK3liVJuD7+FtTFLChmVokSntwL7FVt0s9
	 YCQCqMVn1cRvWcIVQOTOk18OaKZ9qMek1/DgBSxUUz377SqLxl00/7MF0ciZwfUOKFY+9
	 Xua9iwEfd21I7HXDaUXXdOXWZNFFLjv8ZRlhyl3QlHu3QzrGJAdB5/Bg4ajRyPOt1TTyy
	 giMfnbUExzZQRrhQeL/RnEQfvv+4zGBzuwgjlURIPpSAShDyHaCZxNaetCZt7iUybTxE5
	 zrrfi3kM85yKX9O3C3YpEGnGVPzkF0m5zWw6eUnPPq1PdewWAEBAgltYeU0DsXUytlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998571;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:
	 X-GND-Cause:X-GND-State;
	bh=un3vPZBnHr1KuazCXDt8fVXUiTf4TiRPIFX7jh+UHWg=;
	b=RaSqKnTiBmmUrPWSKinukTzT5w9rTdzqojeY/QlGSXARp7+d8ZrR33dhEGj0ctc3ItJl
	 sVzhQ/kpD7pZZq0ty7oTQpU7yUm/0fkn8IVN0ODPxSPgb3aHomeJZU7WufYHwUMNURHKs
	 xZtZ9A428qii8DCW07Ct3/XCieVoiIq3gN1t3pNyERjwu6MGS7NHNPwSObMUSZ9TQSAk2
	 p3Rk1x0mqAAViUhh6OLtI56WrIUliMqMqG9VAAY6u6wTbVlgsEV031zV7L0rl8VlRwh/W
	 nQwbnItDE9F/KFIgNLbEeA0bqTwHuhcu4cRX+YxOYbMHfoMEhC5vi083o4OseQR83ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghiti.fr;
	spf=pass smtp.mailfrom=ghiti.fr;
	arc=none smtp.remote-ip=217.70.183.193
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E06F606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E06F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ghiti.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id CFEFB3EDFE;
	Fri, 11 Dec 2026 14:15:56 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [RFC PATCH 0/3] mm: swap: keep the shadow displaced by zswap writeback in folio->index
Date: Fri, 11 Dec 2026 15:15:45 +0100
Message-ID: <20261211141555.1093608-1-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTFtxhsQ7QovQbW5VHYLVQiThEOHhyFjZBsPzlpT6zS4opCC1aLzeGxCETpcuyEwBZpU5kIVQ2rKRnhI82QeNfOkOBbuE/S54IVk4SOBYX5jtZJmA72ZbsvqWBnxCMRDTR7Dx451BZQXlpxWuyDQE7xxM0GotnzZ6CFS2RwIqsU/3F3mTQu+qUBfYcKEd/DYrmln6alJUUbLywtmZd2SxK4AulEOC0AhqizXMf6V4lT0VS4FSKDi69FGecM3FNKuYzNM9QGuO+WmPukT2gXRAGkYNLIoTRGbPD1WBat5OkcN3/4zQxzdW8AS6xxyjke7G0qd0697pvpNhpHbit+kkSSSA51eIzn5tJTfYIFjnsFtj6Leh07LNlcsL9dA02ILv64QnNjtj5TCI/Db8/AU1p2xni2/Zbkjz4E8Dlsh9YhDm8AHdtqF1yy5zlxMF7Y/FCLK0HAvcU34c7pTZf0P1vGj7m8yZ9cQgZEIWtyOfISyG93JWH31steBoYcf5F5FbC3cd2iEp3dppt2tElvDXv5fEIiwbHYO3kM65+pghUs6rpL2UEej+z2H8yzb9Imd/PTgxMmbiqMPRG27YulyPSKnGlGpvZnn1NzLqy+0+bNHn4hhvYIjB+qa1hEHRUif21F8aeUIijRct5+z3TYYCwY73iS29A+uRXXzDQsunaxzCA
X-GND-State: clean

Patch 1 v6 [1] stops zswap writeback from counting its buffer folio as
a refault, but the buffer still replaces the swap slot's workingset
shadow: it displaces the shadow when it enters the swap cache, and a
new shadow is minted when it is freed, at writeback completion, or by
reclaim if the completion could not free it. The slot then looks
recently evicted while it holds cold data, which is why it was written
back, and the workingset bit of the original eviction is lost.

v5 [2] kept the displaced shadow in the zswap tree. Kairui suggested
[3] keeping it in folio->index instead, which nothing uses while a
folio sits in the swap cache unmapped, and evaluating the refault
before the folio is added to the LRU. This RFC implements that: the
zswap writeback buffer keeps the slot's shadow in its folio->index,
and gives it back to the slot when it leaves the swap cache, or uses
it to evaluate the refault when it is swapped in.

Kairui noticed the same problem with swap readahead: a folio read
ahead evaluates its refault when it is allocated, whether or not it is
accessed later.

The main question of this RFC is whether reusing folio->index of an
unmapped swap cache folio is acceptable, which Kairui raised too [4].

This applies on top of mm-new and patch 1 v6 [1].

[1] https://lore.kernel.org/linux-mm/20261209081416.1152860-1-alex@ghiti.fr/
[2] https://lore.kernel.org/linux-mm/20261201175729.790028-1-alex@ghiti.fr/
[3] https://lore.kernel.org/linux-mm/CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com/
[4] https://lore.kernel.org/linux-mm/CAMgjq7B+izNFqHHYdEg47HU1QBx6z0tTLCzHidQPB4eR+MCppQ@mail.gmail.com/

Alexandre Ghiti (3):
  mm: shmem: don't leave a stale ->index on a replacement swap cache
    folio
  mm: workingset: handle refaults after LRU insertion
  mm: swap: preserve the shadow displaced by zswap writeback

 mm/internal.h   |  1 +
 mm/memory.c     |  2 ++
 mm/shmem.c      |  3 ++
 mm/swap.h       | 28 ++++++++++++++++++
 mm/swap_state.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++---
 mm/swapfile.c   |  2 ++
 mm/vmscan.c     |  3 +-
 mm/workingset.c | 69 +++++++++++++++++++++++++++++++++++---------
 8 files changed, 165 insertions(+), 19 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
prerequisite-patch-id: 5d3401c0f3589eb78a6fb333d48b5f9f944dbcbd
-- 
2.53.1-Meta

