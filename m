Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037344;
	b=gWHb+5PEA1UPsOW1Jia5rkAp56imVRcUBIrK1lRNqDsEWowAvgZ+3PFlc4gwTCcEKbaF
	 e4Y+rY1PNIeHs66cIZtCNZ7EbKVd1B66jE2EziEgiJCY93NnalbWlxvIPstM+WF88NPGh
	 hakhLvFeHjJEPzCVSP5hy9TS6hvtb20fMPzL4DTUkUvRGPzG4IXsi/Q6nw5WQyrCwu9ft
	 rhzUOLPauS4G0NdJ7eAL6A0cMzNjrgP3TQ8WeC5SdGeHP8A97hm5KgilGpw9Vx3ttXgEv
	 TlIgctE+aVRmsh5KxITlYXk3qmD2PPUEdMGCGnAcj0JHUdKnAA2dE995u2US9XT1p/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GyfV+CBR69XczLay++putKZTlshwSkFwjGqRVXwJxkQ=;
	b=0xY6n0Os7XYkFhvrQXNKa6DpRKEoSlz4pzkTJ4CU1WIOsQvPS055BdayiRXMGl5xtDsc
	 s3WlyCRpBaXrB4qqRoVO4zMvcQIWeboPzKjYmgMW4SocGllHhudQ6Q14ZzRNVeMUiYMdL
	 6+9zB3n+Vf4ycjKdIY+E5464jhvGoG3pS3xYJrrYIcpllQUT477ANTuokzlu22VLckMVa
	 XXcgnEQNxf2Mp8s7ydauu9qnLE7rbVK01yRh4GRD16GrwJhaO3csI+NnYAGTu0V7K0+94
	 A2eYcwPuF4DpGN5WcPJdnGiTsxhJoEeeji3ZdvGc9XCMxSO0HCpUowaYrh3qfQH3VbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T8HwF0qV;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D661606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D661606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T8HwF0qV
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f146d5607aso33285ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037343; x=1797642143; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyfV+CBR69XczLay++putKZTlshwSkFwjGqRVXwJxkQ=;
        b=T8HwF0qV6SAWQNVW/dEENqf2PH4qKLobVGwHmAJkZJTeC7pekorhgSpig5dZDPegwo
         T9PoOyUeCeFFStiVQ8oFzvYaSvlFEMCxlavU8JIItOSqHwAhy/g9a0ULKk073zeN37B5
         YHterQnRoXDCPjZq/dU+HYMu4UWDa+yEYacfabTdxmQr6Jnmwnf7vG6HNnTtDuzs0jmA
         kiy4vYRL2fL/kXWq1Jwvnlr5n4F65UvRFhfNuZyJqAFkhjTTNaKbOKxcRXEZ9LP/FT+e
         lDmNriQh7r3jI8lKHJI9482ceVehdya6ff+RAs20hctky9OQVkmRuD7TpqoTAtFv5rAL
         N3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037343; x=1797642143;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyfV+CBR69XczLay++putKZTlshwSkFwjGqRVXwJxkQ=;
        b=v10OUUckngh5mAaRV42etdLbcKfjEgmhhZXVvKZLS27081Mbwe/3OHJ9ORBceP92kv
         F2NwMn2e603f38xkOmiRIAKcw75zCtK8J50a1aTsNk7B2nXfogVnhYvq5TA6okPZHgD5
         iGeuhxpQ2ORniI8m0hU4T8TRFI4EnsEjjGvZoc22MZrv7SDeodzbIOu3GXpyyAZIn/XM
         iQOgZJuWeGC2hRekt0OL5BEbZzbtPjyUATA2d1Vk31g9cbV9GesQ3akt0VIfgKX8QdRZ
         /cZyAk51LWcNfrw/xIKyF051AB/9lnY+G5uJvWO3UGoKktZ7SMpsQedKr9/5F2+8eQA7
         M+DQ==
X-Forwarded-Encrypted: i=1; AL+hErHeOMxXg0QeQsXl+wQJHDnppIpk3RSUFgVdtUnGFazoaweiE03/R43s3iG1RYyJWowkXXlQ0sLDnun1Dys=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1fIuBkNTluKOJsxm+66AR3sJmNyZMzNeevA496dntZyRyINNd
	CZWA4T2kpD/cMLaRxSknrbrqTF7ZGOvoSEvG3BBomTAAEjqw5pCkehqAWZWS2ix6XQ==
