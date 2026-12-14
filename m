Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258433;
	b=Kba5oLZctoiBte1b1mXWFuN6SLuuYRO+WyPh46hgrJ3CStZYFv5Q53xf9KmoiikOeIGy
	 +n7veo8gR7neDwlk/FSTsG3a2R2IFizClMeiTRXwGRY1SVyerv3pDb7nA9YtD9fxBjgnl
	 ek2TPqq1zSPFytIM2FnlXopXt1OIoXtFajys0YOv74r7T+4i/lCFMS8oJrVU3YLeUa6cI
	 07Wwh3Bd9p5+eJQh07RcfImjRkCg5jwGKPa8lGkZYbG3uots/PrM+ggmMMNHMbWXHIimH
	 2UPFo4FJX5F9kgY0giHgYO+Dy3uj+QCPptwKtqc5Je3kTQppeW0ESisj9rd1mOhrysA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
	b=oYdPmjAz25BvgxXO4J0FZ9z4QypCGb+YVCoRQqQPRmuNegbNUeTSvhBZ+BYxmGwx27vF
	 dbrcYiH8GLvnq5e5ToL6J4vXFMJGxYZUp6JPm7Uw4O2t6HcbP5M/Xke4pwP8kcAQY2fWQ
	 99GZQRYbi7efGq6uL9MIwK7iyKo3dFGs8s/eg3NuZiSNDGUfGr3UJIoIxuw7bpCks/rX+
	 vdozBPT25WAe8ksfIayhuLkEEOCuQuDsY2sQcYXEtFN9hxc8fM34z4cBi1juK1xyNMrFr
	 8ZcXAvNfMLH2HvF3PnKZDAPqNh20T4wnNQuwzqK8ZxysmFfoL4OyMxNBZfiWdR0Mcgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jxykEcl4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C18C606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C18C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jxykEcl4
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c525b413cceso515087966b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:27:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258431; cv=none;
        d=google.com; s=arc-20260327;
        b=EKsogtt7KVSmLaqp4B6NgOeGL9G96ElFXU5F4CGRl8YHRiO+uzmBo2vpNNkl+kw4kf
         H3gA+6IFeZxow02wFA78QYAbiIII2Ys+FTFo1InVIKBzxNFyJaI6SfX/kMSKOg0fCP/T
         b0dAKZgfMmNTL5htoekckTAUzlaEN5mxMuXd/TB2s51aEvwM9i+Mp633WGhfyXmhxTOQ
         i0uq7SkBHQ4Yrd9mk76ER7jJZkljqr1yfQUFdeVqqk+qmG/4Kf88exOm0rsqB7OmdsCL
         rEIK01qTGomiy/Zi1KtemkVS+veJgHK9AiCV5hZ1WG3mA10Mc2k5Oa9aNcnmXdmf6uYb
         h6KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        fh=kxkiSmHUFZKhSzjSelczEnplvQZklCa8h+rcwEpFh4E=;
        b=THbitK+L78XpHbf31ItpCPnPsXTYm/CbRnEgCOrc3ElgJpHZgyrBfgQN8fBBc1wkKx
         nkgmAKuKEVeN/UDXaVK9Tbo+fS4kfbvJKqwM0Pak1C6DLhlgHGLJ3lSDA8SBClD8a9xm
         rzt1/95RdNtpOrecWE6hNP2vnFv5/1RN4tfjtHulXFEtvGHsNs80ORCKJ5WoFDDEFaEd
         w6YFXDlqUv+v/PwcokGyVkQTz8oBdTwGc9lhD21JSDT8uPl2AR0tfKX3/SJ0t2mAgtml
         NVKEdPt6W837niXQnCHB0ROcz4hfF04kORdPI0kcw1CZ9VhnjZ2f33wLVryiNF9w9as8
         nP3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258431; x=1797863231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        b=jxykEcl4b5S7fRTBQmPZQ5Makovq3hCf2rO/ry6BUcFx2HnhFH7TN6xcrTY8zFbeKE
         qo7r34j9bVqAySCkySob7ZUwOEs4lD6pqgvb3h5JiF6YpiJ9NgsrTZB6NaGUAI/4BIck
         gPyHQUYyosaLATL7/gODhviMOtCdtnNRfKXLofKPjNuJiHXuOiVM37qfZpSUPmpbe9aa
         AxQBBwlVvLxVbHoJjLQTzLkhzstBLvco/k8m/E3AlLWhnTBy7IeM7CJ2taaEN3LejkJI
         Zo70zFRIxgE2jNcbOYKRYtghrA+jJABAXQ6Fgf/OxQiDqgfpNylaYY+Y5ytboqRLJoAm
         uv+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258431; x=1797863231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        b=yJiTpVVVkn0uc8BNjfo75QHOTnLVyt76SDAkqrVjtEwFl8YxcB/+lTUGNOfQFY+OoX
         2+1gO5fHR11+/E54sZ5VrKoybNJ6zhGRCgFnefx1UB/bIIFEVi80lo8RVyYJo7+r5bcF
         GNl4fHoggBX1+Oi6+QpN5ZyNDJPuw4ePnQ4kGDO5b662In+tv8MLZkq+/1sCydgD9pf2
         XJYOdT+5MmqDDo03y5wTCgpeQ8fWy8ZTI+dzqs18m8XH6KwH9/Lo67q59XqKGfgbjUgV
         Ghh7BLQkaQSRvpr/P6GNRGHamzJhYvu173ix0r9/+IvkTcU7hd2GKCNrUeDlgXJuTI5c
         o8Bw==
