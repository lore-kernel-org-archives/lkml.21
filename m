Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882193;
	b=TlSuO0TJWX1U54+pOXxMjfLPBg35IPm4CnvJV4N55f0VipTUVgPv/pKjE7UjiTzgPEY5
	 5yBrWI0MJ8ijiBBBUi7FbyqCAY8Xw6OgLkNAa2SNuASbUa+6+5uJhfiPCiR4q7aRLzp8K
	 HgN52Iux6tw0IxKCWdqBwl9bTcFxOyzqR/oNyMz5WfGFqBoq5q4gvYZiWhHqL/3WLJl/w
	 IzPmz5l9UcFKIrrQckA78xSf2IGj2h90iPBIhXLCNv0/HUzWjuGACVaG/xm2IV3bdxN1D
	 sA5YPqfJ/FesBIiqTazKDEBuFC3nUdnCgIdkd8Fp1QSgpLBziz8qqe2B+CfmFgMK9lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
	b=JoGdeF4PgnNUZz4imTEc3g76KStaDupEunTicUD7YvEs2eRjuiTXTXOzqw+ezy2GmtmZ
	 YdzNDG8Qmn7fCOVLUSHRKYIQO1PE6YbpnCp4/2ot5m1FEUbfFw7khG/6NtZGx0YxTZ8f6
	 a29KmF75dXjHo4MYwiTPjcoZyYxvzvhrCx0VbIH7DW+3cCs8hkDPGTTaK+4cqNX/wqXpq
	 1Lp4ZZWKPBWkRqGK4iTdNa9sVyajM2GSr+oMsAicBL00Fr4Gg63E3/aRa+/Ob0dfBR+Kb
	 OYM/X5vByL9GghdrkmZVDGI1J6vpGR1v7+pNcv38Wr0L1W+TG/tURWN1n/aAPQGQoiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCrGIzwe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29F6606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCrGIzwe
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6cf97531cb3so4165a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:43:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797882191; cv=none;
        d=google.com; s=arc-20260327;
        b=JowQN/Tnav85JoKrdedBAssEdeiGUp8cn9uTEW76NoQO5gVUq3y8ETAlusmjZvjSI0
         lWmBrCn2TQuSfpW1HHTDcs1+QY6ZWei6Ffjc8F/Azs8dsqGUQxw8O/MaTQZCKuaI7GX3
         5GW1r2CCEJIIWvHTAatUFQpuGvdAYPt5txRqL0ov8wnhClWinTNARRBYDXeZlxFAxUMG
         FufNHZ3YrwZ8VSfNR53WowFpSAvqifZAN9U6XGYgszyEZkq9o685wGg7tnD8EeyrLzIq
         MNdadANwmd/WPEbBwzQqxWBOXBDTy3O5f84yjSm7AxJq1rJzhtZzgVDupa4/92Es30h7
         qkUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        fh=JWpR2UZr3Zbo4hz/GkkrBuF+gCWWOBrPpud3QqeYlts=;
        b=JcNqsOZcpCI05voc7LQSUc2tTrbxppByFYsbs7ErwXQWVwnA0pexN05HTy8518uiRQ
         Egyd5xHvL0xwsC8lUdRRPmRViFgFtgYk9MYRuzEr5AyrCx79kdZLDFcvSsoG2SDUdw6n
         Oa52XY5EsIPXPq/qcv+c7QJcvTu7jPeJ45Bk5yZw3ba15ChUD/1sbx9W/NyrNFK/O2G6
         REfY4tgkhTMsAHESg6EwrPsAZvWIzv/afpFz8mQGN53LHdR+dAeIL99G8YVhx52aWcrw
         zxH8PGupVSkKkayfHRKQVDt4b1eT++694kUK9zQK6bySXDTO3rg2QYY9M4ipgLqv0gED
         3s/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882191; x=1798486991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        b=QCrGIzweTOufrEAj2QUvHetl2QV+3hDBJa8wuyKaihxSXzBUGsbSQahUd6feoh3V/c
         WjRoaZf+CWbiId6uFmcnN/685YLuXcrkGTL2fk99QEoaJpmRYsjOkfrvOqrG1zyg9ALS
         zJF8gU5dg5AFvZDx6ESeP1EXcHuBZVbJCoJMr56jnIDmxgeqJKA3oa1O3kmm3f84+JT1
         qIlulEoEoFAnY92qMERJZ5YEv2cZmCY52ZH3m/fcXyvmPWKJfdj2I1NW29/Jk8eUuAx3
         hbkCa2TycuxbWHiwJSFPzA6TqQfIrDNNdxq+fIrrFSWbKEAJOGQfEdTCzdPREeMz5c7Q
         aPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882191; x=1798486991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        b=Kf9fgCJpFU1LmA6VYp58GxVm0FmXZT2V3cS95StM6JxBpdbgPx3cGxe+3fPOy5Q3X5
         SoxR3f6BZBE+8vs7Otmu6B8hwUceZAQFkayOrZrlo7TCBiONOF/KQD+8DMx8R/aUfA4c
         Uks6GnRE7MJVX0rnm6BOmjEiUxIyHqxdIzidWoRhKFxoG77nY/qNqfDiyDbdl6GKjopm
         8FuDtmhwALhbHNqCuYRnGN1IGmbs6dYKepoq3r3xI55jJpf6FjDDPwTTeYSf3oh1X/yj
         /ICagECZMobi9zcDxUF8+4qxgs1MgBA7ng6fTTYoEJQ3V5nCBUECTNnpcYvw/x5NdLop
         mu/Q==
