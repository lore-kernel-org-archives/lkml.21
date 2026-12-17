Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523925;
	b=yJb+4rADUNB9sNElB4ABgJGb1VhbX3UcAnrnF0CkOVP9oluRtsjxfy0fD9wU9bEN+PDW
	 rlt/hl9CJBhEQtCnI53TZHcm6GI6U0SqYGz/kicvUmD3y3LywLny32y35EVnlwtpWqgs6
	 X7ll69X5GkrD/1xrQKnB6s/oh+iveZbNsaSXdTVgxq1l2K6zfAyMswVRtnt7xFY89R2I7
	 LGNdB7G5DnVfRJeD7XHHB3vdERNnLufd9jn8gMToq9aJSc6w7da0duEoRoB+9H2As3vDG
	 Z80XdDjmlvUfPLo72XJBb072lVNt4142bFSYA97dA/MyAlJeB+GY0JKtDq0emaxiyDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
	b=FWmUgxhC45TqK6R5Y7Zul/qUVabbhdJf3i51xmtkUO1FU1dc0IP/3lhBJ9m3d0vIhU0k
	 dkdIJTQdddDc/vNnjsWGYcsg92uQ5Ty82cnrx9CCYWGx9XTXCEJZVUWOf+g8R9/b3Ve8N
	 ovwmF+5EjeF+bf7dIrA96i5h/pNRnpnjv0x5cnyt2e20dzaochXXap4NhLTOItkyedWqU
	 pvirkfYiZIBDBEqAKfowsG1A6l5I8KkYKPUbsDlGRjFZgQ7xucvfZsig0KZiqo/p8jlwT
	 qGIKYNyT1yvSwuq/UvLG3vJ1k+l/Ry6Mwy09+kSZY3gUFeKAShK+Abauvnr02/2LGIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KMtJ7ozE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEC2606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEC2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KMtJ7ozE
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92446832f5cso7353516d6.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:12:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523924; cv=none;
        d=google.com; s=arc-20260327;
        b=pjFdTW84kg49sqn4BES/uMz2p+FUDpDLO/qh7RsW3sz5NvaKzsflZ+SmnnZYTbu33m
         Esnbt6Hc2Cr3MV0IqP2R+iJPMXFyd/jXgKdLJOpZNgAy5n9AUXsdNqfyV0cAvwocu8pH
         Y5/e0nQGVAYbVbXsMcZEVDyrlHWCAGpbTH3Ra6O5855f6ns+OeXBkcEM9k4RvwKwalkJ
         FgFijC7Y+7YHO8dZ5G/iY+7dxlWfZvQGLYwEvgaPaPBg+S8BLQHVVieVgCRki8KKrC65
         B7P0Ykh/Lea6j+r7HUq5p4sldmDUWcLYCS5QKMgL7BmqDpYb8lxL7/OAXJYk6aDiSrOA
         FWvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        fh=KFTkDKSMcPYp+VwvgkS7yzzlYjhthvdiBfPJGelXTmA=;
        b=oPURY2v6hcgjAh/X1pwcs9La6qf4y0aTJazM41EOsRKTYuYgZ8d//3pRuTLeESXXjs
         +g8B7zAuMIlJ3WXZ5mbFzTxobGP8FdWOFGhxsoV1Pl+Cyr02gXXPwdm+YmHPzvBo7pqC
         iOoeAnDbjn8tRO/SwkwC7sJeCMdNhXoNHg8WkWF10ZlsyDIQa/BPXxLr4q9TngmmsWs9
         BthsIAbHQR9p9AUXOswsiHcuNJf/bgmv8TIrmCuR7Hx7pa6t5038/REjsOrv3RoEqztk
         VGctDF6sNTYEmbp6JWDRzrIQkDrCg7ujdQvDITJAx5lR88CjYIIwa9X9UJQNuVjxlTfu
         xaHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523924; x=1798128724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=KMtJ7ozEb7VGLS4ixVioFdOvaP3goh1RJIqu5VSuC+3zXUvLGT0UvDOfI5Ik8SzSLr
         bmf9wTAFybN3DFD/HmsGEw0LSc1jQ2WWoaZjarLKI6H9pjDCTTAYv9pLZ8cg2JbvKwsw
         6ZjhMc5TElm9Y9+ldGtIy2So8EWjKnyB3B9uyHPwzogIwpr4Lb1yQ00S0dHisgPP38vU
         /LZCGaIxcftMD23DjezJ0KjqIvXIhAp04wzCUIQssFbbNOVchxpEy5eUmmz/dmbWNPrM
         FpqO/qor+E3j0r82HHDnP9l7QfKdVyyjj0jcC6mc0j2fr9iFYByuhPeh8cFtpgTJEH1h
         /W0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523924; x=1798128724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=novPqCP3cfqNXk3Wa3eBUIQAq87QzoDz8HfiLw+drJPlkMcjcL5GYtKAaCF0RQlABP
         Ks+EgXfFAXry36mUnG0t+jDdvow6NJm5HwsOG6luqUjdIu+vrkno+smeQ1kALWRrI0Ru
         0emifiIWvB2kaMqIaRwmtDejJXFGUSRfIHx2IIprGvQUxzBqarxhfH+6sP03zYFW+3NM
         u+4V7x3X3zVIyQ7PKqh83BaN2BHy8YfqBHzCVOKmyPsnmiQZvnXnvIBz/qde7btMJBBG
         FvOsRgNHrIMqi9DXpE2IZhf0vfduhCTwy+i/LK5A4HRIFuSokpgmx2Srlu6RCY6y+yRC
         wIAQ==
