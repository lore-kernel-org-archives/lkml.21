Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796166200;
	b=oSKUgaNL/yrIBCjjSfXrw+a09rcMYjO39yHX2hae1UmbhgeJ/r1Qi/+x0yYmpdHsfocA
	 CKAlOh+UiIgwDCI1sWUCz4BRE2xKb2n0qm9zVNLaEeWvyTXLzw2zQjJLwPaeT9t7WanMz
	 +ByswR4QX9mYtKlfBCr7jx68Mw/DmlmhZe1ieKvQpGhfJGKrGO3vpUnPGpn4DwdBMfRfT
	 gKuntejTT49MkQyy+kBhXSomz2IT3ZF/Q8fv1yb5a9S73rquexksN+keDY9duE9Un7wHB
	 PpaxNmad8gZGW9w6RSt1q6+o3VyRzmievnjlJKQX0ZhsMEYJGKHaWypF/w8RhkZrBGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
	b=4tL/pI3jAezlDlYKjQ2VyRS2Nn+GmplU2yps+21FuDy6gT3dLZZFq2jN5H4Or0IQDh3U
	 gDKy8cKsyuPMoWOV3aAMifwwmgynJTQiradkM1F7YThZZ5f31dJNKMTjyvC8lpevjriNi
	 /+jx7WQ2DHioFixf248h//4dwg67g8VKP4D0OzbNVBrm+fHuGeqY0xB8FjCusIX1DS8kH
	 D+FKknz8+YZmRRpxHr5KU1bCNRhDClcNnuh287cajpcC8jtCwsJP3/twHMO+AuugIrI1V
	 RM7O9qcviKL7TXbvQOyhgbhGlXek0Mn4abIiG697C5J9tgdJzMD5uKuJKOD5Io2/V1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsUKdn5c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A68F606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A68F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsUKdn5c
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so2441cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:03:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796166199; cv=none;
        d=google.com; s=arc-20260327;
        b=qO/mdJlKsEGDQm2BX1/DfFW5Qwoh1St9ZT54ULZLRLqNlBJqZC0xJ/tBCFCzUxfbkB
         76vb4pKX0pznYXg5Im5aTeE/SEhn4fSVWP0IfqbiOIHGYQP2DI13MPQTu9zxBtt6R4qK
         7hdpJ8kigSGbDR1mgr/pf7PzZzh7DbFmFG9wqxl6JKQUNcRuKtlpPNo/hKYIg4FYZyzd
         jhy6zJx2HxQ8T99Tb7h+clTK2DGTB5mcCTG2jENcGWdCpTLTIC40DD6E7sBOdKMM2JJ8
         92QGRAXJNvseLq25/ivy3BjtsCmvo52vkb5wiYsicQqHVRfBTmasHbUNr6No9caoHbpV
         ArsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        fh=8Xf7YnhAtjphz9eOEqZpoCS+585SHuAiST01+5yLUGA=;
        b=JAxOL9WObVLQVIMV/COtBPvLu+X7FvE72CeGrPwFXy9XCMVFX3RI4ZfRke9RnJNcdK
         aMQLg3UxH8hu93+L7q9uS1+BfGNWQMCFv5dMQiVnb8GyQ8eO6J3BGRukLYzZLHfTtm/1
         T5TjT41rcw7E/bWU2VbAr6g4HmCt6HymfI844m4AYak1/ThZIg2uBnqqbQc7JYKvP/wf
         VRzPc2URbE1a9TWhZrv4rLAQRHAWlkSRNN2uWbDWQ/0Jk7ZISjFXQKUTvOfraMJ4dTIR
         ohX8uOnCILAZqHiTeQb1Kafp/lA+irS+O8aCDIMCjzhVReUeOkzpVtKEKi+UKCBziPF6
         tpAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796166199; x=1796770999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        b=MsUKdn5c9hFsso9BafBw0NNpt+yfofuqEnha2Cz4aui5rS8pouaTCIIlc4vFIakXe+
         g+ouCp0/R1Lk+JGg9PGy1jQ+FEeDpXp62IUcNTawhCIbWt6qBjm4m8Ym8Nu//pROC8uw
         jr+453048eMtKCJQzawNy+ltG090WL3yMUFBx0plSPwqEqjLwVlVyffBGyyAQeBRmhAY
         GNDu/PnoZKfyCdi1/pcG9u+bIXtvw1g8e4V4Qj8SOaJxKNgQ19qhch9Zq2mbYps/8sP6
         QZJkut1dJAQB+RWONuWGPEr2ZwjO9YTSzk7zgkI3zj0dOSaaqZJpFXeCiWJe3gEdS77C
         muPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796166199; x=1796770999;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        b=H6HiW4bO3OPwgzwdBNfUu8vb1dOtNRl+eAE8Q0KIV4ukUBAZa+7gEDIQT8gYLblLTE
         Xot1AhdnY36skWMHf5Gv3Ev3EhOCveCFrJBnA7J5q1SgoXyqo72EzUKZ9/ReUk/PfSq0
         ALRABWAg4N6kBGIydACeXZBpwuVRmYwYN4t5WHTNEHpGW5OI4WqoDhp2CLxTINmu+fXU
         80kA0M277eCbrCZ+ocotIEovChlttgpSMHF4w3pXVyPVTjN7A0TAXw5RQdR5mN7TIUFD
         oPHzreAsIn7KD4K7u7YM1OfFCsYd+Advso6mwJ3R2gmD0G/VUrgSxIC7XOYHUATjOp2m
         qg7g==
