Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366062;
	b=VlBWiomvP0bYG1+yYBALTXJTACzwILQ9uzw6pKXahNHTZzn9fTVxQ8QW2ARzPyLhUI0W
	 Y0pAo79wMMYURMsNwbf5JMuAGj+FwYQJABJhKYhGIyHgHIR7Cpy/UioRcApkJ5JRhkKoE
	 jTOnJjD/HSdBWMaWgHumuF0SZqETBDAa0XGbxMt88CzYP5IGDOfwujsoHhqPLfl39VS/1
	 WY0JxOW56crf7wEDJ/rqSHIQGcdipfBomjiUi5eRq7jr5DWX96bxpEhsQ+osHb0EuD2s0
	 J6oRW3fE3/w4Zs+xRfJsbkwfENi7kbkRKbbfMiYN7K6F29UqWWdouimg3LSnGaLkFHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366062;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Y2V8F4yZM9cOObkxHAYYb1/fAEySSRJMdsSGpvOYnf8=;
	b=Wyl0uQUjqaFVj9yuLQVQ8DaSTMJqyKZcVfpLViFTQenh+5dTeAW1l4j025vrUarmG7PF
	 xYMLqmsW7RTVGjigcMNJbHvYOYFi/lrJmd0gM+fXHGuFXIfk5cb/SBCwNHQDETZCl4tX5
	 OFKJ+HLPecLk/VEGQNZ7TjiVZiGdUsibGGVxHEjVYgLA0S1nAyRD1C5ll3TVyoAXde06X
	 aSUeCUbdo+ewJyKe84fvO3QX3ghxeuD2k3ODKAfBtpD9EBSyNGilwRevYfwaUAS1ggvS1
	 w/pblPMPGuqg31iNng4LU5HGbnGFMULUl1pRwR1CuOZalucfSkkk/91rA/hCb4OCLmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fN4um51x;
	arc=none smtp.remote-ip=95.215.58.64
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD309606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD309606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fN4um51x
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=q/5g6ADhJ23vi6PH0CkgMxsdJO9jvFTcRhuaATsp8iY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366059; v=1; x=1796970859;
 b=fN4um51xT1qrTclJBE0dmjfSe+Gj6IcnD4srfFSL4hu9LvIrBD65fUqCzttsxq2c/oiGFx6F
 ERwZvlmJEHQHf8M+nOYJPIQyBZoDEP+2iU73ig12V6EFzX/lAR8oAvO6+SmOBcvq4OnXIq2H8aA
 9I51DzHuWl2I/stxB7QZ1NGM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 581ab79c9f1e78e3;
	Fri, 04 Dec 2026 06:34:19 +0000
X-Mizu-Trace-ID: 581ab79c9f1e78e3
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 34/35] mm/hugetlb_cgroup: charge faults to mm->owner
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:33:45 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <37685587-2A0E-426C-9A26-713AA1C64FC5@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-34-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> We can bypass hugetlb cgroup limits when a kernel thread faults in
> hugetlb pages for a user process: __hugetlb_cgroup_charge_cgroup()
> charges the hugetlb cgroup of current, and kernel threads usually live
> in the root cgroup, which has no limit.
>=20
> For example, a KVM's async page fault repeats a fault of a vCPU that
> just failed at the limit in a kworker, which then charges the root
> cgroup:
>=20
>    vCPU thread                     kworker
>    =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D                     =3D=3D=3D=3D=3D=
=3D=3D
>    __kvm_mmu_faultin_pfn()
>      hva_to_pfn(), FOLL_NOWAIT
>        hugetlb_alloc_folio()
>          charge fails
>        KVM_PFN_ERR_NEEDS_IO
>      kvm_setup_async_pf()
>                                    async_pf_execute()
>                                      get_user_pages_remote()
>                                        hugetlb_alloc_folio()
>                                          charges the root
>=20
> Let's fix it by charging the hugetlb cgroup of mm->owner whenever we
> allocate or reserve for an mm, like memcg does. If we don't allocate =
for
> a specific mm, we use current->mm, again like memcg. Unlike memcg, =
which
> falls back to the root cgroup, we fail the charge if the mm has no =
owner
> (anymore), as we would otherwise bypass the limits again. As mm->owner
> depends on CONFIG_MEMCG, nothing changes without it.
>=20
> This changes the charged hugetlb cgroup in these scenarios:
>=20
> (1) Kernel threads that fault on a user mm, such as KVM async page
>     faults, kvm_xen_set_evtchn() in the irqfd work item and
>     iommu_sva_handle_mm(), now charge the cgroup of mm->owner instead
>     of the root cgroup.
> (2) vhost kthread workers, which join the cgroups of the task that
>     created them, now charge the cgroup of mm->owner.
> (3) With cgroup v1, threads of a process that are in different hugetlb
>     cgroups now all charge the cgroup of mm->owner.
> (4) Processes that fault on the mm of another process, such as a
>     userfaultfd monitor (UFFDIO_COPY) or remote GUP through ptrace,
>     /proc/pid/mem or process_vm_writev(), now charge the cgroup of the
>     target's mm->owner instead of their own cgroup.
>=20
> ... which should just be the right thing to do.
>=20
> This has low urgency, as it only affects hugetlb cgroup limits. Let's
> not CC stable, as this might not be particularly easy to backport.
>=20
> Fixes: 6d76dcf40405 ("hugetlb/cgroup: add charge/uncharge routines for =
hugetlb cgroup")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

