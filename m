Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320227;
	b=JGXBu66aI6RuHxHxCl2fA811BguI+cggkYa0k9OldC9WuvUjVQg+86lDH6DpvtFX4QFP
	 u4HWevbJ29kB1nkehWna60bmRhnrhuV5DZitdr7YhuOYN93sBVvZCfQdv/SNM9mHCUthD
	 6jksR9V7Ki7qvem+91ceA7ZgR9DSjVU6NgHuL2fh34yIbdtgnufmFC5fVb07RQjHEYcQi
	 HF45H7qXZORH263eCmqdtEF+5I1UJwCxTr3bwn/zgZZy3PrxDq9uTvvxv57yBgrprV5Ke
	 iQg4PTwojoee9P45RAUWd5590ImMI0f0hwZSbfmOVvh1ZWUWrXWN+KC05GyLSH7qL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320227;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=EeZisldwhYoss0+PggeVAVy+Zdebhcd4OhROxHYb8CE=;
	b=Z5q1TutqYMdsVrcff45AIkfaOT+nDN94YEVa8YttlfIUC0+U5qwHPqoxA6LLg65isqJG
	 oa0ru7U7h3Zw53jn9xciIdIGiz4OvIb2Ckha0SaKBNlwP6WxlQwhy94OJvQGLfeIQdZqp
	 1QKfENIyENuJ3Peei0sfbct8Aw7DsluAoErOyroiN7NjYca/DjNnpsObfu1yGksuuHYff
	 coIA5DrXBYGNJZuE1JbvmgE1WGs9UazaBYRv9e/mq/BssXwuKn5kW/OpDohi/L8n7DI1X
	 s1esSxBjg1/tLCpJH1cAx0miCKe7uoARyF87mrRfIJspHa2D06Bn3KebP3SpnBt7+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rKuWu6qr;
	arc=none smtp.remote-ip=95.215.58.64
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE76F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE76F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rKuWu6qr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EeZisldwhYoss0+PggeVAVy+Zdebhcd4OhROxHYb8CE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797320224; v=1; x=1797925024;
 b=rKuWu6qr1LS7ZE9UrKqmNxeLoEiZ8/BMpK18or6BuAhBVHlhUqGR+uZvrWCZ2KR+oYZNuswk
 7sfEmcV/QYEUcdJWipKGyiLlc072hsBeDyKf+2SwY2IDubVpAr+SDurp53JJRcIscEg8aHO+ain
 kzQSRFIMXfY/EK8jSYCtyMyM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b486e5f1a46399d5;
	Tue, 15 Dec 2026 07:37:03 +0000
X-Mizu-Trace-ID: b486e5f1a46399d5
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
From: Chengming Zhou <chengming.zhou@linux.dev>
In-Reply-To: <ayAS-KtHz67wcL-3@gremlin>
Date: Tue, 15 Dec 2026 15:36:37 +0800
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>,
 David Hildenbrand <david@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>,
 Xu Xin <xu.xin@linux.dev>,
 Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>,
 David Rientjes <rientjes@google.com>,
 Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Chris Li <chrisl@kernel.org>,
 Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
 Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>,
 Yosry Ahmed <yosry@kernel.org>,
 Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <7C282A0F-7BD3-48E8-B166-8554BFAE7FC7@linux.dev>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org> <ayAS-KtHz67wcL-3@gremlin>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: Apple Mail (2.3901.100.1.1.12)

> On Dec 15, 2026, at 00:07, Lorenzo Stoakes (ARM) <ljs@kernel.org> =
wrote:
>=20
> On Mon, Dec 14, 2026 at 09:53:35AM -0500, Johannes Weiner wrote:
>> On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) =
wrote:
>>> Over the past 12 months 189 series touched the zswap entry, drawing =
893
>>> replies.
>>>=20
>>> Chengming Zhou - 2 replies.
>>>=20
>>> Remove them as a reviewer.
>>>=20
>>> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>>=20
>> Chengming is very good. My understanding is that this is to prevent
>> the situation where people send patches that go unanswered. Since =
that
>> is no risk here, I would prefer to keep him on for a bit longer.
>=20
> To be clear, none of this is a judgement on people's suitability, it's =
purely
> about reflecting available bandwidth.
>=20
> And while it is about ensuring MAINTAINERS is up to date, I think it's =
only fair
> to set expectations equally for everybody.
>=20
> Obviously though, as mentioned in the v1 thread, this is all open to =
discussion
> in the community :)
>=20
> Chengming - do you feel you're likely to have more bandwidth for zswap =
moving
> forwards? Do you feel this patch makes sense?

Hi all,

Thanks for the cleanup. I agree with removing my zswap reviewer entry =
from MAINTAINERS.

My work has shifted to other priorities, and I no longer have the time =
to review zswap patches.
I=E2=80=99m so sorry I haven=E2=80=99t kept up with the mailing list for =
so long and didn=E2=80=99t let you know sooner.

Thanks to everyone in the zswap community for your support. I=E2=80=99ve =
really enjoyed working with you.

Best,
Chengming Zhou=
