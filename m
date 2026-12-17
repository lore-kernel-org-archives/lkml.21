Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516567;
	b=2AGVk4wTxk91cnCx4amwYptDEHGxQLJsGXgicZXUr1Qsatkdj2nQtZxsNVl4bcn5WnI2
	 6RC5eP7H0W7vV0CkntVByVAT2rLxomyHEmUjuwG6+FpNv6zcT1/1j3Zw0ph41w48zXm+4
	 WkFoUytRwTxf3nnFhsWszRDIaVXgRGs5X/bMmvvWf3mUNLQPqgAwG5lTkYdaY6zpsZkA2
	 byHDpEJlYgdcBQ51lqiTsmbI55KqoimssPKewv4md/Feg42ez1gMKDrUQeI2ty6/3b7V+
	 DNhY/u15NomnRziQ+/+akylyKME6/GBykRKqz70mtxAT7vvuJto8eUmCC7NxmdYsYXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8jVyLRkkkzUky60bfRbZqgFTzfBf+Fxs3i5p/OOtaFQ=;
	b=A5Is97DSbm42u0iWjp7y6wT2j7q7v8URXV9bogYMsTAPtQZtGsPZhLqFy7OVpUMwCsIX
	 RRvn+MBsD7ngFWSwcao5ukazBUqXKuIqxHhJhopI7TRZIRG6cwPBZJIEehXbG79nUJM1H
	 V6fmJawom4KaKWk0JslaqgG6a98lx3RVX5fvUyA4OLxWtyYzwvFepXS8gjKaubPX2oHE+
	 bLtAn+N0VvqdP3KECzDF22iqZoYDEV3HgGVRl3Ss/u08byq4fJ46zirJwoNF72HDhksvr
	 8Tn264s4n/IJ8j8ba9wBWBi/8uGsck68I5pLcj+nh/WBLR0OQZE/7pG1BNBkbOH/RDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YFnTXEsG;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5957606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5957606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YFnTXEsG
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e93df2e267so437382b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797516566; x=1798121366; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jVyLRkkkzUky60bfRbZqgFTzfBf+Fxs3i5p/OOtaFQ=;
        b=YFnTXEsG9vKpvzdIbedUFlF1hn8X9LahOrnbGjcFTIdHwByxHk799p0CDMid9ZnI/i
         fuCYfTFbGcWJ57/lM2sCh/rQPDDwXFVeHQje/D+RSVSOuKIOY0LtECZ55F2eCtNwTeRI
         7oJrL+WmeVRImRexQN4VBBsqjKbDz46fh8+zdURoNjnkXFAESxs23gJ0RW7W1A1DyrIK
         cBLwuCi1cd3RikvdFjklgKRNMyGJoq6JNdc0QYp+zqDdAyCvHI5J3FfY9KdXw/LZXXVj
         pcxuGjQCzU7Pllvo13SeMh6yIkK0IF1G4lp4vAzuPUaj1ROc9GvWCFHXmBIDTwDoRNcp
         3XKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516566; x=1798121366;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jVyLRkkkzUky60bfRbZqgFTzfBf+Fxs3i5p/OOtaFQ=;
        b=2Jh5gKVggxWDIA8oBuavOJBE68a0tNqMKGRlmfwZBNspIomJ1fYV7dMOzMpHcDYRrs
         oL0sdBQzmKj7V4vNQUb+5DwHEu1R+9NLY83lasdUKdBz5tNDfxRlkhXb3eFFDxK/Qd3r
         YDZLKKFdNUfiDf4Z28o0EeL4zpC8V9OIt5yzTwflbkyT++j3Yg4WRHG6zLO8yWtijHlm
         zhRGhDP1syY96cLk74TJGJ9Kabbl9gCqaDvRUGVjJRvQezHoH2g7G2HZ7IEBzDT3I+Ft
         TtCioHKzzDAheE8cdbfsUnqATcs2+31gO0jMUnNb1SkUmBjir1ouegHNqKkRJTBHnpNr
         fI3w==
X-Forwarded-Encrypted: i=1; AL+hErEDkeujn8U6b97s/w1gQrC/zpBzwBuYQYMOJSvsQfle+g+LH3v1Re5E8J2m2jDva4oj5I6uBERPigDRTy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkbjOUr0jqZaq1ZI6WDebZvIMLf8Tuf6jvtQfTN+18aR1d9zD9
	hMuglpqNt6KOQeUznaxRm13KDtJHGo/QG8lp8iWyGw6Uye7j80iuRWnAKgo1wCMYmVvIw50lcfm
	tjHleGei5+hT9hQ==
