Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151603;
	b=GFTVKl3huQCNthVDCF9huILQRmAjg016paaZHOGp0unxFJMukfvzBfIkXZoodcUXFNEz
	 +XAImVpH+ORv0wPOiGADJe2Sw+sR6aGCZU6fQwWbw2A4AcjbyH3gX0b7v0x4iHCHFHbrT
	 6XE2gsRp4sFY29aeYTzQMiP0Bi8XT8adPNrOIVEee1XwmXKw9JU2448nVLp6UtMy9MJJj
	 stz5wkeG+FeTk3rXDFOn04ECRZufqb5NduHwXQGz0Ry6siimjaBhhgkshos6ei2GZO3uG
	 Yp7p4Vkwhbf+cAxXmXU5M9Zfwwxzjhpm/3wDgzgbF5DQuCO4VU4kUHzlxPtjqM0nZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151603;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EQB4x1R0wydO6hvAWX9iYbpvDjP86F3njujqb0a3psQ=;
	b=x1ERvk8s+hEPZdzYVn1IllBgr8MYL42TVP/eBPBDrGTwITa7xcjI8YbxdWIUZpNtnB4p
	 tMHcieGhu32Dzt9As9p5GwWcZQYC2HAFfq7zDrHtxmlAYiNWm/7tGIgtrewhTdSvbMf5G
	 qdFxZOzqDewX97JWpYHEiwe/fkbC4e0lx8V74QCPpcNwoFAtlGN/6Yb4ykCe4y6l+4QvA
	 7Qrp8EAAGdxZ1KHKek33G5LRo2//NvJUrFAfRAf+W3UJWNGZRNdJzdbWq8h/RxuYcsSsR
	 2Zdq3VK5z8MOmGfNO9CCiPjW+kER7xWjSL7lOXvlwA71UgCXDnHLugP4KCi5ZG1WvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jkai4Ox3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41ED606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jkai4Ox3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16CD61F000C1;
	Tue,  1 Dec 2026 18:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151603;
	bh=EQB4x1R0wydO6hvAWX9iYbpvDjP86F3njujqb0a3psQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Jkai4Ox3ingPJZtNOyU7OY4bW0gQUB/6epXtCkEX8HaDNYTyKPb+gmj5SXhEEiz0C
	 TAsDzNaUJylmFfNKM+U08bW+NIp4gw0LP3Uf6a/uW44lacQSsNdGDkcyMwpStmUOLE
	 smEiIzrAtIvCvjRThT6uSC2vyE6ZaX/OfqEaHs4YwGhh5imeyLWwo/O4zkSSOvFzQ8
	 em3B0xLt7qoso8eR7B9glOqNl8L2THhTL+VwnqLFDRekp0S+V2/x4tmm0rSia8E2mY
	 UWUAJBkWvsGsdUi8hDXcvWyQOUQBumPQeOkWoNiEYDeYUdm1p2wcQyYOSdcB6k9naR
	 epXor1nl2FtJg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:55 +0000
Subject: [PATCH 03/17] MAINTAINERS: remove inactive memory failure reviewer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-3-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=710; i=ljs@kernel.org;
 h=from:subject:message-id; bh=zhnlFxyVZGQaZ2O2aGBIMoAtdtMzbtCeVd+O/SxI2KQ=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5EPpimFPzpo4b7/l8bFBPjf60+ZXJs4WKmq2yLg
 t8o/ymT6ChlYRDjYpAVU2R5/kV8f5BI2LzOC/5uMHNYmUCGMHBxCsBEYiYw/FNg3vqsMGBfSqr8
 b/05zj6e/x4fvfLtkVyy/LdC70e6bssY/nBbnrh2MGA7+6fI2HMnJbVmpuTsefi3Y+lSudiiSRd
 8HrAAAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 146 series touched the memory failure entry,
drawing 643 replies.

Naoya Horiguchi - no replies, last tag August 2023.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 77db5c2913fe..11c114ce425a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12405,7 +12405,6 @@ F:	drivers/media/platform/st/sti/hva
 
 HWPOISON MEMORY FAILURE HANDLING
 M:	Miaohe Lin <linmiaohe@huawei.com>
-R:	Naoya Horiguchi <nao.horiguchi@gmail.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-memory-page-offline

-- 
2.56.1

