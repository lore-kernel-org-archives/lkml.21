Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337945;
	b=J1zaqhOdbWv1dkgIW1mjS40hYMgY5LLOjDjPKzcojBHo/M18heKkk3i269YylKOf0pgD
	 axX/NMNZtpG03KUYdWw4Bj6PloZHCM1lCGRkFheyiGtxb+0xmF4ZKIPJ8LvJEV1+i/IJq
	 VBDQuXcdphDPk/u/OdiBl/3dwQ0vhZnEHghKMqgqAXAdryI7h/ODSB9knJ//aKMyTEZF+
	 F6Xv+YrfXKmlDT3838Lbsqs+2pJuf6oNzazJi8CHOfFQHMdHO3tzJb2mwu96a8bDtDqUx
	 Kf/pvVP00DdNbJJFwgI4QCRQKu61s47YvVDGE59U9RTb0BIrnXeAQaHGhOXi+K2058g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337945;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MUUvM2hJLXH50gRTtDh4pLAjSCC2vHOhZxYOylfRrY0=;
	b=zGIhYkeQ/uzi7YCr19lewAp6PgsGui2S6QVE6zUDD94Bq81hMrufn9g/poriLucolT9G
	 o6GPce73TkPz3bfvRMJQ2iSGp8oaqMdxFV5wsFD0s1WKz8pNeRnusmatzH7BxZSqDhoWN
	 dpPXmJpIFTE23EpBbrol3sKW7sqs6684DTNmglOAyab+tfc3IinickocF961BybnJx9Mv
	 mzlnb+WXZ3DH34r5n2H6AEUuTbOupCmlnq5atN8SG311bKJQIZ7w/1TdcjyeIOLq6cF6j
	 pVNNgua0y9w5sxTFOcYPHLrIcitxQ9ieLenR1GrlksPw5gRlWjntUfuCR19JUYRu/bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJm10x3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2709E606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJm10x3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0DF1F00A0B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796337944;
	bh=MUUvM2hJLXH50gRTtDh4pLAjSCC2vHOhZxYOylfRrY0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cJm10x3hzIwgz1IYNlnX9aXEVdabgZVO9c/0Y8QGDlX0ebePRRSe6Rr0WadyaxlPx
	 PxclhbxFo4AsjjR9blwtTyUimE9TG16oSu3Ec1KiUhgT2UpkBofSfwUCmyIXifmZa9
	 giLY0mM55i8NzDfv0PJUb9VPRYIKCttbMiGI2M+L8z5dvUV5E1gGOOSPyUqNzPkMMk
	 IOntT4l1g/y16NdSE4ctJ0Yodl95U6ZOKFfXw7ywXWKhLkZs2yjUd3gMSwduXjBcUc
	 P4d/bPqMLb18gvqhTqSPdR6iuKvuy8nZtN4256HFyxW3Mh4ukPGC+wiRF2aDmcrAlH
	 6hkT2s/qyq5ww==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f20c3aaa5so20438685a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:45:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGbkFcUaRlJ8FchT9yU9WAvuaC0705sQK+1j55ZbyPIH2Hed9k4M5Dd/wckX1ell0GOglQintM1uA/E60Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rveAybDQUQsgH0Ex4S3DVcemdhYJDDcIhBuz+/yPIoOApDG7H
	+BjETK5ASv7M1tAnAhZqmWwNj7jfUsoJ7Kz5pqqkfvy4E4U8dTlCiKfXup3VQ2UYOAWmYgi/GK8
	0N7bC1iXryNxouORCnSOTy39JAf1fxQs=
X-Received: by 2002:a05:620a:710d:b0:947:b201:fadb with SMTP id
 af79cd13be357-94a8279bbc2mr27723185a.29.1796337943977; Thu, 03 Dec 2026
 14:45:43 -0800 (PST)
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
 <20261201-cleanup-inactive-mm-maintainers-v1-7-a20c7610600e@kernel.org> <CACePvbXOHAfOwj6S2mgbkYXXoqcSi0-k5DFr7pRff_8phj+66g@mail.gmail.com>
In-Reply-To: <CACePvbXOHAfOwj6S2mgbkYXXoqcSi0-k5DFr7pRff_8phj+66g@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 06:45:31 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xL=jYVV2XBTW1kzRK7yRD9bph-N_6DVd7b88ngX3EuNw@mail.gmail.com>
X-Gm-Features: Aa3M54q3FnU26PKItDthGy-0wXsEtgIp8GyqcKFL1JOr5MeLSF1rLTBltXJojb4
Message-ID: <CAGsJ_4xL=jYVV2XBTW1kzRK7yRD9bph-N_6DVd7b88ngX3EuNw@mail.gmail.com>
Subject: Re: [PATCH 07/17] MAINTAINERS: remove inactive swap reviewer
To: Chris Li <chrisl@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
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

On Wed, Dec 2, 2026 at 12:36=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Tue, Dec 1, 2026 at 11:01=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel=
.org> wrote:
> >
> > Over the past 12 months 354 series touched the swap entry, drawing 1,56=
8
> > replies.
> >
> > Kemeng Shi - no replies.
> >
> > Remove them as a reviewer.
> >
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> Thanks for the clean up. I emailed Kemeng a while back regarding the
> reviewer status and got no reply either.

It looks like Kemeng's email address is no longer reachable?

>
> Acked-by: Chris Li <chrisl@kernel.org>

+1. Since we haven't been able to reach Kemeng, I think it makes
sense to remove him for now. We can always add him back when he
becomes active again.

Acked-by: Barry Song <baohua@kernel.org>
