Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443400;
	b=C4zqnjMAV0TbwTTAa6H9d5tQ1PzIifo6ro6MwpQJ9YRCnUgcUVIvYsiRnYENgihyX8H3
	 nznDEY1/2omsUlYBUHZ1tvbITlnkE9kaVzkCcHiGGje6m0cxBVLVSi6MeZpXJVA0UfcOg
	 9I4sUxPHg5E9emzRPIMAJuV6bpMv51Lp5iGGGWnnbsziLKG8Sz40xl2pvVnZryBol1XOG
	 jh8nXtEr3Nk1Nx2ElHKsCyXYExqflh6L4GBe5TYq4TdYu9zHgS6NSXOFXEAIM6Ti5Fwgi
	 J7SoasDWZWfRbz6O4/AY2yypV6PD5/gRr0fEN8ueImHkF/yC54nc/SpXB8ePC1GjoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443400;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9UNjs06GJIJJd5otxGiGwLMU/uc/mExchc8r9XDOWto=;
	b=JYlvjJNU8jPPGrdjerNrCw/iY6yJRJyBTtsrNwxHucUVz6OYe7ni8NK4t31i0xFtkqDP
	 cXLYubFQrg6OY1Hju1fNNvMX7/jieW1mmrt525VAMHLXy7QWP6TsjcK5kolmhcKAl7oH4
	 plwr7RHZCz5NEm8T9xYfPuKh1g1dMsGPrdYuLYqN/SH6XkhYFwtt4Wr2+EG5hGysVpWvL
	 dPPCCrAlUl1vYhcc+ZaydYqb2+H6XoO8Gp4oVIHqNHGPG7R8I61pLsCeYihfUPFfpf2uL
	 wNmoG9wBloY0ZvxNoM2paNmnhN5QN94gJLFdLa3hsOxfNOvhnvbgkJv31QuJJ/AvvTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRrhdtUB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E3F606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRrhdtUB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAA41F00A11
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443400;
	bh=9UNjs06GJIJJd5otxGiGwLMU/uc/mExchc8r9XDOWto=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YRrhdtUBIiStF/OdXWgDzVLSmpk5WOgJj7HAWqZRmiZzBZ5EE3p2X65Z0f2T3QXUM
	 hC1LteoKEy5Ush7ryQulTTgLh0LcBRAFjVTNWw2IRLy0AOSsuULZ1mi8DLo3clw/eh
	 xsmrNKnBcLFqBkzrQiZMutYM5Dc0H2GHKd+2ZTGWzdOngXWfxH2Y1MJx2dNaE2SqQp
	 ki5qYs7DBVBRsxCeN+ajC3RKMRSPZsPg1Br20L2RaGSURFOBrUcMyKxiu+z4fXRAA8
	 AwvQPtDXk8N44H6kWq7t311je9YDZDJmhAbuHhxWOKkf8LDTkxfyek4pUZLuZkL//e
	 KHsNPw+JPagRw==
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d18b2fdfso13417436d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 20:03:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLyIz9VAjnxTLvVCYv1YdoG1r+llZBa7ioAkXB9I/B6886cWZ9Ffm48hBZBL478RwUa8a1UxYY7GBbdDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8EJueCVciF8rtCdCWGXouhJ6gXnwy3bX7KSa9P/f/munU9xyr
	DiQsfCnocF0y62VjW0RFm855Ef939JkM+r39T4KryXSXpqciUdN4yYOuicGw5kctBSMY+wk+072
	xg+8bpW14kIIVkZPpXeHOWKDngXjLWGs=
X-Received: by 2002:a05:6214:400c:b0:921:8686:1607 with SMTP id
 6a1803df08f44-921e2686bc2mr69406836d6.46.1796443399388; Fri, 04 Dec 2026
 20:03:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com> <20261204-mglru-fg-v8-2-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-2-64f81c876c15@tencent.com>
From: Barry Song <baohua@kernel.org>
Date: Sat, 5 Dec 2026 12:03:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w2tmJAHh-aF2HrRxdd2nqUixw-TJbTzdGsPCT8rtrpDA@mail.gmail.com>
X-Gm-Features: Aa3M54pc6jh4EpUrMLX3enuyVH5CwR-HnR9hXmMn6jFPHUT-b8Vfxfh0xNO-85I
Message-ID: <CAGsJ_4w2tmJAHh-aF2HrRxdd2nqUixw-TJbTzdGsPCT8rtrpDA@mail.gmail.com>
Subject: Re: [PATCH v8 02/19] mm/memcontrol: avoid potential counter leak when
 reparenting local stats
To: kasong@tencent.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Kairui Song <ryncsn@gmail.com>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, 
	Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
	Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:03=E2=80=AFAM Kairui Song via B4 Relay
<devnull+kasong.tencent.com@kernel.org> wrote:
>
> From: Kairui Song <kasong@tencent.com>
>
> lruvec_page_state_local() clamps negative values to zero on SMP.  That
> is right for readers reporting page counts, but can be wrong for
> reparenting once MGLRU updates the counters without the lruvec lock.
>
> Reparenting runs after the forced stats flush, so a negative is a real
> balance that has to move to the parent, not be discarded. We will
> introduce lockless MGLRU promotion which may cause following problem:
>
>  1. A refs CAS on a folio on the child's lruvec moves it from
>     inactive to active, and its active/inactive counter update follows
>     as a separate step.
>
>  2. A concurrent isolation of the folio reads the folio as active,
>     debits the child's NR_ACTIVE_* by delta before CSS_DYING is visible
>     to it.
>
>  3. The child is killed, and the two __update_lru_size() calls from
>     step 1 land on the parent: NR_INACTIVE_* -delta, then NR_ACTIVE_*
>     +delta.
>
> The child is left with NR_ACTIVE_* -delta while the parent holds the
> matching +delta, and reparenting the child's raw value is what cancels
> the parent's credit.  However, if the child happens to hold few enough
> folios for that counter to be negative, lruvec_page_state_local() clamps
> the child's negative to zero, which drops the debit instead, so the
> parent keeps NR_ACTIVE_* overcounted by delta, and its active + inactive
> total overcounted as well, permanently: the child's local counters are
> gone once reparenting is done.
>
> So use a raw signed helper and reparent with that.  Ordinary readers
> still keep the clamp.
>
> Reported-by: Kunwu Chan <kunwu.chan@gmail.com>
> Closes: https://lore.kernel.org/linux-mm/CAN_Opa-+nb0vxQ+HsENCG2fEEMZoxG9=
Sy_DBC4CLkWjNLzDWKw@mail.gmail.com/
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Reviewed-by: SJ Park <sj@kernel.org>
> Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>
