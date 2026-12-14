Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244636;
	b=uWTnbQ+mcrqAWhef9Kd8fsJkk9UDiHIaVvsdeA+YGSu4pNpItK4T6NvD0LEbTxR9X4ws
	 4hJFfjN3BT6qUnUI++8AW2j6mR9YuVX3HnCeTbzT7aBbPCR8iA1Qx4VLazvQ4vpNTaVzM
	 3c9sq/uf53koGMbptwE7JjaA/qJ384cQH7Hj2C7WkMV8R8E7oRydRmjVyKmtIX4m8K34T
	 bYU+MMT2s6EYgM7kA3egnpQy2XnrIyfKndEU+Aa6wzRDMg+YIiWjEwPjUKAg34UEFLTtW
	 whN77u/S23nvWdvuhGf7mukLdJpJiXhkDzmSludJpkCaaJSwH+26JPeT6Wglkr+K9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244636;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZJXrQZ901vzbVwkk1rhP2Y0ZWykGteOkKi2/daB6ZPQ=;
	b=BEZ8c1X0/VVta2ha4QRJgmNedXGmwXInJJc7x7H8mOZP+e7xVnds3QnZaqpggzZPEA9V
	 syvMIppYb0axTKLyM3Swc+3+txF6kroCm90t62DbLnkKghvghe1bb3er5bC3XJQZpepxi
	 TdCggHvesRW3D7utd6qRFfqD8hXtCkSg0U1hS6Xs1TCbRylpB9YMd+S5pwG5zvhnvjQGz
	 3TfhPKJP72YYOVBfHA+FDCUJ/iSBaINYBlW4rtNuOXQeVGYwrk34eVvk+BiQM1bZhYJPQ
	 7Y0S4whDN+LSdvIIm9QyO/Pj4a1QmyEUzc3VAHoZm+SOWiXUlBoWRyZBj49oCoIPgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij5BjWn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3168606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij5BjWn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70FB71F01564
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244636;
	bh=ZJXrQZ901vzbVwkk1rhP2Y0ZWykGteOkKi2/daB6ZPQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ij5BjWn9D1VziWTvPGueKrUtu+m1CdNsomvp+XudN6P4pC6Ypx26Zhv0u5GbU5h9d
	 VHMvpl3oNqBxUg89ibtC6UWHfHVntHCdvVxi0jbXTCgEabJvM0+PuenlvrNr9J7Sbw
	 MNIippQYANcTn3eZE3zkSIFpqJjfAcg/SRuy65QjCIDVZYb/K3LE1CMaIbD28G2onU
	 AsfHObL3RXliZ0z/rU3CO/9za7mXTii/laPXs9zgQIX5sKR7F2+BLGSMEQsPD2RsQj
	 p1TRVQb/ub0P84z+5U1hJ9Kvl+SBx9FQ2fJuS6JggMYRk8rUNz9vNVfb3EWpTucUrv
	 ankD79dg0gB9g==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94960131b30so303564685a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:37:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdhQC36gmG20SB1O5JpU+DWoAK2jKDXeV1AUgXFKVg+LtU1PvieKzQT/RcM0KrVvFUhpVYJ7vUYGOezV0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+16mg109VhrCc1KOEwfbEOrDF/4nw0p+QGZGs2cuQsMPqkNX48
	6EvpLFhIryM7Iv8T/qKVNai5eV0jsgBQyO/WgVtC3I2xqvCdtx/h+wgujPjH0c+FNJnRS6INFAd
	u+89OpEXK56BAroBLCJ51NRBsSe8zG+o=
X-Received: by 2002:a05:620a:258b:b0:947:832b:5527 with SMTP id
 af79cd13be357-94b00364517mr1250985085a.42.1797244635706; Mon, 14 Dec 2026
 02:37:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org> <ax_GFxmdNpSlLMyo@fedora>
In-Reply-To: <ax_GFxmdNpSlLMyo@fedora>
From: Barry Song <baohua@kernel.org>
Date: Mon, 14 Dec 2026 18:37:04 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yCKWUO3EyPHvuwbqa0SYrAWbF6MRsZDJ06dNFE6H9Tng@mail.gmail.com>
X-Gm-Features: Aa3M54rfR2fv4msLqvuyQ67TaaK0iscVJMvjRSYrQ2A-CALnJFuwEsTv06y_kik
Message-ID: <CAGsJ_4yCKWUO3EyPHvuwbqa0SYrAWbF6MRsZDJ06dNFE6H9Tng@mail.gmail.com>
Subject: Re: [PATCH v2 05/13] MAINTAINERS: remove inactive MGLRU reviewers
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:34=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> w=
rote:
>
> On 12/14/26 at 10:13am, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 651 series touched the MGLRU entry, drawing 2,7=
56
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
> > @@ -17627,8 +17627,6 @@ R:    Barry Song <baohua@kernel.org>
> >  R:   Qi Zheng <qi.zheng@linux.dev>
> >  R:   Shakeel Butt <shakeel.butt@linux.dev>
> >  R:   Axel Rasmussen <axelrasmussen@google.com>
> > -R:   Yuanchu Xie <yuanchu@google.com>
> > -R:   Wei Xu <weixugc@google.com>
>
> Yuanchu and Wei are always welcome to come back when both of them
> have free time, we can add them back.
>
> Acked-by: Baoquan He <baoquan.he@linux.dev>
>

+1

This change makes perfect sense to me, and both Yuanchu and Wei are
always welcome back.

Acked-by: Barry Song <baohua@kernel.org>
