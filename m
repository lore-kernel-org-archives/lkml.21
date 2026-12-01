Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151590;
	b=I8jB+16JpvQ5Ih10hetugnyOxRBadYmToLc1w3Nwg8MDOlUgTZaloevZ8DPuShcjWfWN
	 jXxmWmNbN0JQvSvptSK6ELHKHtdmDHnoJ/p13mGam84X/5tdoOeQBrGeYpnuzU3iIYOGK
	 s7/H06GyItccvM81m5nQLDj4z0O0TH2r0swWrYA4uOkyVM6af7eaBPV/6sttgIpdKhPda
	 KZKs2btVogFejH3bD/Pjxghrl9bxceL4C7w+pClrkGSJS6IcD6pH0tRMcGU7yUOcgqxKC
	 8VQfW8V5jmPeRS2USUe3xGq+RMggdY48J1jsWf4XrboEfzs+7JQiluWFbzaw5zWJNmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151590;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aWef0FnBUX2sPkYrL0GXSQvY9RxYgSyyh+IK1T+G1ig=;
	b=3QG7+WyCY3g9m7E3jmrBLu+VV+uCkXdKm+8O0cIHaoa4jB2MeJdZQnN8WKhFiX7Wgi0W
	 yUIMa5qgHX0kwR9RqfqdmXXQBYq+yNbB7bSQZIT1sj/qr6gtug5jmUFR2ZusGVEttFf4L
	 008b82s/JZRlA/nOg4eoenypLBZiCYjMG6MmFnERGbi1qom675UF5hikVYQ4YcBrnXs7B
	 RAMqL9mKtSxEqW7X+Jbk2gr2tu90EyGRkplhnV+WVZm+tt6zQtGLC8FnxkgKPU+4CmbWG
	 /bN7EE6eRfHkxCiwQyXD8fcFKsiIxc6ku6VJtjXdiQAjtfmP+w0rvyKcuKdfr2g3UeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Op1IaUg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0170606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Op1IaUg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055F21F00897;
	Tue,  1 Dec 2026 18:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151589;
	bh=aWef0FnBUX2sPkYrL0GXSQvY9RxYgSyyh+IK1T+G1ig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Op1IaUg4f0mYJgV8gEEFBZbLP+XgbxSdlX6cpu4IQO4F/rCkh4e6bDJmg7CCHjGnd
	 zonTLG4nqhPK3FbqKEulKsX/i9LXhNv6yS2aYChes6tXErkLIRwPKvS04FOahQ6Wo0
	 up4cjPrznXTQCQwm6auPX7F32FUnPnqQA1acv9lvQwHXGHQPbZHJHlBdHO0sPXFhWP
	 xEMbSvNZ8we/SxPgFrE9JH5kInmXOnHr+f071TzVG7Jok3aPEr/DBgabv775F8uKw9
	 YabktEVqQO0lIdzOmqbRC44XY1NNmdDcLZa3DIK5hTJANEmbJoifmvC9mr1Dv7KVRt
	 li9rbBYD3YZfg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:54 +0000
Subject: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=814; i=ljs@kernel.org;
 h=from:subject:message-id; bh=o3BmTu4nEFfH/QydcKxEzI00WDNsQxzcAc1DbldbNtM=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5JX5ntzoY7hC5p6600kT/ziWX1s9nbimuTraXCv5Yd
 Z9d+XlWRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACaiMYuR4VP+7QvCL7t+T4z1
 TNn1vb0sfIve38t5hZ1upzZuz32cV8nI8Kr5478pc2MmGtXeZdfyCmao9Xnmo7N21q1LR9oPnnj
 0kRsA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 460 series touched the memcg entry, drawing 1,669
replies (277 series, 911 replies over the past 6 months).

Roman Gushchin - 16 replies, 4 over the past 6 months.

Remove them as a maintainer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5bc0167f1a48..77db5c2913fe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6863,7 +6863,6 @@ F:	kernel/cgroup/dmem.c
 CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)
 M:	Johannes Weiner <hannes@cmpxchg.org>
 M:	Michal Hocko <mhocko@kernel.org>
-M:	Roman Gushchin <roman.gushchin@linux.dev>
 M:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Muchun Song <muchun.song@linux.dev>
 L:	cgroups@vger.kernel.org

-- 
2.56.1

