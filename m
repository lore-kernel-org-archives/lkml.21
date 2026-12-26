Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303215;
	b=Avth/k4cz3JfXHnSofDGIiRQOwbzl7+pIT4m4Yi0tUB7vlcUWdlOPlnbFNPXHRdEvF7J
	 ibZGlgIP5Q41TbGNoTbKV9UQGgwcAjijbxf83hUgaJQoy7kc1tCi6W+x3bjvZBsCqcgSi
	 C7igRIib1mA623y6fUH1ixfkkK0RDb8s2cldebh4HWgP/ZBaKMVokBxwSSoGrs2b2daVr
	 Bvxhrm75Bf9xMOZwfv7Ug5kPb/Ruf7m5IOFRcePritads/+1itJPrCyCYIRJT/64pD0bH
	 Z+yBUJyAF/NwdGrDcOL3T6d3yWPyQNRy3CzwnyMILaqT29Wpu6/P9P2wuafxvxdufSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
	b=JE7IEh2+sDEde+N+TKYkSG6vpFciaZEM3PCri17lame6c8XbL0g0wdVBs1GINdEp1bxO
	 32yiCBmM8Dw5gFelu25SRVEhI7cTpqC1n8mpdJmUnwNN+GXwjTPNOWUfVdDenLhirmenK
	 LmSrTp4BnGrFY4nMjHb9qPjBzgzRmekb+49tcNYBEsYNTgKdRiUBTafkb/A9y8fpKgmyW
	 Sd+n6N747JMJy2nPHFRekZxMAmeGhMRVF6+mmXtLeUhqRUKJVj/BH+QwZd09EZxk37qQr
	 +Lbxql9GrvfaQgu2fp6gMuYuRmcCv/vsFNnpACQ+P5TOJl/fLSaTUt9YsEJ8+dd0m9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChmwKONa;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9329C606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9329C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChmwKONa
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3c846dcccso1249911a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303215; x=1798908015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
        b=ChmwKONaiKqsQoUNmlLUNM+IMWJTE2ulmfQkYWrQ1hQTHxUrAqkrZ3EFdSF4GC9EDA
         I3o7+WTzhhLDELKvLsCfEGl4MXGOu65nVlSSw5Hwrw/rTJ9/Agz/4kFeQdFwNgOq5SGa
         Yo1dlBQ+hf6k+rdb4QsI/BKpXo3EAs6ttRPS2G4nIRE+3pswpHQPKhdPqNdD5nnKtOJT
         h3HVBnc9DFBVP2XbOIXnh4ijU72GxCLx/gVzieiijkY/qkcnlt4vDqs+wQywZMmuEI93
         jzlnxnfotEbnqiPetzvwZ0jpaJ08+fhdDLR27IWkQuooy11JmspGC7wNSGwUADynqLfp
         Ed5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303215; x=1798908015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xRqddWTyoAip3ewjQsqi4LHu2fs4Z8SRR5gsM75GEs=;
        b=vYDQt3NivL9or4nfcaW1OfhgalbHNB1Dv543drLkTgWptwAuO7yk1ZN/aS7uQuY/aR
         3lSNBZC0Rks1yb50T0QP1b3a9CtI8e3p5XAcv9wOwoXAc1AKPTyrUEu2LlSMeVqzpYII
         QuvjLpih6dlYnqovxOYwd73kUJvSVEHnfopa/UjLO8I7G81qqwb9nzdZ1fxxsnsJJJVY
         bWZVtK6LAPtGXmkkH9apmuAZdQsYxTZAIpNgWQFTdiKt4V36yjMr3IF1aMzobxeIOcJ4
         RQm/UDNujE82NdAPyI6UhYrwCuvnlLzXzK1nVyDPCpgpyvvR6bcmwlGTmhTUrzQCg4Bx
         /j5g==
X-Forwarded-Encrypted: i=1; AL+hErGK3cp7k6fVyIC8ksDKKHro9vj5cHPBKGhsuhFgpyhgwFbejTgsWv38D29wWIlRdbjlSJF1hIQXqN21QUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuYXo2c5kkf0oMBOac9Ux5Y6n7thRxtc8d2m37tIqbIv4YOBXy
	Qjq+ILgaF71TvW5tXMlEv4NHTtz1vPFE3xEas5FjjZpWRFBe32SY9mckHHNV4Rhx
