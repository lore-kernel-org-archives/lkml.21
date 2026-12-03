Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315030;
	b=mXfxe6XYCOopv9JFsSiAttvyQfj6QZeUOFJwGuhkKT1Xy8GPz3gm34qEzMslK0BTldZV
	 B/M0iHDYZxTAqa7nW3VhuaSWaSevYcfO1qnnaH/70d4B+OoY+2Bx2xNplbE7r2bOhYeR3
	 Per83tt8VafRduhGoa0DXuV8+q9zV32wi5/69gLF0Lgh1PRbb37fE/MAr6JEBR8lmcqGD
	 0w1kQ507j1V477gjrzjH1qzdPk5kgLvfzTLbqjhgyOQBjMsv09q6xbprru9oEmdfMvDAG
	 ojln0Mq2DPfMVsVt+EmHf+OiEMp03dtWcO1XcHBV6OgAZTM2u72EQ6/4nKbDggJY5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315030;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OkrWw6AMs9XC9E6WxV5eoEFUbAKJWmysD3xKKMqx720=;
	b=QwJh20FJWhQ2jN4NfLH97m44ayWUuwgYX2sbp70d+VCPuhfR/BxY90evoEo23wWf5Smd
	 rZ/h7Y5qd3fqEKSYXR81wqVU0ba//sZ9h7O38YOjX1zC+DDxlRAyD12888P15hUxn7zlx
	 yYV4u4vLoqggX7MMoIf27koDHAqQm7nqCnhFU5D1jeR2GellVbM0ktg+fPPiPTOFodooM
	 VbezID7lv3YygLBFmLjK0s+nToxOfH6460Eqdv2qgiUG1lPAmj02pCtFALgv+1DIH5hWK
	 KHXpl7syVHSpT6Qrr/lYAaVK26HNjiEgocMv7spbwJaZMrERKZL7t2lxGtk+0AzGj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHAs+ZnJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782EC606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHAs+ZnJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 065851F0092A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315030;
	bh=OkrWw6AMs9XC9E6WxV5eoEFUbAKJWmysD3xKKMqx720=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZHAs+ZnJNLJ892AE/fOv9GxZRxXhO/CtSiUDViO0/C+ej69UAlFgv4L1DAG/8n+vJ
	 ziU7Wtb8Ya/95OZCnKCvoBkHbboz+ku11AM0dOU3OvC0RJrGKXu303B2ud1GridsOY
	 ChEW+1lh9eU0Uw8TvCzV2eEBXH6I4mh8FnQcSphYu4e9DrkaSEz+s+bpnExqmY4agh
	 iFjpIFTZvr7S79Z7376A9x9p6QbTKf1yAIINF6s06K7F2aNdsabwPns0rb7ZH7YKDv
	 mlngMhMVMDmjZ6nD3XH+ycWqe6Q8lC1Q4rrhmDPsgHeN4O+kOFIeOL0Ao/X0NtGMtO
	 8NW1pC+JEndrg==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so7146266b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:23:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFh/ViXk0IdgLlwPnLcdXfdSd+52iAloZf113xKBXJEHpjoi7ondY1wwVNIG3Xj0HDn9P6aBlxBtXBsbdw=@vger.kernel.org
X-Gm-Message-State: APuU4Z91gjKMcFg0lrzwxud0x2eGb+nHFQa+5xnAzxxD+FRFeiz8zYxT
	AhLnXdLz0ESk/QAlqBkRWCRsd1Ungyx0bqW+mJEC9zfuc+pnNysx1eTwuyclvrHR4tNrNGE7ypm
	idRUMg36C1duGx1lrsag7IqftxTYkks8=
X-Received: by 2002:a17:907:d0c:b0:c51:a221:b0de with SMTP id
 a640c23a62f3a-c51a221b18dmr2433585566b.44.1796315028926; Thu, 03 Dec 2026
 08:23:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com> <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
In-Reply-To: <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 08:23:35 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com>
X-Gm-Features: Aa3M54qZ3Mm33f5aAo2JoBKbO3bmwScUrKEbb0uceRr8e_YSfZ-yG7pdiO68H3I
Message-ID: <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Chris Li <chrisl@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:51=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org> wr=
ote:
> > I think we still need to go through the swapcache to synchronize
> > incoming page faults on the writeback page, otherwise we could end up
> > with 2 copies of the page, right?
>
> The incoming page fault is still using the current swap cache part. So
> two page faults are fine there.  The write back is using a different
> folio not insert into the swap cache.  However the folio being written
> back is not visible to the process so that is fine. The page fault
> data will load from the zswap entry into the swap cache.

What happens if they race?

- Zswap starts writeback, allocates a folio *not* in the swap cache
and swaps in into it. Assuming writeback won't delete the entry from
the xarray or free it as it does today.
- A page fault happens on the same page, now the page fault allocates
a new folio in the swap cache, and decompresses the compressed page
again into it.

Now we have two copies of the page in memory at the same time.
Userspace mappings point at one and zswap writeback is swapping out
another. You can't have two folios pointing at the same swap slot, at
least not without a lot of special casing, or having the writeback
folio just written out directly to the swapfile without getting the
slot first. The data can also get out of sync if the mapped folio is
written to before the writeback folio is written out.

Overall, I think it opens a large can of worms if we do not go through
the swap cache. A lot of things can break.
