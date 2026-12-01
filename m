Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151780;
	b=v7jFjlibZyTc7hdJHh4UpKNR9MeLnmcM2ignooEQM1nhMKkaEDTebEYh+eCHNFD7yfoH
	 eb5OvHOlwv0hagrnwI5Lw3FKY5TSe3XlpzN7OQ55JZ7GYT/RClHZR1OjVZ5K2XvHjhGjE
	 h1sgrtztemDlDBweK8hXKlbMUBq6e0zgxvX5hUiVMg1n/LVV0ESvMNJDC/8UCiuXKvgTD
	 iAs1kYPEDjLfuxjEftjD4yvHqfCnm8aLELeK7Vg1r+D4YC8Fc/bv1RdNBaJOkDXGWDPuC
	 PU1qvlc6xK3LgiRbw3hj0sh+lzPsfDFpmdYh45l0uCc7Vsm1/mXaY8Bw0IXD1jdroTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151780;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HHG5nm87k2eZl3uXgSIcUzyrjdQJoy2ZAGUJJ/x0Irc=;
	b=0ehZoILi2O1pY8cUHP3NS3nbM2rs6shdmQpjuHZ1YBf8fP9lvjr6HEUCYH08v/1XFP4+
	 L3mVu/tJqtiZC35xtg89evqJdDlO4EDgDrtQLBH8dsD9sKBMr3sNuMTlx+u7AWdK1Plbv
	 jGcvOzLC4DXpQZV71WHPmTP4Y1Bw4z/haPfKxxjiRxam5Xek+DvIKcxyB1YyAEJSg7oRg
	 JW/F8hN7yPCg/mKIYcdaPzXDGs2a5RVUaC/AjJeQmgVIU2/59A5/FQOvacXVQu4J3XE1M
	 kA2iLs5Ak05UYnm6a9nuXwPF8lmDXEVXZbyFxmf8qZcEsmXbjSigg7F1ACkST4kSY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lE+gKt3O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA55C606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lE+gKt3O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72FC1F00899;
	Tue,  1 Dec 2026 19:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151779;
	bh=HHG5nm87k2eZl3uXgSIcUzyrjdQJoy2ZAGUJJ/x0Irc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lE+gKt3OwI7+E1RrXnOyO1nRfj2L4EJ+XwO3BzstW9W82FZUOFyzZzMfvn2gol1nF
	 R4TI4r0rvU+QES8DTNeMCQumTfT2re15WL7c/JdEJQgUJ8s9x8ykNVjU3qbvZywEi2
	 eMONRTqKXInfZUfA7NrxM6wtclJrKDC4B3k9OroDQzjHnqf5wRI9IpyaWguoYNt+7/
	 JL/5m5Mq/IReMiCebML9V8wvfd0FX3/upFEsUUMdrhBsdeeHdaEkTXGZIaYvmpazgi
	 s9kefFIdhgyTdaiqxvywrzapo2FwL+Wt0oOvvsLcVGv8rIg6ql5kdD9JaXImAy12Ty
	 SAiDUNBnazGhQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:08 +0000
Subject: [PATCH 16/17] MAINTAINERS: remove inactive mm misc reviewer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-16-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=719; i=ljs@kernel.org;
 h=from:subject:message-id; bh=yY812ERoPOH57CqYhFFt+ap7Bja6cR93sGuQTjb0AkU=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf4tdfP+sei/kmIE09nzE5Ld1r8Q//dMeb3j9jyWr
 R+mPTDY0FHKwiDGxSArpsjy/Iv4/iCRsHmdF/zdYOawMoEMYeDiFICJaKxkZLh6+dC3Vyc/rz4X
 vfe8aUve496FJVuiJyvNKfcy+8HQXaXDyLD8T67LdbvY87u4g/e9+ub4x+31jg13lfozPnJkGRR
 +4WIAAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 946 series touched the mm misc entry, drawing 3,292
replies.

Liam R. Howlett - 8 replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f0f7b723edc3..2888332038b5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17653,7 +17653,6 @@ F:	mm/migrate_device.c
 MEMORY MANAGEMENT - MISC
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	David Hildenbrand <david@kernel.org>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Vlastimil Babka <vbabka@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Michal Hocko <mhocko@suse.com>

-- 
2.56.1

