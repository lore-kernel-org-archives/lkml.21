Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765092;
	b=qmd1ZutODNPz61cZS+vkl+p4/vosMnaLZkNo3VrAZLJ4yrmARVuniLoxeLBPlCcoVUxH
	 ZriJc8Wx1pQvm0wGB0M29DlnYK07iDiffFyg4djRYUeEQvb8kW1M88zSS29paoTTwE+Iq
	 6fy7LW3Z4QZWf72apOC4vluIfWwwRO4psNiAcjHhI2r6PqIYytDwkL1AEf2LPakw1EtcO
	 pMy1tgKMnn4FZfFpb2mTdm0k6EukivCfQ7oHoZ6mpZ2bdrJjO2Ujvi+iGce+UayE0h7dY
	 WLWcL9p3nsUYERasHJKEanIK7jsc+3r7r2DzodQiPiiKlF/SljTWDNx+b+S52lTbI6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
	b=Rg3HDuUMLVf2oVXTuxRGuyzIozPhPPB4bT6OnPmMUWMCCm4m4LG7plBnmp+8Q8aXJ00n
	 cRhhGoF40OVXb4fFqOYtnq9NBcADrfM8MweEa1mUx4cLcoGlJXAdPlaHtzCL144ju0kGx
	 ptUgtbLJMnd2KBSTKMVcfYgspjAejWpK0Yl4r2CAGFCGBMJzs/uToWGS4sqM0LkIKTONd
	 4jQkIzVVP2h0xjlFQWvvqV+EheD31UHh2XTZubSFg3yLPpO9YsUiRzIlR//IKpOdkFNSO
	 Zp3nX9T1l8EWgKFEK1Kb3bC74445qk9/hNPna1chQJhZQh0G0jenKxuKp35iYPaJp/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mV/58O4n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F67606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mV/58O4n
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c554de631e7so28090366b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765090; cv=none;
        d=google.com; s=arc-20260327;
        b=DjQoHKzOzmbTkqoY/wnoYrNS5WpH7rKtIrJU0SRx7IoIq0Rci2Qr4L+3uGhO16Lvl+
         YBUcZXWLhKxF8paYi55PrpW1U9ncONeeDazhdFa07qs9xqxsgPFRTLmKNc/pwPrwIxJg
         n3j/bZ8sfSi0aFrCF6FnD7syeEohEvnKFKtEn6L89ar30ZdMLk+M8QqqDdGX4fUH+6sM
         nhtN6zdoOicG/6+PhlBL/Y+RMGOnk57mErcyJvZqa3dLmyMt2RLrnWV1RazhbiMitC7U
         ntnkCxay0PFJjfOz8Um8l2OE5TJ3uGP7wYDHO6hvykh6VMEQhpruhH75701C8gYkKOA4
         1ptw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        fh=OjvOc+MDWnZxBJjJU4a730JGc6O1brM/EBfWvnBgcj4=;
        b=qc16wxxjO2FF0/89oZ/9z+mthTZIa7jaKY0oAkwZh5fYD9F2N9y5A1ovsQwZJHeVw5
         2VQ0jdTjoMnEyWlL5MokOtUYcREoVKNYsY/gtLvHJX4Vl32VUKXGdwVmAdh/iv1mhx8T
         oUbAPr7aEMlowuP/yxX2Tkm/hIqjaupkbc15mAg4uiaUMVBdRn7J1PExEAVWVrWfCR9v
         SHYZ7CGuFwQaixR3Q9WaekfmgrIoqKway1EZwnotphD55EiNjlOELczDjTFJXTJjcLuq
         V56dpRHrmLxcJsNGsJ4zpMOy4I+NmHvXA+GnwLgpLimF8IynqlVAIv6bcvv4OPpcjQuq
         n+3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765090; x=1797369890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        b=mV/58O4npZvxv1CXqrqOT/Yuc2Px6nZfCjCxZIdbVvasfkK+s1FvKnoGJ0oMRkvA9p
         /jdb9oklvcIf/yHoYQEhnldVpUbUnRDqnliaEZq0GpHuzZZM76rz7eT2IRt+JoPs+/ty
         /DsJC0L280VijmwajRvN5nUm9ccE0pTOdTnG3VvhxpGP7YHWTfrkLPWo8I8Cz6LgPbnb
         N3ol6CBZEAChMjJV8ahQVSRlZ/VcQqgRAC2wMZJiE6Mz2myWNviaUeJ6qu3R632jLTJW
         Van/JNYJudemcMVfJ2qrQ9YkBCjE1qJEU7czrUGbeaNO82O1ycdjHS/ZTWKTrEJ/7mG2
         yKdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765090; x=1797369890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        b=AavfNn9xbAHJZ7NOSKuFcRksoH4I2xWQAHAKLWIOqhSMzSc9W17Xv4tpsWQhSM/0Ur
         XDWHCyHxgXw1Zk1ZLEVXDBD3a/7bv/wfSMf9mPfvY0VF1x8w/gsNlLx8YWNa5QjYHCFE
         fVZLraa+ybEr5bHUU6zVoizAEPXoH3HrYEScVZ2vKscGzyayXVXPcZPOThLIhj8ZvOyq
         YbvMQ3pMbddK0BO0S6qohiqwNX95g4waHRVg1gxXiWQSpSlbLGarThrs9Izf7Lvclyt3
         GHYpYGKB8WyjrccII+XGSq+uFZsqVtDkGagg0eLBpekLKSkFrG/wRRJYwELh+arZIIP4
         dVRQ==
