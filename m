Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795650;
	b=eTppI00r/CwjDq/eh3iuB9wglE7DPjMtq46PKAR5ltNa0lrBwMIh8um8PVdx+2r31YC+
	 ibbkwM/Y90LDTEnT5hx53RwhJg74Jw/TS25WZr6LT+1RFeAYHO9Hn7cQJseZcXJXbMU3I
	 770b439/2YIJ+4sS2w1Q9VnqUpX0eeBEiHS6bw+CJ+RcE9m1ros4OoTGm4/Ju532FE01o
	 T0nwuBopJ21ZqnlfKSXNh1d7eDnhnb5Als/7wclhmKqZ4uGGabswZh2fC2VqVLFoB5jEk
	 KCCz3UGCnoVduFSmuBTXQDfFguloQiVBmek2XZJ4kmH+5wWxWGMAWQcS89YOFulXOLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
	b=ApNIPc7gUD9C56YnVMjiM7QPYEcfTUp1GzP3JcYDWX/HuKUgT57MeemC3a2jEqQh0SKY
	 NPzLuwvZ5yRgJIGAlJ/KB2EBIKeh+w/nazweO9eRiclCwtSztAK4rXLa+4+ND5f2Q531y
	 JpfrAz7QEvfQ5/uemINAYuHFL7t3uYIE6NYryUpQyk1dydaVcFado++nXcFydedQ2o+Vo
	 oOcjv9aIvoKtA13ATdnfhgXfDwmWw7lLUttAMGl8mnYFW/WUYhEvSejGa79slyBSvG1re
	 xKCuG9khz+vlmPxFz0s4i/dvijsfplu4NXhG7UCOUE1rXXr/g6IW3Nk+zI8dvtJeNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2MVWwSa;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE23606A684
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE23606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2MVWwSa
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92106d5371dso30197556d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795649; x=1798400449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=l2MVWwSaz1dKI8b5maYeo0Ld/4CIIZYgH1j+qhtJKghqq4eMNvVAjfvLh2lhyp8x6K
         sYSS++YRFjs8egF+HYJ32fr/eevxuL89Myl8+ifLsa76pEzbxCRgAAzjdYJH2aiwsGKb
         nNAvSzxeP5+O7tgSwBXqNsSxGrtXGxrEoJlRq20BdI8rrnmbRfC704r/wRiuKyDfZx3i
         lWBEcrk/xpAQYjGPK6BkHbbKsldVYtYqXg4Yvf7QXq2FHXwqcvFCKiRU3fmIOYaPCE6t
         EOOXK7RK5Focym8MYw/0RIQu3pUrkrkRjLSeSYqekGhWUVFLTiObnCSplDNlctNadQmt
         XTHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795649; x=1798400449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=A23WeYlVQK6I7TkRFKy1qjB5EkTWoRfKRRae1p4kktQDZ8KUR7pLqGv4jgT2ScRO3O
         h57E44Cq4VdYsiPz0RF7ho5IRnjbp7jch53Cm4vLeVvX3O9zKhENXvxY9A/S6n0J0Zjp
         UxlUu8QwrjtaBnGpABgCwTL/6tJELaR0/rzDT7wJc/uM+eQj+kPG0ITo1eF3V4p8UNPm
         AGfVV6kjWv5BDsaCQEXAkfEpa+rmob13xywvbV9i0nTdgMbxqWyVsDlfyjGKGZuKLMo9
         Hj8ksYAQPTVQOlGWpghcAO1HIUeQS9xpCwyHt6vlKP/8tREs34IZdS7fWA2MGjjDTyQ0
         RgOQ==
X-Gm-Message-State: AB4q+uFFxFRqz2rWCfj9iK6V5RvTw1hO5L/S3hO8C76p69LjU4aaf0Pn
	XBwnFNuyrXXv8/lyDyneiyuuqF1D/K4DmIEx2n81bov3uZaDMUpxsYrs
X-Gm-Gg: AZFdTZeQu0Ub1Kf00nDpTXdFfAPVoljOpdqT+uO/pAEPCxB0KuHSffjpRCWNJkJtcIu
	tvfIrUEm15r5zJ92IlXA0Si1q3u7kNsDxdXiG2S8ioN5VjeoP+SX+vQ2/tq7T7JXwBCSGdRWZCf
	xldyhKhbWVrIErnnMsAQDBzvFuamniH6TMj1IRdb7DV4s4bVp+8zYsVmV4AP5JsWoOjGlKoPZt1
	WTlO07+xLUDI3DmBKQLhLOahPD1qvfeHDgo2c12HsVQHhzc4a8xS6Qa9kQjT3vvV0Ksva2pMFfw
	FJc1BeHjKA7gDDUZT94o2zNoLySzG6WxQgtNbkEm92OBxY5kOyxBZQ3UUjYlBnHFK9U/V7oC9+O
	dmAZ5aclVV2VolrYNWnj41YQh9/qF0UFGswD2hQr6tyYjYpLhuShPaLNfrj3G2RAGVhKoDnc9Sf
	44kq6dyS4xcQZQjIbs/97SEYAUSpVg+nNCE5YmudeP/KhoplWd++4SpM4pZJaPneSdOyRkwdcXH
	cPncT3y/Pezve4S32uPEKtpFLaFSdQQdBOjxRkz0GYj/LmO4JbvIx3xlZq1pIw8dW/D//Y2HNWI
	EgzL36hTENJVuKTQXlTrhLB+aZ3g6FLen+d69v6vk2o6mDkrHPPWAREAlbYBkEZGz9pj7Whf211
	UY3CU6ckx1f0rYg42LngWNau9aQ==
X-Received: by 2002:ad4:5fc7:0:b0:924:877c:19b4 with SMTP id 6a1803df08f44-924877c1d2amr29385826d6.25.1797795648719;
        Sun, 20 Dec 2026 11:40:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm38103816d6.36.2026.12.20.11.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:47 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 22:40:36 +0300
Message-ID: <20261220194038.58967-3-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

An SEV-SNP guest can take a reserved-bit NPF with PFERR_GUEST_ENC_MASK
set, e.g. for an encrypted access to a GPA whose MMIO SPTE was installed
via a shared access.  Reserved-bit NPFs are MMIO faults and emulated MMIO
is shared-only; translating PFERR_GUEST_ENC_MASK to
PFERR_PRIVATE_ACCESS for such a fault would hit
KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault().
Do not mark reserved-bit NPFs private.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..be43c6ece2c8 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,11 +2039,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 			return 1;
 
-		if (nrips && svm->vmcb->control.next_rip &&
+		if (!r && nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 			trace_kvm_fast_mmio(gpa);
 			return kvm_skip_emulated_instruction(vcpu);
@@ -2062,7 +2064,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 			error_code &= ~PFERR_USER_MASK;
 	}
 
-	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK))
+	/*
+	 * Reserved-bit #NPFs are MMIO faults, and emulated MMIO is
+	 * shared-only.  Do not mark them private even if the guest used an
+	 * encrypted (C-bit=1) access, i.e. even if PFERR_GUEST_ENC_MASK is
+	 * set; doing so would trip KVM_BUG_ON() in kvm_mmu_page_fault().
+	 */
+	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK) &&
+	    !(error_code & PFERR_RSVD_MASK))
 		error_code |= PFERR_PRIVATE_ACCESS;
 
 	trace_kvm_page_fault(vcpu, gpa, error_code);
-- 
2.43.0

