Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151793;
	b=OjjDYmWOkhjCWHmpFCfAVa29DNBj41LC0+iQ5sgHH/HUHTgAZcv9AYBsC479AY8S+/5R
	 9ohMhBpV5lwoekYp2EQeSN8mbkUT9M69f5Y6HqxAOVWDYdhXw//mrh887EUMnD0ky+noV
	 FO14fxIWHX+VJ7EoMIqk1mF9NoUHYA7BGviBxc91nHrigrxaPOZ9PIJaeNXOA24FC9qTY
	 fwu0mch61Y0MT5Lhqh2UjYqvpRZqqFQ9vZT8Augb9byGiI7KZbJCzmyemu6VqfEZvGoTG
	 J4GqFAebKGeN8wGQ1/eE5BrhtoBUQJ7qrplzEg7zkGLkj17LcvwwzO1ILXIQfaeqhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151793;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AMrrTImqkKkVHKgQW312I2rjQHo3T+nXsvQfYu9eG1I=;
	b=btKOYkDLioLb4E1p4x6vIMeSBgZHIlizD+TZvGBEPCtjKATjuHUTYRY1zINzZD0uUTnk
	 PEqHf0HbKiPDazxwT9SDG6tIDmPWlHn7dWADfdw5HiBNfocuIXi36ZIK5RY1f09AuWVVt
	 IvjX3v9L2KkAqRDREvQWFf4TlOWxCC7iqOaXrIVc8TQfJt2ljb0yRrBt7l2ixnQqcfOSS
	 nNrjzrD8diY7Aylk6ymp6Fw6LYyjPJgkShX6Aeq0PfI4OYDDHdkVaYOKLZ2DWKVQ5Dw1a
	 zHAjqo62HFS3hfRp+vk/2tnGxtP32KlhSocy4l62xd2TJL8YF0bAD/dyqlzjTDvmFmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDIVrgxG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FD3606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDIVrgxG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466A71F00897;
	Tue,  1 Dec 2026 19:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151792;
	bh=AMrrTImqkKkVHKgQW312I2rjQHo3T+nXsvQfYu9eG1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BDIVrgxGz0OSMeEiLNdlj1iAyK8UjFuY5Kio4wwHCKmT8JS/c89bzX+FFm1zHkQgy
	 yMEE3Sh5vTyto0TJBi1qq45zNp7AHjxH9YlyUUUgX1lzjG7yZpqpdq7qXJXL5Fg6y3
	 QJJf2Fv6fz/rjiG6tRStt3yzIDvGnstRkI1lSQh6xKP/9F2NCscACkflSDOQX6fblv
	 fYs7wui6OOCGIjJk51S855NHFcerXGH5sq1+9ftBnfQSpDBQ4kayMYJa2/J6tsQCy/
	 r3anuSuuE457VboeeZH2I+HQVgOPcpgJDGd/ffTwbNfvCPXq29HqhGayuierqWpE1C
	 8ucTz/EELJ5/w==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:09 +0000
Subject: [PATCH 17/17] MAINTAINERS: remove inactive rmap reviewers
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-17-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=913; i=ljs@kernel.org;
 h=from:subject:message-id; bh=CQHH2AcyCdiM6YQ8J5KrmKjgnWXrhcx15IYIZL7t73E=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf7lX1DSdlRJ1Px5f3OEUIFhQZxqgdV54flHD2tGF
 4bNt7PrKGVhEONikBVTZHn+RXx/kEjYvM4L/m4wc1iZQIYwcHEKwER+/mFk+Py1Ok+Ba2n35W1W
 jnOV7LddCdkeO0OaLWv3Mq9X/DsC0hj+aZ52XHy7XvXyz5ZXchy7Zz3ed+b3ly73qp5zmwtMxR3
 /MgIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 224 series touched the rmap entry, drawing 1,106
replies (139 series, 648 replies over the past 6 months).

Liam R. Howlett - 11 replies, 2 over the past 6 months.
Jann Horn - 3 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2888332038b5..8c80cb01211f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17796,10 +17796,8 @@ MEMORY MANAGEMENT - RMAP (REVERSE MAPPING)
 M:	David Hildenbrand <david@kernel.org>
 M:	Lorenzo Stoakes <ljs@kernel.org>
 R:	Rik van Riel <riel@surriel.com>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Vlastimil Babka <vbabka@kernel.org>
 R:	Harry Yoo <harry@kernel.org>
-R:	Jann Horn <jannh@google.com>
 R:	Lance Yang <lance.yang@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.56.1

