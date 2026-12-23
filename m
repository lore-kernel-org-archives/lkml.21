Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053549;
	b=Rh+Lhf6pGqrAdguIfLA+1dDzuUipMjii7DFouiH4u4T1dkOeaDaIaMilmcbw074oxbWB
	 8yk0tKMPOL3XgStZo0u0udBqPj7Uuz4g1bMw6WCOLI3NjM3RFU3Y0jgPcSiP6vFGI6fxJ
	 6X8yFrJRGafAkmQUMX/JR5UJNOIXSA+Yyk0F1EjEHcGLQDwhSoFWN3CoSGKuoZGhOyzoT
	 RyWINA8CxXB5ArxOZwAZ9lUTtiazQc+d5qEoY/NSjW6GOGWBSLOaNFWpSuz+Zli4PzF3b
	 0zfMzlrNRwiBeWN/QRzGEI+UKOknsETV99YB6xP+4nrIOG/ZBmaT8VpUYy+at8HuhgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053549;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=tohVEaZn8w3a82TgycOKYzFqNo3Hv2sc8QozUo6DHWo=;
	b=KfQXA5Owg+BTRBDlwFxchpFbgC7OayXm4cgXCCLo0gX9BtllHlR2klyKhYk1XEQZG5vR
	 9JPxiI8ovcvf4fxrdSgr0su/2D/lmeZGW3B3q823lsrWX6E0gxn00RmbnuHfZT69nF98r
	 tQDAIKHppqsY3GdSg0v5GmnJtHqCdib55N07ZQIcXrRUBTwNtOV/q7BL/D++UWaAyP1bI
	 UNlhYJak1wQPcvZyceMOhNi7wpeG56TeuI5rQyFNpHo33yZZhmX88vnYTamEm7KTQB5qJ
	 N1mDFglCTJZxnmNlrLZuOW138ky7CmWdeSNhLTQwSZzAS2u6BMK8bo4dZVCp9bD6cPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=goAiPTTw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF825606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF825606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=goAiPTTw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798053547;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tohVEaZn8w3a82TgycOKYzFqNo3Hv2sc8QozUo6DHWo=;
	b=goAiPTTwRVnh6fjqo7X9/yGHFIuAs0ehQwBFoKIq4PTP/sSmeEfHoGy+9w0BFZtzOjHTdE
	okejFt1xVkeXNxyIz3uBQS/A6jVt3+TrrT6iwyhAIMTZW6C+GHBX6ClrrvCNvjEsnKgjxh
	HenF7CWebZEyATH2LmZf67O1J/h63lg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-312-lZw866_8MU6XC197II7X9Q-1; Wed,
 23 Dec 2026 19:19:02 +0000
X-MC-Unique: lZw866_8MU6XC197II7X9Q-1
X-Mimecast-MFC-AGG-ID: lZw866_8MU6XC197II7X9Q_1798053540
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BFEE81956089;
	Wed, 23 Dec 2026 19:19:00 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6EF9A18004F8;
	Wed, 23 Dec 2026 19:18:59 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sashiko Bot <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] x86/kvm: Preserve async #PF flags on kernel faults with IRQs disabled
Date: Wed, 23 Dec 2026 20:18:58 +0100
Message-ID: <20261223191858.578468-1-pbonzini@redhat.com>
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

When KVM runs as L1, the host can deliver an async #PF as a VM-Exit.
VMX traces the exit before reading and clearing the per-CPU async #PF
flags.  If perf collects a user call chain at the kvm_exit tracepoint,
reading the VMM's stack can fault while the flags are still set.

The fault occurs in kernel mode outside NMI context.  Even though perf
disables page faults, exc_page_fault() checks for an async #PF before
applying the exception table fixup.  As a result, __kvm_handle_async_pf()
panics instead of letting perf abort the stack walk.

Both the #PF entry path and the VM-Exit path keep interrupts disabled
until they consume the flags.  Extend the NMI check to leave the flags
alone if the faulting kernel code had interrupts disabled.  This also
covers SVM when it reads the flags in handle_exit_irqoff().

Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Fixes: dcf068da7eb2 ("KVM: VMX: Introduce generic fastpath handler")
Cc: stable@vger.kernel.org
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kernel/kvm.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/arch/x86/kernel/kvm.c b/arch/x86/kernel/kvm.c
index ad0b6a4ad097..53a71c9f15a7 100644
--- a/arch/x86/kernel/kvm.c
+++ b/arch/x86/kernel/kvm.c
@@ -244,15 +244,13 @@ noinstr bool __kvm_handle_async_pf(struct pt_regs *regs, u32 token)
 	/*
 	 * The guest does not enable KVM_ASYNC_PF_SEND_ALWAYS, so the host
 	 * delivers async #PF only to user mode (or as a #PF VM-exit, which KVM
-	 * reads itself). A #PF from kernel mode can still arrive between that
-	 * delivery and the read of the reason flags, inside an NMI that
-	 * interrupted it, for instance perf reading user memory for a call
-	 * chain. Such a fault is not async, so leave the async PF flags
-	 * untouched for the outer handler.  Outside NMI context, on the other
-	 * hand, async PF flags on a kernel-mode fault mean the host is broken.
+	 * reads itself). Both paths keep interrupts disabled until they read
+	 * the reason flags. In the meantime, perf can fault while reading a
+	 * user call chain, either in an NMI or at the kvm_exit tracepoint.
+	 * Leave the flags intact for the interrupted handler in either case.
 	 */
 	if (!user_mode(regs)) {
-		if (likely(in_nmi()))
+		if (likely(in_nmi() || regs_irqs_disabled(regs)))
 			return false;
 		state = irqentry_enter(regs);
 		instrumentation_begin();
-- 
2.56.1

