Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666522;
	b=bqGqFojvbARHWlC2eEdckxCAS3CdtyZ/V05T3qYOaDPL/khSHm/3Qrp8qULJkeecq5a0
	 KvPGrwiDu+Tg445Gx9WcoHRdkhdTOmMF7/ErCpUSRI1yWqxlouc9wpze4tcB/j0J2EX8x
	 BbpBKpvkFmHsPO3YU8+x9mbgJh2wJL2KEcKhdW2qP8dl3dwU+UEpL7R259XSvaa+am1KX
	 nhuottlq2U1KxIpnvUixlK6zvZAMSLoTz6UvjlGsPdNNhRphESKPbD3+I2wU+lAKorTJY
	 RQiRNr1qIIPghy1cm3KPgG2f01/y6ve6FAJshodTYnkN72OqbD7grORYAyAQQQpdKXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Reply-To:Date:
	 Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=dfWjgpEjU3cXwW081o2V6ly/lNw+5YLcRRGpYP4vQ9M=;
	b=qjk7BNG6XPMKashpj4Hifr7owcvrGxsUvEZX5sCdOSGBSUYM/CIIHexFKyNiZSn/BRdQ
	 W4Ro+8u/JjL96JJOv5vineMtmDT6qEFv5fkfN3YVBbDkbJcOOsD8zphXVoC9cvHoHDWQH
	 0jEJTuPmlm1iMppt6TbJoDn2bbR7pVKqp4Ki7UopAANVupc4ypQO5/1oyTO56x/6pz1M/
	 NlUb6/oZ29yfF1nih/5kV+IcHVrRtPuu9/nzJckJ8YEAcnCCeEvwly3gCAiMvrn4J1Ntt
	 MCKolArQVenvsHW9OFte9y+HZWnWmHjijDcihLEM+dytVB/gTsI0ZzgHHRJuoGDXTmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="L0/A/Q2F";
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAD3606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AAD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L0/A/Q2F
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e009724a28so1986665b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796666521; x=1797271321; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfWjgpEjU3cXwW081o2V6ly/lNw+5YLcRRGpYP4vQ9M=;
        b=L0/A/Q2FL1CGMm8yX2JWjNd7c91eCYAwa8lYG8TIfjELU2pS2Hc+L7bTRsrmAM3ybB
         pm2gobGyHTd2Ilcxo4czAn7tFoH9e3QP9NSmcw7zDIiTwreyF9/HIGG/SNZVrFn1KV9t
         IDDeljz7zhZToBwgJoJu8IkkGpAtDfNuT897SbTFoj7Rh/p6C+NUQQhih9wuWiDWUXE0
         Og8H0Sr1JWLUEO1nsyfqBGLacE/9bWQUG8o8sEhp55moL0xxT1WUeA3PO7Szq7kW03fL
         xLzMNNxqRK+geIBVwEVY/KoJ4JidWqoGHSBvKJdAj5Ha1xpFju2BMOskqNG7ZLl5/e0R
         6TuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666521; x=1797271321;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dfWjgpEjU3cXwW081o2V6ly/lNw+5YLcRRGpYP4vQ9M=;
        b=nnsXlhlUJsQMY3QZV6O6Aif8RkZ/Xj0+eU/tzBhyxyW2bc21T9yz3nWJhs5Pg21cVD
         0oTBlDunHSrkpzPXyFKHXWr8+xSnVmWLjLvn3DZ7VL6s6iqozILZDLkfUp6RYaHh6pp9
         OlO7Wfjqe+gUKLg07JZu6vnu9nVq43Zc5TBpwPnO02o6D7UW96eeR5c4jkwvQyMnanv5
         wmRCfi6X+8z7q0ibNkQRZlXgEiP2qzlZaX3j5uIcjtUDvhNTz/ItKuc9NekmIZbtbcMW
         eSF/xhM150hJswxwVLfxDePSyKGa0Stv052+mGz0v2dUAzYv/LjGPWvGclbjJXdqtcL3
         d3oA==
