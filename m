Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=166.125.252.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235017;
	b=GIrTzPmFS6dcvMb5T1AR80yd6vdOgZgeIm7hmdAOHiEi5OwTn2f4uh0QHNOGoATsgz5s
	 dLM7cV3dAYR5JKzBpPapfvko50NIITd9zqN9NPxZYAUdtmZ+QWCSWZuyROLFMHI1NIpCa
	 pL8XU4i4L7BqEkmvSHLwvAp4HKhiTzG/QWR6oYECKi2EhBUuJzVa9GzsC7mg2Up7RPrXR
	 9kFgFukim15c7ZczB6jD5IFVNYT2S0GktZk5nRUs+XCfEXwpFixLq9c1oRs76T01x6Z+w
	 uF3qL1a9TDf7S2y7Ld2JZKdMKlS0ACpeHEzrhdtOptUKKVmQIPyxtr/oOowaB0ix58w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235017;
	h=DMARC-Filter:DKIM-Signature:X-AuditID:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:User-Agent:X-Brightmail-Tracker:X-Brightmail-Tracker:
	 X-CFilter-Loop;
	bh=2vzzV3/gzTmH2ZQedcMGMOproDbl4XEF8FuXqMasJeI=;
	b=yZRnh07Rv1vOzvPF9yLOR8Il6E5xJeINCm14lQbNIyKxUfkG8IX5szf/XDcfJKX+2Yfk
	 9XDF27g1COihBijscb39ZMFwaWmSCeGsRF004Z5ougu8UjHYAYo5TwRN1xB573HF3bJs1
	 9Cp+tRAa4Icnp4BFk04y1BR0ZArE2VWy5CzLbi9j2aSeLhe4cVIlf65zQKqmuvcmzI+h5
	 7G+WhUvEEkjmDvPneWWsAgS3L4ZldLgq6rx6aOAOT+dgyDQXPQJ+or3T2Y9lo/5L9L83z
	 mdbFk18H1ueBIiRSYMNbLiDUNaxOH63hIE1gMMsB2X4kfJmx0bYMxZkcMp5p7lAF4qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sk.com;
	spf=pass smtp.mailfrom=sk.com;
	dkim=pass header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=PIdEjWu1;
	arc=none smtp.remote-ip=166.125.252.92
Received: from invmail4.hynix.com (exvmail4.skhynix.com [166.125.252.92])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C6C5606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sk.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sk.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=PIdEjWu1
DKIM-Signature: v=1; a=rsa-sha256; d=sk.com; s=skhy1; c=relaxed/relaxed;
	q=dns/txt; i=@sk.com; t=1797235015; x=1799827015;
	h=From:Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2vzzV3/gzTmH2ZQedcMGMOproDbl4XEF8FuXqMasJeI=;
	b=PIdEjWu12GFSQ7QSK0fz5qMvHETFsdwwiPFu1z45l+SBjqX/5WqzF5ltFCPaExlc
	Ft6JynchOCU14Cs/GuA3wv0rDUuETqUgoQBUwP+j1xtS8B5P3TrMEazQckPSUx5l
	INn7Xl2cSvpA+o5IziatWneDZOEbuodKvY5Wk2jcVZm7ntQaa1KsOvLGoHtnbQ4K
	HnXSn/ETVHsZ2tj0H6FftgGFY155I57YkI771Ss4Fyz8owKQjxBbm5YP7rZHz4kr
	S39X1PrGF1TlN2Oii5zlrlUuxp9Pgcjta+j2ey030w7bydPLrR6tGzxoBvRJws5y
	uIiuPNuBBTUEA4LdMKH70w==;
X-AuditID: a67dfc5b-403ff70000009fae-da-6b1fa1474a8f
Date: Mon, 14 Dec 2026 16:56:55 +0900
From: Byungchul Park <byungchul@sk.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel_team@skhynix.com
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
Message-ID: <20261214075655.GA23969@system.software.com>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
 <20261214075502.GA21347@system.software.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214075502.GA21347@system.software.com>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-Brightmail-Tracker: H4sIAAAAAAAAA02SXUybZRTH87xfz0uzLq+V4bPhtqRjMSEbm8siB+PXxdQ3Gj+i7sZdYDPe
	2IZSllKgmJngmLAWLOJgQFdZO5FWVkVKAbsxGAUGLCRUtoyK0IErYVVqM2KYgIK0uri7X/I/
	53f+F4enFWXcDl6jM0h6nUqr5GSMLLrFsf9Vx+7cg4GxZ8DW5ubgcvA96L21xkLY/xkNG1ev
	I7CcmeOgfWyJhVOzv1DgtH1JwULnKoKrrlMc1FaEKFiZGcZQ8WOQhkueN+BCsxfB5NQ3CCZG
	90NjwwiC9vmLGIY7mzDYOkoxzF/0YpiZm8Tw3Q0/B6YHXzNw87KNg5B7g4XFu6/AsiUVfltu
	oaHFN8dAa9M0Dd/fDbLQPV2P4cbKSfD2LWO457RhmDLNUFA/3svCbU8nC+XN7RTUuLfBYFs3
	BVVX6hAsWDcrxyw9FJydsHOw6hxCsG6qxnAmcoeB2O37GOxTAyxccqthoayGg6qysxz0rbgQ
	nB8K4ZeeFV0BMyu6m9xIHFiM0WLfgF70WWewaPcUipXlN7F4ejDKin/4qpHY4UoXv+qJUKKn
	1cSJnqUvsGiO3qLEkYY1RvTNZb29/X3ZczmSVlMk6Q+88IFMfbonik/8LDNufNpIl6Ja3oyS
	eCIcJpUNf+KH3FHlYOPMCHvJeGiQizMnPEWCwRU6zsnCPvKT+RxlRjKeFoYE4oz2MvHgceF1
	0jvZnRiSC0Ac87NMfEghjCHSf+Hb/4LHyGhjOLFAC+kkuB7ZNPGbnEqc64lCSUIW8XZFEiW2
	CXvIta7hxDEidCSR/tFzzL9Nt5N+V5D5HAnWR7TWR7TW/7V2RLcihUZXlKfSaA9nqEt0GmPG
	8fw8D9p8zZaP/zr2A1oKvOtHAo+UW+Qj1btyFayqqKAkz48ITyuT5V0pu3MV8hxVyUeSPj9b
	X6iVCvwolWeUT8gPLRfnKIQPVQYpV5JOSPqHKcUn7ShFNDEbw21ZmY7YnvFkg5CWnvJieLVQ
	djK7rm4x9taajn6+Rq3d6bZcMx4w6l72GY5kRdLszf1K8+rfk1fEuvKKrW3qlJats2m1YzXl
	xfcsGUNh7/SD+0cMmTu77gQPDQR+n2h+svK1keLQUWPtJ+d/Xcx+851dGYFjmfUOWb7TlK9k
	CtSqp9NpfYHqHyIk8VWWAwAA