X-Forwarded-Encrypted: i=1; AL+hErEeOrbTv9FXbfa12IJE2iP0HVA0i5T8HnQ5SWAGX1Ueluhi9vr6HEt1WC0Ptw9QGj0ATYWjea2T+fkS9OU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HcglSp7iteF6q+aYJFemoSMMd7qzxZqwlbCRJCvkhouxYEIja
	e+QEVL8ZNvScpB2gEx/kFTtbEY25pNGfCxc9i5557fl015PHyyhFfQy7RpUcEUZhWirRWpoBsVW
	H2nxZGeKEuGmzSqKByaiXfuqsRh9Fcmdvoa4Tjq1T
X-Gm-Gg: AZFdTZfltDGrP+OHLDp3Oqa2DW+PbUxq0ldmT6XXV7YbkAn70mSzQ+rwXQFmEniekJx
	XaDo/wdUQkSGofWcgwqbdHztbE7lMlIvebkYQpk3SE5eGWl8N60rN85y2jlBEhIDH43HecKbr8n
	5Mc8xljfI4CGgPN1oy+sosAWlBOM2QwJcO6SNvc14LL+Rj+VkjHrz9vUaoWQ5X3KPSk7LWjX6IH
	e4x5uQAyJGaDj0tQgrj0/QwpBgDDdKncbH2vmXaX+mQMbXlpzr/qlarNs07B09p+aKCwuFej6R4
	e9bTQ2GGucax+bxL1KbKkfc7BmvVKgrEfrH1WT3yDefsUs9Rqe7SvKg47jawzRuvezpG8owim7v
	c+yG/8qnce4fihEpHl245EOdbH7QaFX71t5GLQTDMZ5tDn1UySRvI+70vLnf46Puc7oa6rdn8XO
	/bTBoU6LiDfWygsZtSOFVC3jauYcMjJjfAvfoKtg6ti2tOtCiSn6GzRYDyIye4hFOxR9PlvJYl0
	cqmRJcNcHSwPgVovTr4ytJ8UGSzMEDHydLSvEeweM9rnyIYdM9tmPE=
X-Received: by 2002:a17:906:f209:b0:c51:268c:a129 with SMTP id
 a640c23a62f3a-c55961bc2c9mr50171666b.25.1796765089320; Tue, 08 Dec 2026
 13:24:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102230445.3993629-1-almasrymina@google.com> <20261102230445.3993629-2-almasrymina@google.com>
In-Reply-To: <20261102230445.3993629-2-almasrymina@google.com>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 16:24:11 -0500
X-Gm-Features: Aa3M54p5E0hOfDb-HDMW5r35CiLfuLIF-ueHHfhRHXL6o7GTysS-0Nzt6DwWulA
Message-ID: <CADrL8HV6QRTzGfQTC-CPU1z5690mcLSaV2Fz0Rhgbk0ODW9uyw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Mina Almasry <almasrymina@google.com>
Cc: Peter Xu <peterx@redhat.com>, Alex Williamson <alex@shazbot.org>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, 
	Kevin Tian <kevin.tian@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Vipin Sharma <vipinsh@google.com>, Alex Mastro <amastro@fb.com>, 
	stable@vger.kernel.org, Ankit Agrawal <ankita@nvidia.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 2, 2026 at 6:05=E2=80=AFPM Mina Almasry <almasrymina@google.com=
> wrote:
>
> vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse instead o=
f
> passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
>
> On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> with write=3Dfalse install a read-only huge entry without calling
> pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> and host CPU soft lockup on the next userspace or KVM guest MMIO store.
>
> In practice, vma->vm_page_prot is read-only on a writable MAP_SHARED BAR
> mapping in two situations:
>
> 1. Userspace soft-dirty tracking (CONFIG_MEM_SOFT_DIRTY) when a process
>    such as CRIU (during pre-dump/checkpoint), a VMM live-migration loop,
>    a memory profiler, or an unprivileged process holding a VFIO device
>    fd writes "4" (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That
>    clears VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
>    vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
>    subsequent huge faults.
>
> 2. Architectures where shared writable mappings start read-only for
>    software dirty tracking, such as arm64 without hardware DBM
>    (CONFIG_ARM64_HW_AFDBM off or FEAT_HAFDBS absent), where _PAGE_SHARED
>    sets PTE_RDONLY | PTE_WRITE and pgprot_noncached() preserves
>    PTE_RDONLY on MT_DEVICE_nGnRnE mappings until pmd_mkdirty() clears
>    it on a write fault.
>
> This bug was found by code inspection while auditing huge_fault handlers
> and reproduced with a VFIO PCI selftest on a 2 MiB-aligned BAR mapping
> after writing "4" to /proc/self/clear_refs.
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
> Signed-off-by: Mina Almasry <almasrymina@google.com>

Hey Mina, looking forward to a respin of this series. :)

Feel free to add:

Reviewed-by: James Houghton <jthoughton@google.com>
