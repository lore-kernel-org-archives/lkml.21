Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243213;
	b=azftzUazIv3M6p4cOlM2aQ1M9dplQu7yyHQXRNLq5h6EsCeTjl19HscWGGTMezbSjCBw
	 BSA151287KMd6p7RcnoOQxP5s/kffIYQ2a6RPW1IwxHIrCXUwVvH1GtvAEsZKjag5Knrz
	 DBmUA1FJSnlsrVL4qTeMUVuLeuzsFJSS+46IzCIx9jNhZYW9di9oEYbAmlK5NRt8r8KFp
	 AjlZFmEB7b2dgN6n+Jz0QS5oy+7y9xUyzER6oeEQkkg0Vjcl/yBVWUwEapwN/Hv2NIi+R
	 G8l3FSTkShRJPzd4yFat5LoRSj4E9GJKVV6Lekm4K0i+gmz+3xdI6k5GmBLGJ3yyEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243213;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OM1kImXx5MMEXR1VpqvIFu/6F2FXgr3kTGsnG2OfVo8=;
	b=EWG4V4E77mf3+EYtSQ6N7+BP09vUpj0oPOav2cHrIohGTygeqWqzajef2Z5An2XXDsjm
	 yuK02E19sqEsT+ovLyqtq/OuDaFA05PnL4+GXdSRlyySJCw95g3u7HHKEDyN6wCDcSMiM
	 uf0akH93/7u0ZqTirxrbAXroF50O6C9r09DCpOH4afuy6kSBq7vKvm1wd6phxagFL+kME
	 Vcv+RRS6M5zGDxaXKnc+6KBXJZKw1XSAhkvaAuixSQZXPvOAVfxNQk1Gwh3opJYaWmBTp
	 PzrdBNUkQ6oTsuKxHMhW/EB3L6zd0NG3JGDjfkF9mQJN1vIX+BaEp77N0MwDqQxmVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaPz5Uij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4805A606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaPz5Uij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B67C1F01563;
	Mon, 14 Dec 2026 10:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243213;
	bh=OM1kImXx5MMEXR1VpqvIFu/6F2FXgr3kTGsnG2OfVo8=;
	h=From:Subject:Date:To:Cc;
	b=IaPz5UijvtZyojjz4Hdhqe58WU23pM3olk5GMUApYFQuU6n8kpvpTVPDH1naFLMb8
	 JHqCb3sCM0R5cOusc75zKbGUCRzW+j6qL6V0kH+2hW2C0lAcgnbb13dgZu7ehHrcFY
	 I8r6HPzUl+KuFywLBCpbCr8UaSSX0sTirI1UqlAW/VyS+BnGGdJU5qjFrLrxhFkRhi
	 94h2V87RdQqgKhYPBa1dpe/K5W2gYZQdgBoMKS4q8I9kwrxWd6Ee8CqWcC+UnKv0AO
	 trmnEBEpDyOnXMyNNbLY2XnsjfLNwO8NLpkZY0QV5EK38Myzm8uDR0K6/3LsHZQERh
	 G7kw3ggeZOnjw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH v2 00/13] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Date: Mon, 14 Dec 2026 10:13:08 +0000
Message-Id: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2bMdCKorLiHYdGUESZCIS02G
 sLdjZzA7V/8t0GSqJKgNhtEyZp0DlAbLgz4wYVeUDuoDTBxZZks+lFceC2owflVs+A04eQ0rE6
 DxITnW0lX5q7srIXCwBLloe9DuLeFgUHTOsfPAWb7q/+/s0VCx+QvlaWKSJqnxCDjaY49tPu+f
 wHRqUqRzwAAAA==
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
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Roman Gushchin <roman@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2776; i=ljs@kernel.org;
 h=from:subject:message-id; bh=LWgAamoKx/KwpzM9GEnL1+9xwlFRm/OD9JOhwgq8Jro=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLlD9plPmUykfCKS9ijmzrnYPKKyM1Zr2/4KIp3/JDva
 Cs6U5raUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgIl0RzL8FawTUdrH+r03dvlk
 0RN8IRYMM5gy7l5kZimSPr6+Nk7oMSPD69C3LwWWmhUemMP/zPPMfPGVyRxRTdVLYzU8LhyoO1H
 JBgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

mm has moved to a proactive model of maintainership, and as such,
MAINTAINERS needs to reflect those who are actively engaged in
maintainership and review upstream.

This series removes maintainers and reviewers from mm entries in which they
have not been active over the past year.

Activity is measured as replies on linux-mm to other people's patches which
touch the files listed in each entry, excluding replies to one's own work.

Everybody removed accounted for less than 0.5% of those replies, and only
entries which saw at least 100 series were considered.

The misc section was excluded, as this is a catch-all for stuff that
doesn't fit elsewhere.

Removals are per-entry, and a number of those removed remain active
elsewhere in mm.

This is no comment whatsoever on anybody's past contributions - it is
simply a bookkeeping exercise so the entries reflect those who are actively
engaged in the community.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Propagated tags.
* Changed the measure to consider the past year only, dropping the 6 month
  front-loading.
* Dropped what was 2/17, 13/17 + 15/17 as this measure excludes it.
* Dropped what was 16/17 as the mm misc entry is a catch-all and thus not
  meaningful to measure in this way.
* Updated 1/13 (was 1/17) to add Tejun to CREDITS and to update Christoph's
  entry there, as per Roman.
* Updated 4/13 (was 5/17), 5/13 (was 6/17) and 13/13 (was 17/17) to
  reflect changes based on measuring this way.
* Updated 11/13 (was 12/17) and 12/13 (was 14/17) to drop the 6 month
  figures from the commit messages.
* Clarified methodology.

v1:
https://lore.kernel.org/r/20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org

---
Lorenzo Stoakes (ARM) (13):
      MAINTAINERS: remove inactive per-cpu maintainers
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
      MAINTAINERS: remove inactive VMA reviewers
      MAINTAINERS: remove inactive rmap reviewer

 CREDITS     |  5 +++++
 MAINTAINERS | 21 ---------------------
 2 files changed, 5 insertions(+), 21 deletions(-)
---
base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