X-Forwarded-Encrypted: i=1; AL+hErFDleQyrU4x73jd+Wv+uKh+JTWVQ3fhkPLL891AjoFznql9/WCIEiEtEjGUayDR9Jnof7X1TDisVkm28GA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbJTX65Eyz3gjxBK5xLhC+IpX6WXkSswnREGhvz81+9+EvnMJ3
	H6p7zhEjtCqbhNOziCjkeAqkyhn+Z/IihRiZQJRCM9okCxCXMn97S3Wr/ZeYeQW4xMMKrT0vEts
	Rp42QEw==
X-Received: from pjyf11.prod.google.com ([2002:a17:90a:ec8b:b0:3b3:e838:829d])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5868:b0:3b5:2cc8:23a0
 with SMTP id 98e67ed59e1d1-3b5e069471dmr10940905a91.41.1796666521108; Mon, 07
 Dec 2026 10:02:01 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Mon,  7 Dec 2026 10:01:59 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207180159.28152-1-seanjc@google.com>
Subject: [PATCH] KVM: x86/mmu: Explicitly reject fast page faults if there's
 no memslot
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ulfar Erlingsson <ulfar@google.com>, Stefan Teodorescu <fane@google.com>
Content-Type: text/plain; charset="UTF-8"

Attempt to handle page faults in the lockless "fast" path if and only if
the fault has a memslot, as restoring access tracked SPTEs (use when A/D
bits are disabled) can hit a NULL pointer dereference if the stars align.
KVM normally only attempts fast handling for PRESENT+!RESERVED+WRITE faults
and so implicitly requires the fault to have a backing memslot, but when
A/D bits are disabled, KVM attempts to handle any !PRESENT fault in the
fast path.

The fast page fault handler explicitly checks that the found SPTE is a leaf,
shadow-present SPTE, which prevents incorrectly fixing up an MMIO SPTE, but
that doesn't strictly guarantee the fault itself has an associated memslot.

If the fault races with userspace creating a new memslot, then it's a
different vCPU to see and use the new memslot to install a shadow-present
SPTE while the fast page fault is in-flight (because memslot updates are
guarded by SRCU).  If all of that happens, the fault is a write fault,
*and* the newly installed mapping is a huge SPTE, then KVM will hit a NULL
pointer dereference when trying to query if the slot has dirty logging
enabled.

Explicitly check for a memslots for all faults, even though super strictly
speaking the manual check is only needed for the !kvm_ad_enabled case, as
the cost of the check is a single uop (e.g. fused CMP+Jcc) and should be
well-predicted, i.e. it's cheap hardening for the fast page fault handler.

Note, fast page faults already rely on kvm_mmu_do_page_fault() pre-filling
fault->slot for direct MMUs (fast page faults aren't supported for indirect
MMUs).

Fixes: f160c7b7bb32 ("kvm: x86: mmu: Lockless access tracking for Intel CPUs without EPT A bits.")
Cc: stable@vger.kernel.org
Reported-by: Ulfar Erlingsson <ulfar@google.com>
Cc: Stefan Teodorescu <fane@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
---
 arch/x86/kvm/mmu/mmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index b122061b1fab..c5c1a2dd6c4e 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -3688,7 +3688,7 @@ static bool page_fault_can_be_fast(struct kvm *kvm, struct kvm_page_fault *fault
 	 * generation number.  Refreshing the MMIO generation needs to go down
 	 * the slow path.  Note, EPT Misconfigs do NOT set the PRESENT flag!
 	 */
-	if (fault->rsvd)
+	if (fault->rsvd || !fault->slot)
 		return false;
 
 	/*

base-commit: 73babb8397f9ace7df58c591966e11d176edb5d3
-- 
2.56.1.987.g2ec0ab4260-goog

