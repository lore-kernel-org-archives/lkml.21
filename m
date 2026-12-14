Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244551;
	b=tX67bYqxedmsyoJ+cOTwBdy84qBqlEMb4h2sKBJPy3JvudC6Wcq4lF4M+0kPKP8DS5MK
	 U2Uu1K2rbpNqLWJo9YF9pVAxEp4bvIS3c0BfIwbXxYDv16Mbr/B/jxKsc4DNc5BIbg471
	 M5ShREWG7zWdUDXJ83hwWopnyo7lmZfaPQ0gskWuqJEU8Hgs5pOoUnMmIinoI5BspdIWT
	 olTCkPFJRg3zlZipvPHcutAB4FPbBOu4k70zdq2XRkseiiUiYO1BL5nqT4TjXIJCGs6Xv
	 aNutqSEsVAI3DBhtYBZB8oGOmqG9NJjqDvDWau+oTLwq/62OjGVzgKCwDmB9O/nKJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244551;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vg2Xr2e5SvyByVh1sqlpgLpPGlyJxPfb21SwMjItgHA=;
	b=vHTKkFpHBSn5vb4DKmEo3EsoDarUQOKxUQ2l+dVR2iOnprI2MWZtNjopYO3uj9QAFex/
	 Dv0RNCZuH/g5jZwkl6iJcsHnUZjognAK4mSkobm0SV4mYPsk+SLG3JtvMPhtxeZdjbyqV
	 N1jnc9YZdqiuBniPOJBANx2M9hH+3Va6yxIsIkxndXulNAPYPsjkybkJr7SXbMQIxWzUU
	 9B+OL5e91u7+LLoXCMMpEFcmq7WqSoZs+PyAh8ZXDRDO1FpBJ/vlHHzA9Z++pa/Ekbvc4
	 s+njPsrkbtUR8RIyVsHKcdxbpRdz9b99VPL22TZVQUEs5tdxILycrZZqlJvssF2gdQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEh+YACA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AE7606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEh+YACA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33CD81F01565;
	Mon, 14 Dec 2026 10:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244550;
	bh=Vg2Xr2e5SvyByVh1sqlpgLpPGlyJxPfb21SwMjItgHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BEh+YACAxNOAe9MOXh1KNYKMrGbg1SkJWsZOwhyEK4kmSANMFUsBjQJqpmYbGI/ma
	 OEEgm0zRiniLyCbV618UgMO0hNccZSvnp/YwhivYQUYKum79/jVqjZ/0I6VBzRAXCf
	 imWU+QsBSJDcDf/x2ExR6XR7EfMxQKUdOQa+6j9n6R1a9drjotIpTUejlMGm4jX4Rp
	 080c8QC83VVDpGhukPpUCL/KfZfFipp6CEBHD0HvlSo3NhwGZH6lqnzZhInE4Pd/cR
	 5TKHIKBpGOnGMVSroFOvn7JzyQau6Q1IlGe3m3GrWyMiSWIf6jwPR5KhcB6Y6QHOZQ
	 4N3Z9IdKkEcVw==
Date: Mon, 14 Dec 2026 10:35:36 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/13] MAINTAINERS: remove inactive MGLRU reviewers
Message-ID: <ax_GUXER2YwdDwne@gremlin>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
 <ax_GFxmdNpSlLMyo@fedora>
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
In-Reply-To: <ax_GFxmdNpSlLMyo@fedora>

On Mon, Dec 14, 2026 at 06:33:59PM +0800, Baoquan He wrote:
> On 12/14/26 at 10:13am, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
> > replies.
> >
> > Wei Xu - no replies.
> > Yuanchu Xie - 6 replies.
> >
> > Remove both as reviewers.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  MAINTAINERS | 2 --
> >  1 file changed, 2 deletions(-)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 354239a012e7..022648fadf97 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17627,8 +17627,6 @@ R:	Barry Song <baohua@kernel.org>
> >  R:	Qi Zheng <qi.zheng@linux.dev>
> >  R:	Shakeel Butt <shakeel.butt@linux.dev>
> >  R:	Axel Rasmussen <axelrasmussen@google.com>
> > -R:	Yuanchu Xie <yuanchu@google.com>
> > -R:	Wei Xu <weixugc@google.com>
>
> Yuanchu and Wei are always welcome to come back when both of them
> have free time, we can add them back.

Yes, absolutely.

All of this is intended to simply reflect current bandwidth, and of course
people can be added back very easily.

>
> Acked-by: Baoquan He <baoquan.he@linux.dev>

Thanks!

>
> >  R:	Baoquan He <baoquan.he@linux.dev>
> >  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
> >  L:	linux-mm@kvack.org
> >
> > --
> > 2.56.1
> >

--
Cheers, Lorenzo