X-Forwarded-Encrypted: i=1; AL+hErHlDSOSjMjVa5YxinT34Wkz+klaedj0nTCs32CjCCg1OVqIEetNv27Yz4+Nnl9Ob+laMsWyWw9uiokGDMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfAR77CU75PQVt/yR880XhYOiBbnOe+QI7dIl7LU0bcA9Qkszq
	cGJ5hNf8qXJF18VeeGwHfrXa15cRGhvyvsf6VHnIzi4he4YW1q7EPcxksUJiYIxCYJqK3NhTZm8
	nKy0AKg9DwesSKwuXPNA0xlXV+KITAjlHlgwKC6mM
X-Gm-Gg: AZFdTZdu1kPOmDAbrd+zcAnlyVSUyin6Kuc8LC2cAAllNdVC8gVAVeGCaXFHRMwo4st
	pMuyeIVNHLPQAPwZg3go4QJC1zp0P5Oh36kuJjo25mVAgcR9nOBeJZRcCoGBQvt1ZEbPfbcGgm6
	58h1VCUA1h3jP2O2b5BvkmKPC/+alISASZXIwo0fcPDsqKicIpY/KdetHZBr1OoWaBYCpAfRF0g
	0BDrPwp+uUDzL8zBIptudt061B7aaUn6l0Xu1G+kDbzmF8pDFI1xCbs94XFOw/0fyLO3bnQNQaR
	JN5OjrkJ5MzXdWnstwypdPO8ukT4b2s72FQYvLTyvARShDJPH/Ai19Dv5zwYCDHzuMaO2MDckKr
	KaaapC0nrdC5Ovtar2x9PezL8qUkKUU9iUlkxJUBYBb14bOKpjlktq/uVqrZryEhNIMUNWQtNI/
	Aw5hxyg/e4ZSA=
X-Received: by 2002:a05:6214:428f:b0:923:eb8e:ac27 with SMTP id
 6a1803df08f44-92453389733mr41643716d6.39.1797523922802; Thu, 17 Dec 2026
 08:12:02 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:12:01 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <ayPy3eSzEWcAfZCw@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org> <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org> <ayPy3eSzEWcAfZCw@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:12:01 -0800
X-Gm-Features: Aa3M54opDRC95X4m46Y5cQ1Nuqcy0vYuIrCiwbZRyFAjv-6gCADK-FxxbpGg9cU
Message-ID: <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's cgroups
To: Mike Rapoport <rppt@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hongfu Li <hongfu.li@linux.dev>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, "Gregory Price (Meta)" <gourry@gourry.net>, 
	Dave Airlie <airlied@redhat.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>, 
	Luca Boccassi <luca.boccassi@gmail.com>, jackyli@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Mike Rapoport <rppt@kernel.org> writes:

