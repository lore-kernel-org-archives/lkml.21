Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262360;
	b=RAEPFPExmmGDXsQiWv1YhL/72CSBIEz2kPEY75ZJIgnUxGebpXSL6YlsmWsirUw+cwp6
	 6xOmmQ0Zibv5rBq0tX79ZZEVLqXBzQIjBZH/MzVJIZDdSQvsEEy4tw2HUR6SE4r2urdRo
	 v5TQtzd44e2DT4T3D7UZpBcbYt+ViGh375gPdUMlO+m9LuZvlx1fmKKFcUltRdiW3ATb6
	 2kii5t8FmHUWryMLtSPJpJOh30LfpPNGJPKszns6BVfuFV6U7vVC1Ox5hQqmqoof15ugK
	 Lr/so4Hj32q2C1Pn34RlplRWdaVGkqQU0L00SMsds4NuTfJr13VO+9ZES2RimSaf/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262360;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=bCZ5e4BZF84ZJjGFmGBW0QqJ7dN1PDNM7sQ0zEPtzOI=;
	b=F4NcoqduNGab4M7ClChqLBWKleqjXOwCBgYGk6R7OplV7hpUqqbCQ4W2jyAMEBI9BgUa
	 SjdaIfTcc7GsxGbFQ6h95E219ou/KJwVLCI0Duq6cfic9liq4NHCWxdKezBFKmjdKCmkm
	 gftKYpyv1OO1NxTrRFsIaq483V6spc+hc4kxuAgiWI6TJelCmKsBtNRfBfq+uinWwofmQ
	 BrAXBizNDVIyLz9gJCf/tEQXrDJW/CNVfBYPGr4qnJb2RyQbsHr/ZCaZXYyV2vBKysuj9
	 nkXzBWv0VhAimjBXgUBTG3AUouMUwMcUa1B10QYg+5PvPuYVIVgdDHAjTP3Gb5HEgCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dgRF6gBJ;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD37606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD37606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dgRF6gBJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=bCZ5e4BZF84ZJjGFmGBW0QqJ7dN1PDNM7sQ0zEPtzOI=; b=dgRF6gBJJ8CXWNfGLt77QIgOK/
	yuoWqaltV3aJJHsZcurE3mqCwGpx48H4VDpfsJlPI+F/D581gdTyMZtA3RWbjWmSytRkisdxe87qe
	fpLC9qjvp9rYCPEDVP1Jzs1tX3yfbZtIlMZ6VX/zuTl9QbhzWDUo3anAdICoVSkv2L92oxcIZ3KcB
	HewrDyCemIvJ5oeESWFDkmKKnU7A6dzqx7I/1NAO+eUpOliHg5uuYz3bkaKcU6qYkTUja3ULGtr4R
	0b3YPKBHHazfpmZjVHvFgQFYywSZX6UcNXM4/TW0842COAYHBxKKQ4kMSif2C/9qkaqfdBU8vJSFu
	KTG6HyqA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82K-000000084E6-01y1;
	Mon, 14 Dec 2026 15:32:24 +0000
Date: Mon, 14 Dec 2026 10:32:18 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/13] MAINTAINERS: remove inactive THP reviewers
Message-ID: <af5uyxglt6ls3fmo5avl3apnlvjujkv3bto552x774euy27bv3@sfftc7bhglsb>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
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
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>

On 26/12/14 10:13AM, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 624 series touched the THP entry, drawing 3,696
> replies.
> 
> Ryan Roberts - 7 replies.
> Liam R. Howlett - 10 replies.
> 
> Remove both as reviewers.
> 

THP has a lot going on.  I'm still following along and periodically
attending the meetings on the (many) plans, but there are plenty of
reviewers listed and actively working on parts of this that can provide
insight.

For my entry:
Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

> Acked-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2a4c25b31a9c..9a0fedd51f5f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17894,9 +17894,7 @@ MEMORY MANAGEMENT - THP (TRANSPARENT HUGE PAGE)
>  M:	David Hildenbrand <david@kernel.org>
>  M:	Zi Yan <ziy@nvidia.com>
>  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
> -R:	Liam R. Howlett <liam@infradead.org>
>  R:	Nico Pache <nico.pache@linux.dev>
> -R:	Ryan Roberts <ryan.roberts@arm.com>
>  R:	Dev Jain <dev.jain@arm.com>
>  R:	Barry Song <baohua@kernel.org>
>  R:	Lance Yang <lance.yang@linux.dev>
> 
> -- 
> 2.56.1
> 
