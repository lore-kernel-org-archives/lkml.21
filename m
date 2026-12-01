Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145429;
	b=c5sDAnZoXu1yeKMyhsHFgByb8poXfIyOLjB0zQE2XKZqZRb5AM32bBn1/jRWGJ4PdwLb
	 rj8BRndV62UBd1v2gxEjU0pRm8ty1UtMhz0nTuY/ezBIR77Ug9yfn7/ZWclQg9JDVcYjg
	 ZhQM8cjMzVq65N/0ywVNoAQAa3+KuARu74VZZDju11BeBziHTJIhv4QRdtsytFD/zT5+5
	 Zq+7u2gRkzWNKkdVE9keRozpDzSGTrwqwU522AUyXAbxabaXrqorBOSHO0ZzoqW0+tlnd
	 9HIvGZRpEdUYHf2TzXo4VYUzRxyfWF5kQiE+axC0xAx9Hq3pj1RGJ3oiz3e6Dm2izLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
	b=XYXqavKH+DywOKuL7dFSW+vRTAu8Kn2QbuTlruOpzT8vjIf0VWKpxa/w4SxPvvpJRsMU
	 2zJu5ijTpPU1KChJaROOmweZDygcnJqR3mT4TvD5wQn9Bxya4dNKTCHVdenkUDiQQv2rP
	 sJHtPMALu4iCKBl7hBZtejcUce7TaC7n9HmUi5FZzXHuRFSO3zOAq1ADFsHOhcAsN+Kr7
	 O3OiuDVFFtjUkxIrq3JpJOVi7tqDqNjHlZMs1p9uhZDpnkZXg3xcEUpTgx0F1tfta1FUX
	 LeDmYfeGKl0uWok5qa4VozCUb+MuNJFwJ0itKNFdbjzn70AtnYnKFznmBNHUg8SDmlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPIjXFwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D72C606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D72C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPIjXFwS
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so2825841cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145428; cv=none;
        d=google.com; s=arc-20260327;
        b=SMWX72hu0AimAFrZU70OFHg4beLncPT59e4IsRsRoo5iUODZBBc0DoiqVWwQIRJpEw
         K7l2FhJfjvEx8xhQ2rIiY0PRQfgc83tLvV59ro+j2/I3rfLe9jBBh6XdBRUmb4S0B/I0
         xI5GEp+K+C/vVjbSa394JpiubH5hWBaEsMn4ugbm8hShZA/oST3Fr1csTcWPQMkTXeUT
         7FwvIeoO8mCe5xEPar7Iu94fGqIXkG5KJjHiMqcDdGJx+HwYCWoShz2V4phNlN5qu2vi
         dYDgRY1ulKO1Iq0B68W2IZyW1arDuZvfAgRtxx9lHAE1PKYOXQYgKWZ1JXbxqOkyXLJH
         QQLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        fh=15R5NlvkkV71+BXGTfWjeFGrk8B1tNvEfltOE0CVK6M=;
        b=PbMXMCh9J431oIxPg0TTE0lFomeEv+rpEGs2dI3p+LmMxxe2u3fIbzK/fCIfzN6N82
         pmJhkvekCm4hAAjWjQs2mifxmDitXbm9m0KP8TvGmRfQwp+Zq36CGgn7CXYG8uetBpHm
         yLGYCnngCwH6ALEFFPc2WcxOqmuz/Pg2eZ8CIOmAdCjjofGBLJh7vsuHOOo7NfNEnpo/
         WXeihJcMI2poI3L9HklEby1ip153R9Qi8iOcbO73tyCv8qiOcCEjVy+ZuF2KmVJpzmIE
         jKfHHP3s06e45zQt96YOPSQXMVdD7sNjcaCEVCq8ODA6FxEbh4pfI6DW7iLCSUQwT6n5
         NjbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145428; x=1796750228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        b=OPIjXFwSJCRVF6J5oypftuBhZR7TDEcUg2ehG53B9zvz/aRg4MTJSpYjZZ9OJID6MW
         pDmauqQmhy9Eo4J50YVlTHb2y2LCzQr9cf9kh2bEf7HF/D5YAaml4TTQixzBSRxfGNPF
         RqlXEBuE+D3tCI7iCdmmrpUZqFgSVcn6VQK9JzlJk1NqaEpxKGYarJ19yUW7/Ahf+bbF
         RRt+/aZiBpXioj1G7S58fl0EofAd1vHhEj4Xau/jSM77fHfxl4EIQEnkE6mhnJVkANEW
         o5ABWnnfMOo6iozqjyGCjzyWqhe0yfjKd5OIeVf27LrYlf7t/vxawtDSWJlUCTLPYDFX
         IDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145428; x=1796750228;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        b=WsNmkOzThkDdWq8w7Qhoc9OBxl6m5K3OoESI4DMpnQFbO1jgoSxlVwVuSWh3AAXePt
         igOYGNUCXdrrC2kGLllSat34nbloA09c1i2HN04m3hpgpTVz99KCBQSXZS+ROVjDHKBU
         4wL6M+FySWHWxgjVSYDV30zKHnwzDIxJq/gwKpKwD0NW4GBGGF2c9e0CfuhOvMJ7sJvY
         FCdjlum/cy6+Txnm2qCeDiaL0bUHbm61E/jmOGI/7oV5YoQMbfIQ7xjBCwIbx9wDTOzZ
         ysFjeiJe5rVex2df6xWbsZ7Rg0M+E3GEE/vHHIeJe6pLailyOMalTYu1g/xwdZrHvu12
         rkUg==
