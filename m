Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055992;
	b=TyV6HMe7LQqOYq/5jNQ/f+UKAU26YIsFs7Ol/boAb0C7uw/8Ff3nXt0Z8uBj7tLzeLWD
	 /TV9eC7zM9ISJ4JnDeCwQjQimuUvsuGPFCpUI2G/YDKqis27ttECqJAb4o/B6oz2fTtsO
	 cxpM8OO8BUwPOJl2cWNIt4NFvtgG0ZCWdsqiLQKna1jtLUJbL3H72Vy0jnJcdXE0Z+Y3y
	 J9OfzpPpTN39knsGYUYSWqWeyMe3Hu09GHRSpuLEFDTCj+6mkWk0TGMZtpIEC98eyytZu
	 qIM9t1wVa3mGE3JkSloc0O9U06Az47hXQD3z090cYIYrx4p6pbkMH8TfyzOMp/TivKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ITol1OfiePNfoEOKvvN03n9JUoXqcPNBFmMUFwE5ZXw=;
	b=2Ihcah6PpeJ6izWLfnfXf7ew4Sdib8RdZ83s9CiuPMVI6FENtQ4lYVXMfdfZLxkcNAlG
	 3j1CAP/ZWR6QJHjjCO7siw7UsnTZroPOb5ExUfnNGfeBd08rK+kZWauES2Gx968zndEP+
	 rlGif4ebCGXXwpPGyBbZwJIya4DbESJ8bjqdiR5mqxKvk8HMb3lUWLywPYArMRjGuq7lz
	 fA4Ic6SY1/RzSZG7O+jGL0cIFgYQv1Uu+lhZVL90SzBnwAG5ZAMw8EOixioonFOrNg9V0
	 jXp6Vl3aLOTHi4Rd7499DEz+HvqmKmxq/qWUjgYsFWfxScWfrdeFz9MOU/Vaq2UfSXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6IjyPeN;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D139606A682
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D139606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6IjyPeN
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso300339eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055991; x=1797660791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITol1OfiePNfoEOKvvN03n9JUoXqcPNBFmMUFwE5ZXw=;
        b=m6IjyPeNygjZQU0mqXrI0wCrgnDER4Is3sHeGVN4hAH0K7qjxtw3PcdW9QwDYNAKrP
         eqTWkWZUU8V27vpuxRyhsRmWqt3hg+iSKLhn/oNoE24zO97vfWu/rMVl+KkrPo9vQsSo
         YtJlYdg71HLS9tDY6fsmd065nTCM010VutqWWM7u+EAkOWQnuHcYuth9UPHlNAIWR9l9
         NzPpIe5UcaR+rCPoKJ8IniEASfGNjcitmq8iFxv/x0lF+X11tiD8xHnxpfRTCpzpnWlV
         TLLoB5XVj8sA9nzCVhwV9ARqv7Aelb57Ra8jrsZ9DpL5S5Izz8Cdu/EVjLLpR8Jnsci8
         89fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055991; x=1797660791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITol1OfiePNfoEOKvvN03n9JUoXqcPNBFmMUFwE5ZXw=;
        b=NkHvfuTBPl+tvGtDsg0pqtacrNESDMT4M6dnbArxkeGhwkB+sEkN+OltFfYZK2pHBI
         fGTZ39BHATqSnMw898cIxqQENGHkKKHJdaKuWeQUu1NgQDsVexapXLYusn+3/3TTS6vh
         wFxnCjj6g+4qdpZnsKLDgM9ZyKnY3obi8iCqpwj2Pjg6PlEjsspSUlGXTUW1t/RfBLHI
         Gd3EbInbHfS4Wu8xvND7MQjGGvxyaIF+Yvhu1Ms+bYzzUP2IheYfVxVWGtxT4KUwLH73
         lbY4qZtrtDAOrN1mth7qXh8KECB6EK4aLFNIYF1bok307I2FK4ffc2Ptb1j1TZr6wGal
         bcuQ==
