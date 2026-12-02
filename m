Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186194;
	b=yE3mfT4pMaIgwdkwcZDfHDlpXmlVHP9OYFExnRWjMn1AIf9vxRivNG2ciVT1uspjOpx5
	 7OkNIfXVizvzWtA3paZhNq1/mMroZPhxY0ERAxos1MxghD5kah+va87OIclclYRayPt56
	 Z3+Lg1n38iYk1lLXdowWsUWvT8KpXqLtmOjnTHFS01sx4C/dPik52pItUjXasuF7WNAd3
	 MFIpJFeDqIxSremG+sQ5ndngXXzTgnUKf5X79JMb0jZTyENjjy5TXTHz15dhI94JNZpVU
	 4ngwiRamzgsQjWFK2Hlb+y+WIByJPy8jLHB7CRkD9XSjzg5xjBk3VB+74Ou2Rg33Yow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186194;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2SXosgUrMYD5eZ34P5QX8QTLoXSe+GXoJ7tLW+thnDw=;
	b=CTp2MMuep7kfxE7+jHmp/LiXhxN6xrYOf25sa4JfeRUPk1cy2y17qaJzrZe/gklhFzRb
	 LEdMKXyniuwsRJjg6ipCfHYceFDxI4Fiuioe92XnD1EzZGCBqcqXG/2FxYtz0sOAHcU3X
	 EC0yFUxhBgRYtQJIY6Xl/H5/opC28bKemMclTosM/MleMNg62rRre5+NRUgj2EMhmurbA
	 m7dDYeiGR+4a/rH6/Fa5tiVO0Nvj8K8FVc5T4NFT2zb6vFyCEIQs7vboWKHV1OZrovxBz
	 JruJIRCFEAoQBIPOyph+Eo+9xbBkruOG/j/SvroKwVmqLu2YIIs8ifXQe3PoyEVdlFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvJv3xDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48147606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvJv3xDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77491F0089C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186193;
	bh=2SXosgUrMYD5eZ34P5QX8QTLoXSe+GXoJ7tLW+thnDw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JvJv3xDbUOllFCALYqqA2PYfrYELyIYcI3dKFgWzR9yUTXeEehFvZJZm7K4m8XH+e
	 0qAUdcP9QSCyFm9oOWRlRzrKyvX6S1Bo2HHv9e0QkRLDPQL5yVvRDvx9AUcpbRu7Jj
	 Z+OrrM7Bxodzw/EpHADdwtuQd2LmYraE6m9uOajgwlVK8Q+urYBA06H/9T720B1c9E
	 ZQ9ARj5LLlYVIGtDp2TNneNl/h80rDw83vYlmHUOrM3S+90jNZXfzJP0pqGVrhDCg4
	 rhQRpdqBN5Lx8OsBjn63SR69kP3KZWWe+1Cy6QaKh7JIbftcgwRWvkbnIPN3jdu7jM
	 P74Q4LFTSzT9g==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2236380266b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:36:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF4xytkIF0HpjRFqHQ5mff4oMCDZxKAMJP17lG9CH+erxZgKpY0YJetdCAEza1G+NXH/LoCW8oqfCltbXs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H12teXxU4KZeKoO6XBO2nOU5W9Rb9DjBh6IGWgdt5zqkN4iuU
	f/cKChce/m+rkMdCv8Go04vKLqmjkKki1zMKhehzOA1lM3YmnoWqYioD0pm2BvofKWU9v5y8e5k
	tpc7j7aavs+XiTaaHXZp3rWmHPKgxGvX43ML7eXwctQ==
X-Received: by 2002:a17:907:1c93:b0:c51:9d9c:c720 with SMTP id
 a640c23a62f3a-c519d9cc960mr2043727266b.13.1796186192490; Tue, 01 Dec 2026
 20:36:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-7-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-7-a20c7610600e@kernel.org>
From: Chris Li <chrisl@kernel.org>
Date: Tue, 1 Dec 2026 20:36:20 -0800
X-Gmail-Original-Message-ID: <CACePvbXOHAfOwj6S2mgbkYXXoqcSi0-k5DFr7pRff_8phj+66g@mail.gmail.com>
X-Gm-Features: Aa3M54oWPM4D2MjhGDhHH46qhnvVGoj32Tc-hlpdQ68zzbP1I4-lxtzAl78zuEM
Message-ID: <CACePvbXOHAfOwj6S2mgbkYXXoqcSi0-k5DFr7pRff_8phj+66g@mail.gmail.com>
Subject: Re: [PATCH 07/17] MAINTAINERS: remove inactive swap reviewer
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
	Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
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

On Tue, Dec 1, 2026 at 11:01=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Over the past 12 months 354 series touched the swap entry, drawing 1,568
> replies.
>
> Kemeng Shi - no replies.
>
> Remove them as a reviewer.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks for the clean up. I emailed Kemeng a while back regarding the
reviewer status and got no reply either.

Acked-by: Chris Li <chrisl@kernel.org>

Chris

> ---
>  MAINTAINERS | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f18bc3cf07e7..09c169c86b72 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17874,7 +17874,6 @@ MEMORY MANAGEMENT - SWAP
>  M:     Andrew Morton <akpm@linux-foundation.org>
>  M:     Chris Li <chrisl@kernel.org>
>  M:     Kairui Song <kasong@tencent.com>
> -R:     Kemeng Shi <shikemeng@huaweicloud.com>
>  R:     Nhat Pham <nphamcs@gmail.com>
>  R:     Baoquan He <baoquan.he@linux.dev>
>  R:     Barry Song <baohua@kernel.org>
>
> --
> 2.56.1
>
>
