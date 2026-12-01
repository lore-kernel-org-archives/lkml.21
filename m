Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151711;
	b=mt68ehCYyShor1xPwenl1K6LoaK+rN1SB1EjTJmd/uu4wbeN4yDuAWQ5FhEBhASdWNeb
	 UpIED//JyrkE6mZ6km1YQD3MjuLKMb6EJxFG+PZti6C8AsUC04qFbcL2yWW/EFdHaE7fZ
	 nPd166F4B/gilrwYfoRIAkGH3VDS0m5+F5z08XUeVme/o2LZMmXXKqLZetHnyJ4OfDVtk
	 FsIr/UWa069vXTyUexM+m8j8FX12luNBx3WscPYG0FOtlC1iSY+nGjNfkHvaVP387qxTV
	 L3FIhpgVgROv11xUYybEK097sqh35/hGegipgszTX24mMKC165C78arZK/zvm56cPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151711;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zz/MrQm39vwwuVmhXPthKFUy48zgx6CTf5Rqe73MB9Q=;
	b=tfU5mZVfwxd5zqAVoj4wEvaFjq71yiXWVnlK7fHPNMdZIsp33U0Dr0+YZcQ4/ZMsa5PE
	 /5g2nR0EfWJcUHYIzVdiy2++wcMR+nPZNDqvZGWog9JzUaOeiUSxpVmBUSaJ5Pf7iCwXk
	 gO+yAmMI1QSNGRxSBnY+Wta1Vm14bofn63RZEdpKQDLrsQBj2GZPUGSf7MqaqgchKRN+2
	 1f1B2jLwoUvRnGB6xj4VTPK+hl1GDVBJXjiSYblRfEu/Q4ocApfmRKkXxLCi1w1CjfyHg
	 QwdjU4fngOafMYjZ6z5D/0hUs21D/ANLnVN3Frz7ZuMVDiuAZFMZDtgjBrLWcgFDeKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCS8L0n7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC37606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCS8L0n7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C4D1F00924;
	Tue,  1 Dec 2026 19:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151711;
	bh=zz/MrQm39vwwuVmhXPthKFUy48zgx6CTf5Rqe73MB9Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mCS8L0n7XQEpcCPW4zTLpISkvIeAuOLoJ+YQhuaajTYtji90NsTTKw4CHZSV76LgT
	 KKOOblUklp0WIK+054e7x0fJPFCwLbSRF83yEnjzNlWzVzOSXmLwCZi77Oh1kjmtRD
	 jH1XTLUz5fXj8tW2PJ0MEOLbREfpuRhTeoy5110uh7dFuXpOHrabKfQ0usvf4BODc7
	 o9GDnGgN9UZFSuFTxYXQNgHM4799vXe25Hp6EIWxethvtMguepbgr89TMKqITGslxv
	 kLTzWGagH3rNQ1AeK9xINGOtyCXZvuYygdW2/EEW+ySFDCi74hmI2jySfE6eQsjdyN
	 Rqlp9kIwEcMmQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:03 +0000
Subject: [PATCH 11/17] MAINTAINERS: remove inactive KHO reviewer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-11-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=674; i=ljs@kernel.org;
 h=from:subject:message-id; bh=N7l7UrhhUuwGLweicvM/RYm8ETgOGzgucQ7b6lxq9j8=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf6G+dfzZwav+MOqvM583uxXT7NEiiYb5hywOr+jf
 OkkvknvOkpZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCRekFGhm0fdMLW2lk9CDXb
 ++i+9cw//AxlOzhl/71w+v3j75NgxW2MDIvnWt9MPlk1LexDxxftY/w6cXvrtc6cOLyzVttFaTs
 zLycA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 193 series touched the KHO entry, drawing 906
replies.

Alexander Graf - 2 replies.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index bd5abf76418d..6f41e4cfb8b5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14783,7 +14783,6 @@ KEXEC HANDOVER (KHO)
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 M:	Pratyush Yadav <pratyush@kernel.org>
-R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.56.1