X-Forwarded-Encrypted: i=1; AL+hErH1ZRhGZkQnnnDDnSfcdXAd55+SJq1GSjiMXzlQw9yKjZ0/nWU4brd29mrsFjlJpQUlnss2xseucSfvu4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/W09mCHqYU/XUfVWU01fAgTio3z+QbMPn3Ll8JtTg0t3cTeCr4
	kEStNdm4ZFIUQ+aJZ2+ngQygMFo3zn5/mUzSHWurR05FpqwWnBhFUKh4
X-Gm-Gg: AZFdTZcU9AKSkzwPjieUYTwYRiGYOgm03E9UXnV+4Hrdlye5y0SmRl0fVfUGmAwyGao
	e/03Ar/WXbyjDdqV9cW8k0mEeLQ/LSUrYL46N2utQa5pOa2mI6blBEitHId4gHq9HteBMjFbTT5
	AQEE5Yv0xkLxhMp2mMsvqE1QEqnxAG9BtSMVUnNIYwTUTenwzvTzJjRkDyKNhbF7mv3INCe9BzT
	MT+Eftrslvd7g79iGXUPlkvQY+W+u6DqtEyC2thrZnqrnZDeuL2u7B5262/r8m4gupvBW90sdIN
	9+NUsZhGu0D2fMdexJsxAJQX4wWR7xO1UAfPKVw3kmrpau0nXW3uytPtwxLKnvmlmlbHqlFWSQG
	O7AU2DPPC++PARwfBaYisgholrHz+KW60pXbOCyDJ7Rp/G0zCW9LexMk3MWZUAumup9sK8ewUN+
	zhMHjYCuThvnzInd6sjRfn4Dac4+9LM+7GMBdQcA/RWaf0SVVkJizMJqaZ00Ep7DR57x4LBl/h/
	pZkOnTWkMTcZZY821d1Guv7e23NJcYOHSdhiIlZLeE8yFmd+8famiLdBTFEZVeHnhqlfrmKPtTm
	9ntFwdgaXdnPyBE8r1gV4GRWPG90ZowrPQxHGiVXyeOs+e073x8ZOmkono25GXjuoaaPFcdhDHp
	8tiWBUKk=
X-Received: by 2002:a05:701a:cc1a:10b0:160:a80f:3ed2 with SMTP id a92af1059eb24-1b625190559mr37259c88.10.1797055990480;
        Fri, 11 Dec 2026 22:13:10 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2853207c88.15.2026.12.11.22.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:13:10 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/4] KVM: x86: Reject non-canonical values of IA32_U_CET and IA32_S_CET
Date: Sat, 12 Dec 2026 06:13:00 +0000
Message-ID: <20261212061303.3478504-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212061303.3478504-1-youzih27@gmail.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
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

SDM Vol. 4, Table 2-2 says of the EB_LEG_BITMAP_BASE field (bits
63:12) of IA32_U_CET, which IA32_S_CET shares: "On processors that
support Intel 64 architecture this value cannot represent a
non-canonical address."

kvm_is_valid_u_s_cet() does not check this. With IBT enumerated to the
guest, bits 63:10 are not reserved, so KVM_SET_MSRS accepts a
non-canonical value such as 0x0000800000000000 for both MSRs.

The nested consistency checks use the same helper for vmcs12's
IA32_S_CET fields. SDM Vol. 3C 29.3.1.1 says: "If the 'load CET state'
VM-entry control is 1, the IA32_S_CET field and the
IA32_INTERRUPT_SSP_TABLE_ADDR field must contain canonical addresses."
The guest's IA32_S_CET is not checked for this, so a non-canonical
value passes nested_vmx_check_guest_state() and is left to the
hardware VM-Enter of vmcs02.

Check for a canonical value in kvm_is_valid_u_s_cet(). The check needs
is_noncanonical_msr_address() from x86.h, which includes msrs.h, so
move the helper out of line into msrs.c. The host's IA32_S_CET is
already checked to be canonical when the host address-space size is 1
and to have bits 63:32 clear otherwise, so the common check makes the
host's separate canonical check redundant; drop it. No functional
change for the host state.

