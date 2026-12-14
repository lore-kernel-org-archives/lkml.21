Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243285;
	b=gND4uDjibfhPhyXeoZ3c31uqWC4GwtuIzxGIIe+DZIgvulQrrej0WF+dq1nPWRCurPD4
	 NKlTUWwr/IQzh4FxuI2wNzrQiGtxeMp+S5vTH0P96NfQLL4xS2mFsyRvI/QwN0eQBoD/C
	 WXxP+lPL1rkzdTVVTITBO+MSrfjd1D5JE9t817diSSGpAfkR6YvD0Y27NvD2AzSc2tzDc
	 F7DsD25tDhkdasUzTX/rWKDMGaycXQ/9cDXWFhPanpwJwF8dTcCXVv+QpSxzhvxvkvggZ
	 oL2BVbsvgpzmb/ldJgU6u0bXUC22I9/Nk6sgXGU9DPG9TRGyU/yLFi9J0aUuvcKxxJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243285;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=htIXVR8ctGC6g4IX45RkyAi+NYaiaQUvw+jX738jrsY=;
	b=OlQhIJjcxmnrTHJY7SBywwzz8hrs9uaGKxS/fZEzvGe1wlByjvTxvuVpZwu52qylQ27b
	 nZE/bFwBz5CXbdWi0sh+x9aYazx3D0yLiX8mY7IZVKmQyfJEABgY1SFwxhPerBLlQV8vD
	 3mp4+KywGk5U0RFKnQGOF370gi2LzkrBt0qBluAmcUGc6N5GcGBNpltJkuusogBMhA+SU
	 6msSWYJBVfL2MWMtRi004+O5v7SH+KNVB3jvK15epJi7ep9gcjPa0niHQba27JJIm1hmU
	 b1FyneOj+V/ak4GwBN/n3sXlJvjUfiaf+m6K47mZJ2+2qCsD82k9UXewhfhVact9ZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWpBvxvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D2D606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWpBvxvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF3A1F00936;
	Mon, 14 Dec 2026 10:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243285;
	bh=htIXVR8ctGC6g4IX45RkyAi+NYaiaQUvw+jX738jrsY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BWpBvxvcrhFki4RusiQLVIuSv6hLkalANAq9Z4Drho2pFZKGsQqvcy+F/Y1jIw9J/
	 7Krq9ygumh3srm73rS44c3u4efJZ9c7A5CFfp8Us9V47x0W2CkE/dYCubehwkGtDaE
	 UtHVa7mO56gu+x42wKvZb3HY5X/FfYDIyIF/TeoQjndIaUNbWPpv6MZHz+54izeFDJ
	 JPTIRIeEhcyrLNDfBsypCzNIZoufZ9CwQr/3ZBqmJF9WES77seDR0e7QCCLJUFygj5
	 iCxxamRMtPhu2Fcx+9kxcwOljKwdLB8efy0fb8MsWKE1ieEDtJPNjdCZplRjCrd7Zt
	 H3DznXIRnFpvg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 14 Dec 2026 10:13:14 +0000
Subject: [PATCH v2 06/13] MAINTAINERS: remove inactive swap reviewer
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
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-6-01225afefe67@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=797; i=ljs@kernel.org;
 h=from:subject:message-id; bh=iU3vJPUCyDzP80/8fnWGoiXppjP2NwoBaR0TQYXXjno=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9q3HSkMei74LqfUqtPv3l5Ty+WpOf0Hjzge3yB94
 pfkCZm1HaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZjIhUZGhivcuzZO9pz2+tRx
 m8RPmW+qHh694nq7i7fC8kaOleaKnJWMDCvbXIz2fnLQc9mxJmJu+5NA08RPT5/w6Tzc9O//uZn
 ff/EAAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 354 series touched the swap entry, drawing 1,568
replies.

Kemeng Shi - no replies.

Remove them as a reviewer.

Acked-by: Barry Song <baohua@kernel.org>
Acked-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 022648fadf97..e7569cdce0e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17877,7 +17877,6 @@ MEMORY MANAGEMENT - SWAP
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Chris Li <chrisl@kernel.org>
 M:	Kairui Song <kasong@tencent.com>
-R:	Kemeng Shi <shikemeng@huaweicloud.com>
 R:	Nhat Pham <nphamcs@gmail.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Barry Song <baohua@kernel.org>

-- 
2.56.1

