Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625330;
	b=OFjvfPsjDRa5PrjuDDenZKO/RdTVF8A3I1x82hiuP0ZkNC+bF5hnauPVylfmjfML7i3+
	 sGTjGWwKmUGMFeQ6kIIKp2FsfsPYPbFVemDLhSZPz8CFYD9qLj5+1l6eYvMRQuLt5O7gS
	 pNmKYgvrH/TL4OK5uFxqjRtFcva6tXLWUjHYBBFKwVflKmuH9GzqE7W9R76xwKTvi0WM5
	 PJJH4ba4dJAJ4nNZ1GjdtybqPv3Zn0d6Dncsp8MmED+8W8m7feppxpXhOKCbSY50dfJlZ
	 Ef5EVhv8xKTgBipYO4p3Akas8ncJBidxNliSwlKuMdGrCIpsQTjAt7659nR3f9hkEIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MrHqicgQsG2n9Kf58Qaai3QMxmYxnKSwTj2hzF40Awo=;
	b=EAgQplcc1WUR7PF/Huat4xfFn1mpmk9a3dww7adVFymjTCfsYo3gesydd2DbTWmSQW8G
	 17hVAzyrdaulyILyXKs2Jd9eOv0zBpwjFa/h5jT+1I/SGiFT0u/Vf9DHc3/z2nH3a16R7
	 ubyaYKiB1H38fJ6EXYUmkl7AClQsVTGtXNh9Qf6h8Sab/A37HrEcwYnuYAgrLH0va8luB
	 vw+aONkf1cFgMt7O8FgfZMMdI+ttvHff6g+64anH7F4baN4rDFAYlAgShrFz8GgY5p68x
	 ZmRb7dQWs7JoPbk3LKfdFcpHsZT14lPbdzhiN+veu/y4oulcRqXDr1DXQNqCvG/85pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbEAs5EY;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB1E606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB1E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbEAs5EY
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so968431c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625329; x=1797230129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrHqicgQsG2n9Kf58Qaai3QMxmYxnKSwTj2hzF40Awo=;
        b=XbEAs5EYTwUH+Ozu49lzhIqkaXlCMRlb0ZHCQNhRFAnv6Ad7vX26JXMN/qaICIJjEr
         50cmYqEiPAMgAgstWtk1uxLp/v1Fb/2m57dxrJAfwvFRaHxfGiOVAUufNtQ83kJVsDF5
         OFbHizM6xqHxhyewQKXvqj8l4FIupHl3JAjz2klvEOzn8a4zFkphVCa4YWXKx82HNTea
         RKamFl1xeR8D88B4bO2jO8TZC0uoTQ5LPd7XE92D5PzkfRnXhI3/ygnCiF9cIuI6iu1u
         r5XBcaRkBcOIgh6wYZjOcKtk21O9tpCBPTFQG0ZjX8ivX0NGaoafhBj0ggPl7gLshuPF
         dehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625329; x=1797230129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MrHqicgQsG2n9Kf58Qaai3QMxmYxnKSwTj2hzF40Awo=;
        b=MJEU4EFZ0lWnMN5NmuVAJVK/BUT1cKVXq8V5wU9qFa+QBhq7FCWET7m1JD5rcquMgj
         rRcR0oyNa10N7AT4HW9FBjc+NqsWUs/uOCP9P8NVCN33DfdV4dho7FSbG1KnGWRuUr+N
         tzV49AzupqY0mrm+czr3ih1GB7nrv4He8xjzKT5AMw1t8tUJSHRbeu8B6FydxvO+AUsg
         i5stq2LDpEPBAwKNpiApyCQRjgZi7abAgq0Bzi6z6rsRbr+3ougwQ/4sm8QRlDOETinY
         lzGMqC3eWJXaVELOGHuDeotFHbS08D/8FpScKuSjIy+AKY4c486GMg21p2DhzYknvYHf
         9tww==
X-Forwarded-Encrypted: i=1; AL+hErFFVXoK84zt911h34W0nsBoRggF47dSMxxLoAJe7SHv9xdGqBr6AiQAzlbBCyL+LAmYUJ+sfr5ChJ/y2ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+0izh/GiUHBYM7gzlzfAgQE852Z1vt2bM+yRY9lXfGdaTVbm4
	SzJBw1Iqs7IbMMk+lGV/3bNqkaRSC9STgyfN2lKZolyOZdXjyZIwhRcO
