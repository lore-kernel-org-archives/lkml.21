Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796158884;
	b=vPXH8T4nUPKow0pGlQLLRtjJKxbPiy/Fo2VZDO5Prb3Mr6LFJAbBPc9rO2pMPsU9fJnN
	 no9JzXuCkYbqdXEgL4u7aSUml7V32ZKQMhOxtq27cyqQUahrSkNhnEV8p033DUfLY/GSo
	 QZqhWChJNmWMQoZ3mHIasf1brTp6YMz517KMoBNrgXHT4hmAloJqVnNP5rtHKoopxkhRr
	 wd6rnetpyO/GfI+ysVMori4H+hPTRMZAFOxA2lZp9Zw8XYme8e6RlEgTalGACOwOC3Xa3
	 Yx9eIssg367WT1ArN3c6MrPq70fAUdzCb6rhH7Oa0H7UyFjiXg4yZRCTFucCvYlaUwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
	b=lvjYh9Zy8xL6sQJ244AwrmTaus4b9eZA/EJGNXKbkYOsczApiYAfHYEP0xSu9Lh5wKvP
	 0X8SS/MaNN7eMt5FOF0grrOTnDlkxbV0sFPJKZL28uDgEauxXgRTqiv3mGNl/oXjhwouf
	 fAnGhWAb7RUHmsAfDwYwOLsUtKoTVIUANVrhuIBmKO+5QgfAP89XocAI3+fXu6JpSHGy/
	 lK2CcaSqkvYw6LUIOolAEv8Gp5boLhy/P8yZ6m4LiAklwpdJcKOSs4E9RsiiJi17HhJVf
	 /hSEIjatzP20kKn3dPINd/4sPJFwKFqc6CFjJ9nK1EeEMSEj2HcBMdMR90vZbhblHug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a59REJNv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715A6606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715A6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a59REJNv
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so16221cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:01:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796158883; cv=none;
        d=google.com; s=arc-20260327;
        b=Js2sPL6l0Bdx7LZRrgQP9qB4enHuASEbrS++A8i+IGxHFQB/7roB/YxorrfnAUW5d+
         jVlsAy5xjMbeRLuHetYsykBTY1CEiuIFZECRbITg510t0sduYOd4nVzA+vicnttJIUFH
         sFCG8VgFiCepPvu0QIzilYhYfSvdGirixDMEXlQZQ1jSNmS6otLXoveBnAszVT2ZJLvC
         lPNg9ezJQt85c9/85zcc4t3tC16Hg2eShMoNeH3do3VUdyqvTr/UprTqHa2NtItosxKf
         aZYYAe9A/jH2ShFel3LYHLu/gVQah2URHGT0sbiNhK0zkJwss+DV4IqzCywJsB7rhvzg
         HsXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        fh=Wvn5mv+TQijTfER3QoH1W8YA0R5APSQI4ANnlY5Hvow=;
        b=MqBfLderOSg1wcEivUvrc7oa2sKg7ejyeNLCf5/etBsHP5GE9aogkPqBLy6FpsNsRh
         XcQT/pEXPVhG5R1LzVhzMiE3yOFZBskqhRky45zCGCT2oQmBTnrfNN8uUvenUAdcJXVd
         KwEwKx9rZg3svsfYyHfhWY+CdYhMkKNyYC8LhYCpvQbPTszpssrxP++eaV9/oUOkRdO3
         tdhmk1CsX24n6J7oT5IPAWh/H5TtRhv11cFopmUfs7v01Gkq1CT07r8CZ6R4pMoxLyZK
         /k0rtQ0RVvpTE6iFK5KcnW39LKLBB6kZcLhKhzK9Vf+ulMkyFLGMoK5DzUHO7cQrjrmu
         BMbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796158883; x=1796763683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        b=a59REJNv2RxTDV2aaUwL9v3oCdaWpXwot0pbQYNsXLtyHKDycfkVn7g/baZIJE4+rF
         KW+N2hRvUKCitMiQQ7uv7dUBKGRzs4HImoAwPSMzBCIlz/6RzLLrIoEGzCRSD87ioxF6
         MnwYIR+vDLaEoaJ6lUsttZBekqSO6dHWAzknXTbSRJoQ7n68Vzzi54aapptVk2NKcxr+
         BNf/0s/VbE8grGfygopWqu9x+nuu/xlvWzoszFxVD3pVe1Uf+z3szN3d5YYKae0JKOH9
         BuwKUdWLckAXPMErbJJCksbC9MoELB7TmCXntEkx0cwzusj/kCTK8GGWMk9BDqT3TC7N
         /b1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158883; x=1796763683;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCqUVp+ojE8i6n7rdQE7trtWl8rnZhjbwT2WFil6hYQ=;
        b=oNUYPxfzrnocoVPW2nTb7zW3BvmOuuu84s+KOo4cxyY7vxA8dhZOTV+XjqSaV/Syk8
         DnruN8zk19sqpTkcMZ0gv5l2WpFAK1TycSQT0Sd0+NxibR0y8iTh3IViRh7daC2PfFj1
         IZ0D403NbEjiV/MTwphet47ub+dDNtXuFB2GADJyiKEbU4wFSjg0kia53WcRZwvhzfep
         rrojYBhTewGuJF7db45N12z8o1+UZoVEZJosXFHuqN4Dpttuzcaox8qTUdfVLPBaUNh/
         i6SiWAO7XX77UvZLr7VNKFRSs4on5biK531lKKiyjwHFhG7q7eMsaePRyynax2GMWtB+
         iZ4g==