X-Gm-Gg: AZFdTZfiSy1/5TmeGVVf07Ez8VKukcpAcn0mNrDmmzwYCW0Kk30uh+uw/aBf5dOpqrT
	Q3ZF1eghZitoKehZ/HX4PW9i1fvtvN/FWz46cZcdUPdjtxEKo9sI42zhpGfzCiC399fe8NUUOO4
	Ph467bT2uJ3nAFwP6oCZSZIDXsm1Sc9pvgf+bWlyQRm+OikGVIKZAEVaTxSmdPN2D7IEQI6oGoH
	cJCvNhkRa3iiEY/GbKlNpTrPdRfUnqyInnQ5KCSIPuDZXZcsbd2PxUNTAd6nqTY4eDqZ+ak1dpB
	gnRKzE9VWdQ0VxFtrN7bV/yX8nJdrjXptMhGx+z9tU+WycI5vg8BT7n5+Dti44VW0c9CA4iy+q+
	xFs0ImqfI7FPMv2QOOP/NApILR/H57liyzn9RUcJgHPGIR5QLY3EtRd1816XsL4yOceK32uGMIz
	8yCJRMyB3EJ+Qq0gIoM4VUzuUcSvIZC5VCY7BcacPqYwHhd9denOuAELxfiUTdmfB7KsxC75pUG
	uJo6mafL4Ph3kV9ZJfpNHGENbLqqY8AUiDjLyS05i8AuNQFq1Fg5rnASmGiVpcsALaGL5Z+VoFM
	4My3SsPIhrpCKUTI5eel9Cd9phTOHzkEmotaNy1IY1N23h6gLX51h4nrz5maA/ewxUb9mxpwOH4
	9h2NAnb4FmwSSVPnJHKf22HYCA9SL
X-Received: by 2002:a05:6a00:4109:b0:8f2:3b60:ff69 with SMTP id d2e1a72fcca58-8f274e372d4mr11758822b3a.58.1798303214708;
        Sat, 26 Dec 2026 08:40:14 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:14 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 5/5] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Sat, 26 Dec 2026 16:39:59 +0000
Message-ID: <20261226164000.766825-6-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226164000.766825-1-youzih27@gmail.com>
References: <20261226164000.766825-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5 allows only these injected events when the
activity state is HLT: an external interrupt, an NMI, a #DB or #MC
hardware exception, and the pending MTF VM exit (other event, vector
0). KVM does not check this, and as with the SS.DPL check the hardware
never sees vmcs12's activity state, so L1 can inject, for example, a #GP
into an L2 that is in the HLT state and get a successful VM-Enter.

Add the check, and do it only when a nested run is pending, as for the
guest's IA32_EFER. vm_entry_intr_info_field keeps its valid bit until
the next nested VM-Exit, while KVM_GET_NESTED_STATE derives the activity
state from vcpu->arch.mp_state. Without the condition, the saved state
of an L2 that executed HLT after L1 injected, for example, a #PF, would
fail KVM_SET_NESTED_STATE. prepare_vmcs02_early() ignores the field in
that case anyway.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index be2fe8fd89df..a1f3362e4664 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3252,7 +3252,26 @@ static int nested_vmx_check_vmcs_link_ptr(struct kvm_vcpu *vcpu,
 /*
  * Checks related to Guest Non-register State
  */
-static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
+/* Events that may be injected in the HLT state (SDM 29.3.1.5). */
+static bool nested_hlt_event_allowed(u32 intr_info)
+{
+	u8 vector = intr_info & INTR_INFO_VECTOR_MASK;
+
+	switch (intr_info & INTR_INFO_INTR_TYPE_MASK) {
+	case INTR_TYPE_EXT_INTR:
+	case INTR_TYPE_NMI_INTR:
+		return true;
+	case INTR_TYPE_HARD_EXCEPTION:
+		return vector == DB_VECTOR || vector == MC_VECTOR;
+	case INTR_TYPE_OTHER_EVENT:
+		return vector == 0;
+	default:
+		return false;
+	}
+}
+
+static int nested_check_guest_non_reg_state(struct kvm_vcpu *vcpu,
+					    struct vmcs12 *vmcs12)
 {
 	if (CC(vmcs12->guest_activity_state != GUEST_ACTIVITY_ACTIVE &&
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_HLT &&
@@ -3263,6 +3282,19 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
 		return -EINVAL;
 
+	/*
+	 * The valid bit of vm_entry_intr_info_field stays set until the next
+	 * nested VM-Exit, while the activity state saved with the nested state
+	 * is derived from vcpu->arch.mp_state. Check the injected event only on
+	 * VM-Enter, not when restoring an L2 that halted after the event was
+	 * delivered.
+	 */
+	if (vcpu->arch.nested_run_pending &&
+	    CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       (vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK) &&
+	       !nested_hlt_event_allowed(vmcs12->vm_entry_intr_info_field)))
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -3362,7 +3394,7 @@ static int nested_vmx_check_guest_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 	}
 
-	if (nested_check_guest_non_reg_state(vmcs12))
+	if (nested_check_guest_non_reg_state(vcpu, vmcs12))
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0