X-Forwarded-Encrypted: i=1; AL+hErHouvVpXOhYnrNrsd670KHvwPzs+WnMNcopVMneaZMrCIbkFs7V8PiYG3ZVRvdYfp9Us+FBaZLwmXWUVzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SNtxGF11ZX1NMPzSYrEsPXDnhTUN40wPL9aYsO50bONByUR0Y
	CKvLCWm6B8KIp658tE5TvD+uWrkXRs5olBwlZxuaLyLXSvKdRYPjYFgGEGx/YHxUcogtrNtEeTK
	LyxM5LsNm17jkf1uyjyjLReYuS1/vHnl8tWLOn+Gv
X-Gm-Gg: AZFdTZeU6Wf5bMU306M0xNJMioDlB2+N1D1UIhzcbPmJex48+JLFJt8lA4cU1Jk8cqi
	f7CYoBWzhbPoYswTdUPvz2kJXHRux544NHXGrmQzQZGe60YZAxqNXYcgTs6YZvnYwtctDS29v6T
	7tB9swD9g2jYBmNsqdSQhrjHhqZmrYTwnz/N5aw3MUmu/z6OCaDqno1VWsU99/AlIOchidrGNjg
	wcMrbX507QtnuKJAS3rbBZX3DWt3168CzmbhX1HuoyZoZ8v0QFlO3TkWWaw36GR3diwDZ8mGJU3
	IwG2CuIpfl17bstOT9DN0CacRkZkTR7qOUFRL/FiqH6LhiGHGRc+EicWt1bHhCOuxLIxDxKaYDh
	wkgPURJPlWCbu9d5zGjYojGjjAdvMdiIpt+dAsHzT7N5Iu7y1SJ6xUekFkYkQGLnD3ey3/xPj
X-Received: by 2002:a05:622a:4089:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e1af10c29mr107601cf.12.1796166197939; Tue, 01 Dec 2026
 15:03:17 -0800 (PST)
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
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
In-Reply-To: <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 15:03:06 -0800
X-Gm-Features: Aa3M54paDkMx8rEq-F90lYfvb4BZkhsdjhTf1H67zqb3CF6D5ftnkNNbYgPh8JQ
Message-ID: <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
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

On Tue, Dec 1, 2026 at 1:03=E2=80=AFPM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 12/1/26 22:01, Suren Baghdasaryan wrote:
> > On Tue, Dec 1, 2026 at 12:24=E2=80=AFPM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> >>
> >> Hi,
> >>
> >> thanks for the review!
> >>
> >>>
> >>> Right, it does not block on contention, it is designed to be used in =
a
> >>> fastpath with a fallback that would block.
> >>
> >> Right ... which is similar to what the hugetlb scenario wants. trylock=
, if it
> >> fails give up.
> >>
> >> Just like giving up when trylocking the mmap lock fails.
> >>
> >>>
> >>>
> >>> Completely agree.
> >>> This patch does not introduce a new trylock functionality. It just
> >>> exposes an internal function, namely vma_start_read() to the outside
> >>> world.
> >>
> >> I disagree. It exposes a reasonable function for a reasonable use case=
: try
> >> grabbing the VMA lock while it is guaranteed to not go away (munmap et=
c
> >> impossible). Just like trylocking the mmap lock.
> >
> > Ok, you have a point. However, the way it's implemented here isn't
> > what I would call robust.
> >
> >>
> >> BUT I agree that making this available to other users that might just =
abuse it
> >> is not good, and the use case is likely not important enough to optimi=
ze for
> >> this at this point.
> >>
> >> I'm sure we'll hear about this again if it affects real workloads and =
I'll let
> >> all of you figure out a better solution then :P
> >
> > Perhaps knowing how the VMA is guaranteed to remain alive in a
> > specific case would reveal a better API.
>
> It's hard here: we hold the i_mmap lock, which guarantees for hugetlb PMD
> sharing that the VMA can't go away.
>
> That's very very special :(

Indeed, that's quite an unusual way of stabilizing a VMA...

Sounds like this is an outlier and not really a performance-critical
case (I might be wrong, so feel free to correct me). If we get more
compelling cases, a dedicated API sounds reasonable. Ideally it would
include assertions for the proper locks that stabilize the VMA.

>
> --
> Cheers,
>
> David