X-Forwarded-Encrypted: i=1; AL+hErHCils7znt76ZtLOnJMrWifOIA+NyAPYcG9vTxqpO7gTa+jGEAhGe+rHs9ezd4TCareQlvmWHB59IvX+8k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SNPOgfdZI9EhW8LE2RJOobqG7YmJlsQTh2r97tKaWKWnGu86C
	2aJftcVsVcXSL2FQJjaLw4b1eQp1uWiB8TTVccV2UArcbcAU6o0sIVxnFjXWdk7TYOuQbD2DyOA
	0E/5Q1vMNSOvN7mmj1wz8xgASs0yRn0HW/sK66ybk
X-Gm-Gg: AZFdTZf6PJTiB1DzCPJfwWrubkBF23sYdUKW2VfHn70rWSZdPaepJs5qGEKF5wmx5ZY
	JMPn1maB/3jHobARg3KoO6xM/rHTY9bG3uyWj0oXR79a8NwHe6ytmXW++QsFxWmCEBrew+5CMLr
	boywJuhYCSlXlCYB8hIMgLdvNKl9L1y6+6UZE5faRaMzoIo2WpoSV7UgMvmrnJGoR7tUY60IAIn
	jNCl5FIzyrw9ij0xXDi8545FaxA//+IOrQ/9vwsXfEXkAtKj9AzVexnnKS1Jp0RYNPw79lpixz1
	0rUYjKgtpAszM4TnAdQOOJUBBEcryAKKNfkHWKiAXJd+3vKzRyj8o+EKodF9yR/iAhp/WZE5JAy
	adISJ9osrAvCzRxrUU8Qpu8nb2GJtWvy5qYXqxxDsocqApDT3476bA2R20saVpwuDv0jYaQvf30
	fBAh3cfm8RER7KzGK60G1mZIAPBE8=
X-Received: by 2002:a05:622a:5817:b0:536:78de:775f with SMTP id
 d75a77b69052e-55d8909c85amr187818431cf.15.1796158882574; Tue, 01 Dec 2026
 13:01:22 -0800 (PST)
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
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com> <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
In-Reply-To: <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 13:01:10 -0800
X-Gm-Features: Aa3M54on20LBUA81GLfFAyF9UQtZ3WhWp1ra5T7_a-TScDQkSeyAoWxXBMvMEWg
Message-ID: <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 12:24=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> Hi,
>
> thanks for the review!
>
> >
> > Right, it does not block on contention, it is designed to be used in a
> > fastpath with a fallback that would block.
>
> Right ... which is similar to what the hugetlb scenario wants. trylock, i=
f it
> fails give up.
>
> Just like giving up when trylocking the mmap lock fails.
>
> >
> >>
> >> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock witho=
ut an
> >> mmap lock already held. For now I'd like to maintain it as that.
> >
> > Completely agree.
> > This patch does not introduce a new trylock functionality. It just
> > exposes an internal function, namely vma_start_read() to the outside
> > world.
>
> I disagree. It exposes a reasonable function for a reasonable use case: t=
ry
> grabbing the VMA lock while it is guaranteed to not go away (munmap etc
> impossible). Just like trylocking the mmap lock.

Ok, you have a point. However, the way it's implemented here isn't
what I would call robust.

>
> BUT I agree that making this available to other users that might just abu=
se it
> is not good, and the use case is likely not important enough to optimize =
for
> this at this point.
>
> I'm sure we'll hear about this again if it affects real workloads and I'l=
l let
> all of you figure out a better solution then :P

Perhaps knowing how the VMA is guaranteed to remain alive in a
specific case would reveal a better API.

>
> Thanks!
>
> --
> Cheers,
>
> David
