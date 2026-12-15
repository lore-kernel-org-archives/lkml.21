Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300407;
	b=hqpRNOt3Cz01CZFqUaAB2D3RCn7f1yyeHAJpKo5r2o3N8+dV5JtMB12uzd6v/MmSv0gd
	 hvs0x7LSUi29Ero3ygz3IZM1ccZF0sNwydgkO1wEPFmWlEfQEeabv8QrKyLa50NDIuD3n
	 WqoODTD1JuJY9T+LbUqtsv8ots5uBG1iXRT8QzbSWkrsj56SgHXbZA3SuGvbio9JmQvZG
	 NiQbv4ROsyVl1TRCkeeNLiJ9rHhDCC9Dw0GUrwOpur1Hq4l4tMgN/buhSqNNrn/Xhv0xL
	 kPVtqZdDGSX+asTyhOQfG0Og9QD3i5VLaVr/c4GevhYIuHK61V0Dn20lHfY62NeyKbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RfrNmtJDxeh4UW5cayVFrR/eITu0q/RfUhdRpAtdnis=;
	b=vNBlOfpZyPWeEB6yVnVhHQMA+YHumq/3QJhDplgva6My5TCeoY2KJwia35JCxcAxlsfc
	 VChV+8wntIGZ0z5NBjEKAu6JJ4PzoDtewReT5v7Re67qn/DRlpUEjeNNYVMVENjgNO+YH
	 i0l0x1JzW30sRfupAP0mrSgtv5tEsxwyBazXaJktfMG8IH0XeU6BcZOq/iesuc38hejE2
	 w4HqLQo1tDKbOqAiAFMMig9BYS2pkxe8BzxchO76lrCRVR+P/1zR2yCheWlk29oV9sGY5
	 Zbo9JdhIawnxD3yfhuPS1hai8E5WQT5iTuD4AM2zRBJy+KVLqYOAxzMvbVwF6exyFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rOig06eQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B69606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rOig06eQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11CBC1F01564;
	Tue, 15 Dec 2026 02:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797300406;
	bh=RfrNmtJDxeh4UW5cayVFrR/eITu0q/RfUhdRpAtdnis=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=rOig06eQ3C/QuI0zQLxXcvvILdQqhu/N8OcZ3g9+cQpXeyPCBIY3gaNnoWRV7Pozj
	 hTDZFqGRz2oKIe6QLgkorSPKZk6yYd1Vu6KFIpRHjGPYsaTq+jZGVT9kagd95pG7kT
	 12AcR3RY1U092bG+NJ32YNLO/ryFupeb7RSqDBjk=
Date: Mon, 14 Dec 2026 18:06:44 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, Pasha Tatashin
 <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>, David Hildenbrand <david@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin
 <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song
 <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng
 <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu
 <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost
 <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul
 Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li
 <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham
 <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance
 Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl
 Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo
 <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed
 <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan
 <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn
 <jannh@google.com>, Rik van Riel <riel@surriel.com>, Jason Gunthorpe
 <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Roman
 Gushchin <roman@kernel.org>
Subject: Re: [PATCH v2 00/13] MAINTAINERS: remove inactive mm maintainers
 and reviewers
Message-Id: <20261214180644.183395f2b5f1bcaac5356e83@linux-foundation.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 10:13:08 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.
> 
> This series removes maintainers and reviewers from mm entries in which they
> have not been active over the past year.
> 
> Activity is measured as replies on linux-mm to other people's patches which
> touch the files listed in each entry, excluding replies to one's own work.
> 
> Everybody removed accounted for less than 0.5% of those replies, and only
> entries which saw at least 100 series were considered.
> 
> The misc section was excluded, as this is a catch-all for stuff that
> doesn't fit elsewhere.
> 
> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
> 
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries reflect those who are actively
> engaged in the community.

Thanks, I queued this for the upcoming merge window.


