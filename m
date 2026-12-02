Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189264;
	b=JWosoCdtSzgYb5xnkIn1nt5l8tJgctAihafikvYci47CD8HH+EENRoCsa4CWQvtv/0or
	 oCg4hJToYdy52/BvGfysXcCVgaYgoiWJChcFAxg/Hh6ipyo+Eu+bOy1vsbYGb8AFQgHd2
	 aDtq3ycO4Y4KrYznoCo02xIrHE3nvzX/gUJihpA68ZteuRwZczH5G5IAKanYsndzAWi4E
	 gEHwd1BtGTCs+RBJBDgpP8DD8vn2Ir2iQmc7WUc0AM9E8y02KAq4BylTxGDCUt10pvm64
	 zx3HxXCxzd8ZXNoNtXzbSgWk/OEd+1j/fTgd/HG0U09SnNVLj4sIjtTp9JCYy/+pujQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189264;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KutT4P++Ujhqx1TsgA+ryZwLNEEaS7L0C4P4yI5VcOA=;
	b=se6wVP6GTkbHCR+7OR/BDGG02pjtuBRPWnJpRUKF4L6gKus1mmSm2g47uFeurpFcxENA
	 QbWHCvnlg5MC66w2nPV8UgaCKobitw3uvrf/MMo6QZp4uTKD3yX7IF3oVtUtZH9NQpU0r
	 bN/L5TRyiogwAbnY5NYRno1XfytPe9ULbe5tXlYB7gzhBA8Nd5FL4dIpwafJhcvewWN9p
	 DuY5UvmSzNkUkRW3Gyng1jOlWxzBcOia1GfW8v0W6m9CGFNblLTnrk/dQqS+8QS1gf5q0
	 +0805XOQEJYXCfZJEjEal/Voaxr7ujTHGIX+ExrdNV0AOUTgSGDIfWhMcxLePuJhZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj2Nz5uq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C0D606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj2Nz5uq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3531F00933
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189263;
	bh=KutT4P++Ujhqx1TsgA+ryZwLNEEaS7L0C4P4yI5VcOA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hj2Nz5uqYtqyhjCl6SFRtaSBO27no49k7pJ/XAleVBNI8me5g3KQ/Y1LFAp+0Q0Vx
	 csmlwlgo/h7hq6AjkKpLb9+lnYbuc0ZX9e/YRHua4mM3zC04aYk0bD8g+v2Qj86G2W
	 kKeJkX9YhLPL3hClm/xnxPQ9igTZJgY2OqFkvf5YM5ptNzSKkTApp660nF9fsMP97e
	 eW1tGftNq+6YyeaXC4CrrhSNN+zHStGinyq4pTLBO3jQX91BmhKYeT/9O28w1+lt8z
	 PRAH5A19PV0cuNPfolY4VXned22Mrhns4n1IMQsCnCZHQrbEl/CNnAv5BxfSNtuIz4
	 IT4xbNNU7kcoA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso82740366b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:27:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrnmk0twRTktyBWyPr5H+Kdtoc5NSfjSWw/lZajoRawAPz9RMGQWDe4OcZ5PKptDFUs5yDqsIFYwW6z7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BvJPQTfbd/5EW1tdrCviK7C0xRnbKbMJzragupgQjiccOGoi6
	X27z1wykuApaLUtaY+hDj1nZI/iJDCUK1/5A1rxj3M7hGfCUgqPFwV3CAoG1T3KEfCFCfl7gTIT
	ozkuZ3Mnrr1k7vp4yDkeuZu10/YWVcZlCbq0T7K+DZQ==
X-Received: by 2002:a17:906:390c:b0:c51:214f:760 with SMTP id
 a640c23a62f3a-c513a9aa575mr2192932566b.33.1796189262759; Tue, 01 Dec 2026
 21:27:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com> <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
In-Reply-To: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Tue, 1 Dec 2026 21:27:31 -0800
X-Gmail-Original-Message-ID: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
X-Gm-Features: Aa3M54o1PHtnuMKGJI7okXFTLLSmQg702DnRd1Lz7o22_B6QmZyb7hf_33_8htg
Message-ID: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Baoquan He <baoquan.he@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 4:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
> Ah I see. It's logical footprint, but enforced on an allocation/used
> basis rather than mapping (i.e address space reservation, which
> existing vm.overcommit modes regulate).
>
> I think swap sizing is still the wrong interface for this. IMHO, it's
> a crude emulation, with some downsides:
>
> Say the desired logical memory limit is 4GB. We have 2GB of physical
> memory limit, so we emulate that by setting swap size to 2GB. Now say
> I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> allowed, but you'd thrash prematurely or OOM because you can only

I think you and Kairui have different requirement and assumption in mind.
You seem to want the maximum compression. (Max memory savings).
Kairui's usage case cares about the consistency serving quality by
limiting the total amount of swap (a bounded performance penalty
caused by swap). My read is that, page faults have a much higher
access latency than RAM. He is trading less memory saving for more
consistent run time behavior. The compression ratio is determined by
the workload, which lacks consistency from a job scheduling
perspective; he does not want a high compression ratio if it causes
too many page faults in the worst-case scenario, which would impact
serving performance. It is OK to OOM there, because if you have too
much swap, your worst-case performance is trashed anyway. In this case
the solution is to increase RAM not increase the swap limit.

Both requirements can be valid use cases.

> offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> 1GB of file cache does not fit in that 2GB limit. If we can just
> compressed a bit more all would be good, but this requires knowing
> apriori compression ratio to properly set this limit right.
>
> It also limits the offloading potential of the system. On a system

Yes, that is the desired behavior for him because you two have
different constraints.

> that relies on proactive guest-side reclaim to overcommit VMs, we
> could have offloaded 3GB, but instead had to stop at 2. This adds up.
>
> Unironically host-wide memsw is correct semantics here: physical
> memory usage + anon offloaded ("swap"), but irregardless of split. I
> think this calls for a new interface. If we're going to design
> interfaces, why not go for the right one?

I see different usage requirements; there is no right or wrong there.

> >
> > I really want to know more about the Android case here too, does
> > Android set a limited zram size for a similar reason?
>
> Zram just presents itself like a physical swapfile, so I don't think
> there's even an option to make it unlimited?

It is just an example, the goal is to discuss the desired behavior he
wants from the swap system. He does not want it unlimited. You do,
that is a different requirement.

Chris