X-Gm-Gg: AZFdTZd4nzycmZac1sJpJgxRRF+rf+Lu1Xfm8WVIJSod+F6GzR8/YwGiaKOv+bUfHXb
	QHQTZFZzDaAyIBy5QDHdTToGSy5eVgOhnJLbbTLnItdU6b61ohSnoSNp0rakHOGLCHCUHZLqFzB
	B5t04SK9eZOWfBNI57AMZ8GxxfIRK6XQk6GV9VAq+EsuhCiEtl+lhaG+dgx6L8u32Gl45E6D5pT
	Pmpy1rah6GsVJ16RIUfvLgKKJ2QB1MHZ1BqD+NLgdks/0kvNBh9udLhiSuAwCKTfLasakz03kBg
	r6ZtY2rfy1rTKHqzJk+PxpvVh1fj3iZHSkTQMjvFrm4WR66ntBjec6Sc3J0/a5l4e/1VH5RJ9XF
	KrhJKTWFrFNO3Bk+2xNnKsH2RCFHXtVpXRlUm9i1+iFEDkM1EahEGviwLJLZKux0cWZl27C+jIM
	lJq3iIG32LK/xcqO6Lq8VpdiLcPGEWJK/7GW/O/2pCh1b5+CEMKczD3YZ21tJnxBJF5GMH7iBJG
	cxv0KH8TtAzhDVT9k62EaTG8lEiRbCq+14wre6IRHVqPqladJBiLsodUd4djz6c8O23DaR2Cm/G
	85sZlBQxZdGV7qxFhPgqGX9iM2u/0EQynDCXTw8aft7PnWtLeGdaBBKtyKBd20lqfw0WlqQtpzE
	5TA8c5E0=
X-Received: by 2002:a05:7301:190a:b0:384:6487:b155 with SMTP id 5a478bee46e88-38752143a6fmr9834131eec.29.1796625329298;
        Sun, 06 Dec 2026 22:35:29 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm42889309eec.19.2026.12.06.22.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:29 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
Date: Mon,  7 Dec 2026 06:35:20 +0000
Message-ID: <20261207063522.3605425-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207063522.3605425-1-youzih27@gmail.com>
References: <20261207063522.3605425-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.1 says: "If the 'load CET state' VM-entry control
is 1, the IA32_S_CET field and the IA32_INTERRUPT_SSP_TABLE_ADDR field
must contain canonical addresses."

The nested consistency checks were meant to cover all CET checks of
VM-Enter, but treat the guest's IA32_S_CET like SSP, for which only
bits 63:N must be identical. IA32_S_CET has no such relaxation. With
IBT enumerated to L1, bits 63:10 of the field are not reserved, so a
non-canonical value such as 0x0000800000000000 passes
nested_vmx_check_guest_state() and is left to the hardware VM-Enter of
vmcs02.

Check it in nested_vmx_check_cet_state_common(), next to the check of
IA32_INTERRUPT_SSP_TABLE_ADDR. The host's IA32_S_CET is already checked
to be canonical when the host address-space size is 1 and to have bits
63:32 clear otherwise, so the common check makes the host's separate
canonical check redundant; drop it. No functional change for the host
state.

Fixes: 62f7533a6b3a ("KVM: nVMX: Add consistency checks for CET states")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 1a98f28651f7..fc459ae82349 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3148,7 +3148,9 @@ static bool is_l1_noncanonical_address_on_vmexit(u64 la, struct vmcs12 *vmcs12)
 static int nested_vmx_check_cet_state_common(struct kvm_vcpu *vcpu, u64 s_cet,
 					     u64 ssp, u64 ssp_tbl)
 {
-	if (CC(!kvm_is_valid_u_s_cet(vcpu, s_cet)) || CC(!IS_ALIGNED(ssp, 4)) ||
+	if (CC(!kvm_is_valid_u_s_cet(vcpu, s_cet)) ||
+	    CC(is_noncanonical_msr_address(s_cet, vcpu)) ||
+	    CC(!IS_ALIGNED(ssp, 4)) ||
 	    CC(is_noncanonical_msr_address(ssp_tbl, vcpu)))
 		return -EINVAL;
 
@@ -3231,13 +3233,12 @@ static int nested_vmx_check_host_state(struct kvm_vcpu *vcpu,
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