X-Received: from pjbds3.prod.google.com ([2002:a17:90b:8c3:b0:3b4:f94e:f40b])
 (user=jmattson job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b970215f32mr1468727a91.64.1797516565704;
 Thu, 17 Dec 2026 06:09:25 -0800 (PST)
Date: Thu, 17 Dec 2026 06:09:16 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217140916.2942925-1-jmattson@google.com>
Subject: [PATCH] KVM: SVM: Clear stale V_IRQ when deactivating AVIC
From: Jim Mattson <jmattson@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Per APM Vol. 2 (Rev. 3.45, July 2026), section 15.6 ("#VMEXIT") and
section 15.21.4 ("Injecting Virtual (INTR) Interrupts"), hardware writes
V_IRQ back to the VMCB on #VMEXIT.  While section 15.29.8.3 ("Additional
VMRUN Handling") states that V_IRQ, V_INTR_PRIO, V_INTR_VECTOR, and
V_IGN_TPR in the VMCB are ignored on VMRUN when AVIC is enabled, it does
not suppress V_IRQ writeback on #VMEXIT.  On AMD Zen 4 (Genoa) and Zen 5
(Turin), hardware writes V_IRQ=1 back to vmcb01->control.int_ctl
on #VMEXIT while AVIC is enabled when an AVIC backing-page IRR interrupt
is pending and masked.

Leaving V_IRQ=1 in vmcb01 across AVIC deactivation violates KVM's
invariant that V_IRQ on vmcb01 is only set when KVM has armed
INTERCEPT_VINTR.  Although V_INTR_PRIO=0 and V_IGN_TPR=0 prevent
architectural virtual interrupt injection when V_TPR >= 0, stale V_IRQ=1
still pollutes vmcb01->control.int_ctl and would cause spurious
interrupt delivery or misbehavior if any software or hardware path
relies on V_IRQ being clear when no virtual interrupt is pending.

Clear V_IRQ_MASK in avic_deactivate_vmcb() whenever INTERCEPT_VINTR is
not set on vmcb01, preserving any interrupt window armed by
svm_set_vintr() prior to handling KVM_REQ_APICV_UPDATE.  Also clear
INTERCEPT_VINTR in init_vmcb() so a stale intercept is not carried
across INIT resets (where control->int_ctl is reinitialized), which
would otherwise prevent avic_deactivate_vmcb() from clearing V_IRQ.

Fixes: 44a95dae1d22 ("KVM: x86: Detect and Initialize AVIC support")
Reported-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Jim Mattson <jmattson@google.com>
---
 arch/x86/kvm/svm/avic.c | 9 +++++++++
 arch/x86/kvm/svm/svm.c  | 1 +
 2 files changed, 10 insertions(+)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..0a81fb4e061b 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -235,6 +235,15 @@ static void avic_deactivate_vmcb(struct vcpu_svm *svm)
 	struct vmcb *vmcb = svm->vmcb01.ptr;
 
 	vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
+
+	/*
+	 * AMD hardware may write V_IRQ=1 back to vmcb01 on #VMEXIT while AVIC
+	 * is enabled.  Clear any hardware-written V_IRQ when no KVM interrupt
+	 * window is armed on vmcb01.
+	 */
+	if (!vmcb_is_intercept(&vmcb->control, INTERCEPT_VINTR))
+		vmcb->control.int_ctl &= ~V_IRQ_MASK;
+
 	vmcb->control.avic_physical_id &= ~AVIC_PHYSICAL_MAX_INDEX_MASK;
 
 	if (!is_sev_es_guest(&svm->vcpu))
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 3a1ddd762d58..bdeedec20b71 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -1163,6 +1163,7 @@ static void init_vmcb(struct kvm_vcpu *vcpu, bool init_event)
 
 	svm_set_intercept(svm, INTERCEPT_INTR);
 	svm_set_intercept(svm, INTERCEPT_NMI);
+	svm_clr_intercept(svm, INTERCEPT_VINTR);
 
 	if (intercept_smi)
 		svm_set_intercept(svm, INTERCEPT_SMI);

base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.98.0.rc1.299.g237ac43ce3-goog

