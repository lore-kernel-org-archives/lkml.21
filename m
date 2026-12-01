Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151563;
	b=M4lfal6GJdROwYJ3jUc+JmZ6alVVkH2zhvDDe5QiWtYz1zGCamoEyKbBzPjbcy/3BtXl
	 TB7AEp/2CHtm6yFbFO5hbJd7xIRTa7AAR3vNbgwo8NGP1czR5KnBipG3OLLmeKzCLPNau
	 4ePOZsBrOANdpkHui6j3Z3zne2g93JHZPrh3oM1XqcbZ6oZ2uiL5wqpFQ80jaYZfWkAEG
	 /7dsGieXR/OBkN63Fut7D5Jk38qBtPRRNgm8hnvOoXX0os04y6n6kVmXOFzYlkuC0ti7Q
	 vDbN/+7aXjRJwVrDCyX3PZSWNf/zxV58uNVDYlocMktsvnt4MkUg1fWt18t/k0R4+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151563;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JuD9pYpqMyS3B5gqUN16Hj0MJ746O53gvY4HvcSxWDU=;
	b=hlDZT1xdwqAfch4WqU43P9qMj+6OGaV5eUs3NzC0wvOx6B9wang3+tywSVeUP2AWCuk8
	 hLPj9a/dQzSPwXRFww69Paek6wqpPnTld9sL1onnH7a7ZLTzB0ivCJBQMEhilRfAntvVt
	 9pzejdY+NrtTI5noxKNwQCb1q34s9bNVFhiXUoHnmJ86yLKl+R7dtkh7Ntnrbisw9gnN2
	 UuUiXnkXQ8lg/+GsA+VcmK5/hgk67LeFsF/rg97LDr/JgjQ9AxyM8KYQzOuYs2LJN2yeM
	 beWKQ6GA/rGOYFpnzVxKMTNYNwl2QCmGX6HDPnqRciQLMZ/1e/0sXtryrLifejZfAzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUv2EDpK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D62606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUv2EDpK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD54F1F000C1;
	Tue,  1 Dec 2026 18:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151563;
	bh=JuD9pYpqMyS3B5gqUN16Hj0MJ746O53gvY4HvcSxWDU=;
	h=From:Subject:Date:To:Cc;
	b=SUv2EDpKQWs05K6Uyi9i6aB4TFx2gmeAqFYEEGJpDJLCDNd+cCgrahuSz1EwATCoe
	 eKSH/KR90YnTzHA2drHXkkB8HGBlWwCgRSJCvOb5QPJEl79+9dLCihxU8ILmfbMilX
	 Ejl/pwYt5o+LtQSmohPt8TQuxlyy+fW8/6k7bXUKQo8HCDfkAhLR5mwyWnH98l8682
	 QXJuXn/qiYebXV/nU/dd/DjK/9yrFPGW0LdMSLCAnp9t0Ew3H4TlqZ/mF5/3upuUZV
	 AJ4WRhRN9dqs+wKBoOUuE0FH4E3s4P1XKU0myfRGY1zRlKb/QyeHLlbPj/S/5YaDpQ
	 0smHehRzAMYGw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Date: Tue, 01 Dec 2026 18:58:52 +0000
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQrCMAwA0KuEfC/QFCfaq4gfoY0asHG02xDG7
 j7Yu8DbsGsz7Zhgw6ardfs5JuABMH/E30pWMAHGEK8cA1P+qvgykbnk2ValWqmK+Szm2jpd7mO
 4xVjGwowD4NT0Zf9zeDz3/QCtdyVhcQAAAA==
X-Change-ID: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2154; i=ljs@kernel.org;
 h=from:subject:message-id; bh=D+AwcMuWGw0SUBwhLxbSjtViPbziqSU+dx8eCJiKIek=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5JX5n7jlcmaZ6cZbYTp0fqQcy+Xh+SNpbiSUoSFmzL
 8rkW3u3o5SFQYyLQVZMkeX5F/H9QSJh8zov+LvBzGFlAhnCwMUpABO5lszwP32n+PWgnkkpc1Ij
 YpkfTP/QVbku2duj5thFgTjWz1av/RgZ7iVO2iW/nNEzX0L57ftJmukZXnacd19ekmJXfbb30cb
 5PAA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

mm has moved to a proactive model of maintainership, and as such,
MAINTAINERS needs to reflect those who are actively engaged in
maintainership and review upstream.

Therefore, this series removes maintainers and reviewers from mm entries in
which they are no longer active, based upon on-list activity over the past
year.

Activity is measured as replies on linux-mm to other people's patches which
touch the files listed in each entry.

Everybody removed accounted for less than 0.5% of the review in the entry
over the past 6 months. Only entries which saw at least 100 series over the
past year were considered.

Removals are per-entry, and a number of those removed remain active
elsewhere in mm.

This is no comment whatsoever on anybody's past contributions - it is
simply a bookkeeping exercise so the entries correctly reflect those who
are actively engaged in the community.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
Lorenzo Stoakes (ARM) (17):
      MAINTAINERS: remove inactive per-cpu maintainers
      MAINTAINERS: remove inactive memcg maintainer
      MAINTAINERS: remove inactive memory failure reviewer
      MAINTAINERS: remove inactive GUP reviewers
      MAINTAINERS: remove inactive migration reviewers
      MAINTAINERS: remove inactive MGLRU reviewers
      MAINTAINERS: remove inactive swap reviewer
      MAINTAINERS: remove inactive KSM reviewer
      MAINTAINERS: remove inactive slab reviewers
      MAINTAINERS: remove inactive zswap reviewer
      MAINTAINERS: remove inactive KHO reviewer
      MAINTAINERS: remove inactive THP reviewers
      MAINTAINERS: remove inactive userfaultfd reviewer
      MAINTAINERS: remove inactive VMA reviewers
      MAINTAINERS: remove inactive mm core reviewer
      MAINTAINERS: remove inactive mm misc reviewer
      MAINTAINERS: remove inactive rmap reviewers

 MAINTAINERS | 28 ----------------------------
 1 file changed, 28 deletions(-)
---
base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

