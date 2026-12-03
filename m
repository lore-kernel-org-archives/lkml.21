Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276097;
	b=mkQILAsLQyLcDZ5wTYrr43YQTlldNaO1HM4sV+fY206idPjPxSCBuxSGUYSvJC0llvSG
	 a6KIMZY2t5709MkkBxlqqAy7mhOLm6Kr8F3n0y+7H+J5Jp76G0lKCxToSIPR0URIZAddS
	 oMy7qtaf4NF7uNHlSL+UqNe2Q/SCAr9SpsZ1YJKnQkAJm1sdivEJIhfSccKpf07RsTfSk
	 F0ly4D4dWr9nHRADB3LRpwNLUMvvNTeXdry0U+UousN60LTPBM+3RMB76q8fBrfEmoR/n
	 HordUe6ezTrcv7jgWrM017G6GcExadkk+9YK1iCyeatViOWwgmndTnYcWCCE/pAxkxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TFyz9w7pwS/igeVE54ZRMe48akZx8IKrMHocs2sLGeE=;
	b=Q0vwMJ1PuY1xdTqb0BYbw+LeuMUdtSfclvs86e6uIxLZ9WMWLa91t+OG8WKPFTOEfJj9
	 kUGq6LfIR4gKJYP9neeiG5z1ymABXWl4EImrtcmMVwclmjubKLdOJjveo9VZ3Gycy68Z2
	 A/Ql+DqMauRZGGRroiYPCr8xFtkbz9TB0DYnppEjoGA1hWE9UsyN54V6yQkP0F9dxj0fq
	 0k+/8N/fmr708ODOdwMLM1oILAK0URWybRh9g9NL7h5lySj8K5nKdXf9aQb9BglhlHz0p
	 8QI6YvJAtwgkt7PIrvSfcQr+p0NgLGC5hNHGYtguWllcf7QrIWLh+DQ10DkYsYq1BiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8nr48Fz;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF43606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF43606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8nr48Fz
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so2609324c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276096; x=1796880896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFyz9w7pwS/igeVE54ZRMe48akZx8IKrMHocs2sLGeE=;
        b=e8nr48Fz6g90pxN6RBzMFzt/mtTYCieKDo2m766jz4A5o6AEglOc7wmPZWItRTT5pJ
         /4kA73YMpbwSiG5PqMmv83CtQpbAjqHSTuk23onfCKTNxaBhuNYObCXcIIw5KfV1VnLy
         feAmFw8enAnJNhVcSUTBi87e62rW9qbUXsEqtCRvOkrfTnliHd/1ASEU7LV7Gbc8Ipxf
         F4d9f58W+dtTe/d9mtWbz2/fzAMSVnaBBs5xhLAut6+QPnRd+GBM1tWQWFaJpn6ocC77
         nHiXeS17rKE9AIMCBq4bdMXiu+0CKGrMY/WFnYRIfcaajlM/GuTWB/byLGemf3nldPvb
         vuDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276096; x=1796880896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TFyz9w7pwS/igeVE54ZRMe48akZx8IKrMHocs2sLGeE=;
        b=suN1SBtJzOCG2ZdF7J6rGfL9daPrfJ2YL1WSAbdiPaYOh6RjjRlbc2da0HXAIJ8cwA
         bKlgc4cOL7kg6E5xraGrc79Gb4eTbePNW4HFfRUzIsZTzrso3kxWr3ymtdzcXwLLVeTc
         sZ75SZ/hXxpbblwrevuRqVgQDbXuQqf2lpr45DuTSsL53TyHRxE+GjHOv7syMZuRyLhf
         +K1DmzDXiIxlG3PWfGPqc/UC6mJx4Sr5cHb4kFhXBYsA0sg2eyGNb5NYNPxZJ1kripIP
         Eb3fzIbK28EitasKihp4TvG3UH/m3cctlGaZWOz8MMw7l+55fFsR2KaMdy4ExnxN7WX6
         Zyhg==
X-Forwarded-Encrypted: i=1; AL+hErEJhgVNEiI57hy1O9GpCGZ1I+kRQd/a7uw/nZQdqoO9cAVY8LVEEu2DkgvRUI1EslJmqaoDUGzz2+LgecY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JISm4dwLWkpqnDGHi+6T/36zmYwTByU1bxDo7VGx9V7CSq9x4
	FZgRFQYBjumVS82fB4h3rAxk5xuFwAq42gg13jl+V7W461oKnCx08jEs
X-Gm-Gg: AZFdTZfeF0G6oEp0PrpQuBDQMrYklpFPlD2ugbON8d+I4GRuB80bLYCTXq8xOeYtaQM
	2PowAi+8lvKu0SO2iGg7SF0XejYWol54pk6Hz/Su/Xl/wijYxK6DbttgCN0FR4yZpiwDi4/p6dZ
	RrxgrtFzjQ9DM1Q3S6hWRKtlOtBrSIchh3tIUBCLuKhvLuElFWXk0kt3f0QlwYTk0dCRWr9wo/5
	mPGjMIpnNjKGltIIPM7eNaN65mKzlDjmzzJFDu6lDplQ1XCEhx5NYSuWJ2TI16t6qi6fhLPnVDA
	6QRyCjU/NDQ5IiyUnjnqZ6dmnaXtAykI3yJSqGFBAtJouB5Y2HvDSvKdEsgmEYklghbX5BLKCrY
	VhN9dCAEKAgnRh8s77vVNJNecZP6gKbN3VvTdP/ieJjuNGbJKjL0iJOdNrf2PXfHR1XgtvyEvSA
	GLz1GGXbY43oCFPr0+qLfx75ygAsDZKzaqXuN77FGSldMnRDtNLA+7MrKUOMhpgy3EnQ+pF3v+p
	9c7SnqwEujTPIRN0EzfUK2xB+eYh48CzmoJOvzCy6ribLmwK7CEh3t7Ineg9naN1fJWzCZAXiPQ
	7PLXI98erBXsGS6sl+EBtJeQmcMGHsuYu701s7ztMky6pxqwryNj29PBq8fJ6BAS8Pp+/bJGTEP
	p7ENz9As=
X-Received: by 2002:a05:701b:2815:b0:1b5:2746:8cee with SMTP id a92af1059eb24-1b5568c342dmr39364296c88.18.1796276095540;
        Wed, 02 Dec 2026 21:34:55 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm122877169c88.5.2026.12.02.21.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:34:55 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
Date: Thu,  3 Dec 2026 05:34:46 +0000
Message-ID: <20261203053449.25917-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053449.25917-1-youzih27@gmail.com>
References: <20261203053449.25917-1-youzih27@gmail.com>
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

Check it next to the SSP check.

Fixes: 62f7533a6b3a ("KVM: nVMX: Add consistency checks for CET states")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 1a98f28651f7..92397516885d 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3384,6 +3384,10 @@ static int nested_vmx_check_guest_state(struct kvm_vcpu *vcpu,
 		 */
 		if (CC(!__is_canonical_address(vmcs12->guest_ssp, max_host_virt_addr_bits() + 1)))
 			return -EINVAL;
+
+		/* Unlike SSP, IA32_S_CET must be canonical (SDM 29.3.1.1). */
+		if (CC(is_noncanonical_msr_address(vmcs12->guest_s_cet, vcpu)))
+			return -EINVAL;
 	}
 
 	if (nested_check_guest_non_reg_state(vmcs12))
-- 
2.43.0

