Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797850170;
	b=yo1jS7TVwdUxl/ff6PI3N1Bz4D4YsaF+++cZOJGw4wyOM0JyIeyvI0dfpBELU7oczp4S
	 npuLoJvHOUwdLxmBxGvQ42JOg66Jmv9nXo3+cI6wNJ5Ar33KusF8BFP9m0FZAQxknvbMO
	 jjUPyhfic5SZux8NP1TOtml6D/PyyUvYc5OcCJZmFsKebVENYOoVMPwzyKdy/YSGZQehj
	 eiMELkYA8dVSAjXPZzlJOcl8xxnL0hSRFry1YZjACRIHL2/rjhgvSwl3FutXPlJT4v8ij
	 azcu8Z9dqwjmiHme9WF9Fppc55y0JfchbmPQkjohfojJ2VrKYKfq3Y5LbObkLrTHBAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
	b=lzo7V7s7zJ7f5RtfSOElbugPS9Cm77KOVp+qfNy/EmoVb6+Pd3Ypy5ZYSz0Id2JCTYt9
	 Ia3B7svRNpG3ASO+f+2X/bG64wTZZnuxiTNSM6PHGQnMzI9iZOa5Zf0GJu3ab+M8uw92c
	 4pu4tpvkIaP5BG4tbnholEAVbo6yfT9WrTb+wYSCIndEiklXO1vsLTcLQdsw50GQkO3VF
	 qjoIOhqGkD5Ns8aimuuD5IkwUedggdThpWNeqg5sM0FALCNi5Cvbbxp5WnEPDlRpEdWbF
	 6MpKryk2bHmnGCDvmw8L+S84isxSmghhwEWItFTZV/LFIYD+ZqTJJnMLCWPflFkyVJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl9ib2sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894FE606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl9ib2sj
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-990703f817fso2196519241.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797850169; cv=none;
        d=google.com; s=arc-20260327;
        b=s4ZznxUpOcCKUCTmhK9FyFNhkcagaBrf3RwpZTEyUG2lPQ59YkeJKrbnK3kNrpPD3h
         rMSHYHL01iG1UIIvYTkm96DlWZ9+bskXJpvN6CeUoKs11/h42jxluj0ghODon7BuNiQH
         NFT3eUqjtZ9YmB2XZQ0sNcWSXzM23oNSPg2FBtP4Q+tZS52WRNfUJ4fDjWVMQri0TXZa
         TNQ3am7Oz/6meFPDZ/SUSBc/zY0IwLptMD/pWwjVRsAzClGCtgUEzrYnsCb7qJ/wy0D3
         Bt5mDAggQ3brGcuDrb24hHrdx900JKDEaAvjCvXrFg5fgPEmgLUW+hG1CYH9ad9HYE4B
         JULQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        fh=/q3hfTpqVpKxSWYJXErf0UwRTcwOES/+uQCsLzku9vk=;
        b=LyUI89q9opbMWRNqd6ykA+4a4Z0hVP8Sv0tARn7J1y4YqXD8tcWDGrnSoI+vgcIlze
         MCjMpFCqEFojoEKUC/gToEITuzuw0uK4Rna6fJHZuu4N6o1VrZp+v4xPpnAIoZrx7IT8
         AP35omkDuh9lTSeJQ/bo3mbOzLlYqH7ZoZKQZEuOUO6vZSf1CJmUD99hE8crXFr4w0oa
         J0LSfCrWAPmESyLrskmjLGjGfP/7F7xUWmX56Z26BrJ0sU6pHAWLAxBCfzlrmg2XsZ4M
         A3o++11k80XEUAj6SF/QT2jxX0GUxHLZNIvyw8oIaJofetYEjuRspdtJU8MWJycUDIHe
         qRew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850169; x=1798454969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        b=bl9ib2sjXvahfKn2qQzmO7fvqiroDEpXreJ6fVGVmDEtBcYeBeMZ2olXa7EyL5XoNH
         Hfh1x5TNzbUe43mCW88aEMHBwab/XAj84mMSE1MxRblK2csXxjUZnAVN39HMy85vKn1I
         guYCsaYfm1zfNfobO4ZK+ePAoD+Q6VUblmqIHm17OoNWsxBXOWnC1VYgqt/6CIbHY1KW
         Y4RXl6v8Q3eT1yUBdp/dmmnnhkDL0yMZDCGpj4FIWA5HTuh0WunTObM21c8kXM6wx5ZJ
         +eq6TcDiYpadNUkBMl7AbKx4kk0pFLhQFosN0jsYoJOGPu4prk0Q0hDQkOj+bLa3eIjT
         PZdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850169; x=1798454969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBBmg2wgf8Fge9jhaVNfEyTr7JXABNMNh6hn/dc82aE=;
        b=tDToGAwdLEFa7Gw5d04qdf0ffBig11TQeb9gDnPLHYT85NTgughRY/iCOKjny4AoQ8
         x8RC9zXfE8q+qgw9MxmDNMTyLNN0LbFbL8lpPZcV9jRcaWi/GHnI5UDMDOjKtWhMRoRk
         /qIXWt3gyUSgOavf79oTnSwZqCHrCH8Y9cLaikH395OGf6bengp73tTu4KNCwIOY4oo7
         ZOMHLBjXSKzjqFJZnmy2SwbCOWSExa015lfgEEVdSCfRUQ4sNUMgsweAbKFVpVZZO9w+
         8IjKaEda9gZOm5UYnmmKZY9wb69+yXwWuuCEKbKNTTkpNfMIshuyp4voM5LCwKCVoM0L
         tAuw==
