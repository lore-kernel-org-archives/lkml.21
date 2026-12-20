Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786758;
	b=rZs+oxTzLXyT3W58Chdb7EyKOa3BkNksVfEDLHyAycK03YS0Kb9/YePf4k15QK8lHV9h
	 Ktsa5xnGDhweeM1U99NNLDVWhwZBsVLf/EDN4Dmk3s/EqvLZl2DkZ559sAphc2Ho+tWXh
	 QsxQ+1TNSjfwGsv52CgTtvuLz+yWGCixSDQpzg4A4wpX5/IcQ0DPcNCX3e111fVHzrsnd
	 VHoyoWE5L7nA9iFKbgFtbiHGzTuQjKInM3WnJYfyOr1qmeALHYDTNog8LCuk+s/XvU8sR
	 MWaXFHPE2iquxFCMSyvF9RFiCHb3QfemmN36skSeW82TdfOQH1FHKIlNvW5HmsMDU6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
	b=GlM9A3Dg8Ip5sTEOQc4C9aD5r4pLO4dXGwrxx1PAd/rzqRUHfAsGrFWsapXUC68zwsZL
	 hwGUVvaa/g8LoD0wwiD6cZWEMPeWtp39wqqiu1BH48DQXP/nNVGuSOUDpaLvZWxqJGrDu
	 HxwqnSLo4FXyCcrnSFKftAabUBzpTqWWSqMsr+jI6e22nTuFmEs/O2Cyj1RqnKsu9CsCS
	 fD7zG7UZkr/FowQJC4fUN4LPUPig67fstiYW+k+QSrWpuUrwoAMq0Xcqs8fSGeYLAJ4dC
	 Xfw4CM/61qcHs6izYprFlrKmF7ij0doW7JP4Y/UukMb0Gwo9r/+15sPkrD34/sVD24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sz/rnDcg";
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F324F606A6A5
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F324F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sz/rnDcg
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d253bb28so34252256d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786757; x=1798391557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=Sz/rnDcg2zpalgqmIjTWw6dHpZN3Abps6PoSuVhTl6SZW3tKb6G21hyr950fqLLbDt
         M4WExB6IXJJsOTQiFvEq4GYnxagod09m0ASVZyxY+vRFAbmf4VCdFgbz1S02o+1+ODvm
         eSQ+r400+EezXf62S85NEao6HD98gtJ73Fh0P0C+wG0wcC0wKW8lzrcORTH5kinVb/4o
         GjOlRrtVYfcVaduEBrsIUQ9hdq5xoAewXG50W+QJXSSlaUKt79W1diVuSy7G4lkYtLYi
         mKhwJaPIDqVvwXtHpqPyyfO+MGr4sJDh+iIbwHw7nv3Nfe5NGzocgNmp0IzKjhZ3YNDL
         Tn8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786757; x=1798391557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=B8Rq8r4jn5AWXi7zayQUTitIeejEAx96iYiDbSY4vylWMutY/UNIHbH6ywtCyZiD9z
         olR7bNEYdIayAelispVgVxOS65L9duGuh7xUjuAzGqBpmEKFXKUyc/kLGHzZC0DZ5FW/
         D9Hf3V4VKTQmM68GcB94sR5E2VwSrPeL23HEwcb12/eTRENkKGDt88pbdyHOQMrAp56S
         ZKtnFycoQ1llnA8tjozrQXp32goaNvQAVMdOK+SMEV4k3KSRxOKo0REp750UVYQfrDv3
         elTb0YUnCIczW0GmVzo4RTD9KUACoFbjfBYG6lAx14IK/+ntNkXLHy0cydWuSZgdgCJ/
         wPIw==
X-Gm-Message-State: AB4q+uEnOCFavhHtQ3wo0y/W9j2CqKPJJakVp6GgTdlCsdtR2Ij9y6bk
	Ab7Y3wo5PQ3t+mzYX7lMM+igWEj6QRD8Ta+FJiuP1B9MqJfuyXKhHqmeDK3fHy7G
X-Gm-Gg: AZFdTZfN2+qFYGljZ0wUoEQkRspZkQeYJ1R1eDTOBVbV0//WwaPLg0nVA4SZ5VwqCvg
	8gvgoHGuBuWpRbUB4g2UCQUDmBZJfwgpaO3htDUCL0/0FgFpsprMguCyiEAFGEDVNSkajiYUFf5
	9HZ7Js54dSyvH9CAneLe2HO+KwWplet0C45IoUQheoGSFMrsKEHYFnUSMJBrp0XtNrlFCKQk9XS
	IO+zKslRiSY0uLrOL8GjC6ZZqeMmhzCmrkQrhapnorkL/4NfO8XbH4BJHGXvZwl9xmZBpEse8wT
	SzI8j28FSwu5VKq8vmPj907hnuvFE9/UhgMZvOqPMs26Fd+10pgAniJofDBFSXH8Z4Gd6vQkUGO
	jBHxFarIvtLH1/0CqSHmFMbXAIH69H+O1v+t3Rr7GkY+nepTtR8itOaodj02f7o0BewELUCjoA2
	jSwhTRNUzTZ8eDYk3mx3iOOZ/wVwWTniG0QfT5VKgzv+HeL8gOrA39rIdcbARLHlbMAUwVI7wRA
	isFBHLxmfVRor2WiQN2QIE0tCvkzqG/JTyUF+nB+fMPtmwwFGvNQQx4JdnA4u/Op6WpnyiSdzWw
	QNpuP8q4tM3AWPerhHSZNNTFIXfX7iHqfQd5oX6gsqb/3i8r4xgtGFGigYCC9T8qut/dOgkgu7w
	4nljE4dfJ0kIlKvnXvjj/nFOPBA==
X-Received: by 2002:a05:6214:20e6:b0:924:89b6:4025 with SMTP id 6a1803df08f44-92489b64187mr25392256d6.48.1797786757033;
        Sun, 20 Dec 2026 09:12:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19464686d6.16.2026.12.20.09.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:36 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 20:12:27 +0300
Message-ID: <20261220171229.35156-3-ndokutovich@gmail.com>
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

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..65eff5793220 100644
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
-- 
2.43.0

