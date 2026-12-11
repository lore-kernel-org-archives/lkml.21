Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015653;
	b=NOyapVcb6foasHCk6KHbHhU2BSm7fO239Lo3+gpGlSYczFU7SQhIg1+acWOAwrrSsP3m
	 N+/il7I6L140nenT07Z6xWT3Z2yJINiNCOfTVisLxiuBujFTCdftO4K82PjHZWE03hnbe
	 3HjAvDlaq7XDJV+uDtiwcDjK1qExfp1oqiCpyZndy9FyAPR5+SeJXM9K3R1mhcJ6UH+eO
	 3LZ0olQIFy/G4dyI7waBXg37RKx4wPUmMBYTb6ZP2iNOMNmyFzbZF4S/A4OfGvw3497rm
	 x8RL4FF+vLnEI0447BKg5Vgwn2wfQsvgWfrvee+0MUljp0aT7ElfPYfSLm3eD78s1LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HFfDKWnuLWWPJHntu1/gRwhtrx23On2fZ8v+YzNg2yY=;
	b=49Qct8DbfJwHPlMpHMwtVGJXL+YWYa3DdECy22Gyueao27aArdBYfEp7jYC5qx2sYtmK
	 emPhKhY9pf4sUUy5NB8NadElMmE8MwDsKzJltJu/ZD6rkKNPpjWLIpDgTyL3+uyd89e6W
	 V7KWDB0vlA3Twdfne4/MsEWPZ1Gma/qN3J2dWAhftiwirW9Lj3kPE+H42od6cQw6Ek6rs
	 tnBPAQd6H980j9ktRhxGzuuaMAq2MtgZtqtyzUuej5qlNqlcSOdRwMGB7W/NR7GQGcnFR
	 5Dp28wwOSC05SwAJZr0ExUMa68thd+siv7x73hSkpNO7mVfL1o1ibj0c759d5EHS0xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aiXR3ANw;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54559606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54559606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aiXR3ANw
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so2699748eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015651; x=1797620451; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFfDKWnuLWWPJHntu1/gRwhtrx23On2fZ8v+YzNg2yY=;
        b=aiXR3ANwW1Sd8g6wSn6Ota8+wxPyKFrKTJd9WONQhuHal6GEJdvX/JLmAnp/l6Krhj
         LVacWIsKiK9P1ooEU0+XLDv5w1PSLDJ/xz+7JZf9OIRppHO18c1GP8P6+Ro6Mit9YAhc
         TghpSRLFaVjuCDkTqR/lbC9ybdaiKgZQOpIHds4b3jf8NyG9VPFmj6C1gdLUW0q1ghNR
         KzaqYc0ZHaLpl9DcQHFMMjpVEklVVjmD43Snej4wZMB/BJL8RZkuQbsYO083BOwo9UPy
         4qn2G+StKAGHcDk5It/sedwJZbILosxQM+lXXC8ZTKrDQdsgO9Nimm7c6LIrspS+vUla
         tihA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015651; x=1797620451;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFfDKWnuLWWPJHntu1/gRwhtrx23On2fZ8v+YzNg2yY=;
        b=ZXXixo5L4Ib668Zg8bTGI0LdV5R/u8Dc3W6Zxj3NT4/2Q8dBbvavcDJKMmDItOOmuA
         1bBolBX3y3cmms2RUVHPT3DlM+hl4TgBHp9Zk5oXczD7+nM13CNr1hXQx/dY4U9qIDlT
         rPKBA3xGxtlRl0SWz4cWeo6s4gC3zmKPTsh9EMNqnmA8yb7tqz9MbZAWieazR6/YeVp8
         Vbks8XTnDoKDhqwRLDvmaSv15qa84Jr7svHGH0etSgBXwO9wRNwXLF3OMiD03wKrxL1X
         jcM3E+z0hxmzUfCAyUvQplsFbMEhA1OXHMezo3nC1MouaDel8tWqUUiRlU9WkZwBs6a9
         MzkA==
X-Forwarded-Encrypted: i=1; AL+hErHO9upoD/e9dmhmRH/nS0EbOVvpOvsEkeqqXYljBydeQoRoRaraebzbSwGrXmiuE56uT4xG5wyIgXreBs8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5XIEnxdTzdSdbolFgrtghLTXhDcDj9jwZvrwRJk52szWF0yaE
	MwQhZT35sphMTuEVkW4zN+sJXqwA2kiivcVCx1+TUzOqVSpnQxVvLsH5fqQqgP0iV3ZfEYp2BqJ
	upgoIJ97w3KTpAldqejAxuGIMKg==
X-Received: from dlgt4-n2.prod.google.com ([2002:a05:701a:cbc4:20b0:1b5:55a9:d18a])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc18:10b0:1b6:1a15:ad69 with SMTP id a92af1059eb24-1b61a15b253mr1387043c88.9.1797015651089;
 Fri, 11 Dec 2026 11:00:51 -0800 (PST)
Date: Fri, 11 Dec 2026 19:00:47 +0000
In-Reply-To: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190049.1029532-2-almasrymina@google.com>
Subject: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"

vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).

On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
this bug because vma->vm_page_prot already has _PAGE_RW set. However,
when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
with write=false install a read-only huge entry without calling
pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
vma->vm_ops->huge_fault() to upgrade the entry in place. Because
vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
and host CPU soft lockup on the next userspace or KVM guest MMIO store.

In practice, this livelock is triggered with userspace soft-dirty
tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
an unprivileged process holding a VFIO device fd writes "4"
(CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
subsequent huge faults. On architectures with software dirty tracking
such as arm64 without hardware DBM, passing write=true also avoids an
extra minor fault on initial write insertion (since pmd_mkdirty() clears
PTE_RDONLY immediately rather than waiting for a second fault through
huge_pmd_set_accessed()).

This bug was found by code inspection while auditing huge_fault handlers
and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.

Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
dirty and writable.

Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
Cc: stable@vger.kernel.org
Cc: Ankit Agrawal <ankita@nvidia.com>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: David Matlack <dmatlack@google.com>
Reviewed-by: James Houghton <jthoughton@google.com>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v3 -> v4:
- Rebased onto vfio/next (no code changes).
- Clarified commit message impact for arm64 without hardware DBM (avoids
  an extra minor fault rather than livelocking).
- Collected Reviewed-by from James Houghton.

---
 drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 511dcb49d2f6..98b9d1f84536 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
 				   unsigned long pfn,
 				   unsigned int order)
 {
+	bool write = vmf->flags & FAULT_FLAG_WRITE;
+
 	lockdep_assert_held_read(&vdev->memory_lock);
 
 	if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
@@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
 		return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
 
 	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order == PMD_ORDER)
-		return vmf_insert_pfn_pmd(vmf, pfn, false);
+		return vmf_insert_pfn_pmd(vmf, pfn, write);
 
 	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order == PUD_ORDER)
-		return vmf_insert_pfn_pud(vmf, pfn, false);
+		return vmf_insert_pfn_pud(vmf, pfn, write);
 
 	return VM_FAULT_FALLBACK;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

