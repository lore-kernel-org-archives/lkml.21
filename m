Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151671;
	b=ReyLCsYBmzVp/viXjdL8D4EJTepgBx+UHOwK8Mjy8OgmAmyB8q71eEH5HvD96LXdwUDT
	 E6T289AVGnIO4whefDzQ6OGr7fjGiyjOSzNZaXua5PJk+HIjOcax41sdqxnmMTh3kuU6f
	 3Pwc68luS/7M4ZCAHvxigjvGZKzcoCerWbmbeo7ZaNMxjX66T/n0sqmp01NgJCGxKh+df
	 hgnC9cdzO7EiyIvOtK7VP5OMZ1YTkqFxtsFNIAHt6kiDOw3ZWQbxWLgGZwgT8NZrujok5
	 Zl/o4YvwpcTXYrRWmiB9LczxWyuj373x3mXnDQ2EoUVScI6K0NBFGMEjT0rrCurBFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151671;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gG8uNZeW/W29JvHO9dBlMQdt09cuxeFDupNPgB7U4qE=;
	b=i3KBWDhZcMqQ4g0NhKMbTaEkQCWhSwruWFyKvz25ilvb0BzDoQEff8/J31Id3kLZRqi3
	 HKrfdLma/Uf5e+YBKG9rE+dF9jlLVbSuoC68mNkeepNDFdocGSSODt9yfjqCRRLnZP0MA
	 3rHgcE7doFMfNr0aKDWO32DTrDlhvYvv5yeXJVgQj7bp6Msae4NLd4U4dvl9JAQhi3OwE
	 s64HwxTO+DgIWXiks13y8VEMH4p8y3SbdCu7/8yS70XsZALhDVUIZKewVj1MIZvtOgqRI
	 Zd5Rmb1OXYgwSTrnkFKtK56XpfvsOdyXkoWHQKNsbrwrNN7eg97ZglABQOlss+J9mEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMPgJdux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A74606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMPgJdux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150231F0089A;
	Tue,  1 Dec 2026 19:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151670;
	bh=gG8uNZeW/W29JvHO9dBlMQdt09cuxeFDupNPgB7U4qE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lMPgJduxwvahmRvEA2mBKavdfs9Vv7fxrYoaXT+vJY5dR8HsdDe41h5fnrufLRCJk
	 AtMt/9bAf4yQrUN4ZWIU3oSlajekqC8S4mr3Wk845MJiJ0gOrK0EYNNV3/FLH+0PHH
	 kqemaqDzLXY152iTNhWS84UDgs66ioGz7lZINU9JLlC/cxgN9c7VdX6/jLKlWU2Gx3
	 rFo7i2yhK2Z2Eyog2URw1cLA0C+MMKkjHE+2Hd4l2eC1SEl4LNWmHd2vUCRRyfUN7r
	 10LFvDRiVj1XcCvmRP8DCAbvUoBJW73Uk8iNuiZ35LhncHuU4tM5Og1VGTzizY3aca
	 T5BZ0cRbA0OhQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:00 +0000
Subject: [PATCH 08/17] MAINTAINERS: remove inactive KSM reviewer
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
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-8-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=748; i=ljs@kernel.org;
 h=from:subject:message-id; bh=a0l2F3zWIyccYef+UHJhQEUmGF/WyrdubNe10uSwveA=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf68UKzsuPlp1Swut6lz9n8xPlZa9PfzaaGoBVpng
 sQL986f3FHKwiDGxSArpsjy/Iv4/iCRsHmdF/zdYOawMoEMYeDiFICJuNszMpxfGnCQQVRNOInn
 X/4+p58fF50JOnQ3TvC5RfvFM680H6QzMpyUb/wydZpJg5bS2bccqnu1ChOlK+66y003yIj5eX6
 2PRcA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

Over the past 12 months 118 series touched the KSM entry, drawing 483
replies.

Chengming Zhou - 1 reply.

Remove them as a reviewer.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 09c169c86b72..a4843d383a39 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17575,7 +17575,6 @@ F:	tools/testing/selftests/mm/gup_longterm.c
 MEMORY MANAGEMENT - KSM (Kernel Samepage Merging)
 M:	David Hildenbrand <david@kernel.org>
 R:	Xu Xin <xu.xin@linux.dev>
-R:	Chengming Zhou <chengming.zhou@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

-- 
2.56.1

