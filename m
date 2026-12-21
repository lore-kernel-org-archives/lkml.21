Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867602;
	b=Kiotb2zTnmLEScMSOWL74lFyqJJZ1kwjlZc1k2paiF7GbG9Zy5q7TOpr/kIRapDDyaCl
	 q08kozCnl1P+FLFlnekJxWmqf7Sb0EXX/kIu8ZG1L/+zR7ybsE1cpidIGomqxLnX6U6rn
	 f8ebBwto6Ufu+thNQXnMK4IwVoOFVN45dALZS7ccXeHifykCxkwjVrhxDMXjjj3JDO7X6
	 fW5ZbDvL55XetyRrzBPqry6dUKHx0UBZXcoylX9LyBKqOWxkHASmnlEm+Y3xv5W141/f6
	 7kl6b/l8DkQKzfrNp0bWh+j0ybAuqvNlPfAgwze23sDSpqSxPlpk4Rv847JWJ95XmXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=v9+g8CmRE2FJnyLHHTOYTs7IPLCuRnbR7CZV++9yJMk=;
	b=fDHiigNkvGW6EySUpeS6xI63DIcq+jRcvs6PKsM3WfUTkYdGENHu8xxC5OwBdxlZ1Ctd
	 6AQ4mNN3iKkun62kpJKTzTL9WdfzM6KuUYH9dszHbhdEpIgIIH7Sd0MTletBH61kF+F7o
	 BS0TUSO5qcn+QJ4kClqFp/sK/mVBo8gvsEqeyBpM/PbC1pq3Y2KOFdaAsHea7VzHm/U/X
	 sa9B1D4L4mRJknx2qrfNGiJlPDCZQ5DzMofAmgjEOuVy8hE9Fw5cHNYcKfNIDc6m3rMlP
	 n0TFPnFKyLzeHZKWRRqXf8mJ/xACFulrM+g95bDS9Npbt35XqOLf7jQPep3fBSTIyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ESEtd42h;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516BF606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516BF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ESEtd42h
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso3773497a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797867601; x=1798472401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9+g8CmRE2FJnyLHHTOYTs7IPLCuRnbR7CZV++9yJMk=;
        b=ESEtd42hI6pE1JIkQSMerM5gtjMiNwLBnWZRHFpUoPGmjRpKFS8WIcbKND3rHzs11R
         nhy0zkrS856DNbFeivesdKuP6XrKi2G1YKMV514dH+6ki3QrkhvsFXrOc5DamW42qbaD
         dGUV174PWEjvy/rBhEGIH68F2/zw+aWsa+w4ZlBogzizJylkIinOZhhZdCdCnuH3hsU3
         0n6AdfVzVEcvXJ/jFta54SWETkUF4ZH66z/sqmG68dhV5baL+uH5Kcz53xFMrURuRobj
         qcCV73vmNKHqHUXreuKttqPHCh3jjh5TU7vdildZIMSsLTnah6skjUMkg5RpfewFlPKU
         Qv4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867601; x=1798472401;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9+g8CmRE2FJnyLHHTOYTs7IPLCuRnbR7CZV++9yJMk=;
        b=ucfZh/jpuLB1ohhYhsvxw9JZJyOcyT/NMo8peiT2cNP/9zrs9wew157uhAQgkmeY6e
         J9ZHtm6D5eoWN2Aaj3zwTEoBi9KNAJwdslRXVP7CkMztbVkmCM8wC3U+Cm+m6R31USez
         HQTOlchWbwP8X3pQtsXw/FRP8mPBQaAsjqib5S8aQilAze/wQc4+Ycq2K0PoHeT0oVpu
         dT85WaGPG7AdLo5aw5sSPVpoxjVC//p1HWEQIwpQED0tSO8E2XSi9A4/XWj7jvF3/xai
         baM6a4XxnAPvKcUk7BwPPupOIxXeeLyiw2degZg3wJv0UjxjG1jh2v+lr4cDatwhQ2RB
         iXpA==
X-Forwarded-Encrypted: i=1; AL+hErFQRVt25rklfZQ+IHfLOiRzvOQwR+QMP2S31FRy8Sah6BP4irQjge4gz7Jo2n2RGXBpsVASGPlioqP9V7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXOmX2x6x1+WuQork7ae3hb64pI0fw91sgtJTsoorcQLIhCDn6
	6YEu8u82eTxndnaC6UzrRwYzb4lO0Anh8CO1Cy3qukLkcpbThOdKkyinzJ3Ht1iYM+KF7iIxbuH
	PtFNFxQ==
X-Received: from pjpe19.prod.google.com ([2002:a17:90a:9a93:b0:3b9:8687:ae8b])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c8e:b0:3b9:ba40:2815
 with SMTP id 98e67ed59e1d1-3b9ba402881mr5867851a91.53.1797867600475; Mon, 21
 Dec 2026 07:40:00 -0800 (PST)
Date: Mon, 21 Dec 2026 07:39:59 -0800
In-Reply-To: <20261220194038.58967-2-ndokutovich@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261220194038.58967-1-ndokutovich@gmail.com> <20261220194038.58967-2-ndokutovich@gmail.com>
Message-ID: <aylITxYzkh1WgA5C@seanjc-mac.roam.internal>
Subject: Re: [PATCH v3 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
From: Sean Christopherson <seanjc@google.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, weibeu <deepakrajko14@gmail.com>, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

Please don't spam patches.  Feedback from Sashiko doesn't change the rules on
posting frequency.

On Sun, Dec 20, 2026, Nikolai Dokutovich wrote:
> handle_ept_misconfig() treats any non-zero return from
> vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
> re-enter the guest without clearing the pending event.  This regressed in
> commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
> which made vmx_check_emulate_instruction() return
> X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
> is delivering an event and the emulation type includes EMULTYPE_PF.  If an
> EPT misconfig occurs on an IDT access while vectoring an exception, KVM
> re-enters the guest with the event still pending, immediately takes the
> same EPT misconfig exit, and loops in KVM_RUN without returning to
> userspace.
> 
> Do not shortcut through KVM_FAST_MMIO_BUS when
> vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
> instead fall through to kvm_mmu_page_fault().  This lets
> handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
> an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
> KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
> 
> Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
> Reported-by: weibeu <deepakrajko14@gmail.com>
> Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
> Cc: stable@vger.kernel.org

This is not stable material.

> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  arch/x86/kvm/vmx/vmx.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
> index af52568b551b..a6724fcbb6ee 100644
> --- a/arch/x86/kvm/vmx/vmx.c
> +++ b/arch/x86/kvm/vmx/vmx.c
> @@ -6009,16 +6009,23 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
>  static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
>  {
>  	gpa_t gpa;
> +	int r;
> +
> +	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
>  
> -	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
> +	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
> +	if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
>  		return 1;

Isn't the fix just this?

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 057ff24b8aa5..25f6d74f7170 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2036,8 +2036,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;

-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		rc = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (rc == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		} else if (rc) {
 			return 1;
+		}

 		if (nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index 47608d6f015a..a9084303635f 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6007,16 +6007,21 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)

 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
-	gpa_t gpa;
+	gpa_t gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
+	int r;

-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	} else if (r) {
 		return 1;
+	}

 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);


