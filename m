Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407424;
	b=UrhTHuGu8AaJ41kznOY2hg+6PpbAoyjYtiF5yGP4a1AhnN/tdiEaZF7OXzHN1MPrFP9h
	 D7KcqsIiMT7Fx0sD7+S+bw26RbFUxduMJI25RQx25RAZRIfZ6/aPVT/mblXmslxNv/kbz
	 P7+7xxCiu0+/lOoEVVYb5A7vllGBTKvLptZ1ywyD8g5YaH/7CYb9agkNZQadjbgs+r1Gc
	 QYrS2nlG1ux/nEt117PJ7pQHJQtReJuYdMlCbuyxX50NztX25U/y562cM5ql3ouPoiZNq
	 0FaWXAiTnrNOJORkEOgD9XEJ8cDzRfcM0LOOUGxsCIKfdStMSfdb6QytyQSF8zqa/MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407424;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=JdQ9YuD4XNzwNAei10FJ50/JUmGP8UfrsOmU6dr838c=;
	b=ESBMoENlFtSzYiprEWAcTOIyR9oCgmwWiG/mb1aP8mmAipZIjtuM3IJGrlI8y6SUg7IW
	 skGHo37YVQMXlXW0gxw/hVAv6Zi171hBMOuvvX+ar2CLVzBm727czxhQFJj5U6udu0bbr
	 U9asPnTau4kdOZArJcLKhi+p9sDE8su0oyrmLq3bV2Zvjr2QH8tjcAF933yQ54sFGw127
	 txwXGboy67D4Km/UtbkbmgCuijjlT3Z4llzrZ3/bXDD0ddRaevjBsMB5Ae8KVbCkstEh3
	 Pg2RsnVg9aZBp5FKuEU28Bx/ktUBw0838CsP0L7WgzxnNjuNkp64M+OjWhNu7CAfejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gf4iZNw6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFBB606A33F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFBB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gf4iZNw6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407423;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JdQ9YuD4XNzwNAei10FJ50/JUmGP8UfrsOmU6dr838c=;
	b=gf4iZNw6xXtRLFVm7FFZ1x4ohZmUL5C0QswknHWVXFtYQB1brvHhsD+LMXFo73igA5a6KG
	hbXArJ59G1ls79OYiJIKKiPcSR+nRO17IktKDmAbXzEG6PBaChXc5E9lakVL1IoG9UOC/Y
	WqkC5+UMEfPZDnRzQtTSOj6awV9msQE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-497-h65JPr2APbmx8PbaVY-rdA-1; Fri,
 4 Dec 2026 18:03:40 +0000
X-MC-Unique: h65JPr2APbmx8PbaVY-rdA-1
X-Mimecast-MFC-AGG-ID: h65JPr2APbmx8PbaVY-rdA_1796407419
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AE28218F52D6;
	Fri,  4 Dec 2026 18:03:39 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D135918019F1;
	Fri,  4 Dec 2026 18:03:38 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH 6.6.y 00/17] Fixes for various (mostly x86) KVM vulnerabilities
Date: Fri,  4 Dec 2026 19:03:20 +0100
Message-ID: <20261204180337.2168031-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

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

Kyle Zeng (1):
  KVM: x86/mmu: Flush all TLB entries, not a precise range, when
    yielding

Sean Christopherson (16):
  KVM: x86: Grab lapic_timer in a local variable to cleanup periodic
    code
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
  KVM: WARN if there are dangling MMU invalidations at VM destruction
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

 arch/x86/kernel/fpu/core.c | 37 ++++++++++++------
 arch/x86/kvm/lapic.c       | 79 +++++++++++++++++++++++++-------------
 arch/x86/kvm/mmu/mmu.c     | 49 ++++++++++++++++++-----
 arch/x86/kvm/vmx/vmx.c     |  5 ++-
 arch/x86/kvm/x86.c         |  2 +-
 arch/x86/kvm/xen.c         |  7 +++-
 virt/kvm/kvm_main.c        | 48 +++++++++++++++++++----
 virt/kvm/kvm_mm.h          |  2 +
 virt/kvm/pfncache.c        | 12 ++++++
 9 files changed, 181 insertions(+), 60 deletions(-)

-- 
2.56.1

