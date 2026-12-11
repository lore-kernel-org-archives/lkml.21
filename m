Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005834;
	b=3UhQMnvgWzK4WAaVbuGZPQMz82DMHM+Rjg+VfsLPsQpYVaTxXjA18423gWBXqiJV9uaw
	 /aPI54AGKwIK5wvsPA0hnuHiRpg8hLN8mDSTZjnE5nwb3SG383/d0PfN+VJwPNw4A6miv
	 SXFgtF10gJF7kcPH0Be3TRVDAKB4MJQHzzhnCjJ6fYJIbjsRlvNF0t1r3j8T7WI0TJhgQ
	 p40sxpSQ3TfoJGlW6MeOBMYRtDhLFviYvMr1Z36tzwlQcxrf5MCoNeZIdBH96PVyH+pBz
	 bo1FsFSfZlHx/mf+rixb+1jPiY/AE9QmiVlIbyx+ZQUs8pj7YLmS3QTAcE0XqkgAKwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
	b=JBJjHicVPXKwfPvqHU8fvz1jN8vJMv5yEP7Z10JoNGSXNq81hUFW2mKe1Vx4vJSkbWe5
	 JJrrkIJcMvWINdWYmk+CscSKCIFYd6O3wOUzNc979EI9zFQGlrsTJhk2euNL+u5uexbCB
	 jB584gabIDpahgwY7QhLi6nDoLhZbuI4ROCIJ5MJ2l7nRnCY+gAP41roX21unBT5hJVbO
	 qDtU3ZDNXF9o8qTR/p2JDFPw5P6JYfb5Nkvg+d2HyZi3upiPuQgA0L8Hs0OO+sR/rda7z
	 gy3IWxOuEhnvhKC5P+Dr0+bYGrLA96X0mqCv3MMUVH3QFHGlzhTx6T8PiXYbK8CU+UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Vo/uhRc+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3ED606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3ED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vo/uhRc+
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so1299647a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005832; cv=none;
        d=google.com; s=arc-20260327;
        b=dVkj3rATY6JwiIkXNFllmnqPQ5tVdJbZyGObAkIhWIJTXlWgf1Q5PBSSWfJUcLk/RK
         Ap0ymbuX4YXUcYqnaNVFV5cqKvTUL3is4UZmNiG8bsBT3Y4rQnKKUSfpUpbF9VYDZzZf
         c47VC0Pm5+NLNJGE1ii825OEUaEeyKab/9tNuxsTVDl24Mj6ab0+Yxf8b5gktNwoOjDQ
         PtNu92/fpLRaC7jI0CwyTp0gbAwMw31s2dw5SihNdFdHEYy1thmsT4AQ9jx6ouBvYiw2
         3nWa4RZlq6jDyg/L/sta4w4kqN0CJSEs60ZDtD6b4i7TVZDc145jnBzOi0dbBfc+/8r9
         8+kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        fh=ta/rIDeEYOXw7KYy8Ab3M092dZJgGK8T5b22DXEvL+8=;
        b=p3XJxUZ4MjQEtPUzg1nD3mIP9dFzvd8NJul5YXjF9sFYtEZuiFyucQcT+ER2y4Cn0x
         kbSTAd1PWvy6kIpr5+TOK2gKBaoeu3Xz1eTdn1tssgGaDd2p40N7hlpXHh+dycAeAulU
         hEMarQayXaO0cR2fszPG2nfFZOFzWniAN8cFvA4HFUfCuJLD/GDonYIvvhQIbDKmkB2E
         YtVgHAZaF1x59DwInPas0nfA52xZ5l26zwUlzsAMs2Ibdl4opOnxA7GijpSkWrUQ3GhV
         7F0U0ruW2JFhCuMOZk+IxSAtbrTYflmHUc6o+yh5dLxziE1PrSws4XrSlnhBoPazJH5H
         Ut2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797005832; x=1797610632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        b=Vo/uhRc+VopvvnquOTDj4azMJbMMyr0S/0pnt+DJAVrH4rlI8NnHTTyfFVTRXGnqNE
         0ilVjKvh4NAKWMKVDpCLE1QkriJ3WxfX2jqFzHFARiKpeCzUwyHmlRg3Ks6BBQ5ZE0og
         k6ouHjwsNaEgz22+AmTKkKzEW4ftts456unRD6ly9DwAvu53u2eHiKPBSsaFqVmhBImf
         Ex19ViTGg5H/CNtqqHHcGc4K4JiKBYLkVwbD5a7Hoj3kfiFgCS5nz+XVIEwGiXIcWHpU
         CjGLipCH096mZ0MLHQ8kzj0nDHO7Y2NADSxvWBYu6rklz9dAn9oAWJJQvLsBTXw2ycKq
         74UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005832; x=1797610632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        b=TJe66GFluVmehxi/3cLX9aGsGhY3CQCQJVmkqmNt+0wax4K+aHIRgQgd2vEUgiFoMR
         eZHVXNBYpeqyHLN1uCNZM4OxIgwj40YwKdEHY3fUDwgxGxRYPRhn4U5ITTAKNW0eRL2+
         tWKECNhMrMwRGY8CMpus0Ddlc8xJBUxq+FgZF89uOEbmzgIFpAdHXqvdqfXzMZc8CvO5
         crki76h2tSF+WlABf/Mo/zX080XaqDTu55thjfKIehQyEfyEAyte5Oxx6IWN2wWkv+bt
         B42mpAIU3aHQlgh6wQaV4iJ0LLhiIQGcdftIHv5cRGqtRQYpdlBXhPfEIsTsswgwvkf3
         zmOA==
X-Forwarded-Encrypted: i=1; AL+hErFYRQp0r6OLGFzzqNVvRWSxqeMbGo5QFPlX2L9nr3HohxWfUnBqkSRMvVqNEIyMq/hgkCiRKRJtONOHflE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKk4rGi1UBVgw+D3nu80bJrIyrwsNgkMy+J2zjP5Shz2LEy8z4
	Ecw+udo9OLSbmpxxP7sY1m31+4WxVHKtf6aXtnfIjFnLalGZiOUGK8iSr93yK5XTLcunm+IUQBk
	OKEieq8sv3Z/WIRuXcx9Nt6wZIjpnNbPyQ+NzbQT/
X-Gm-Gg: AZFdTZe3mMbiE0NENa5iCkHZw6TdOPx+COyci94va7BaUVVb673AKE1XzgeZsQnK4Jz
	geMZAbzHPqdJrhE+zsRYYWABq3I2TzgnkySXVtRF/ve/Eizv7cVpNO0//FYJm6aBySyRD+PtYNf
	sqnNdqfcqJywgDKF0Y3VcGveZiQOezggQA8o5MSgHV0l3IwzsVWNBqg6KT3zoYdqm3+njkcUBfP
	2ks15cxReRChO/mzYlB5QLRuKBBw2BY4QDCQSvx1mxiESbjDMWPQ5+iZCXgohqZqfYtxVzeFnLW
	ERyR9WQSpmeCeU840WpQ7KjnY8OLmtSebODF3IR0m4xKcmjX2YWL2cFceu844EVlOWCVgzZgZE5
	SypeZC2U/PlC4rEQZng/Nx4ga39QS79qrpXcKxWZH/ASmtd8ZB+LkpJ6p+7gUwt/5lKhRoHMMe3
	+YED6nrw8TPWKklV+1U5gW2KgMsiWxbLLDWo8KfNFuyieNOXWnzUmUYzjgmhX4C7eEtGmJEBr9T
	kqqRB2cnc/byBeCqq5BovOLnhQQ4cmHyA==
X-Received: by 2002:a17:907:3ea7:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c55d10fe032mr248275066b.11.1797005831673; Fri, 11 Dec 2026
 08:17:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev> <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
In-Reply-To: <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 11:16:34 -0500
X-Gm-Features: Aa3M54oUKhjRD8ctrvtJzUnPt3ylhpe_0Kj8Sb2rd4FwoFME-NA7quVKXpRLOAI
Message-ID: <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com>
Subject: Re: [PATCH v5 00/18] Another attempt at HVO support on arm64
To: Muchun Song <muchun.song@linux.dev>
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song <muchun.song@linux.dev>=
 wrote:
