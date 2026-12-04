Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374184;
	b=gD9deM9/iF8W+0rioz6sxbCQ2+j4MxFlScVfyJtkECGSBzYY+juzJe0wHgkWZInwkSd6
	 SI9DCk5k9nzkDX2B2WTjgAXzgvJHdNfvcqJFZcb7PI1ES16RkJB1cXYwl/Flgv5/E/OIR
	 8zjvWQRBydDv8RnwM2okP1ejxSx26/S+nQdhpYPggA2NsdZasWx51EWbTCnXLyLAaiWp4
	 E4jpBsnIHgrjQwpZg8afh3id2rqobN/930ivWo/rS8eFHFlUzuW/pHtOtgU2D/54+Tgrn
	 1WvRgoVDWVA1u4h17QMF9ixi8CRv/5I3AOI22P4jQNnQLoMoT0xcInDgrhaFiRmijaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374184;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0OCG0K9RmJ4+FufADHfDTkdJPpz6OYsNflm6AHzzFG0=;
	b=R7nX6jXEXmqyWF31o7uPEhnvKThe3Tbc4iVqy3Y3KkE1qrxZZ5aLK3NlCCntYDXlhinv
	 hUZ/IB/s3T7NuTMLKoVJqhAAxeUL2GJvMJ9gB9HpeeQA011GBM1PPnoWPPa/nAVERBOAo
	 yarojEk+ceUotSMVgXlbIPSsAt1ELDaF6GQ1g93JVgctUFDHJFy0ek8rs95hv8G7/mSNk
	 Ej7z5oFThxfbv7kJdCIGrA4nJy9F21Xpcp9vJsx/RqfDo+z8k8ywAwCk7+3SwjLuX0sGe
	 Zw4o5lNnLLKR/20C+En9v8FWTCWT4CgjCd83RniFmLtk6xtKR6hsT5ouwYh/MF9DcGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONACJ7fR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C6B606A681
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONACJ7fR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 554561F000CE;
	Fri,  4 Dec 2026 08:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796374183;
	bh=0OCG0K9RmJ4+FufADHfDTkdJPpz6OYsNflm6AHzzFG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ONACJ7fRNCcVRt6RHt0dFF0/D8LvQDE6J1o4ifQOYEuipheWZfx49CwJ2QxX722Ea
	 tQ8tdntje1GNbxh/26S8jS1uN2T2gAw3bPNyD1t1uJx/qbcuBn85G2/4m0o8UzoF09
	 St8EgofzHUl7iYCwvwr/nJMFNIl5WvIfqtZjnkjrBS4OUpogtkTaHkrJx5O2bQ+9mc
	 l5t4m4hnPaPyDqv7J2e0ZE4gZPXMHimYEApyvb5B8pOl9Oy8BTVdfSeqIihKUm2QdS
	 NEVTj+6zxjdnR/AiN2DStn/ODSSzo3QjEBDUOvTRbaRKT5SMxrpE11/DozVlWavbvO
	 wZ8gojAd5vx3A==
Date: Fri, 4 Dec 2026 08:49:28 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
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
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <axJ5lJlSCwUwAWDi@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <blgm6hhcnvsaiim7e2jhbafeinftgbc5i4wi56cjfrkssfglhv@fiwze3d4p7rm>
 <2c8b1e97-8b22-458a-a84b-2e7e012bac03@kernel.org>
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
In-Reply-To: <2c8b1e97-8b22-458a-a84b-2e7e012bac03@kernel.org>

Thanks David,

I agree with everything you say here.

The intent was solely to serve the community by ensuring MAINTAINERS
correctly reflects those who have the bandwidth available to act as
reviewers and maintainers (with the latter being a far more significant
commitment than the former).

Liam - I apologise for any upset caused, absolutely the opposite of my
intent, I have enormous respect for your technical opinion and consider you
one of the smartest people I work with in the community.

And in general this change was intended to simply be a statistical
exercise, with no judgement on anybody removed.

--
Cheers, Lorenzo