Suggested-by: Chao Gao <chao.gao@intel.com>
Fixes: 8b59d0275c96 ("KVM: VMX: Emulate read and write to CET MSRs")
Fixes: 62f7533a6b3a ("KVM: nVMX: Add consistency checks for CET states")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/msrs.c       | 23 +++++++++++++++++++++++
 arch/x86/kvm/msrs.h       | 19 +------------------
 arch/x86/kvm/vmx/nested.c |  9 ++++-----
 3 files changed, 28 insertions(+), 23 deletions(-)

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index c58889cf36f5..0312708b145d 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -709,6 +709,29 @@ bool kvm_msr_allowed(struct kvm_vcpu *vcpu, u32 index, u32 type)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_msr_allowed);
 
+bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data)
+{
+	if (data & CET_US_RESERVED_BITS)
+		return false;
+	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_SHSTK) &&
+	    (data & CET_US_SHSTK_MASK_BITS))
+		return false;
+	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_IBT) &&
+	    (data & CET_US_IBT_MASK_BITS))
+		return false;
+	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
+		return false;
+	/* IBT can be suppressed iff the TRACKER isn't WAIT_ENDBR. */
+	if ((data & CET_SUPPRESS) && (data & CET_WAIT_ENDBR))
+		return false;
+	/* EB_LEG_BITMAP_BASE cannot hold a non-canonical address. */
+	if (is_noncanonical_msr_address(data, vcpu))
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_is_valid_u_s_cet);
+
 /*
  * Write @data into the MSR specified by @index.  Select MSR specific fault
  * checks are bypassed if @host_initiated is %true.
diff --git a/arch/x86/kvm/msrs.h b/arch/x86/kvm/msrs.h
index 7cc182a15b3b..9ff9c8964ab0 100644
--- a/arch/x86/kvm/msrs.h
+++ b/arch/x86/kvm/msrs.h
@@ -133,23 +133,6 @@ int kvm_spec_ctrl_test_value(u64 value);
 #define CET_US_IBT_MASK_BITS		(GENMASK_ULL(5, 2) | GENMASK_ULL(63, 10))
 #define CET_US_LEGACY_BITMAP_BASE(data)	((data) >> 12)
 
-static inline bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data)
-{
-	if (data & CET_US_RESERVED_BITS)
-		return false;
-	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_SHSTK) &&
-	    (data & CET_US_SHSTK_MASK_BITS))
-		return false;
-	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_IBT) &&
-	    (data & CET_US_IBT_MASK_BITS))
-		return false;
-	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
-		return false;
-	/* IBT can be suppressed iff the TRACKER isn't WAIT_ENDBR. */
-	if ((data & CET_SUPPRESS) && (data & CET_WAIT_ENDBR))
-		return false;
-
-	return true;
-}
+bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data);
 
 #endif
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c416..b74a8d7e2d2f 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3203,13 +3203,12 @@ static int nested_vmx_check_host_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 
 		/*
-		 * IA32_S_CET and SSP must be canonical if the host will
-		 * enter 64-bit mode after VM-exit; otherwise, higher
-		 * 32-bits must be all 0s.
+		 * SSP must be canonical if the host will enter 64-bit mode
+		 * after VM-exit; otherwise, the higher 32 bits of IA32_S_CET
+		 * and SSP must be all 0s.
 		 */
 		if (ia32e) {
-			if (CC(is_noncanonical_msr_address(vmcs12->host_s_cet, vcpu)) ||
-			    CC(is_noncanonical_msr_address(vmcs12->host_ssp, vcpu)))
+			if (CC(is_noncanonical_msr_address(vmcs12->host_ssp, vcpu)))
 				return -EINVAL;
 		} else {
 			if (CC(vmcs12->host_s_cet >> 32) || CC(vmcs12->host_ssp >> 32))
-- 
2.43.0