X-Brightmail-Tracker: H4sIAAAAAAAAA02SfUzMcRzH9/09d9z2c0pfZdh5mkbYPHwaM3/x3Yx5nKcNN37TuSvcqclk
	rYSulIR0Tip0qVO6nhy5uMopErI66UqS3NSah2VhpWuM/17b+/367P3HR6AV3WyAoA4/LOnC
	VVolJ2Nka5fGzV2VPUUzv6Ueg6nIwsFd1yawv/rJwnvHGRqG7z9CkHy6k4Pip19YiH37jgKz
	6QoFPWU/ENzPi+Xg/Kl2CgbdTh5OvXDRUGBdA1evlyJoab2J4GXdXMi49BhBcXcOD86yTB5M
	JTE8dOeU8lB9pY4Fd2cLD4X1Dg4Svt9goOmuiYN2yzALvV0rYSA5ED4N5NKQa+tkID+zjYbb
	XS4WKtrSeagfPAalVQM8fDSbeGhNcFOQ3mhnodlaxsLJ68UUpFr8oKaogoKkexcQ9BhHdvcn
	V1KQ9jKLgx/mWgRDCSk8nPZ0MNDf/JmHrNZqFgosodATl8pBUlwaB1WDeQgu17bzK5aSvOcG
	llgyLYhU9/bTpKpaR2xGN0+yrBEk8WQTT07U9LHkmy0FkZK8IHKt0kMRa34CR6xfzvHE0PeK
	Io8v/WSIrTNkXcB22bK9klYdKenmLd8tCz1R2ccffCM7MhyfQceg84IB+QhYXIhLkrJZLzPi
	DNzYXsN5mRNnYZdrkPayrzgHvzZcpAxIJtBirYjNfXbGG4wXV2N7S8VoSS4Czu5+y3hLCvEp
	wg+v3voTjMN1Ge9HBVoMwq4hz8glYYQDsXlodISPGIJLyz2jI/zEafhBuZM6i+TG/2zjf7bx
	n52F6Hzkqw6PDFOptYuC9ZrQqHD1keA9B8KsaOT5cqN/pd5B35pWOZAoIOVY+Yq1fhoFq4rU
	R4U5EBZopa+8fMIUjUK+VxV1VNId2KWL0Ep6BwoUGKW/3BQxtF8h7lMdljSSdFDS/U0pwScg
	Bm1uYC37352R5R6ltbYPF48/S8851FGcHXf5VpcgjnftiG9QzEHxk/THgsWV+bDxTgm2ziZp
	lsaZ2+Kn9059krg+VmrzZ6c1FPQsmfw8OmXMjqqutIzERfU+zanJnnWenc9Cog1Ot/3ekg7O
	b/Yb/4nza7ZuKby9IWD1wqDlzq/jFisZfahqQRCt06t+A2MbviN4AwAA
X-CFilter-Loop: Reflected

On Mon, Dec 14, 2026 at 04:55:02PM +0900, Byungchul Park wrote:
> On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 282 series touched the migration entry, drawing
> > 1,328 replies (182 series, 772 replies over the past 6 months).
> > 
> > Byungchul Park - no replies.
> > Joshua Hahn - 5 replies.
> > Matthew Brost - 23 replies, 3 over the past 6 months.
> > 
> > Remove all three as reviewers.
> 
> Ack.  No time for that work.  Thanks.

I should've told you all in advance.  Sorry for that.

	Byungchul
> 
> 	Byungchul
> 
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  MAINTAINERS | 3 ---
> >  1 file changed, 3 deletions(-)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index e5163bfcc858..64d95ecca4a0 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17644,9 +17644,6 @@ F:      mm/workingset.c
> >  MEMORY MANAGEMENT - MIGRATION
> >  M:     David Hildenbrand <david@kernel.org>
> >  R:     Zi Yan <ziy@nvidia.com>
> > -R:     Matthew Brost <matthew.brost@intel.com>
> > -R:     Joshua Hahn <joshua.hahnjy@gmail.com>
> > -R:     Byungchul Park <byungchul@sk.com>
> >  R:     Gregory Price <gourry@gourry.net>
> >  R:     Ying Huang <ying.huang@linux.alibaba.com>
> >  R:     Alistair Popple <apopple@nvidia.com>
> > 
> > --
> > 2.56.1
