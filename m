Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407177;
	b=dcxpIUXzqSGEcUA1ARL4Dpuzl1aY7QvAHoiBLSY5TV4jEXep/LckZacCachHq+gkLuQ7
	 XBtHDQZiZxvtXuR+e/qv900gLTHUCIyKOPft0I10U29BjzoCGlQMudnKMB4isRHpe9YNs
	 1Z9Yq8LHXyoaFS3yhUwHYNo2Mj72AOVnWC9S2aAr9W5ljzcu+D+X6c5TBKTW/u3rwXnPG
	 USTDHNslAmBJKHHTyV008k2pVJOKwp/1TYHyceTK4Q1cvygE43ISEH6NPeLYdh0rrQZZV
	 NEi+OOvk6M/CPkDbFCoKdu2qzXbHqRLuWTug4+vg4w2Iub7iwEhivuLi60QB5RcWkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=Ega1mAyiw7VityeDSjbea0yNAU1zTBHB9tFwMzmWN4g=;
	b=pGlJZjKyHn9ytImxCDVh6PI78HKwgGplEeTfoLyKbMCrJjFHqpp4LgQwSLt7OMzzMIji
	 RBZjzJ3PgI7WO4e9c+9+ZHRMSeTlLeHGL4y/UPDIpR68Ybs2CshE4sMtnUBCBtPONtlxD
	 XJ79Sq8nkFNpzx7BxiBqTzZfRYvlzOkTkzAPxI+8EJdHtdvawhAZEW0V2q5464KFP1exq
	 51orQMKxB+twvwClbdbht4Kg0B4d7wZsl96aLh3mSk7uVWQ5crsRdrh7wzjMKySQTKF3K
	 zzNOpwqosSEIa88SiPc7JcRrfros/13vNTM25z1Kdc+HBF6H/Hoxl5Ww1HMUwH6s7nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ADluOlwi;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318D5606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318D5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ADluOlwi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407177;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Ega1mAyiw7VityeDSjbea0yNAU1zTBHB9tFwMzmWN4g=;
	b=ADluOlwiCElXobwfgC6FdY1Bg80rjizUsX9zNBX4dGXzPrTes1bC5icnCepuGr8YpccN0q
	LyDtvGyEXamPOeBujAeIHCj7x3ewN+AcSkah3iOxsuRAdegWJar9YuBcvuZTiJARxIQJhl
	jpWtOYRSNqEhSqwAhIvpyG81rRZC9+s=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-1-UW8l_pOwP1SpiGuWtSaScw-1; Fri, 4
 Dec 2026 17:59:34 +0000
X-MC-Unique: UW8l_pOwP1SpiGuWtSaScw-1
X-Mimecast-MFC-AGG-ID: UW8l_pOwP1SpiGuWtSaScw_1796407173
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 56387196B7B0;
	Fri,  4 Dec 2026 17:59:33 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7C578BBA;
	Fri,  4 Dec 2026 17:59:31 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH 00/17] Fixes for various (mostly x86) KVM vulnerabilities
Date: Fri,  4 Dec 2026 18:59:13 +0100
Message-ID: <20261204175930.2154542-1-pbonzini@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Loongarch:
- Flush TLBs *before* dropping mmu_lock

RISC-V:
- Flush TLBs *before* dropping mmu_lock

x86:
- Flush TLB *before* dropping mmu_lock, and flush them entirely
- Flush TLBs if child SPTE is zapped when splitting a huge SPTE
- Pin kvm->mm prior to borrowing mm when setting event channel
- Disable hypervisor (VMX Preemption) timer if TSC deadline wraps
- Reset local APIC timer metadata on RESET, INIT, and KVM_SET_LAPIC
- Ensure guest FPU is resident in hardware when updating actual XFD MSR
- Ensure pCPU is valid before sending IPI to deliver posted IRQ

Generic:
- Invalidate all GFN=>PFN caches when VM and/or its process is dying

Paolo

Kyle Zeng (3):
  RISC-V: KVM: Flush TLBs *before* dropping mmu_lock, e.g. when yielding
  LoongArch: KVM: Flush TLBs *before* dropping mmu_lock
  KVM: x86/mmu: Flush all TLB entries, not a precise range, when
    yielding

Sean Christopherson (14):
  KVM: x86/mmu: Flush TLBs if child SPTE is zapped when splitting a huge
    SPTE
  KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out
    of __rmap_add()
  KVM: x86: Disable hypervisor (VMX Preemption) timer if TSC deadline
    wraps
  KVM: x86: Reset local APIC timer metadata on RESET, INIT, and
    KVM_SET_LAPIC
  KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may
    block/yield
  KVM: x86/xen: Pin kvm->mm prior to borrowing mm when setting event
    channel
  KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
  KVM: WARN if there are in-flight memslot updates when a VM's process
    exits
  KVM: Set mn_active_invalidate_count when the VM's mm is released
  KVM: Invalidate all GFN=>PFN caches when VM and/or its process is
    dying
  x86/fpu: Bail early from guest XFD update if XFD isn't supported
  x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if guest FPU isn't
    in-use
  x86/fpu: Ensure guest FPU is resident in hardware when updating actual
    XFD MSR
  KVM: VMX: Ensure pCPU is valid before sending IPI to deliver posted
    IRQ

 arch/loongarch/kvm/mmu.c   | 12 +++----
 arch/riscv/kvm/gstage.c    |  9 ++++-
 arch/riscv/kvm/mmu.c       |  2 +-
 arch/x86/kernel/fpu/core.c | 37 ++++++++++++++-------
 arch/x86/kvm/lapic.c       | 67 ++++++++++++++++++++++++++------------
 arch/x86/kvm/mmu/mmu.c     | 49 ++++++++++++++++++++++------
 arch/x86/kvm/vmx/common.h  |  5 +--
 arch/x86/kvm/vmx/tdx.c     |  4 +--
 arch/x86/kvm/x86.c         |  2 +-
 arch/x86/kvm/xen.c         |  7 +++-
 virt/kvm/kvm_main.c        | 61 +++++++++++++++++++++-------------
 virt/kvm/kvm_mm.h          |  2 ++
 virt/kvm/pfncache.c        | 12 +++++++
 13 files changed, 190 insertions(+), 79 deletions(-)

-- 
2.56.1