X-Forwarded-Encrypted: i=1; AL+hErF0h6rHlcr2B9gjlTyo0WTG4M5stA+IomA9WMhYW1AXW23EQ36sRM4J8vLrb8uNzpUvGvj5AI8P/qkT26s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRDF2KXcRmRRB0jYn0SOf7c/lVdThnD/vbBj9KXxAHGWxkUrtW
	DKcPTLtGJnY5x0zbFwRLW34HivqfJwK3qy6FsPjN8cd4/TIy6SGZYhBMaIbBtdU/zTL2QN9Ye0/
	ViH6Hn2swUumiJBalT+4kVAPkkdOe8cc252WGADsW
X-Gm-Gg: AZFdTZfCQ+7SpCXAnsO+TRDt0E9Q5lu0R7+MqOodjVYZTKe5YA7Fhxd/9a9e0kpYGtO
	sHpuRUwT+FGwPeO7G/hOJyyTJ2PWteNH6aevQloGzt11wNLORg/rnXv5jky5eXi1majDjOaarBa
	y4K4QWyfnhXU9AAD1CO85fwVvDKTOAbybmDTc86TO9XNzFjaThZK5ASnDt9WVao+eFqHu8lfUhX
	tq1x9GOxdxwrbHe7xo8Z8RbBXwPquBKwtPihDGi39NaGUd9X8XKLRUU44hskKJuLXdU3cSNiMAH
	FWKrS0mSausnreF8vB4aVMYkGMeJV1OEQT8KGy3YUneM70Jt+TugfI82fWSzLmnEvn545lYgExf
	bRrvNVZta4NaJcfhT/rqOGZQY97UTQUjs3fZGRXCeM6pFUi0vfXxs4XNe/ADCdDoE8mqvIJxJC1
	7KZldaoKGq0v2ETkA4EnGGfrJ72KGmHX1N4YxDGwQb3/MfjyohUkxJKCTz+gPl6EibQ0CoSg==
X-Received: by 2002:aa7:cb4d:0:b0:6d1:dff1:d7cc with SMTP id
 4fb4d7f45d1cf-6d2b58c054cmr4908a12.33.1797882190451; Mon, 21 Dec 2026
 11:43:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com> <20261216140431.3ecf9385@shazbot.org>
In-Reply-To: <20261216140431.3ecf9385@shazbot.org>
From: Mina Almasry <almasrymina@google.com>
Date: Mon, 21 Dec 2026 11:42:56 -0800
X-Gm-Features: Aa3M54qZE4NuaGOxXdW9Gq_XwplDryKKNP-_7RThNY0UAg9l0FUx7DVeGJf6NIE
Message-ID: <CAHS8izOq82Aap9kGGda6pkhYGF=2YU4saoM4Kh3uNLsyHKQy2g@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Alex Williamson <alex@shazbot.org>
Cc: Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, 
	James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:05=E2=80=AFPM Alex Williamson <alex@shazbot.org> =
wrote:
>
> On Fri, 11 Dec 2026 19:00:47 +0000
> Mina Almasry <almasrymina@google.com> wrote:
>
> > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() an=
d
> > vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse instead=
 of
> > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> >
> > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mas=
k
> > this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> > with write=3Dfalse install a read-only huge entry without calling
> > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which cal=
l
> > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loo=
p
> > and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> >
> > In practice, this livelock is triggered with userspace soft-dirty
> > tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> > pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> > an unprivileged process holding a VFIO device fd writes "4"
> > (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> > VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> > vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> > subsequent huge faults. On architectures with software dirty tracking
> > such as arm64 without hardware DBM, passing write=3Dtrue also avoids an
> > extra minor fault on initial write insertion (since pmd_mkdirty() clear=
s
> > PTE_RDONLY immediately rather than waiting for a second fault through
> > huge_pmd_set_accessed()).
> >
> > This bug was found by code inspection while auditing huge_fault handler=
s
> > and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> > 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> >
> > Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> > vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> > dirty and writable.
> >
> > Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> > Cc: stable@vger.kernel.org
> > Cc: Ankit Agrawal <ankita@nvidia.com>
> > Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> > Cc: David Matlack <dmatlack@google.com>
> > Reviewed-by: James Houghton <jthoughton@google.com>
> > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > ---
> > v3 -> v4:
> > - Rebased onto vfio/next (no code changes).
> > - Clarified commit message impact for arm64 without hardware DBM (avoid=
s
> >   an extra minor fault rather than livelocking).
> > - Collected Reviewed-by from James Houghton.
> >
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_p=
ci_core.c
> > index 511dcb49d2f6..98b9d1f84536 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pc=
i_core_device *vdev,
> >                                  unsigned long pfn,
> >                                  unsigned int order)
> >  {
> > +     bool write =3D vmf->flags & FAULT_FLAG_WRITE;
> > +
> >       lockdep_assert_held_read(&vdev->memory_lock);
> >
> >       if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_=
pci_core_device *vdev,
> >               return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> >
> >       if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order =3D=3D P=
MD_ORDER)
> > -             return vmf_insert_pfn_pmd(vmf, pfn, false);
> > +             return vmf_insert_pfn_pmd(vmf, pfn, write);
> >
> >       if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D P=
UD_ORDER)
> > -             return vmf_insert_pfn_pud(vmf, pfn, false);
> > +             return vmf_insert_pfn_pud(vmf, pfn, write);
> >
> >       return VM_FAULT_FALLBACK;
> >  }
>
> Applied only the fix here to vfio next branch for v7.5.  We should
> continue pursuing the selftests.  Thanks,
>

Thank you sir; continuing to pursue the selftest.

--=20
Thanks,
Mina
