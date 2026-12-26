Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303208;
	b=vH7H8TwXgurSC+HUABrn8kH51X29Ba0Hsm+Q2qUrqjLjVp/S64brucJsVGUdRPNIRyNW
	 XttTmvMJ0mgY5Ek5hwIWJ9eK+H7vNgNQzFj7HFfgk4jLdSCK2mg6ygLjX9z9J52GB9d1r
	 EgQc/13WHhU8Kvk1/abZUvh7+zIN8jPDfDq4htSwVeWezJmETHrvsNrZbWLUIYu8BVuRI
	 +37xx3Clo2CVCyNHdCP+COWXvJGmJZz8RKDS/NqnLdTToBG/Px9YanCMPo24fEFhvDX+Y
	 ps0IqHr5XElcNk8NjRFbF4+exlDkCOVeW/gsa/iLAY/5EPHHWXSbp+jXq4LAZMGdj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TSADh2LEYuuoOKlSTIHUgJvN6xOsGElMluDjW9kLKwI=;
	b=nYR+Gt8gcxSOsBiHXoCGu3UtIa3SWEbdCUazqtuvtDC929mxBXOCKDzp+dXi31hn3b0q
	 ngIv4DWpJ2dDW2dIGipCHURVl3g5ik+F0bj2dlPnq7at+uf/+tjx0J704ZSu5aX16uiCY
	 euyT08PRBMSn9Nk/YdVe+O8Q4ATfl3jg9ZOD6i7DjwAWFgazN/NQQncufekheeqxQ34dc
	 WMqiuAqsFL+jfeN2D3a86rATr56WZajXZCtOfhMn1igbbEKRqft0wD+AHhL86uBGNUHu3
	 2/ocAWGCWX6OI5xGI8okTlDmDOC3USi82r0J0WCZ/UfTPkCSYecat02cuyRiyPWO7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XspguqKk;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0C6606A338
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0C6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XspguqKk
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce41453e99dso1679234a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303206; x=1798908006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSADh2LEYuuoOKlSTIHUgJvN6xOsGElMluDjW9kLKwI=;
        b=XspguqKktV24wq2sNahrwdv7tdQJ0rpx8R1AMfRjNuO5ZHzDQiifQT+fLOxrqerVCB
         Y6EpX2J/Dfm3UhGVNMXJehDIH8PuuoB455e6ipilbLipp7QZ187wzY483RZw9kpFEvVv
         LspPk/8HJAEu1FSS50BOtVNQ0MDNxyvYW/FiN/oe2AAPkqyeKdLn0t+C9GkSxb+2qbQj
         pe/eszenha8EIqDPPS2owCcqwTkCFK6dtNShz0UjoXE+mnWBgyz6u7/8YftPdru1xGdl
         8zD7BjzbOMyZzDdQOr4WdtkH9GUumJYALRu9T3D56ivI1BuP4UmzRHJ0ayzwv2RFnUBN
         M/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303206; x=1798908006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TSADh2LEYuuoOKlSTIHUgJvN6xOsGElMluDjW9kLKwI=;
        b=H6T/pFPCP28jF4ECsh55jMGh57JYLwI/PHJMIcQ8gaBMpdpYvQF5izd1guqB+ck1De
         u0f5fR8/6CcO8p+PdUWctS0p7wvcUdIZn0GF3et8wnV5Zm8GfubXeZfpB5si8xe+koQW
         JLPG2udsHba/GP+K5IDFTP0jLrymNuXXjYfzo6cft72WroagGSg5YmsszVo1dsKiN7Ba
         WM/zs3PbtPOw0m5VyjtILbN4DZwWBs3LpJLkmkUnSIQmq4jpaMHhcP0DDZ9Bfyq6ZO3J
         8sK/hUBvwy2ebBFzWB/lGbDSlNRFQ9YBBjry8Q1VfAa+AyOjp07ciVDd/2uozXt8BfbG
         AiZQ==
X-Forwarded-Encrypted: i=1; AL+hErFv7B8TSI1vfMBVG+DwVcEjl7APBadjrMjWGJ2Hq88yGY+cSuAIUsJaa5A0NFjZfPPfGaa6ynh7nfveqtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy2yRE2Q2hLEHQqWc1qdKDqWVyEqquDLrEC9oVWOWWSaV2psyZ
	czTCNpWb5M0t68OOsBnIeKOS1FbcIJr+Gwb7/xAhVzUoHo05II5ovpSC
X-Gm-Gg: AZFdTZdXEp4gPBqbXMJfBNAUPvVqqryC9IOM2G4DhTkLS+ZKHO+UhaRQD8i23SPA692
	xDkMOTnpCzZSonCPlDzsQcX4GhL9fFvTXwY644bYbo2eFkN+P9aOZQh/rKBwyikgB4gDSE85Bna
	Bxs/8yXye1crR9m9HIPGjuWi8FROuIywns74VGQ/KgbfkjQBCyWZhfzBfG3jNdiGaCfvvxVs7g/
	B7lfdvDzpuOUnKiQh9SCG4ZCtHt/tTEalBCpoXDDIAy9oflEHDsDcPawnO8joaHpCk8PCXlZapi
	KpgAtRHfGqDFLToquqzWLS7gcptPRa5CRWbaOywAGniCJzZNoxF9IVBLadJZFB4bkjEfPuomTeI
	gqmDbfpR9LvnhEGtcXXXXpMpEzI9YDOqSbAZt1lxWLj4f+jIIA8EdDowhNwu2xsG1jsA5Lt6qK2
	QPPFB/YzYSFyQgvUU2kOlNW9n6U4zlqqUDykPQwoToFi+YOynzVLp2hc/DjPQDacs8sszRpiVWk
	gkjA5mVevO+SZPLIwZMhoLWHbKc5/bAXwrqubY7EvFmkpMweIBmtL/QkoO2RUkJovryaPnwRBXm
	1UNOT6ueF1wUZqqjiUptrVQ6fcE4RHyD0pLYlZyB81/Zjng2KG186gtKTQ6D0VQPc2l4JrVcW9E
	yf3a/dlNkYaPpkIuvk/CuM3zOILPG
X-Received: by 2002:a05:6a00:b50:b0:8f2:467b:7aa7 with SMTP id d2e1a72fcca58-8f274d89a5cmr11893111b3a.41.1798303206279;
        Sat, 26 Dec 2026 08:40:06 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:06 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/5] KVM: x86: Reject non-canonical values of IA32_U_CET and IA32_S_CET
Date: Sat, 26 Dec 2026 16:39:55 +0000
Message-ID: <20261226164000.766825-2-youzih27@gmail.com>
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
Tested-by: Chao Gao <chao.gao@intel.com>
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

