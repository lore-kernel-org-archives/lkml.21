Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151643;
	b=q8KKOeNLAxE/mkclxRcZ1LdkCdBGn4fUXGJ1lEjf0cMZwAxhQJsAZYwbDBPHx05o3mvO
	 kqh1/LpdNPQT/O97MuZChMbtyeeWBK3Naf4sYoXhdkV+1d0EeSoG6jWyenhyzlceH16/7
	 keSlyqrne4yT/MXmztyFufDoCozMxU+G3dIlpiMK1VmbwJBhLkBT/e4cHl5oJChiguBzc
	 Q8W9msANJkCvk8feApDg4JmbuAesiVd5ovZ5pm1xrL5zCy+3pjvthCyOIIn1K1kNZt7xR
	 zXG85e1vL8QoQsgSMUZXRaS6cPlmdU9i21FtytSOt1fxigpJY8e1JBX9OVontr4jTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151643;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QEgByBJn2FnuLVYyyFyidPX3fJeZmq+G67oYEZMaZxA=;
	b=5HlbwVK+ajMaFuiHdAJpEeqMvoyj6LcxKaUfwswOsYLNyxeRzs5+KXwaOHBsieJNC5Ih
	 k2K9XMWdyDztQhsJdyI7BO9HzBnBUyU/kx1ht2HUtsZFOpz8eJ3vj6l2+0OXZ79Okdame
	 4I0wTCJYT6OO1JbqlrZP2ZdYy6QGcXZZfCn7Lc+30NtnJ/YDO0C+Cpjmn67bUsUPFYwpC
	 uolvqFSiLU3NI4KWTgo2RHfd26WOs33PhNpYJppQHZm39UJamh8Av5iQEY2Os4p/lTjsq
	 Vzm+hJjenJM0qAO0U/CiE9X4og/1xW/rdC48drc3Eg8iQmeR0TBFYrRH05icUShNnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRFDFdgN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CF0606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRFDFdgN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68281F0089A;
	Tue,  1 Dec 2026 19:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151643;
	bh=QEgByBJn2FnuLVYyyFyidPX3fJeZmq+G67oYEZMaZxA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NRFDFdgN5HVGMeMYNzzsSazW/xzLuZAGnK0dMKX6Rnxs0//W+wvb+DzgVkqXzDhRK
	 BrSmx2mN05IKkdGto453KFTDDnk8/b8s1HN8Fui1CZFpjPNn7+c2lnwWJizx6KXzfD
	 R0XgKgIPRdR3s5GmuPYKnCKs7mipFIMmah/pShc0CcLVLEejFuYKLvfiKXC4sCmdfv
	 ZkPBPpzJUhKxyPPlQbZBF7Vmhlx2dAMb9oEqeadQ/k1KwRhKerc4rEOxv66mOg6UML
	 pFcQp0yJs29On4XOuJDByIZZ1h3JI7X+1tNqOcyznsxwONAJjK3eeNW8KKaEZ2QvCh
	 gJ99TmF3jv6kg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:58 +0000
Subject: [PATCH 06/17] MAINTAINERS: remove inactive MGLRU reviewers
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-6-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=934; i=ljs@kernel.org;
 h=from:subject:message-id; bh=kJgxDXeMPaO/4T9N2jaRCTrnhh303rNzv8iHN4fwuUw=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf7M5Lnu/vLBisenw1IWnVlj0xJcMGGmS2PpY/aDQ
 gpWOjYRHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhIYTwjw8o17Sr82cJd9uzJ
 6Vpz7UzMb8SUGy8Qu3YjlmcS868HixkZ/u1qMxefsVp8/o33HJ3Pv2v3S93u0c92PLvIRHBPdKk
 FMwA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
replies (397 series, 1,620 replies over the past 6 months).

Wei Xu - no replies.
Yuanchu Xie - 6 replies.
Axel Rasmussen - 14 replies, 1 over the past 6 months.

Remove all three as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 64d95ecca4a0..f18bc3cf07e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17625,9 +17625,6 @@ M:	Kairui Song <kasong@tencent.com>
 R:	Barry Song <baohua@kernel.org>
 R:	Qi Zheng <qi.zheng@linux.dev>
 R:	Shakeel Butt <shakeel.butt@linux.dev>
-R:	Axel Rasmussen <axelrasmussen@google.com>
-R:	Yuanchu Xie <yuanchu@google.com>
-R:	Wei Xu <weixugc@google.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
 L:	linux-mm@kvack.org

-- 
2.56.1

