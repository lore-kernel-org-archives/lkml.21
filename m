Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241178;
	b=iuzuLrLVYxbPAEX17ij9RRpd5vJpTFU1qD75JwGCk4H/6LPHWQB8np3PzHyrOE3klMHj
	 59bTZLmRNcxyvD0Fy227TauEnV9l3We3uiRyh+siVmFJ2QwVzwCEVmo/HzX6ViOR7s8yS
	 106rm8JbYuxi87Z1BJnNHYs1XD63HeaBcyl42R0F9yIUDf8PQkVfRfel2Xrk4Xi0fSG16
	 HiKeWKOC7Ewk8Z68uu+pFVUKBUrftX8kacNu+DPf1to9wCyhigNLLzskFU2p0G/E48Llb
	 wVwO5XcWuSLnzuPwlyOA0HNbc3h5elAcFNsYkOW+ilo2NWup10euC9edEdj2X71geHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
	b=wC6YaXzRs7veROGnMWbTm3O/aKHTZm51Y0A+dUk27jRD+gOZmJLn6prrgZcaa+4qHATh
	 TBHgz5W1hZz9k++UsM47EIrXqSwTrPL9GZZLtsuuQZUkA8vwg24B/ejODrQar6risI7DR
	 iktUxS6VmG2CAe86GvlSPl8nDZ8Jrwe0Qwobp63OKtTcI58T+WRGnmCPh+UzUAOBkk2u9
	 CVfETdddAVKMMYfCgyspjqudy1WYGD+UBKbDaZQ8Xs+VRq5cgU9POfBAeC41eOLe5iGBt
	 Y0tmbbOvyJACbPt7YnUMKz0hH6GzW+EOOfVEt6A7vTaUDQs8wTNmRYYnbVsz5/mXQ+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+B4brKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F95606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F95606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+B4brKd
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55c7445cf85so39781cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:52:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796241176; cv=none;
        d=google.com; s=arc-20260327;
        b=bS0F17Zaqy4wU7DD1APdMfQecV0Yjagz2kElfDe76wIvXiGV15nV1XGpntF5liirzd
         l2yviMWIasoCqZ4U97eguLIU94rLKaj7To0J/arW6XLL4k0XXBJPyhNBze74fYz6W7AW
         Jeh6ti5OE4BKzPFnkMjo5Ig2faN+cr4budnqK/2eXQldAGrNrrD4viH0JEdBYPVmmmzh
         fQ4Y5wZc8t4TKPyNJIYej3MlUTOG9Ow70GkbYZcfSGev7EAMQPNXU9KmhO55nQX+7qSb
         7jxCG3Ety3JPiu7jEa3gUdxsovzRVkn/Qn92M7vSbpLYl4Q9qv0EC062O4gel/fLP6Ng
         7/4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        fh=dAxyNXE+Bh3v61ynhr0N65kCG7EVVuV2DNUL5kWw7JE=;
        b=bnU9wvDT8r2Bp3ze1/JxCAaiFDy82TbD2+H5u4lGMzzTAUlxw3ZDjF/98uYGiWAwxI
         jgZmaoTal0hf8oRoLPAS7bcgcHiUcUkhuz4C0bjAHP+v9fdjDLjAFwB1/ym0FuWp0QtI
         tNPhhfnr1WRHup1rxWysG2SbStUkg+i56xkHr/eBJSLiIWla+a1E7zrzgLx37S4LP/fR
         pAcq70rmOz3rhTaHQAFY7eaTEA/6GPYqKatgtu1luDICZzbkkSOyuowYsLx0pAedMbov
         +t0Car9NamcFatQoX5zLaJqw6Wv9F3VvPQbMFTuAqi6hjbdw9X3ov9o3mUfA0bfb8wtR
         cF6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241176; x=1796845976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        b=D+B4brKdT1wXfKcmLuHqkh0zrC4BZ9ecPZs0wamLVLWxm4NG488rVKtLTTPXENEQ8u
         P6fS9LqL6BKOn+M/ky5fTHttZkqSwjrccb5ocCH05sA8Tc1/vHicNh6lxVK2ydJQR5cS
         o1V9OC+G/syfJcEQv66SXV7P7YAsLlXAraVBDertppDwfXN9lWrakTSaJfkMeZ/LeJWK
         zoA/4hetL6Un0Z+9Nk7R7ruc2rYO/F+D8RXOSxgWVDdw9cogktXJ0ynzZPwb79Ga0D3u
         m2YwFdNT+zmWu7MPDb0GcbfSI0Rd1kxhTOG6g+VAYJIFHgH4c7A+ucOWWHTwXNAaweZQ
         QXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241176; x=1796845976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijHTg5zlscMpPAjXx0bY59bVq2HlovPzmM8TLzWwEHQ=;
        b=Y/mjCtmpKBburtNAN0ICzDJT3wtdStp9uXwwvNQxg46poRCUQbs6ztXt/r0gpIKA7x
         ANuPnb0NN0HIGoktZqBtkwrUVmKl4D6jGpdc3dZkPeLC1UzWaKArOdjIbA8o/PYko7Fx
         Vn7V3Ow0lQA3Yrw2r50aDdCwB966EnzXpUwuZnSIFOhhPFRxVmODYW1ZxF+eQkEvou43
         1IECgnPA7xTog6CSCiQcRdIvB7wHJp23Ey9TNFvXk3p8a1L0IoGAcMnF+5fQRpdRbi5E
         jrWpoO8LffvRtHjj0cfqEQkx3vkz9hs9E4jssHdhapadguJ1je1jFhq/D1OiX87dOJmd
         N2DQ==