X-Forwarded-Encrypted: i=1; AL+hErHMkyySWDXvBCPYk3VtLVwTAI+P7KpiqVuDNCi73YY1WCPwZ9pXTnhb+9pZtXDDRbKg4ch+6SoNtLIUdtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDItQcBNrLCyDdJxAyhMTxNqUFRJrLYWNf0lJU9Vgj/hC3ldW7
	9XYU/4OygdMRCSvIi87LUkgyqryBwvL91ZFvlItEHbaOQX+xtbsgIQcyDdmfUtl2UqzsD5ifzZf
	h8tpzLONTbST8dB/AvDzdiLxc1brUyOztpTc88WJD
X-Gm-Gg: AZFdTZcyrCbSJB5KWRjMcsycY8gKC06jtwuZo/Tr+vYXsWCz69JyV7vda1ae/+LoYTA
	nDAESdGyMkNa7dY++XxMIBXuU6EJ9idJlZjPW2BGHYHf0lBJKbLUeui5hKuhkZx6O/LxPYGvfLX
	tP+GNdyL9DmfzExMdFKg2Edf5cGRohleRuxffYfzQqW/gbOGZv3fVC/Tysw93petYbaEfXg9Svi
	L09U8dfje3qeRLVt5I+JA0wz9umIi07gz22WUooTzdYQIHzf2nnsIn0ckzOt451wcTSQibb8zZ0
	v3lFOq7siafFtQcuyps9FTUScHqQ58vFFaJDcGfXGQ1Vf20+n5Ydb7birUDQhqh84l9uk7KeVyq
	0XMxTPvu9PP6zLm4plZSBk6Eb8e7FsSiLs3uK2sG6deN7bIhEWM1eEjwSgXIPGeVjZ5LkeU2e4R
	Gau9kuGmMUpStEsHB4UImY5gDkYRfZWHSjO77KUuasxAD3m578yixC0bmuFZNMHOD01Er4zPs=
X-Received: by 2002:a17:907:c23:b0:c50:aa10:d898 with SMTP id
 a640c23a62f3a-c55edb27b94mr548963866b.26.1797258430770; Mon, 14 Dec 2026
 06:27:10 -0800 (PST)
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
 <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com> <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
In-Reply-To: <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Mon, 14 Dec 2026 14:26:32 +0000
X-Gm-Features: Aa3M54pC4Chf_ElPWXRL7MK_I75tMuRZIPo1hx_17-FQgXzHlXPBtKPrOvH_xpQ
Message-ID: <CADrL8HWV5TnZEa8BDNKS5eU-Frx8Wm+dO6iHCp2+LRTA=K+KpQ@mail.gmail.com>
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

On Sat, Dec 12, 2026 at 4:45=E2=80=AFAM Muchun Song <muchun.song@linux.dev>=
 wrote:
> > On Dec 12, 2026, at 00:16, James Houghton <jthoughton@google.com> wrote=
:
> >
> > On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song <muchun.song@linux.=
dev> wrote:
> >>> On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> wrote:
> >>> Hi James,
> >>>
> >>> I've been going through the v5 series and would like to propose a dif=
ferent
> >>> alternative for the boot-time decision on arm64. The idea is to decid=
e
> >>> once, from the boot CPU, whether HVO can be used, and to let the exis=
ting
> >>> section-based vmemmap optimization optimize bootmem gigantic pages in=
stead
> >>> of optimizing them later with the per-folio path.
> >>>
> >>> Current structure:
> >>>
> >>> v5 disables the section-based optimization in arm64's
> >>> vmemmap_populate() because arch_supports_vmemmap_remap() is only know=
n
> >>> after the cpufeature framework is initialized, which is after the vme=
mmap
> >>> has been populated. Bootmem gigantic pages are then optimized in
> >>> gather_bootmem_prealloc() with the per-folio path, which requires the
> >>> dynamic "false early, true later" hook contract and the
> >>> skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
> >>>
> >>> The BBM-through-AF capability is ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE=
, so
> >>> a boot-time secondary CPU that lacks the feature clears the capabilit=
y and
> >>> HVO is disabled; only CPUs onlined after the capabilities are finaliz=
ed are
> >>> rejected.
> >>>
> >>> Proposed alternative
> >>>
> >>> - In setup_arch(), after parse_early_param() and before
> >>> mm_core_init_early(), check the boot CPU's raw feature registers:
> >>> ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
> >>> whether HVO was requested with hugetlb_free_vmemmap=3D.
> >>>
> >>> - Store the result in a stable vmemmap_remap_supported flag;
> >>> arch_supports_vmemmap_remap() returns it.
> >>>
> >>> - If true, hugetlb_vmemmap_optimize_bootmem_page() records the sectio=
n
> >>> compound order and the generic section-based path maps bootmem gigant=
ic
> >>> pages to the shared tail page while the vmemmap is being populated.
> >>> There is no late per-folio optimization for bootmem, so the "Optimize
> >>> bootmem folios that were not pre-HVOed" patch and the skip logic in
> >>> hugetlb_vmemmap_optimize_folios() go away.
> >>>
> >>> - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot CPU
> >>> decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. If
> >>> HVO is off, or the boot CPU lacks the feature, the capability is not
> >>> enabled and no CPU is penalized.
> >>>
> >>> - arm64's vmemmap_populate() no longer calls
> >>> section_vmemmap_optimization_disable(); it is identical to the base.
> >>> Altmap-backed vmemmap is still disabled by the generic
> >>> __populate_section_memmap().
> >>>
> >>> - Device DAX does not need in-place remapping, so the hook is
> >>> HVO-specific and does not gate DAX's section-based optimization.
> >>> arm64's vmemmap_free() already drops the per-PTE references to the
> >>> shared tail page with __free_pages(), so the teardown works.
> >>>
> >>> Open questions
> >>>
> >>> - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable when
> >>> HVO is enabled at boot?
> >>>
> >>> This is the main policy question. I think rejecting the CPU is accept=
able
> >>> because HVO is a boot-time opt-in, and the sysctl is read-only; the u=
ser
> >>> can boot with removing hugetlb_free_vmemmap to keep all CPUs. The ker=
nel
> >>> should log the conflict clearly. The trade-off is explicit: current k=
eeps
> >>> the CPU and gives up pre-HVO; this proposal keeps pre-HVO and rejects=
 the
> >>> CPU. The benefit is that the section-based path never allocates the t=
ail
> >>> vmemmap pages of bootmem gigantic pages (the late path allocates them=
 and
> >>> frees them at gather time), which lowers the boot-time memory peak an=
d
> >>> leaves more memory available for gigantic huge page reservations; it =
also
> >>> drops the late per-folio path and the dynamic hook.
> >>>
> >>> What is your thoughts?
> >
> > Muchun, thank you!! I really like this suggestion. I've applied your
> > diff (with a few tweaks).
> >
> >> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON unavai=
lable
> >> on architectures that select ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_=
RO, the
> >> policy handling becomes simpler: HVO can then only be enabled explicit=
ly with
> >> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set th=
e vmemmap-remap
> >> support flag directly from the parsed value and the boot CPU's raw fea=
ture
> >> registers, without a separate init step after parse_early_param(). Tha=
t also
> >> makes the CPU-rejection policy an explicit opt-in: it only applies whe=
n the
> >> user has asked for HVO.
> >>
> >> This seems like a natural fit for the boot-time-only model; I'd be int=
erested in
> >> whether you think it's worth folding into the series.
> >
> > Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
> > me/Google to enable this in our production fleet (where we know there
> > won't be mismatched HW AF support) this way.
>
> We still need to configure the number of hugepages via the command line, =
right?
> Why can't we just add hugetlb_free_vmemmap=3Don to enable HVO while we're=
 at it?
> DEFAULT_ON only saves that one token.

Right, but it means I'll have to go and change the command line
configurations we have in the fleet (or carry a downstream patch). A
minor inconvenience, heh.

>
> Moreover, regarding DEFAULT_ON: I don't think most distributions will ena=
ble it.
> Since it only makes sense when the user already knows the hardware suppor=
ts HW AF,
> DEFAULT_ON seems tailored for customized/private kernels rather than gene=
ral-purpose
> distribution kernels.
>
> >
> > How about this: I'll make DEFAULT_ON `depends on
> > !ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a small
> > comment). Does that sound reasonable to you?
>
> Therefore, I'm not convinced this change is beneficial.

I'll just get rid of DEFAULT_ON for
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, that's fine.

Thanks Muchun! I'll most likely post v6 in early January, and I'll be
a little slow responding to your feedback if you have some more.

James
