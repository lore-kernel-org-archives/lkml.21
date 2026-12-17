Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529470;
	b=q5HvaYMJhnnfwEnCFYnZm3ah/ugg22Ip24fFxewkwscXVFRBp/jaqAHGXp0XFtv9WDbf
	 +4I118qfRzxTj42i1ahZTDGI/qH48gb0MOU0PHUX8Fo7XodEuCfX/E0i5oJXYeAsNByvT
	 EP8gCwEAEqzFPrnTibQ/MrzVzpoicfhZn44YkFYmsyIt77VzvNhHz9aoKHobbLCxAu02d
	 XU7Aag9ShpKiYbjq4fOKbM1//ztzL82miCavl5ZsJtKvFwgcKNnF2LNRpDFkZgK+FuYZ2
	 vXBj9FwAP9NTTWi9ea0bqH7lHNrJYLSOmZVV3K00z5rSCamNGTAlT8ZUhZSCOQZwG9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MEuXKf7ybxm+UXpBryxU4kU6KbdQTtg4xBaf0z2pjMo=;
	b=w8L/xM22T87qFim5LpgIMCk2yNKemM3NF+6jSvpkGHjsw3AP2z1/j4TnAzuHtXeD7jGH
	 qwELWNQrHErjcmtvisr/j60RL5N7jcCX4lBqlcrP+aZ0J1HiuKuLcK966TNOrh9EGmDyW
	 J2PppLuiBbe7kUFGF61dtJ4ei9x2e5Ck76+ea7GqpG6XenzXCE4bJIOHSKAVd4pBvpgY7
	 jKbPC5c6UywGcZEQgxGd7je11BancIzNQ2smw5Uhfj3/1UdDu6EafQHTRGA/aIzZ72gFz
	 e4EixVYieSewUQzSHUTvIstEyjGkGowadFoHFP+sYIl1vUcBFDigMENE+R4455Rk3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPNy44z6;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868BF606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GPNy44z6
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1380992b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529469; x=1798134269; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEuXKf7ybxm+UXpBryxU4kU6KbdQTtg4xBaf0z2pjMo=;
        b=GPNy44z69XWdTNCbzy677mAddcgQaj8hL2H9vqSiTH+9TNRqJdNNK+KRRcoojv2VBA
         epO13/Gvk7XbMfjZDXqnynfojAvmoSAttVcQgeprSNvBr58DVWsGDq6cFI7VxqYAMlKr
         Xz8plXhm7UYXUu7kkiCh52z4VVRXWOzk0H2DVE2H87ls4chNc33dROvsF3VLWXDNlyji
         HsLL5cf9NZ4dgAHU6CC7TTwtkVtXD35Fx666JDvBqj4NO3HdOzIEHa7dY/ELpqAT6BS/
         306Ekx+OIFnNXLWEup7CaQae9q1UOnzn/qkmHGJaGr/K/PzAGybwudY6pKJ9CfWBB0oV
         wzEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529469; x=1798134269;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEuXKf7ybxm+UXpBryxU4kU6KbdQTtg4xBaf0z2pjMo=;
        b=e2+ZYSDuBBqJz5WH0nvcaV2TDRWrZvZ95F5zyfWmyyYKPaKhV8A3meb0tdyUaDCskl
         AucUg5LXG/kTX2KoerQn36BsP9WgjmtNPuqOZ71+29zVQ6wfn0ArUt+E00MNZmmXPdsP
         U9xVxHhfb5Zu0Y1pyzD3i2b/z+yxXz196gyk0t4vCff48Pzr/qgO3eYvhPxWNBEBw9Ca
         S+UdMFNWHHXPrVmr2TJskYkI7yR2H2x2qvg4xqEHzYaffS62wnLOSaqUl9X/dMfGiHzZ
         UeTA7UamR63AnuY5lA84wMLJmWFbUD5nt2PJql+3ZyVL7u3jUnFJOqj5JVkp8PnfGkMf
         S65w==
X-Forwarded-Encrypted: i=1; AL+hErHyb6L52l1HpLIJpAAkCZaQMXqUKsAWHwxUbEVCyiGydwZc29XSELfsr2KSrAALw+2CdEEkFC8o+xnmOEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWcNmZ1tVzKERK8wM4v808E77t+lO3y25HZnk0sZNg0K9VWEvh
	7HoaW1H58TXdXrW/vb1woy1mw18mMjEIum4wG8DweXdeIloRT72UzxopGYSmyTLKowuxLFEeFII
	hE+sC/fNIGTTrIw==
