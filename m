Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321286;
	b=Gv2x5cxBF1IGM5MP9KhN3TWRYei2g0uEkmr/KymW+bXC6U4NTm1IUpeZetbsZMny5aMI
	 R4Px/ojyP/65DVeDOMaekE2hU5/c6r2T/KqI/CBKP78lhfYHBzWObY7cyavP/DuxtdhMs
	 hj1oHnL0V4gcfwVbcEgkQhFCMyosaKYH1p4rq2n3PrMhXMLMHlRq2CEEfDZXC5tRYPKcc
	 /1Pw44QP7dw3hasOKY2qoLk+Y1g7WwNtwx0mkVTw8dUFviW5Az1pCTnRpJWnmq+SwYj5n
	 iW91TUomAbFlMrqVAOzITo/biDhSmGeDGDRMeQBuFi2+PunGJKmtaRlgY1VyyF1OfRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321286;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=stlWU/p4LFuUOvj/aj5zfLfRaCYM84yGxYntHbGZapM=;
	b=UbjbyFbVli5izIuKcsJ73mauyVVCYos9NkMGsnynXKKH2UYUTL08rq1hVIHxgNWfovbn
	 y+7xSJg6IXV7jhsZ3r5v9njJo+z004pWRJLbsml7mPznsAHS18G5HyWh2OsKF5BuEpWbq
	 hvN0SLxjfpy05z2LeSWTC6RNI9Hbadw5wPVbhf/H628+uD5rMe9+az7zcSpnTN0bt7Flc
	 2eYkuMSNA0mRC3yz9cy4fSD2thT10UQ5FaCakR9Y4ERMx9z6kb04iIlnRRtVdPfGDchMt
	 YPY430r8EI4kwZ6rtDZjfK9fBd7O6X6DyCl0FmS42zjt4z8Koex0heWR4NMzwJOADsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="ALbR/fjN";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 664C7606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ALbR/fjN
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7ED061692;
	Mon, 14 Dec 2026 23:54:41 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DF1953F632;
	Mon, 14 Dec 2026 23:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797321284; bh=isWsuEZddxtpTF+fiz9l61E8nwSfzg6Mn27PeJ5X36Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ALbR/fjNkO/b1Ohbf04R6nXD24tdBLo2qkEonNONzv66xBQtftvNmGoDEnSO4jBbg
	 Va+niSNB57JPuwhXvCup5f2UckhS6MxvGeIfw1A/swXCpkBIw9qSUU5esjFDNoKb99
	 cPpQRXWw07CqZ8FuroVad/8EKgCh7p3b+ciPDp0M=
Message-ID: <57ee90dd-dab6-438f-bd88-f77643e5954d@arm.com>
Date: Tue, 15 Dec 2026 07:54:30 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 11/13] MAINTAINERS: remove inactive THP reviewers
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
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
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 10:13, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 624 series touched the THP entry, drawing 3,696
> replies.
> 
> Ryan Roberts - 7 replies.

I guess the stats don't lie... Right now I don't have much capacity for review -
I hope that changes in the future. For my entry:

Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>



> Liam R. Howlett - 10 replies.
> 
> Remove both as reviewers.
> 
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

