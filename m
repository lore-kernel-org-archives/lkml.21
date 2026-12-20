Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795647;
	b=H30HHxFvcIgbANhu/81H7R82lE9KzxeOPdvZOg4xHD/sEjKM/xngMe87/p/10CgeVypw
	 JdiZtI43n2F/aveZmaI2P9d1yp4g+OxyEKTIoWkAAzFfaS4fDS7AodHn/sS8MJV3G3C2U
	 E/omYErXC5NvsPLLliu6eZ12eOoEUKr4JiAaXPeGSJV0W0KbJjykXt8TvKnuO9CQlwO9x
	 F1pAgXlGeJ5UqhF0WRNef224ni9uk8fkvphGGBMeHG2AS/VZlCI/SpqxaTRNFlpT7McN8
	 F13mReA7707TFXS0wWEkzqYFAZaF+Rc5pGy2tW6/CRyRO9ijPVY8zh8Oq9Sa3f/vQoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=Ybj6D+n/ilNl/nfixRs4QkdpBWHaqoHgf3xwO3D0aR9GlhZlo0QsyiSknqANW2P2Rouc
	 sWy6MVqDiXaQAeUmUdBNWe0ceROo7+0AfvHlrX7jsv7hnbByGvbn50f4bAJm4jF2VZQsV
	 SCjYCAgAgUnsmdVRVT7CJLmauI06vbSxrmFGTc+xV6GtFnOq/i71bsbqmlA7203JPJ62h
	 crglCVYFP5Haoin+60tm6De2lBP/bpwDtokx0F+4apdzrNFZWSW1MobisG8kIzCHtu3/L
	 m+23tObzUswXNMAbyrkPIfJ8BIKLJhiZ3emWYwwVmIuS+16Ce7PirnHjyZ8aWG3/JDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txe7kBUk;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEF7606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEF7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txe7kBUk
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94caa6bc4d1so517630085a.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795645; x=1798400445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=txe7kBUk2BxVPlj9KN2jwZ3clvRqKVWnIdBwBou3uZB2p5SdxixEHNJBSBBk8N/nkf
         YG07LmRTe1tw1JchdYa2kX2ElIKZb3mraSC6YfucZHPCVgjmUjLAEalbVGqHSvTJqNSj
         Pq9SMdNFkbtPi4DVKrbeFCeNa6VpatuK4AsDmMSO89mwmtUWjG7wes89nxVJ2p9ZSFWO
         rA3ENqRlksFkCGT6WlcODuh6Up7zXulOIGAOIzJ8mR+RjlYGRO1YqxIPKhLtUDEOwb/t
         ITx1EdRoMsylj08sv9Pf95DjhTdENKMi2M+cyTseSlQbFHDLKSXSsbbfJTu6u2k9jQvG
         HD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795645; x=1798400445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=AZ2paw4fqposkbdN6B5wzGk2ckYce/flsu19w24k6/Euo7fNoLaz1nleFwwoLNSj86
         2oJqUDKv0uxb29vRH8pJi1ObRMwU7zpOqFqzYgtRO33KXUdnW6Q8gluVD+1PLizRNzi2
         ZNzJQ+xyVfev4wlaLoM83LIWzZME6YA9D0rjh09OKj67E8nV9F0STzztzcmW9IMKsBEE
         JRAOOMlH/0TNuh3S8N6NAEWo6F2fWbfIbD/om0kZfB1vvSwJlOodbNOjQYr/iOjrRawa
         roZEp5gO4wqNQSbofoshWWVbSiqSU3kGHaKUCkSYMGEaKiEWVIoer3kyzWxh3HBd+EKk
         xHLA==
X-Gm-Message-State: AB4q+uG4cq/nygAemVhShK4F4lPASd8bLUeBaXt+EeA2H2l6f+2b9jf4
	litYMRul7J5cyitKo+vqvAUtpAeFkprqhYOak3wJTFPJrWxrhcCcXPiq
X-Gm-Gg: AZFdTZeBylWQBX3Ert3Cuwx1W0YvBrO+HJcpCNSvW5zJ5XxwYkUIC4r9mlitFdLFhR6
	6zUqSGj+ea5QVqZWhBdjaroXrNtv83vA0P2j7XKBYHnbWTSgGMGNfofv0p3Pn3JNg/5KGT7J/Zi
	7xVAcUL+hZJN2RGMcYKOoIrqKlBdeS2AjmHCIrIalrA5BNMyXWidG2d8KLtaXl9z7oyYgmW6p1R
	UodjTXbzK2TFRZVtAtnpgD5FLpjMbU+ilmsLhkAA+lTmpoxaaXWrpWSifJe8VwhGN1h77XDJyBy
	1LeC3atcjhPzarKw5lOJEnwFSNwKzm8wkVBBAKc2rzW164f2A7nsmHrZjgwnL7GOy8VPq9KhLHm
	13W904qdEaNvWO+BmaV9VHsPvHlzl4V5Y+Mxvxc70IaKkrInFBqV4bvrzIuTSqlGdIF03IW9jp9
	wNvmxAfxD2iMp9pGtLVOxYN7lg+mwfRva0EcAE8XMDU/S+oeXwbhlLXhKqXco7FTElGMs/W5zy4
	eNYFkVx2CJ0vmfF/qyKwTeqZ9KCzl6Yb46IQFGT9UiIHuLUJtPZtpC71GbW0J9tgOAih4jn3NiY
	RONNgZ0r1OwSeOOV9w80t1RBpYnaCUshi6xzblmnpW6HKcJq83ONqtXIjKe2myp8bwbQm8kTsUR
	HqijR7dbxd9AkD62udF7n2YMFDQ==
X-Received: by 2002:a05:620a:538a:20b0:94d:ae2d:8a49 with SMTP id af79cd13be357-9520b3fccdbmr603919285a.39.1797795645312;
        Sun, 20 Dec 2026 11:40:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm397556285a.13.2026.12.20.11.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:44 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 22:40:35 +0300
Message-ID: <20261220194038.58967-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
which made vmx_check_emulate_instruction() return
X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
is delivering an event and the emulation type includes EMULTYPE_PF.  If an
EPT misconfig occurs on an IDT access while vectoring an exception, KVM
re-enters the guest with the event still pending, immediately takes the
same EPT misconfig exit, and loops in KVM_RUN without returning to
userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..a6724fcbb6ee 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,16 +6009,23 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
-	 * nGPA here instead of the required GPA.
+	 * nGPA here instead of the required GPA.  Skip fast MMIO if
+	 * emulation during event vectoring is unsupported and let
+	 * kvm_mmu_page_fault() resolve stale or zapped SPTEs first; active
+	 * MMIO SPTEs reach x86_emulate_instruction() which reports the
+	 * vectoring error.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
-	if (!is_guest_mode(vcpu) &&
+	if (!r && !is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
 		return kvm_skip_emulated_instruction(vcpu);
-- 
2.43.0