> > On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> wrote:
> > Hi James,
> >
> > I've been going through the v5 series and would like to propose a diffe=
rent
> > alternative for the boot-time decision on arm64. The idea is to decide
> > once, from the boot CPU, whether HVO can be used, and to let the existi=
ng
> > section-based vmemmap optimization optimize bootmem gigantic pages inst=
ead
> > of optimizing them later with the per-folio path.
> >
> > Current structure:
> >
> > v5 disables the section-based optimization in arm64's
> > vmemmap_populate() because arch_supports_vmemmap_remap() is only known
> > after the cpufeature framework is initialized, which is after the vmemm=
ap
> > has been populated. Bootmem gigantic pages are then optimized in
> > gather_bootmem_prealloc() with the per-folio path, which requires the
> > dynamic "false early, true later" hook contract and the
> > skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
> >
> > The BBM-through-AF capability is ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE, =
so
> > a boot-time secondary CPU that lacks the feature clears the capability =
and
> > HVO is disabled; only CPUs onlined after the capabilities are finalized=
 are
> > rejected.
> >
> > Proposed alternative
> >
> > - In setup_arch(), after parse_early_param() and before
> >  mm_core_init_early(), check the boot CPU's raw feature registers:
> >  ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
> >  whether HVO was requested with hugetlb_free_vmemmap=3D.
> >
> > - Store the result in a stable vmemmap_remap_supported flag;
> >  arch_supports_vmemmap_remap() returns it.
> >
> > - If true, hugetlb_vmemmap_optimize_bootmem_page() records the section
> >  compound order and the generic section-based path maps bootmem giganti=
c
> >  pages to the shared tail page while the vmemmap is being populated.
> >  There is no late per-folio optimization for bootmem, so the "Optimize
> >  bootmem folios that were not pre-HVOed" patch and the skip logic in
> >  hugetlb_vmemmap_optimize_folios() go away.
> >
> > - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot CPU
> >  decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. If
> >  HVO is off, or the boot CPU lacks the feature, the capability is not
> >  enabled and no CPU is penalized.
> >
> > - arm64's vmemmap_populate() no longer calls
> >  section_vmemmap_optimization_disable(); it is identical to the base.
> >  Altmap-backed vmemmap is still disabled by the generic
> >  __populate_section_memmap().
> >
> > - Device DAX does not need in-place remapping, so the hook is
> >  HVO-specific and does not gate DAX's section-based optimization.
> >  arm64's vmemmap_free() already drops the per-PTE references to the
> >  shared tail page with __free_pages(), so the teardown works.
> >
> > Open questions
> >
> > - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable when
> >  HVO is enabled at boot?
> >
> >  This is the main policy question. I think rejecting the CPU is accepta=
ble
> >  because HVO is a boot-time opt-in, and the sysctl is read-only; the us=
er
> >  can boot with removing hugetlb_free_vmemmap to keep all CPUs. The kern=
el
> >  should log the conflict clearly. The trade-off is explicit: current ke=
eps
> >  the CPU and gives up pre-HVO; this proposal keeps pre-HVO and rejects =
the
> >  CPU. The benefit is that the section-based path never allocates the ta=
il
> >  vmemmap pages of bootmem gigantic pages (the late path allocates them =
and
> >  frees them at gather time), which lowers the boot-time memory peak and
> >  leaves more memory available for gigantic huge page reservations; it a=
lso
> >  drops the late per-folio path and the dynamic hook.
> >
> > What is your thoughts?

Muchun, thank you!! I really like this suggestion. I've applied your
diff (with a few tweaks).

> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON unavailab=
le
> on architectures that select ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO,=
 the
> policy handling becomes simpler: HVO can then only be enabled explicitly =
with
> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set the v=
memmap-remap
> support flag directly from the parsed value and the boot CPU's raw featur=
e
> registers, without a separate init step after parse_early_param(). That a=
lso
> makes the CPU-rejection policy an explicit opt-in: it only applies when t=
he
> user has asked for HVO.
>
> This seems like a natural fit for the boot-time-only model; I'd be intere=
sted in
> whether you think it's worth folding into the series.

Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
me/Google to enable this in our production fleet (where we know there
won't be mismatched HW AF support) this way.

How about this: I'll make DEFAULT_ON `depends on
!ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a small
comment). Does that sound reasonable to you?

James
