Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268601;
	b=pjXHkaCthJTvpw7t9TKnj47tpCf6I1j2tS7vTjrqJ7U54dtBzprYwO5CTaVBzWDkLSI7
	 ETkaQTAVhKKv5HPdpETzvwlyIXnzRHUE9hTDPhwUgkmpmYBLummqrvcz04vmVt26hUmQe
	 w7iGlnOMl9KAJa8gP+UxhXSX1gdYYLJPbuhRN8QTU8s6vhP8GsTvqjIrsda28/CsvX8eS
	 /VnrL/x9yXuXZhitsq93vt60VZJ35XWh4gXJ9P/N1BJhjIkSl0RCx9vaw1JOvCl/QPNDl
	 7ei5lluFcZwuCFQXsDCSgqsALR1BJf9ywUJstL7CEbyKVPIhgPRk6E37HOy9LSqozPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268601;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
	b=1I15Vn/oDVO3JDMZblKHmdr6N7lGkkMcKOKRjZytaebBiwE8JigPiZxawliVHAEXiihN
	 dDvmCGRGggEsOfL3DDjViE4tqVLjqThXh5ZUilarXWUZg9arJCwzK9YsyJyfcGK+kgxQP
	 ti0mhUIB7EVq6SDaEfoODkDMS5i3kD8wXqEU6/zIH+G/iQFRo+zn+CkszESzqUMVW4pCz
	 cIiNzKn9O88hPe4YRPEA9pd3G5bPf07cACJK9DvjvRaa4lnb+HqRkYQ05AY2EeKN8kuWW
	 Le/Jz3eiwpNYVzWBB2P2oCPsimwMYvXOIPK5mdsfenCRbEP/+errBU5cS1bZw+3veuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OAw8OBWZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rijG5YSj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DC5606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DC5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OAw8OBWZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rijG5YSj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
	b=OAw8OBWZfkuctgmt5WZQfDp8elVp6V30R5/pVvxSaNlGbOGXRtKAExr2k8XcK/KFPvWLEq
	6+ZRQ0x3ucYnfb7t+lb2PLMWl1OP6Y3LCltOSrlRdcNXbHl0fJTIriLqXkPZOrm9BwQrtw
	YtBNYCCehI7uP1CO1+EVH3zKJWT1MpY=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-224-hKsLnxqcNk-pkIbzzCsbjA-1; Mon, 14 Dec 2026 17:16:37 +0000
X-MC-Unique: hKsLnxqcNk-pkIbzzCsbjA-1
X-Mimecast-MFC-AGG-ID: hKsLnxqcNk-pkIbzzCsbjA_1797268596
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so6763877eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268596; x=1797873396; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
        b=rijG5YSjivtcKxIHtn4wJBQXedUCapz0cakjfM+IgP7EdgkmNd+e5q/9PRNJmtGbfw
         jMzKSgi/MizmZjpsIovhOH1hwM7xi6HTcMb9YJqG+3Luwq8VvPrfEWQ35b7hLDlCnO2y
         bjVuZneY0qZ3vPT1bIFbxRnheQ29p153qeH03AX3KV5X78Mf9KYHbYugHYYdK1R4xH3q
         Ot2+9//+ghBzzASxZfyILvTLWjaNZpFYggwAaEsIWMFDCWDN/P+f5I5zUd/J++2F85ct
         kn2q+japT3CxuhXitjHhCCRmq6s6FiO8BMzJevmv2ecwdmdInhI/WKK2H7/6WW9ioW1V
         XGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268596; x=1797873396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
        b=cOT6XQjCR8EwNcnre7xSGNZ9u70B95IovSx01BOUrVKM9w7dadCHHFbO3bzQjPI3k3
         tzvOWapUl1BjbD0NWk5ZgJVeJbph5ymZThLaZN3bQsCOV/La16AHnzuA5LxZhPUYMqj4
         OtI0j6R1BfoNOkxeCYN9onyYS9uoxNyV3W7txN72M/NzXtN9v1HkDJKkhJ/mpdjLIhvI
         IYyKoE9ZpiW5pFCjiOy2DCvfSdlZFpM2DYBPRLitYzaK51Y+BbaG5f1N5iOHK1sSbXu/
         LXxINiGx7Pk9YKA+vaY8s5mEB5hl2/uZrIannUHaPyLh8UPOKUuf+8iGGVOUgukj45C4
         NUiQ==
X-Forwarded-Encrypted: i=1; AL+hErE30zdcuLqsgztPbKRSDcYE2s7c/EzQtwdPO6WZfORnGg/OBD/pW2Y+buW6LqEvDSB/vFBDJPBmTkgsfZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ63Q9JQXEv3rMdyqf9QY1fjovcpnAtVcj6hoZqrCWWRevuy9c
	Jwln+4JAaCE3+HkZMQtcGwqtnFnqoFzZ0XzZlw13PS5yFL2hKLjbfpDRUaAI+7nztp2LvN8+E87
	Oqc9Al6uow5rD1KQK5HDJNIcFmftD922EzHhLxYFDgrJRyRY5c6cz5+BKp0VcMUIBRg==
X-Gm-Gg: AZFdTZfslbCZe03IFD0QwYNHw73AYiakn9YRFYwjfpcAnvcvXPsgcCuM5Al1397htxu
	8JjJJFZO+bP4D0/pK6Bv7QMXbNOaHgSZx+8WjOhcexRHvLvS/bOZAi7WyrPkSIi58OfAY8xyjpt
	zKF0BhzHLrSR4+peblvLYmu5iJweJfsyiXlcahwD2J6OtHqgMOUealp9Zo5zPJSFb+n+luyocOA
	IHRroFQ9rxlHXYLPGBE+XNc0luVBCxzJjztoIu34LZiAKBC7lyAF8SJSZ3J6PMmaGKuADlMCEY4
	hpqHc3z1VN38NPQ5TZKahl3Dle3TEAyAfexl04sz22Us8REaC6irVqbud1j2mb+V0nWleURer9R
	3zNxnKmA2ITd9W4Idu0xuykGm3YvroHpBXKnyTeKt8yWx
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr9031575eec.0.1797268595753;
        Mon, 14 Dec 2026 09:16:35 -0800 (PST)
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr9031545eec.0.1797268595046;
        Mon, 14 Dec 2026 09:16:35 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm27554005eec.2.2026.12.14.09.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:16:34 -0800 (PST)
Date: Mon, 14 Dec 2026 12:16:32 -0500
From: Peter Xu <peterx@redhat.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>,
	James Houghton <jthoughton@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org,
	Ankit Agrawal <ankita@nvidia.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <ayAkcHX6GzG3hU2a@zhexu-thinkpadt14gen5.rmtcaon.csb>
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
Content-Type: text/plain; charset=utf-8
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

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu
