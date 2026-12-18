Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612534;
	b=GbdTd+axI3R4OcQFdeuaUv64QsE3wMxs+nVo/KAVVxa1dvf+TAwMeE2J/keFLp44/OUc
	 2MLe7mlhfgNAfHJnnu0SybnwaySASRz09h6mTY/mox0dQnabG2LC898XNEx36GVb1Kf4E
	 ZIYeWfiPPkQGxw2IXsmVBLatFSidvPhZAEkoXwsmeMig35FEgIzPrJU3gnSaZeGKSlE9w
	 8X7LMo1sMTpMzeFUe9AlR/kLYwMMSsSScKtGEJFtnl5BExL0q99R+vgAl6oMOMx12Ffzl
	 SWRLd1RVfkTD0z8O0vCWlNjlfONfLdR/i5CHk56mQURnxQvJEzwA7oBY1Pk/W6KcO7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612534;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
	b=4uxwDpj5S1KvzGdNYzj37koVRg7LV//SpLI4dj/8kz+uv3NPUgD1lt2k5243Ax3wUIVv
	 nDeks9xlRnrjx0P8RQ7/XsMXyy9c42fjj9cbdXWGv5frz1GVhO9CCQjtgS5drvXBDlzxo
	 VezQJlTNPWAQBs8S95Bx9jhC1+m4SGJXs2ODA3B1KZOU01OmxWyxse/hTl+FX82sVY8My
	 2woZ1eQxlTH4jVGQTv/5otvgE+0zaqlJFMQpOA75c4kOkHwwsBNK1oQaPViVUOSOgHGSq
	 aY5VE42Av/J5PVNERMFfwepUa80xHSymHacKnlKJYcAHvlCtVUoTeUh0ZS9FRsEE28Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TwjqHb8Y;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="b/iNZ12X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6601606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6601606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TwjqHb8Y;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b/iNZ12X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612532;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
	b=TwjqHb8YZLor+iS9tPL8O5LxFKuT5LYoHOiLA42XSIebfWSHgNno8M4pgj4/k10N8NgvqV
	cuQXOqEDuW6dIhiWKDm8kOGo9c5l7YR16hiBW7W9uVzwsbkULlGZFZ942QCbmcBjjW7u2i
	YDNnvdU0sAURzQTv48PXuAth88ctsE8=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-624-6ga_RNKHNPKUBDmJMiqg0A-1; Fri, 18 Dec 2026 16:48:50 +0000
X-MC-Unique: 6ga_RNKHNPKUBDmJMiqg0A-1
X-Mimecast-MFC-AGG-ID: 6ga_RNKHNPKUBDmJMiqg0A_1797612530
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f55dc6138cso8509475ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:48:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612530; cv=none;
        d=google.com; s=arc-20260327;
        b=IprOelXynW880v+2qEi5NT6IBq2ccTSAByRnv1F2we8bpPK9an9ow+Fph3KfZnsdgR
         bl6OvLvlORTH5XiUIFdhGTbzikrI9Yl+JS9wQ3G8Yi4tnbsvNg/UWvptAwVr6Cr8cFo5
         GjNooguy7pn3wyg8GO92KfKhL9OqS95ErujS6/teZs2H9y28gY87VQ4RWUhSPvBUEZne
         7hKILpuuDnT9ElZsM3AECZYmYyHdaavTCQJmmmpbummBPqmJA1ea4LZfc9kjO9YOKkDe
         z46/3tnO9EYYOLwVS7nSDTzCbOjwyBTEHdwkU4e0/xaQ8I5Xqc4VMwf8j7csjx7QHcB4
         FAqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
        fh=6z6XCFBO+6iX+eFx6tjUOjrb3zYo40e/4Zg9sc0Rfig=;
        b=nxqSB6KVt2HhCDJolsTcVv8evmqAvOWJSrDNiDD1uo8wdmP2h1UYOZlskCVuEAIvOQ
         QuxbGVAbn9x/DN9dBr7o2Dn1ECUuftU0jEdQQ81BvCf1ViNd38YGe8GHBjYmyCUjY8Yd
         1XKyO25yOB2EaoBhUvuczXBpiBD42lJN1UTiBo6pyjDRdH0WUj1G89dxKgyNVLatce2g
         XVnT/cI8zN2/3a7ccnnKhvQwgd5a2DDcOfJRIrnRAs/rtaQONURGN6pyZorD1eHyFyIq
         yOHJreGOOzMpBLL5GddReoMPEINuvg6ieHKurK//01T1WSKTmUgW2PwqF6l4Ld0gJ1mK
         S7SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612530; x=1798217330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
        b=b/iNZ12XtP6hNSbdhHBNUOfn1az/yCA1YYFEXhwRfwaIqENuMCqybvVjw/pR77BxaO
         p5wJnCSW48cN/T23mJJNrKgwVRe6PToUhMQjAEqx9hDho4DMjLz1rdaY5VjVhpSSQVil
         fYXBj2A8jzc+MzJwRXUScz/4qednN29FM8LVLBlIUxOfULP6fGg5FuDxUH/jnqJV1vX5
         62AavRppTYY5VVvfXheUg4vAzHjbeCy8f3fxRtr5jC9qvYrkw0CKbeMsIMhK2owwxcZh
         inj0srjwit2/T6HsIHP9/QOBDlLFSbH7erFeJ6s/npczjWGPEwyYuNJmgYd51L3JH/Go
         BpSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612530; x=1798217330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
        b=i8DkV2YVHa/ghGILKQz/OdAQOl+YjeHAGg3qyEcMScQPUfnRBGGL7LR3zDR59/8iuH
         GdU4/VLWinMeRT6Dbl/M/0runjY1CBdxG8s/foLmAocl8evm7oMJIozfg71JZhQxs1ah
         3YAdLxeWPB+dUdqsnbu9dkizPg5b7hJVJwqb0RkCIbYPRkpMlI5MekxLCFufC5oXmQt/
         1QA/pVPjjn0SbW9zvpXXfIITHn7EhqpNwfKK0VauofKuPg7h4i/NffUfjRfz6ZipvE8p
         tON2M0WlJH7aF1Yyw85hfI3ao/z64Drw2sfpPmB7ZChbHINE5bpWSEU+Fi2OdzyGYLlA
         7WBw==
X-Forwarded-Encrypted: i=1; AL+hErH46JnKX4S/B11dVgdWwujY9R2cDwLYkIxLcGOWORxfuqJIPvVeg8XGpM5/8ViNlPmG++fjrU7R6gJt+w4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE8hHZo1P33rx3iRpyTfweQCenXka9/gqNQYwrq/vQe8Xlj9g7
	7JlZkdxKhXgzyErI79SPkIZ2D04hQUDkf+xt+2EjvprAPUNPPPdW4izJbjb53foqlnTafse05Un
	x7T+RLbDeRh2ifYeLH1W3yDWPHQX8QYT8r8D1rEOxeJsbk+Fa5eVbtEd6EWZFP5z0tSMzZhxZqj
	KU/aFmsY2/+Z8gmZ2SDr8gyLVtxVKa5nTFqjBwXF5T
X-Gm-Gg: AZFdTZcaWwqRAvZyQ+3vXvIwCOtZ+ZmIsyM1lXQzoF+C7SlRmRit9tSov5/NZqb5pyP
	dolZCC55SaDAHGol0iZI13LZsPglbdV9APKB/vz7E44HFRmc7NIih/Lqm/0173zbeDnPzyatFsA
	iAFBIT4YX+65ShWYO2QbP2V8cycf50JPnGDQAshq80dyVbxX7MR4GxikQSUR3/3XTfiU1xUbwf8
	52+ZNlhRYNwiWO3fMttFK7IO6RCVcNktTvSkEnosaQIwOKbFGL3Y1ngD81u6ALU8uMODU5LGo5B
	SIfB8fibdpXO0h+ActOG7uFGH0irqxM=
X-Received: by 2002:a17:902:d4cc:b0:2ed:1cb7:79a2 with SMTP id d9443c01a7336-2f58079e5c7mr3451085ad.25.1797612529590;
        Fri, 18 Dec 2026 08:48:49 -0800 (PST)
X-Received: by 2002:a17:902:d4cc:b0:2ed:1cb7:79a2 with SMTP id
 d9443c01a7336-2f58079e5c7mr3450895ad.25.1797612529039; Fri, 18 Dec 2026
 08:48:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-5-seanjc@google.com>
In-Reply-To: <20261216042525.65520-5-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:48:37 +0100
X-Gm-Features: Aa3M54qelVlAs82TajuEb34ZdCznHDBzax0XFvi3uAHJe9UP5N_JOzxSQbzoy2k
Message-ID: <CABgObfbz9kFroycxUPm1dikheJKOQnwgOr8zFqdkbw-3FT=39g@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: Selftests changes for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> Support for TDX VMs in selftests is finally here!
>
> This has a minor (but confusing at first glance, at least for me, probabl=
y
> because I'm terrible at reading Make syntax) conflict with kvm/next due t=
o the
> s/GEN_HDRS/GEN_SYSREG_DEFS change from b2ddd6af0646 ("KVM: selftests: Fix
> arm64 sysreg header dependencies").
>
> The relevant snippet is:
>
> @@@ -398,12 -413,16 +423,16 @@@ $(LIBKVM_STRING_OBJ): $(OUTPUT)/%.o: %.
>         $(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c -ffreestanding $< -=
o $@
>
>   $(shell mkdir -p $(sort $(dir $(TEST_GEN_PROGS))))
>  -$(SPLIT_TEST_GEN_OBJ): $(GEN_HDRS)
>  +$(SPLIT_TEST_GEN_OBJ): $(GEN_SYSREG_DEFS)
> + $(LIBKVM_OBJS): $(KVM_GEN_HDRS)
>   $(TEST_GEN_PROGS): $(LIBKVM_OBJS)
>   $(TEST_GEN_PROGS_EXTENDED): $(LIBKVM_OBJS)
>  -$(TEST_GEN_OBJ): $(GEN_HDRS)
>  +$(TEST_GEN_OBJ): $(GEN_SYSREG_DEFS)
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-selftests-7.5
>
> for you to fetch changes up to b4ba473adbc39fc3613527e834464dcc5bfb9f23:
>
>   KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOBAL_C=
TRL field (2026-12-04 12:39:14 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM selftests changes for 7.5
>
>  - Override mmemove() to prevent the compiler from generating a reference=
 to
>    the built-in memcpy() when linking against musl.
>
>  - Add support for TDX VMs in KVM selftests.
>
>  - Fix a goof in xen_shinfo_test where it would set GFN 0 as the shared_i=
nfo
>    page, and cause the test to hang if the "right" bits where set in the =
page.
>
>  - Fix selftests that interact with NUMA APIs to not assume node0 and nod=
e1
>    exist if there are multiple NUMA nodes.
>
>  - Fix a handful of minor bugs.
>
> ----------------------------------------------------------------
> Ackerley Tng (1):
>       KVM: selftests: Add helpers to init TDX memory and finalize VM
>
> David Woodhouse (2):
>       KVM: selftests: Make the x86 SSE register helpers volatile
>       KVM: selftests: Actually deactivate the HVA-based shared_info cache=
 in xen_shinfo_test
>
> Erdem Aktas (2):
>       KVM: selftests: Add TDX boot code
>       KVM: selftests: Add a helper to issue TDVMCALLs from the TDX vm
>
> Isaku Yamahata (1):
>       KVM: selftests: Update kvm_init_vm_address_properties() for TDX
>
> Javid Rzayev (1):
>       KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOB=
AL_CTRL field
>
> Lisa Wang (1):
>       KVM: selftests: Require guest_memfd for TDX VMs
>
> Priyanka Mani (1):
>       KVM: selftests: Fix ndata size check in test_mmio_during_vectoring
>
> Sagi Shahar (12):
>       KVM: selftests: Initialize the TDX VM
>       KVM: selftests: Expose segment definitions to assembly files
>       tools: include: Add kbuild.h for assembly structure offsets
>       KVM: selftests: Introduce structures for TDX guest boot parameters
>       KVM: selftests: Expose functions to get default sregs values
>       KVM: selftests: Set up TDX boot code region
>       KVM: selftests: Set up TDX boot parameters region
>       KVM: selftests: Call KVM_TDX_INIT_VCPU when creating a new TDX vcpu
>       KVM: selftests: Load per-vCPU guest stack in TDX boot parameters
>       KVM: selftests: Set entry point for TDX guest code
>       KVM: selftests: Load private memory and finalize TDX VM in kvm_arch=
_vm_finalize_vcpus()
>       KVM: selftests: Add TDX lifecycle test
>
> Sean Christopherson (4):
>       KVM: selftests: Undef musl's PAGE_SIZE on x86 to avoid type differe=
nces
>       KVM: selftests: Override memmove() to prevent "magic" references to=
 memcpy()
>       KVM: selftests: Add macros to simplify creating VM shapes for non-d=
efault types
>       KVM: selftests: Add support for TDX ucalls, via TDVMCALL_REPORT_FAT=
AL_ERROR
>
> Shivank Garg (4):
>       KVM: selftests: Prepare guest_memfd_test for arbitrary NUMA nodes
>       KVM: selftests: Use an allowed memory node in test_mbind()
>       KVM: selftests: Use allowed memory nodes in test_numa_allocation()
>       KVM: selftests: Drop unused sysfs NUMA helpers
>
>  tools/include/linux/kbuild.h                       |  11 +
>  tools/testing/selftests/kvm/.gitignore             |   3 +-
>  tools/testing/selftests/kvm/Makefile.kvm           |  35 ++-
>  tools/testing/selftests/kvm/guest_memfd_test.c     |  53 ++--
>  tools/testing/selftests/kvm/include/kvm_util.h     |  27 +-
>  tools/testing/selftests/kvm/include/numaif.h       |  52 ----
>  .../testing/selftests/kvm/include/x86/processor.h  |  82 ++++--
>  .../selftests/kvm/include/x86/processor_asm.h      |  12 +
>  tools/testing/selftests/kvm/include/x86/sev.h      |   2 -
>  .../selftests/kvm/include/x86/tdx/td_boot.h        |  79 ++++++
>  tools/testing/selftests/kvm/include/x86/tdx/tdx.h  |  16 ++
>  .../selftests/kvm/include/x86/tdx/tdx_util.h       |  85 ++++++
>  tools/testing/selftests/kvm/include/x86/ucall.h    |   6 +-
>  tools/testing/selftests/kvm/lib/kvm_util.c         |   2 +-
>  tools/testing/selftests/kvm/lib/string_override.c  |  14 +
>  tools/testing/selftests/kvm/lib/x86/processor.c    | 105 +++++---
>  tools/testing/selftests/kvm/lib/x86/sev.c          |  16 --
>  tools/testing/selftests/kvm/lib/x86/tdx/td_boot.S  |  71 +++++
>  .../selftests/kvm/lib/x86/tdx/td_boot_offsets.c    |  21 ++
>  tools/testing/selftests/kvm/lib/x86/tdx/tdx.S      |  39 +++
>  tools/testing/selftests/kvm/lib/x86/tdx/tdx_util.c | 298 +++++++++++++++=
++++++
>  tools/testing/selftests/kvm/lib/x86/ucall.c        |  53 +++-
>  tools/testing/selftests/kvm/lib/x86/vmx.c          |   6 +-
>  .../testing/selftests/kvm/set_memory_region_test.c |   2 +-
>  tools/testing/selftests/kvm/x86/sev_dbg_test.c     |  13 +-
>  tools/testing/selftests/kvm/x86/sev_smoke_test.c   |  40 +--
>  tools/testing/selftests/kvm/x86/tdx_vm_test.c      |  33 +++
>  tools/testing/selftests/kvm/x86/xen_shinfo_test.c  |   2 +-
>  28 files changed, 981 insertions(+), 197 deletions(-)
>  create mode 100644 tools/include/linux/kbuild.h
>  create mode 100644 tools/testing/selftests/kvm/include/x86/processor_asm=
.h
>  create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/td_boot.h
>  create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/tdx.h
>  create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/tdx_util.=
h
>  create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/td_boot.S
>  create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/td_boot_offse=
ts.c
>  create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
>  create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/tdx_util.c
>  create mode 100644 tools/testing/selftests/kvm/x86/tdx_vm_test.c
>