X-Forwarded-Encrypted: i=1; AL+hErEDCd1rt135JygjAevEkECeqFBGkGW6rUO6FEO7My/E1GVR2RQpwWsthRxHGxkmw2g7FJEIyFz1z/c1e/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z94ZHEnCK8Xc4YJ4QlLl8xm0aLs2nCM2M54KoQYMDWQhX9MlDxI
	euX6nNVs1PgGAHQRGB2Hy5+Yrp4NX/v7WyC3cWRN4LlEZpn7O2fBYkktwcv3nk/JcbC0q90x5tL
	leJBOTGYPMUtCoPdkN3PVjOhvcgH/ZcTn41C8bo9Z
X-Gm-Gg: AZFdTZeSGsWe4tLQAOP4nWyvVcZS7PVPVxnixgrJDrQ3njXUVOzulWITXHWnYALduHl
	XonOpMQyukQcnQbVOLVvRfEfdWtgNLl2aVXy9+8fjwlWuh+5VaLwM+QWjWIZHkJLQzueoJ9Klj3
	w++z6AAOlk1xhqWOWevAzCAloyaIWUNYe0m50swJZSE/uerjK7xqQlL3zCS51Dtq2Cc565zhaaD
	b+zYDNbERdAoyycNbjJfhtO6HLvbjbgdwAnxVPO9omDtj2rnA9tPAJ/XDkKVYGMjw3ctAf8T65u
	kbR2BogcGxXge9hD+1RXNLnxYuCJSCb5JrNgnLu5PoYNkt2OfP7P//30K/uCJmn9lEA7NBQ74vt
	uDGrPO7bkdFmbBIYimxnJhJub0FlmooBMLwgx3sz9tj+q6M5zdaqUV5fYDdYknYIccEwFC0867d
	xfj47MFJ7gSTnGJDKnZjLDxrgSKb0=
X-Received: by 2002:a05:622a:5a12:b0:536:6ea4:e6a0 with SMTP id
 d75a77b69052e-55d89047302mr91707591cf.11.1796145426922; Tue, 01 Dec 2026
 09:17:06 -0800 (PST)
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
In-Reply-To: <aw7zsnRt4sNq3Hqn@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 09:16:55 -0800
X-Gm-Features: Aa3M54q8stYaf1zURRXPIc7b_mjEd3--d91YFfVCQpQZXibta2aCovH9nUGwFmg
Message-ID: <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Wed, Nov 25, 2026 at 11:33:17PM +0100, David Hildenbrand (Arm) wrote:
> > huge_pmd_share() currently only shares the page tables of another VMA i=
f
> > it can read-lock the mmap lock of the corresponding mm. That refuses
> > sharing whenever that mm is write-locked or if the mmap lock is
> > contended.
>
> Is this much of a problem really? I'm not sure this change is really wort=
h
> it?
>
> >
> > mprotect() holds the VMA write lock while changing the flags and the
> > page table entries, so let's read-lock only that VMA instead. As we hol=
d
> > i_mmap_rwsem, that VMA remains part of its mm and cannot go away.
>
> Ugh lord :)
>
> >
> > Add vma_trylock_read(), a variant of vma_start_read(), that does not
> > require being called with the RCU read lock held, and will also not dro=
p
> > it itself.
>
> (As discussed off-list)
>
> Hmm you're not adding a variant on vma_start_read(), you're creating a
> completely distinct API for obtaining a VMA read lock, without a fallback=
.
>
> And one that relies upon the caller getting things right re: dependent
> locks.
>
> And given what we've seen in BPF recently, it turns out people already fi=
nd
> ways to open-code things to be broken so I fear what they might do with
> this.
>
> Also note that all VMA read locks are trylocks (yes I know a lot of the A=
PI
> stuff here is a mess :)

Right, it does not block on contention, it is designed to be used in a
fastpath with a fallback that would block.

>
> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock without =
an
> mmap lock already held. For now I'd like to maintain it as that.

Completely agree.
This patch does not introduce a new trylock functionality. It just
exposes an internal function, namely vma_start_read() to the outside
world.

Sorry but NACK.

>
> So overall can we drop this patch? It doesn't seem critical and hugetlb
> screwing itself over by being built as a series of hacks-on-hacks seems
> like a hugetlb problem :)
>
> This seems like a perf optimisation rather than a bug fix so I think it's
> safe too.
>
> (Also not really all that worried about making PMD page table sharing les=
s
> likely, that is a cursed broken thing in itself :P)
>
> --
> Cheers, Lorenzo