> On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/17/26 09:36, Hongfu Li wrote:
>> >
>> > =E5=9C=A8 12/17/26 16:05, David Hildenbrand (Arm) =E5=86=99=E9=81=93:
>> >> On 12/15/26 11:29, Hongfu Li wrote:
>> >>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>> >>> IOAS has no iommu_domain attached. An IOAS that only serves emulated=
-IOMMU
>> >>> devices, such as an mdev, has no such domain, so the first access ca=
n come
>> >>> from a kernel thread instead, for example vfio_dma_rw() in the i915 =
GVT-g
>> >>> worker.
>> >>>
>> >>> memfd_alloc_folio() then allocates the missing folios, and the huget=
lb
>> >>> reservation and folio charges resolve their target cgroups from
>> >>> current->mm. For a kernel thread current->mm is NULL, so the memcg c=
harge
>> >>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker=
's own
>> >>> hugetlb cgroup (usually root), instead of the mapping owner's cgroup=
s. A
>> >>> process confined to a hugetlb or memory cgroup can then bypass
>> >>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>> >>>
>> >>> The series makes the folio charges use the mm that owns the mapping:
>> >> Is that only a hugetlb problem or also an ordinary memfd->shmem probl=
em?
>> >
>> > It is also an ordinary shmem memfd problem. Patch 1 handles the hugetl=
b
>> > case, and patch 2 handles the shmem memfd case.
>>
>> Ah, I missed that piece, thanks.
>>
>> >
>> >> Charging to the owner is just like what we do during ordinary GUP, ri=
ght?
>> >
>> > Yes, charging to the owner is what ordinary GUP/faults do: when a
>> > fault or GUP faults in a page for an mm, the charge is resolved from t=
hat
>> > mm (vma->vm_mm / mm->owner), not from the task that triggers it.
>> >
>> > The memfd folios are populated without going through a VMA fault, so t=
he
>> > series uses the mapping owner's mm recorded in iopt_pages->source_mm:
>> > patch 1 passes it down for the hugetlb charge, and patch 2 sets the ac=
tive
>> > memcg to the memcg of its owner for the shmem charge.
>>
>> Ok, so the general idea of not charging the caller makes sense to me.
>>
>> ... but passing in an MM to memfd_pin_folios for charging purposes? That=
 looks a
>> bit odd to me. Why not pass in a memcg?
>>
>> But I also wonder: shouldn't we have a different mechanism to set/rememb=
er who
>> the memcg of a memfd is?
>
> It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
> charge remains behind which is an issue for systemd's fdstore AFAIU.
> Adding Luca as well.
>

+1 Google does have this issue too, in the context of guest_memfd (or
guest memory in general).

>> I have the faint recollection that this was raised before by Ackerley re=
garding
>> guest_memfd. Let me CC him if he remembers what I have in mind.
>>

Yes, thanks for reaching out! Jacky and I raised a subset of this
issue.

=3D=3D How we had this issue with guest_memfd

* guest_memfd is used for guest (VM) memory
* We want allocations to be charged to the guest's memcg instead of the
  VMM's memcg
* We initially did the allocations in thread configured with the guest
  memcg, only to find that it still gets charged to the thread group
  leader's memcg (in our case the VMM's memcg)
* Why: all threads share the same mm, filemap_get_folio() charges
  current->mm's memcg, which is the VMM's memcg

=3D=3D Why I think this issue exists

I agree with David, I think memfd_pin_folios()'s oddness begins with
mem_cgroup_charge(), which accepts mm instead of the memcg directly.

This nudges callers to make allocations in the entire thread group to go
to the thread leader's memcg. filemap_get_folio() also got nudged to do
charge to the thread leader's memcg. guest_memfd uses
filemap_get_folio() so gmem also charges the thread leader's memcg.

set_active_memcg() could be a workaround but that seems awkward.
(Looking at get_mem_cgroup_from_mm(), maybe the part that considers the
active memcg should be refactored out of get_mem_cgroup_from_mm().)

For shmem, is charging the thread leader and ignoring the configured
memcg a bug or feature? Now that shmem has already been charging the
thread leader, is changing that okay or is it a userspace breaking
change?

=3D=3D Sending fds is a problem for us too

We have exactly the issue wrt sent fds that Mike raised. Continuing the
scenario from above, we always want the guest to be charged for the
allocations even if the other process (a little like virtio-vsock),
touches the memory first.

I think for IOMMU_IOAS_MAP_FILE it is a bit more obvious that the file
being mapped by IOMMU_IOAS_MAP_FILE doesn't really belong to the
mapper. When the fd is sent, it isn't that clear to the kernel who the
owner is.

=3D=3D Fixing this...

I would prefer all fds (memfd, tmpfs, HugeTLB, guest_memfd, etc), to
have the same way to handle this charging.

Jacky (IIRC) had the idea of storing the memcg at fd creation time.

When this was discussed at the guest_memfd biweekly, David raised the
issue that if we were to track the memcg, there will be extra complexity
since coming from memcg offlining.

>> --
>> Cheers,
>>
>> David
>
> --
> Sincerely yours,
> Mike.