X-Gm-Gg: AZFdTZeRssjEyJhbXr0sW6FN1vFr1sOGNwkII8Ce+CVIBQ63c2+S2I8oP0grOOpYCsZ
	/aJhPj4mybW4u6pfO/qLT5uNwfigGCjPBSPJnXDSlNYG5cqxzlqViFovqP7zNrtNVBnGyMXBMHK
	+AGmxElriI4N771Ojrg91EiosPcr7E/pUiPga8IZLt6H59ZAKnOG5Y+cEdfqvl58np7xLaj4h8U
	qHZtiqNN+DgocErh3/5YnYNMRi/WHncQTGhDCaD0x2XnQ0OYU+9zGB9433G6q3v+AOzz3m+eLX8
	MRciPRUBagcQmTTI3+sgeLggiLo10P1Ib5lVZrvo6nhVztmpyW27WEtTW/s1an0Bo3fjSBtwNVq
	/DfXqwWm/UMIqZjZ3e7D+5rG7O1innQRg5lRjVGui2Of47rqGBuLAyRsdFR3gzqwRwBAbrmK0Po
	7xUgXuzg/G95Pc4GptHSSeAtE44WFxs4AxTBtfuolLujHiRET1iYYZJl2RewEyUoBYiX4ej6cqm
	QndBLYvZ95Nuiev46H3ZFSwbxopSuPJ3iCZF2Qrvipl0CKdizuruC/9Uz7SGsLvjJTo+H02fTDU
	ol1d9377J/CPDvlm4dmBuyQO/gBQbdILNVnpATEXiUUTeRbZLVy45cqQ36oNUg8lP9YsvCCB6f+
	8NDLAPAKx1Q==
X-Received: by 2002:a17:902:db03:b0:2f0:18e:8fe4 with SMTP id d9443c01a7336-2f49b316ba1mr1078675ad.15.1797037342005;
        Fri, 11 Dec 2026 17:02:22 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm5840366a91.7.2026.12.11.17.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:02:21 -0800 (PST)
Date: Fri, 11 Dec 2026 17:02:17 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, Ankit Agrawal <ankita@nvidia.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <20261212010050.GC1084876.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211190049.1029532-2-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:47PM +0000, Mina Almasry wrote:
> vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
> passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> 
> On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> with write=false install a read-only huge entry without calling
> pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
> insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> 
> In practice, this livelock is triggered with userspace soft-dirty
> tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> an unprivileged process holding a VFIO device fd writes "4"
> (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> subsequent huge faults. On architectures with software dirty tracking
> such as arm64 without hardware DBM, passing write=true also avoids an
> extra minor fault on initial write insertion (since pmd_mkdirty() clears
> PTE_RDONLY immediately rather than waiting for a second fault through
> huge_pmd_set_accessed()).
> 
> This bug was found by code inspection while auditing huge_fault handlers
> and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> 
> Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> dirty and writable.
> 
> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> Cc: stable@vger.kernel.org
> Cc: Ankit Agrawal <ankita@nvidia.com>
> Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: David Matlack <dmatlack@google.com>
> Reviewed-by: James Houghton <jthoughton@google.com>
> Signed-off-by: Mina Almasry <almasrymina@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
Tested-by: Vipin Sharma <vipinsh@google.com>

> ---
> v3 -> v4:
> - Rebased onto vfio/next (no code changes).
> - Clarified commit message impact for arm64 without hardware DBM (avoids
>   an extra minor fault rather than livelocking).
> - Collected Reviewed-by from James Houghton.
> 
> ---
>  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index 511dcb49d2f6..98b9d1f84536 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
>  				   unsigned long pfn,
>  				   unsigned int order)
>  {
> +	bool write = vmf->flags & FAULT_FLAG_WRITE;
> +
>  	lockdep_assert_held_read(&vdev->memory_lock);
>  
>  	if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
>  		return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
>  
>  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order == PMD_ORDER)
> -		return vmf_insert_pfn_pmd(vmf, pfn, false);
> +		return vmf_insert_pfn_pmd(vmf, pfn, write);
>  
>  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order == PUD_ORDER)
> -		return vmf_insert_pfn_pud(vmf, pfn, false);
> +		return vmf_insert_pfn_pud(vmf, pfn, write);
>  
>  	return VM_FAULT_FALLBACK;
>  }
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
