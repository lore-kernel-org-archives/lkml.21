Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118715;
	b=XPCMSm7cyxK9SttC69qBZa8bnxEXfdRk/nbANMz/FIm4xvxbAxM41oTJDwvcKVRwHqaF
	 FKUFuJLPsw2fSrX1QfRlQ/04swDUhlsyKbg6krQbP08YCqojMQDfTiBI1xZPSti5VoDDa
	 WJBtB0QwFhyqCtbjoxCvfl3VWtPOGkGGVf9Z6M7/saJ+rg3uwTudT8AImRqnFOBFnv+Kp
	 SmNSBYOvi1ppZ8eT3QnaP0WydKI/Rszcbo7a14tNk2mCTU3dJ4CyO4RmuJcwoK5U41aMy
	 eEkM1B2sPFTSaA6K4jZdD1GinUw4FqDIp1xXxqmtJQqnhiRf0z908yUx9I5s6Hqj3SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vXz0TfKCP5AXMWnTaeYly0BVshn6Ztu4ZTufaJB468w=;
	b=yoLtbbNx3DS/0qGI4bPiYLJrx3LVczE97BFCPr/0mWCo/zyerJ87uJuFDwUYSmYMFCZm
	 QtPry+9dP20kH/VsYU6YVmV105GNcknt9gV3FSsKAiK+TuoDRqdP10cFWPAKlgDsXMrYo
	 WZZ6nf4lGVexMB2pB3f1VmrRrmEaOqIN7QfGx96GUHSOPONm8RycapS0FACyfd9JBfcig
	 FRvcH5GBfEh/HKMxi+ExIGWzcI/e/2nW3rdsMDXemDWZSOG+Q4y848tm6vd+JdwU8aROT
	 97bDHbTyiIR5S0SK6+yBBmA7yuBPYGkOGGDqmmbx18N6sKh5r/91++ekHy3t4XwK65A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzRMsYvR;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B431606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B431606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzRMsYvR
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1399615b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118715; x=1797723515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXz0TfKCP5AXMWnTaeYly0BVshn6Ztu4ZTufaJB468w=;
        b=GzRMsYvREa9ZHhEtGCjrXZRMqB7biuWDpCGBNeVts0YG4c9giiendIrxgmjH5cF6SN
         UtGIFd9LXkJ1y/pCGU8/YtF+jD4yn/qSzkpwmpWcVhy0NaqRf6sJhXe9Gz1sjTIbXOqH
         QClPZdIbjG+ZhJooYZshL+d2w+Ss1Zjx/5jAB2aGjHDWQXmBRNgJtok9p5QCdqDPOL8l
         0t3/nmzaO3Er9YzrNZMRAwVrZa9QvctSmtf+TA5BMPYXZrZe0EJlEMxbLcNXzNgY7UAG
         UBLKsQVfu2hlgz/J0mqeVHOd2pSMnrR5ioAs094iQZNxhSVuMEqzgGvf6AUDpP2J3vCY
         yd0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118715; x=1797723515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXz0TfKCP5AXMWnTaeYly0BVshn6Ztu4ZTufaJB468w=;
        b=UxF6tyx/82J2PeNwsNaguIebb77UxDj02xRz7m5hUCKpr/xAUF+GlEJi/egcz+mAjt
         M7nj0zZ0zE5MK6G2wDFdMfQix06vrlKLqwJspdw1Hgh6yU/uk2xV/mT1DVHdTBllrGgQ
         RbKfSgDI3lDBKMdQVD3o+z43pGwY6d5qUeAujrZnz3EeF/XRfcWkWRVJgJdnrfeyq4lV
         JRVF0vrx8wjgmUqIP6ttWzVQ7uSKqtQtIaZzzNH79DiZJKCtVvzyVOhjlwFuA44jsWZl
         YC19IPN88tTIfXtqFXEGEgm6Gd0r69jaWAwl3SZaF0PAPaDKbRjSqLbPw/OG5RQcJBZZ
         7t1A==
X-Forwarded-Encrypted: i=1; AL+hErH+0z5HJqKcOpZvx5vZblnxMA/ffFU/hGaat2h0EvKC7Ocn8Xx+cqI991kPShAqV2aQQOyzsHyEsYa+R3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGguw+ldcoiW/7C3kZ+oXFzajJ1exmmr6ASNGG/8cm679qRc/zU
	vWMwYcLzrmyX1cEdF6HKfJoVwAomM87ujRdwkVp/sEBpouWl9ihEHhsF
