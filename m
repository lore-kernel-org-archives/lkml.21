Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786755;
	b=Kv1a80Lji+Sx1vYvR+pEA5WXBIK8uyTqL6aHtiH+jF2LTlx6jJRgotpXZ7fxZ/imnDcP
	 ncxu1WwDJjmfTXNSO+Kl5WubHIxcIPTh6MmTB9wZdBccQeblUtkBvgchhOWbHNkdXShja
	 9KdBKrzULBRs+rHdzL+Lg+iWbsKgTU+tu1QIFRsBCs9CPDBwIxqpizvWsWt1VmuDffqcq
	 I9i1el1PnC45p3HjilHauk6R/keSXMP1QbapsvVPemMLDOo2ZpxZShLTFYkqG5hwBmz+D
	 ksc3dDn8ZHXqJ6KZ2SRTbDIIxzt9Q7bIlxX/pSsoZ042SBzbfsGaxAXy5P66uwCDHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=RoGQ/9LHrybJbJ63CERNBu7QCJC7M8Sm5XjFdMNJRMqUNonDz7OYVTk7t4gZoQYb3tAy
	 0Cg3z2xVAbJwvBibsLwJTeEAF0ncHHJ9fI2Jbb6u1432Gh633XimkpDCjuzQlQF0c6fma
	 rVOzmfrrfQSIDCAdSRIe+nsQBUXloLfz22f6pOugJkb8gzkUMU29wK2FUecqqpS8qxL5U
	 4RLjvo0ougKNHiFyLKJEp0IJNz1jN3ryRJ/Tj2D/K9vzW5rlV+PUVBzZ+JSH57pKiJB6A
	 O3+cBGXSwz9RVaIeE512m5qEP5QnI1pqbRBglphhETPNj3v8r8sxxKMYfYCkWtgxpIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euFpDPUH;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF3A606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euFpDPUH
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952e98a9400so85259785a.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786754; x=1798391554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=euFpDPUHVTlOV580M6+nR4GOnqX15qQABV+kU1jorSc+9EYm0R0/z2/aKDt2zC2iEK
         J0BZ3RndnC5l3EAyTJjr8pssfA/Py19nuuZIQGdtp+kay7Zb0FVpH7GnWfNZdfX/3/Om
         C2t3CckGlvuzig+EvTs+q/BIAKDV6Oq0XOpdVL8AvUx19lhmSDq/Rgz5/h5dpsZmovpz
         hksfZCH86zl8bws1WptPbb+czmuGT0WOWD/MgFZEwkvdgwkQSvRtnYP/ahnjjBsLbg3o
         AaFpdvuM5WHL0L9vv8IUeiORalJerXVrcxxeIvuw9RSdfT4er/lCHImwWCl88qZh0dfM
         d55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786754; x=1798391554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=jKnCsMT0bvoy1WMmXfcPqKWdp8Ow52DW1VSZRCZQDmf1fuGI2Q7ILqwHL0GMAmFJ1y
         fGEo3Ou4NQ83jfu++5UkLcj/EKcA/a0eKUE7lT+C4RCXYNibSjVY7UVJ+DjPdlQHSgQL
         VdoAO24mETjXnq/Er81Gx+XyPNvNd1AbkBX4LyZUrYLrnJVntLA/fxGwzpLM2mGJty2h
         fI79PlVf5Q9/wuZji4pyGzAueT3hb/8vEG5H0PceS3Xj/XIKtR7EfCYULzNcWUb8TpFy
         1gTXmhOTBITfx3zCIQw5rB89A3hXWeDF0XfTZ6t4Ejt26Pp2Dky8L6RWPSCuwpEELfG5
         PWYQ==
X-Gm-Message-State: AB4q+uEKY5ngYKrLrlxYBpQiriD2u/l+lz1DYM6kCFeEZI/vtvoAeLWp
	/KSsICVzeqwcWeBzr0Fs7sGoBlqqKSmV/HQ2zRsYbujpAC82T+8m788e/n+SdiSE
X-Gm-Gg: AZFdTZd/nax7t1LHH8mF3ZqcOdG90HrCU5KWQM0vEq4tDo6XyopGFoHnqpQlBTPPJ+2
	WwhBohuXMNhsdyYI1sa2K1uQCHmtTOeXtmmQocEvCmxk6Koli6dVkCh1UzEt+uDfQL81DuS2C2J
	7u9BOy9gOJlyQT5GwT80CgbhRGYO9ZqC3wmkD2wDq7LAcYgeDtdvlMVAbvpFT4iO4HCJVwu6HQA
	29MBwDM3a+M7sZhoXeoC46PlAiE6Ez1ieNQugtpfNGb9EUW7WLvHxrSjzsgu7VDabG6w/Rulzlz
	Jfrfx4CuXjsI062aBzwfwiRSXqS9sYvXGc9GE/D1ffD3qDw7Gj3BpNaQf4ai7kPQLJMdOXpA53P
	Ey6jSND8KxBVKzLiH9mfZUlMFIUnKsdWzwPof6WCzsoGzWRyiVXp+NMo1D3Y+BpwH8xKq5pPFz5
	1Mpi7YcJRkHIQIWzXlm8TwUpdAYZL4lJ8oOyoPOUU+SM7xP8njJEbbhr9ZwhN1DZzV+VVm2I4kF
	I97sxKCf3L8IOrL+mSXlFHC37NlErqsQiEibCHBxdVLZLk7aLpRFBgA1LwLdaaDEFHGy8OtNKY8
	hVPyvms4ezj7EoK1oa9HVx/fQX8TATTjWOtGBsUt68S01uJLkhWbEmB5ArDAJ2W3twJPhmwVBqW
	jWIDcAUSF4Xb4dx/ZQYdhl4162rCwYcvhZmAd9H9nvvVRBLH5
X-Received: by 2002:a05:620a:3185:b0:94c:ed16:1000 with SMTP id af79cd13be357-951de08a322mr856746585a.49.1797786754100;
        Sun, 20 Dec 2026 09:12:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15fadsm36823576d6.12.2026.12.20.09.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:33 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 20:12:26 +0300
Message-ID: <20261220171229.35156-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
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