X-Forwarded-Encrypted: i=1; AL+hErFO0fa95BadBrTivj96PdqP2uDVtp9Zn9RoQCCCggoP7v63vePHx1mfLOB4OSv8Tikgp97Jk2U997hyJPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNsMenCGOBHECDVHNQB/wuUjrC2ika4vw+hAW6BN+2eFulpPFm
	6sqx8BQ3m2GGuCthc3ptFXOTVcVs9+s2XwS7KZhqIcSbWpQemq4mM6H9pBs9nSO3Du7DUW5NADF
	tV90xnDZa7sd+MQbBXkWC3ScYjOm0YBk=
X-Gm-Gg: AZFdTZdgJqQycAHPGvT2MUJGS2yURU1Ia4V62Ax5u3yiwMQF5qaBGyQdBnR3Vnrked5
	KZ2y/7i86hJNKaAYZhonjqkkZ9iWh+8LzMrLTfqqwxHbFUhFC7XjMEdoSDOOX+MzQBhADwfU8In
	HCJoVUupdtZR2epq/exolhGCiMi6Uiz/mbjmTIL36KjNGXn05UerYXRt+J3Z2Z7cYJe2+8w2aWq
	y19arQ28gjVFhhAQr8KVevMyqbdDae9bXjz4opv9sP3tQXm4jjVzmRLbLgWf2DT4V0o0jL+gsa6
	wHv4/C8xS0LbXSnTvbhgu58m7uTUAy6H6J690eWVqbwN5deHQ6BBUnKsW9qzSW6cnWUpNSuxPaZ
	lOaADDJ0BbbXWZtYe1y7Wat30w7GM3eZCkT8MqdvRgJFeG3NvukJvm0PYX/yDNgfobUVmeBl5F0
	vlZAi2G7U803RXQA==
X-Received: by 2002:a05:6102:390d:b0:7db:19e5:c9fb with SMTP id
 ada2fe7eead31-7dd908f872bmr2017074137.17.1797850169376; Mon, 21 Dec 2026
 02:49:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114-swap-thp-split-v1-0-dfa8d4fa448d@tencent.com>
 <20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com> <ayL-8uYp7GEgUpL_@quatroqueijos.cascardo.eti.br>
In-Reply-To: <ayL-8uYp7GEgUpL_@quatroqueijos.cascardo.eti.br>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 18:48:52 +0800
X-Gm-Features: Aa3M54pwka1BRhOMioWiiZ_Zdb7YwVK_B09Gx_Y4L1Y7nMMxZ4EcRsoFIOsDPYg
Message-ID: <CAMgjq7ABYGShx0HcTS2kYeFQ2XVeoQEOOQGQyxjpCiOzH3x3kA@mail.gmail.com>
Subject: Re: [PATCH RFC 7/8] mm/huge_memory: walk the after-split anon folios
 in reverse order
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: linux-mm@kvack.org, David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Matthew Wilcox <willy@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  On Thu, Dec 17, 2026 at 5:14=E2=80=AFAM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
>
> On Sat, Nov 14, 2026 at 05:26:23AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > Just like the file folio, walk the after-split range with folio_prev()
> > so the pieces are queued in ascending reclaim order where the forward
> > walk left them descending, and the cached "next" goes away. All of its
> > users either expects an ascending or do not care.
> >
> > Signed-off-by: Kairui Song <kasong@tencent.com>
>
> As I was working on reproducers for [1], I noticed split folios being
> swapped out-of-order.
>
>             swap-43      [000] .....    18.058584: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3000 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058587: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31ff flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058589: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fe flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.058591: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fd flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             [...]
>             swap-43      [000] .....    18.059590: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3003 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.059592: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3002 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-43      [000] .....    18.059593: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3001 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>
> I was working on a fix for that, and was pointed out at this work. So I t=
ested
> patches 1 and 7 (this one), and got a similar result as the fix I was wor=
king on:
>
>             swap-42      [000] .....    15.066417: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3000 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066420: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3001 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066421: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3002 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.066423: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x3003 flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             [...]
>             swap-42      [000] .....    15.067372: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31fd flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC     =
                                                                           =
       swap-42      [000] .....    15.067374: mm_vmscan_write_folio: page=
=3D(ptrval) pfn=3D0x31fe flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>             swap-42      [000] .....    15.067375: mm_vmscan_write_folio:=
 page=3D(ptrval) pfn=3D0x31ff flags=3DRECLAIM_WB_ANON|RECLAIM_WB_ASYNC
>
> With that, you can add:
>
> Tested-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
>
> Feel free to use these results in the commit message, if you find them
> appropriate.
>
> By the way, this happens on 32-bit x86 as that has no THP_SWAP support, b=
ut
> I suspect it would happen whenever swap is fragmented enough to not be ab=
le
> to allocate room for the full large folio.

Yeah thanks right, and thanks for the test! I'll wait a bit on this
series as I think THP part was pretty overloaded, and let the
holiday pass :-)

We can fix the swap WARN there first, the reverse order issue is not
serious anyway IMO.