X-Gm-Gg: AZFdTZc+q0xKdHl9dnONFoiv2iRr3yyAUcuqEzyY9NQCAQCeHcXs000QcmmCdmUyvO9
	+k62BtFCuWEZXUFjnF2a23LcdQN/PCwUtprQFJS0ALCFB+N093WPpoSAM2F+ChJBBhc3vXIHjgy
	45indJcwg8q0sMBhWMBeCFnqSB8ZrUv+w9LrjLKXWygK4mdT1/aCO0Q0WiTUvVS+0XhZ3AazNVG
	uAsCZ2DK1YP6IJp5/GKBBoVyr15z58fkV3y6X4TAVm0cw+NlPv6q3dorWpHfGScx4gI718wT2pQ
	dX9M81caeIxkarpPl6sGlr630b9Dv81N8ciEgr7zUfcts34HXzzX2m0z9h9PLth9iXNZpYpgmr6
	/4MF+W3Lc9ZacibnUBLCadG/I83eMv2F24IuffEFqUjO/sivgK4Afpg28PUWirrYliv1Oo4B881
	8wXmiC20Dzhe0DWL9Tp3y884oV+UoIhfm4nEg4zSq5io0BnsP0Z2rjtL7SRxOuhfIOHNcUqOP2d
	eLAEiePDmn1RHYbmfUaZtTyH3AX0MS5pKCEzexsQzToKNEZnUBClNGAJETw41iLS02Fu8ZnkXkn
	HCAeSVo4H1LxHegYRwdjzOerXtptmdc9gM2EJJtxUK6geQLQ5sAl4+0U6Yi9HWVREgQDQw/YmIu
	f/pTZn3Taz7e7VTvN46foh4GbMaSht3vNBmn3gN3nmy5LimO13cln/Bu+U++wSHlFprHb+wdlo6
	lTxPiKjp3oBjRQ7YwlefLxuzJHuxQAkP4=
X-Received: by 2002:a17:90b:4d0b:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ea01cd0cmr1308580a91.44.1797118714688;
        Sat, 12 Dec 2026 15:38:34 -0800 (PST)
Received: from cs-arch-srv04.cmpt.sfu.ca (cs-arch-srv04.cmpt.sfu.ca. [142.58.10.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm759420b3a.6.2026.12.12.15.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:38:34 -0800 (PST)
From: Mahmoud Abumandour <ma.mandourr@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Jim Mattson <jmattson@google.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mahmoud Abumandour <ma.mandourr@gmail.com>
Subject: [PATCH v4 1/2] KVM: nVMX: Don't clobber VM-Entry instruction length when saving soft INTn
Date: Sat, 12 Dec 2026 15:38:05 -0800
Message-ID: <20261212233806.1736469-2-ma.mandourr@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212233806.1736469-1-ma.mandourr@gmail.com>
References: <20261212233806.1736469-1-ma.mandourr@gmail.com>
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

When a nested VM-Exit occurs while L2 is vectoring a software interrupt,
don't save its length in vmcs12's VM-Entry instruction length.
prepare_vmcs12() already reports the length in the VM-Exit instruction
length, where it also overwrites the length saved for a software
exception, so drop that save too.

Fixes: 5f3d5799974b ("KVM: nVMX: Rework event injection and recovery")
Suggested-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Mahmoud Abumandour <ma.mandourr@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c41..d4df14236c5 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3943,11 +3943,9 @@ static void vmcs12_save_pending_event(struct kvm_vcpu *vcpu,
 		nr = vcpu->arch.exception.vector;
 		idt_vectoring = nr | VECTORING_INFO_VALID_MASK;
 
-		if (kvm_exception_is_soft(nr)) {
-			vmcs12->vm_exit_instruction_len =
-				vcpu->arch.event_exit_inst_len;
+		if (kvm_exception_is_soft(nr))
 			idt_vectoring |= INTR_TYPE_SOFT_EXCEPTION;
-		} else
+		else
 			idt_vectoring |= INTR_TYPE_HARD_EXCEPTION;
 
 		if (vcpu->arch.exception.has_error_code) {
@@ -3964,11 +3962,9 @@ static void vmcs12_save_pending_event(struct kvm_vcpu *vcpu,
 		nr = vcpu->arch.interrupt.nr;
 		idt_vectoring = nr | VECTORING_INFO_VALID_MASK;
 
-		if (vcpu->arch.interrupt.soft) {
+		if (vcpu->arch.interrupt.soft)
 			idt_vectoring |= INTR_TYPE_SOFT_INTR;
-			vmcs12->vm_entry_instruction_len =
-				vcpu->arch.event_exit_inst_len;
-		} else
+		else
 			idt_vectoring |= INTR_TYPE_EXT_INTR;
 
 		vmcs12->idt_vectoring_info_field = idt_vectoring;
-- 
2.50.1

