Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244455;
	b=NFMOAvgu1yFagj92PSDhNzefsoQu9N++ItS1DbMqGNNFiUbxPNgSVyDPgm5nI2HNiNKn
	 ZIER4/U+j9eIMy1DDSk7N6MzosMps8fjWTcXxH9i+qWU12TmOyuJDRy3f7VzlNYBjQbkd
	 Sfz5nV9l+RORzC5ofJ1oSEUJdhXjesRiWmBRm+B5+aEOK2lBgrvo+gs8x1+91WAWlX1Iq
	 mySDzT/Vz5iWHIT9RQdFn2lU9ZQF2tM12LpKNn4cjdyd0/duenIIuc5ylY45FG6y2CJ49
	 9faTChrvu3EN+OlGNXBzH83I/gMsnInx8V8EJPFFWKukj+eWM7WTymTA6YbTyew2Ytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244455;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m103Yn1zibQp8wwX5tp32nFLiBrsGwhkyI54EaI9Uzk=;
	b=XjUhPAIBAbvruDJNvlvlYjiQ/1crylmOguiuz9O0j44S8yp7oOR1q2qMURdtNYBv+WDq
	 AgMxScdOB7kT3LV7Pbzp/fqTL4oDlh9rE44fzmx7cjYst8carJNevW7VhvH4NkFU0W/ay
	 UBm8PxEBoQR6lXgLLR3XmCMHSsJyvliOVjaI/gWaLdfPDVzuwTddRoGDY5DPrLNtax2KB
	 A/XNImmgpRyk+PTZBcEE1fSw920S7baChj5/6txFVCDwCKSqNQQBkofpQADNiPt1YTEB0
	 djnCEJnlkUlmanD0n92qSiH3444m4uBGmTtN9vCvOM6UGmjK6aOwUGM1fD7hyLnDP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N7xb0bWV;
	arc=none smtp.remote-ip=91.218.175.164
Received: from mta0.migadu.com (out-164.mta0.migadu.com [91.218.175.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD3606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N7xb0bWV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8w5mjwfaWsEVUJobJq27QaX+ztEcn91mhu2w7uXq584=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244452; v=1; x=1797849252;
 b=N7xb0bWVKGjAMaw2jGtd84XQwinTA5QZdZDW3TD9HDbm2BzPnXHp6UCAsjk06DJSnKCsRYua
 rfkexcASSjRmQTbUtOugBeYj0wz4Dtcs8rj5mh7TElW72VtVsmgaTLeIKabJNMI+VaEOBtF1o0U
 cKwrgmiaZ4ueL4yWVhGvjxUA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 6c5d5283cae7ae19;
	Mon, 14 Dec 2026 10:34:06 +0000
X-Mizu-Trace-ID: 6c5d5283cae7ae19
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 18:33:59 +0800
From: Baoquan He <baoquan.he@linux.dev>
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
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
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
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/13] MAINTAINERS: remove inactive MGLRU reviewers
Message-ID: <ax_GFxmdNpSlLMyo@fedora>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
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
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>

On 12/14/26 at 10:13am, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
> replies.
> 
> Wei Xu - no replies.
> Yuanchu Xie - 6 replies.
> 
> Remove both as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 354239a012e7..022648fadf97 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17627,8 +17627,6 @@ R:	Barry Song <baohua@kernel.org>
>  R:	Qi Zheng <qi.zheng@linux.dev>
>  R:	Shakeel Butt <shakeel.butt@linux.dev>
>  R:	Axel Rasmussen <axelrasmussen@google.com>
> -R:	Yuanchu Xie <yuanchu@google.com>
> -R:	Wei Xu <weixugc@google.com>

Yuanchu and Wei are always welcome to come back when both of them
have free time, we can add them back.

Acked-by: Baoquan He <baoquan.he@linux.dev>


>  R:	Baoquan He <baoquan.he@linux.dev>
>  R:	Baolin Wang <baolin.wang@linux.alibaba.com>
>  L:	linux-mm@kvack.org
> 
> -- 
> 2.56.1
> 
