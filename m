Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151725;
	b=rbjCvXXkTh34p0KVfDevP2AL7B39fGRcR02v//Ggv+kPWIBtr6YryUTTdv1fBYl0CSLO
	 DSnBgG194yVRfeq3jyaKqfP4llVZcRmU5t7g7OnmAgsAWXId2YYWuuhQURagG8MbQ7IsV
	 UJgSJHU59B8y90WYmyF2slQTU4sY2ErkTMZDpyUVWuoJGiqjoy7coMQxOVPD7XEiO6/bs
	 sT+AjmXd6RTKult08vgS3mlRHH1q59pcI5e3HoWzVjLUxHLC1MJRC5T9YOWq7U1p9aqLJ
	 AhJS65Zli2wHQaDMod415TvMW1d/5hn7yGUYYmMAXFqaNj/g0SUa+XG6wGcDypBl7rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151725;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Nd1tt7t9gPdNPZwfO2yooVvbSQfOAXleMkkDRkYg9lM=;
	b=LbrdXdnxNx30W6TcXOXVHhvyfhMU1SHNY3WFPPx6yAl04NjUMlrK0pZhlhTWmt2Rlaqx
	 a1YNow5PabVCxoijaaB30WErVpZDg4zCfxy01TNHYQIBckohbHFr/MG0U1CGYLbmPmnkR
	 97IQeI+7q4FpjLznGe27qglr+J3wVlzaz5YNG96M2sPBX4mrya0fKdlU4VSAlD6bv9ruT
	 m6gXame+JE3H6DNqVKNCdRdNkOs74fSUYkvSTmr9+AJMC4lQtK0S5mmhqqTR7ibT1e/X0
	 gD3dbi5MZUJAGvNkyQFu6A2qZS5yOulEUvRdrtLgk8MRLCwFjIQ9LRBwgDVG2gVHaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdI3cdZU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACF3606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdI3cdZU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585C41F0089C;
	Tue,  1 Dec 2026 19:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151725;
	bh=Nd1tt7t9gPdNPZwfO2yooVvbSQfOAXleMkkDRkYg9lM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UdI3cdZUmxzs1Bg/2NivAkC6pK2OF6VeO5BEYEUz9YNb59KCKdyZ5Mw8BVoFVjUhu
	 Sx5869EHFQq7lKjz74bBr7heRYXzh9y6Xqz28SbfLddjimTqHpiOSeAOSKtgwRlAWG
	 WkogtSnwDA8KyXIPRvvVMF0PTX871omMABCuNgxNTN1SfqI8GAgg/boqRPoLHiaRH2
	 Wp5RHOkAxizxWFjht0ccgHhz41OD1JfGP5H116KRz2hIHrDCGD45v/qnW+nIWtq0YF
	 R8YZwkW9LNTk6PKgRh6VKkDWgtBYgD00kBxr8UTKbHmrVmTB/WyywOHEe/KpasqiK8
	 069ATmbZuY9fA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:04 +0000
Subject: [PATCH 12/17] MAINTAINERS: remove inactive THP reviewers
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-12-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=924; i=ljs@kernel.org;
 h=from:subject:message-id; bh=41eotFnGb5VyzlW/mglTQjCqpYY4iUWPF/TUsa0mpF8=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5Gnbt7w/WIMq/T3Bh5A4aqduWYl/aJli/W1Fi2p
 CXXBSl2lLIwiHExyIopsjz/Ir4/SCRsXucFfzeYOaxMIEMYuDgFYCJp7xkZdre1Oh98+pRvX0GW
 dPthJee/tq/5jyVu+OBtVexXJMcUx/CLOfJ3wJL4zJ4f+ZxlJbmpCy+VVVtZCYScelf5g/3oRVl
 WAA==
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 624 series touched the THP entry, drawing 3,696
replies (389 series, 2,180 replies over the past 6 months).

Ryan Roberts - 7 replies.
Liam R. Howlett - 10 replies, 3 over the past 6 months.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6f41e4cfb8b5..c0419f751b9e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17891,9 +17891,7 @@ MEMORY MANAGEMENT - THP (TRANSPARENT HUGE PAGE)
 M:	David Hildenbrand <david@kernel.org>
 M:	Zi Yan <ziy@nvidia.com>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
-R:	Liam R. Howlett <liam@infradead.org>
 R:	Nico Pache <nico.pache@linux.dev>
-R:	Ryan Roberts <ryan.roberts@arm.com>
 R:	Dev Jain <dev.jain@arm.com>
 R:	Barry Song <baohua@kernel.org>
 R:	Lance Yang <lance.yang@linux.dev>

-- 
2.56.1

