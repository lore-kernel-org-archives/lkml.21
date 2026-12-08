Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688610;
	b=LbmlB/7Sfn+OhcRNGezUdYuFw4hOePBog42jbxz1l+d8WCLccFm1CwxHiU3Ma1QIQswK
	 mg8Wgu41TSUnTEaUIy21y3slfXS7/f7aa3aqHsHPurOlrnPUGTFTaXETYnyJrbsu5N7pE
	 lZD2o9Zf2TkS4j6b2INp9gedMPl23paGl1GT0qKDoitq2dYsQ5yKgPNNGuT8mIVyOe6bC
	 E/W5IaBCcs7G6MKapBd0yczK61kkSIQ9/Re6Z9N8N63A1afYtK/RQ+73d4vJGhantkiHI
	 7p2qCY/dOnPwXlQOhQn2EYLryYLqGE1kfa5D7F8cjnDcw88gW092+6ivYpBPPUnEQzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Reply-To:Date:
	 Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=skRA+gqdUREvUYdFoIJQ+e1tobOHcqAbc4u9x5T0zR4=;
	b=XLbMs9dFb3/paE1+NQFUOzc27X6vwmfcPQIy+hZlZKaC63bJ3d2DwtTmjMaA05g6rz6R
	 yEKYNbr0RWyAjUbVLaRyyBXR5EYTBVezNeVEU5a5zxBD/OGT5CbhkpMqTPbiqjlwVxvBf
	 EqTgio9/Ait4AUX5bLWryRPMC3fZOohcCs/A2a6LVILemEhO2CTZ5chvrx0VVfp9EJkEC
	 0kMbquiIxQod7YGCcrgnaBcZ3W5b8EgGzvIVaNpx2vgF4T8tj2EH/1ywiG6GcYnpxySbq
	 VqvMuE2ED1lhTQJ4H8rNdPMNLzaGTtasP5BkmtJWs78VsuoKb92SJ3rzvfdfWt0XOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nvLXjLb7;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45973606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45973606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nvLXjLb7
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so36687195ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796688610; x=1797293410; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=skRA+gqdUREvUYdFoIJQ+e1tobOHcqAbc4u9x5T0zR4=;
        b=nvLXjLb731sh7kA5l/HYAA89pE5bS8p0yx9xIEHzjOpi3yVmInT2OpsVOOmm4NZDto
         e6ZMnP8sDkPczBiLdoPhWf9AXffeDi2okmsKrRm/o2rRmulDFnW+uwJs69zZJXTrOI38
         20i1pAd8FFVEnehZ5Q8tynJ9k3jFZzdkuEPL71Pm+EDImI4uOKe8eNYNp+aTB9UFr3hy
         POymFDE0s54nMSgmcc1bq4+Xml2NsMldlmZ1r2MdGVDct38vslz45lVrnCLVExCPc9Th
         fKWTdnjlyRR4Nu15er/eiBD9uAs1/fpwXB8I2RzgL9O3mFFieUaDxEFt1QE6/Kvp/PO8
         j1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688610; x=1797293410;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=skRA+gqdUREvUYdFoIJQ+e1tobOHcqAbc4u9x5T0zR4=;
        b=E0cC6tSVyfk0yJYjp4UZUGDrd7xwmGUx557Hq2RuBWk1kMnqPiPjB+e9V0upFdQS3+
         vK0lAHEy0juFpH0w8Vxu2zsXfuIhpdo2297YMUv5rm6f412Zz/8w5P6/luwl+SjHqswF
         0sD7TjTA8FG6qc5PdRJeJR0ap+m3sviwvr6p9c0S0OnYOBg/1vXXzthEv13ms3Qgcp3y
         qhQG1rsZ1RzqXxGkk6srJcD3imh7cOX9IhgB1rH6aXzA/GuuPAa/dIlAbmMZyxddODMQ
         oT1+DAWaycpFY3zrfyrzRWObntgxBiVq5als0C9MI9Lo53kkBqcnF7xcC2KcOMpzBeJ/
         FqIA==
X-Forwarded-Encrypted: i=1; AL+hErFU/Mntgvnlde0nzOOMJAPOhGMrKb+HfAyXH57KmisCwr+PQ2YfKp6zjjSVev7DP7rIUxPft5kfQLeKNzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlJ2kWiYMPRrY3QzNzpR5IqCz6zg3Dhf5GnvosLWs+5ZJL/ReH
	dYX6deztZXn44gNq3/UUvQw0p11OiRiN5rgSH1jOG0MROi9tprEFkK9BNlZInvLIH4BAok1bNyF
	rxcTiSw==
X-Received: from plbkt8.prod.google.com ([2002:a17:903:888:b0:2e8:44b9:5c18])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:298b:b0:2eb:1dd7:3aa4
 with SMTP id d9443c01a7336-2f1ba184575mr116523385ad.34.1796688609334; Mon, 07
 Dec 2026 16:10:09 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Mon,  7 Dec 2026 16:10:08 -0800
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
Message-ID: <20261208001008.76958-1-seanjc@google.com>
Subject: [PATCH] KVM: VMX: Don't WARN if APIC access page isn't backed by a
 refcounted page
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ulfar Erlingsson <ulfar@google.com>, Stefan Teodorescu <fane@google.com>
Content-Type: text/plain; charset="UTF-8"

Drop the WARN on the APIC access page being backed by a refcounted page,
because as called out by commit 65af5b974fee ("KVM: VMX: Re-pend
KVM_REQ_APIC_PAGE_RELOAD if getting backing pfn fails"), userspace can
muck with the VMA and point it at arbitrary memory.

Fixes: 93091f0fc7b7 ("KVM: VMX: Use __kvm_faultin_page() to get APIC access page/pfn")
Reported-by: Ulfar Erlingsson <ulfar@google.com>
Cc: Stefan Teodorescu <fane@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
---
 arch/x86/kvm/vmx/vmx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..63c96e6e372e 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6953,10 +6953,10 @@ void vmx_set_apic_access_page_addr(struct kvm_vcpu *vcpu)
 	/*
 	 * Do not pin the APIC access page in memory so that it can be freely
 	 * migrated, the MMU notifier will call us again if it is migrated or
-	 * swapped out.  KVM backs the memslot with anonymous memory, the pfn
-	 * should always point at a refcounted page (if the pfn is valid).
+	 * swapped out.  As above, userspace can muck with the VMA; don't WARN
+	 * if the pfn doesn't point at a refcounted page.
 	 */
-	if (!WARN_ON_ONCE(!refcounted_page))
+	if (!refcounted_page)
 		kvm_release_page_clean(refcounted_page);
 
 	/*

base-commit: 73babb8397f9ace7df58c591966e11d176edb5d3
-- 
2.56.1.987.g2ec0ab4260-goog