X-Forwarded-Encrypted: i=1; AL+hErFi7KZASxsMZQ8e7HfgBrARO15a69XLA7cUBIr6tGBNnkOAD3T+5nDtOSavXKM5FA1TAaGYFsZYu3Ts9p0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K6uPuAQlUFg97gTu7WECe6RVokBuO+NVgaOJVK3ZbhsWWlUgw
	h/Q6cqBvVA0lZIA5vlQzO8Anf0JLWSM+s/bmc1HsAGpJ6MPGcdm+3OSfGn7Nj7SXJSXWqvK5uKZ
	olC3fbOVeH2TlT9Ldb22mEUzkeftpLxLepn74QkXc
X-Gm-Gg: AZFdTZeeEssn4tWsTe6fsMwv6Cfjsvs9MgoXPW+G7XRgevI4OZueIuCchp2WZOW/0+g
	/0ci5TCjc8aHos7r+uN6I0YFfOp3XMxdtoLG8uK3suMsUxcPXtVTqMr+WpiMOBOf9Q9FWPNBPXr
	kPpDk9pYK3lUFigjXQCJdF2EezKY+544qL0M8NfrlDyEEZcGUpIgVDU24Qofpitf+JICXIaeItU
	DIOjnFZ8EwMDpaEePTiC4RO8R3F5P4km1wLsxfHu7BLYH5mDw8KmNoOFNHgeRgftJkZ1fGSqHix
	4gDvxlVP52iZnBZPhJrSu36cnrrM8VTTfPf7/2wGcYko6eIEx+Hm5WFERYQst3TvPCk+8hN+gAB
	aqo3rDWlz1QVuyOF/Y38Ijq4ghFDPnF2zeZQsKo4hR6psG8Ynhswr6iP4ilotVSwlY4tzn159f+
	N1vQnSrJkwHOfRtDPxGMBscH+o064=
X-Received: by 2002:a05:622a:4d9b:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e2748df48mr613061cf.12.1796241175725; Wed, 02 Dec 2026
 11:52:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org> <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org> <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
 <axBwH0Pjt7kyHr4D@gremlin>
In-Reply-To: <axBwH0Pjt7kyHr4D@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 11:52:43 -0800
X-Gm-Features: Aa3M54rMWpJxVegjKfMQ5LO8ZxONfimaSi-WHg2FMqG5P__3kV17tgoGqLJdRcY
Message-ID: <CAJuCfpHqpf5wqDKW6VGr9GxoF06KEhQ6+FkeG0iuOHxs0VSigg@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>, 
	Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz <mike.kravetz@oracle.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, 
	Adam Litke <agl@us.ibm.com>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, 
	Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, 
	"Kirill A. Shutemov" <kirill@shutemov.name>, Sasha Levin <sasha.levin@oracle.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:25=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Tue, Dec 01, 2026 at 03:03:06PM -0800, Suren Baghdasaryan wrote:
> > > It's hard here: we hold the i_mmap lock, which guarantees for hugetlb=
 PMD
> > > sharing that the VMA can't go away.
> > >
> > > That's very very special :(
> >
> > Indeed, that's quite an unusual way of stabilizing a VMA...
> >
> > Sounds like this is an outlier and not really a performance-critical
> > case (I might be wrong, so feel free to correct me). If we get more
> > compelling cases, a dedicated API sounds reasonable. Ideally it would
> > include assertions for the proper locks that stabilize the VMA.
>
> We've literally already seen a case with BPF doing something broken that =
forced
> us to change core mm. It's not a theoretical risk :)
>
> And it ends up being VMA people who have to deal with it.
>
> So anything like this would have to be explicit, i.e. a variant of a VMA =
lock
> that takes or at least asserts the required lock.
>
> Hugetlb is obviously not a great example as it's doing a lot of things yo=
u're
> not supposed to do (their own variety of 'VMA locks' especially) and 'get=
s away
> with it' because it's historical.

FWIW I'm planning to do some long overdue cleanup in VMA locking APIs.
Just need some time outside of work, so hopefully over the Christmas
holidays.

>
> --
> Cheers, Lorenzo