X-Received: from ilb14-n1.prod.google.com ([2002:a05:6e02:530e:10b0:555:310f:5580])
 (user=jmattson job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f61:b0:580:34f2:7f6c with SMTP id 5614622812f47-58273fd6b09mr2150964b6e.61.1797529469226;
 Thu, 17 Dec 2026 09:44:29 -0800 (PST)
Date: Thu, 17 Dec 2026 09:44:23 -0800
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
Message-ID: <20261217174423.3588836-1-jmattson@google.com>
Subject: [PATCH v2] KVM: SVM: Clear stale V_IRQ when deactivating AVIC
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
architectural virtual interrupt injection (since V_INTR_PRIO=0 is never
greater than V_TPR), stale V_IRQ=1 still pollutes vmcb01->control.int_ctl
and would cause spurious interrupt delivery or misbehavior if any
software or hardware path relies on V_IRQ being clear when no virtual
interrupt is pending.

Clear V_IRQ_INJECTION_BITS_MASK in avic_deactivate_vmcb() whenever
INTERCEPT_VINTR is not set on vmcb01, preserving any interrupt window
armed by svm_set_vintr() prior to handling KVM_REQ_APICV_UPDATE.

Also clear V_IRQ_INJECTION_BITS_MASK and INTERCEPT_VINTR in
avic_activate_vmcb() so stale VINTR state cannot survive into AVIC mode
and defeat the INTERCEPT_VINTR check on a later deactivation--for
example, after nested_svm_vmexit() with vGIF enabled (where
svm_set_gif(svm, false) skips svm_clear_vintr()), after svm_inject_irq()
drops svm->avic_irq_window without an intervening SVM_EXIT_VINTR (e.g.,
STI followed by an emulated instruction), or across an INIT reset.

Fixes: 44a95dae1d22 ("KVM: x86: Detect and Initialize AVIC support")
Reported-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Jim Mattson <jmattson@google.com>
---
v1 -> v2:
- Clear V_IRQ_INJECTION_BITS_MASK and INTERCEPT_VINTR in
  avic_activate_vmcb() so stale VINTR state (e.g., from
  nested_svm_vmexit() with vGIF, svm_inject_irq() without
  SVM_EXIT_VINTR, or INIT resets) cannot survive into AVIC mode and
  bypass the INTERCEPT_VINTR guard in avic_deactivate_vmcb().
- Clear V_IRQ_INJECTION_BITS_MASK (instead of only V_IRQ_MASK) in
  avic_deactivate_vmcb() for symmetry with avic_activate_vmcb().
- Drop the INTERCEPT_VINTR clear in init_vmcb(), as avic_activate_vmcb()
  now handles stale VINTR state on AVIC activation.

v1: https://lore.kernel.org/kvm/20261217140916.2942925-1-jmattson@google.com/

 arch/x86/kvm/svm/avic.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..6024dc1f5c29 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -176,12 +176,19 @@ static void avic_activate_vmcb(struct vcpu_svm *svm)
 	struct vmcb *vmcb = svm->vmcb01.ptr;
 	struct kvm_vcpu *vcpu = &svm->vcpu;
 
-	vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
+	/*
+	 * Clear any stale VINTR state before enabling AVIC; hardware ignores
+	 * V_IRQ et al. while AVIC is active, and avic_deactivate_vmcb() relies
+	 * on INTERCEPT_VINTR being clear when no IRQ window is armed.
+	 */
+	vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK |
+				   V_IRQ_INJECTION_BITS_MASK);
 	vmcb->control.avic_physical_id &= ~AVIC_PHYSICAL_MAX_INDEX_MASK;
 	vmcb->control.avic_physical_id |= avic_get_max_physical_id(vcpu);
 	vmcb->control.int_ctl |= AVIC_ENABLE_MASK;
 
 	svm_clr_intercept(svm, INTERCEPT_CR8_WRITE);
+	svm_clr_intercept(svm, INTERCEPT_VINTR);
 
 	/*
 	 * Flush the TLB when enabling (x2)AVIC and when transitioning between
@@ -235,6 +242,15 @@ static void avic_deactivate_vmcb(struct vcpu_svm *svm)
 	struct vmcb *vmcb = svm->vmcb01.ptr;
 
 	vmcb->control.int_ctl &= ~(AVIC_ENABLE_MASK | X2APIC_MODE_MASK);
+
+	/*
+	 * AMD hardware may write V_IRQ=1 back to vmcb01 on #VMEXIT while AVIC
+	 * is enabled.  Clear any stale VINTR state when no KVM interrupt window
+	 * is armed on vmcb01.
+	 */
+	if (!vmcb_is_intercept(&vmcb->control, INTERCEPT_VINTR))
+		vmcb->control.int_ctl &= ~V_IRQ_INJECTION_BITS_MASK;
+
 	vmcb->control.avic_physical_id &= ~AVIC_PHYSICAL_MAX_INDEX_MASK;
 
 	if (!is_sev_es_guest(&svm->vcpu))

base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
-- 
2.98.0.rc1.299.g237ac43ce3-goog

