Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778107;
	b=bv1dOAdREyJtuu+FHNYf2z/O2J5I7W1MHL14ldRFPk71cXCqVPDnhxxkqwW3pPgAtxS1
	 FcNyqTHK00p1bq91k9wZH9TUdosaPmNKLOjQYFcjKai3Ead0lADOdTfLskoQEjmnZayG4
	 uA/2aLeKxfJEY1TGnP+WespdJZ0cVHo56SrDmoWmOmdVpouWXrSgeQlC6PcKuOkziFRCl
	 xUD2BwUbzj5681apaxfvVNX/Cr00DEVkIFFAvmefyqUjogfmiR6ugO9UML6Lfj6JUEsYb
	 J3NBML+Mco6rVbs5sAXAplTup0596sZkyic/qmhJxuYS6wCj0L/GxezK1waza5ku2Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
	b=S1apmiizhOj9ir85tNMN9MsiMf+YGyD96qjQiSKM/UQkbZDDsFps4wSXYGlINYFMzxUu
	 B165oPkHKLhkpRH4BQ7jZdx7Svxm9r/FQzytT7zsPordDaelMHj7bMnYDMFXW6+rQNTLU
	 nSmV+5EzGnNK8gCOPeSCiRormS44zlGSWTLB+Lz4fmfHZjK3HNEsccnMvsP9TtiJ601Zx
	 YoLyDJRcuHfX7UBh9LGi9U5L2oqwY+UYK9BSOvTiM6k/l9T0flCwYSLKTH51x1kn5XlW8
	 inEfLtg17jIc8gcSuXekqZUu3hj6j2LUwVc0S6c7s+wEANuCPjgJ0fyhx/aggmPXcCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIo1Gx2s;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FA7606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45FA7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIo1Gx2s
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5602618c178so37514861cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778105; x=1798382905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=FIo1Gx2sw7pAYW+4cuSeYFkiGALQVK4gPk8ypotcQUNwEdXd9vQaMKknBRw52kQp08
         1lDlwSTL+3aT/lHQefhpJGi9vonqoRA5be1UXkypm6Fj6jArkjr78lyVptjuVverlV04
         ApQxpacflMekcR5aDFAqxt9hjyf5yzZAODKMoAU/WCSM8A0LgNr6OmGEgF6xVizyExoD
         uJBfTZ2hBPNNW5OtWGsWtMigxkKOMHAbBDrh3PX9Yfqbk6EVC/1G84OmMBZ+4M9d5KIG
         Pz52/BheFHxSNxwrnoptekpthcLxWlXUmcBQ3FfcIjOqiyVXLtFfcjoq1kkoN1Ps0+Xe
         7HAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778105; x=1798382905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=Q9R8pvhTUqaE+2v3jBNTpy3LY3diUP6+wbqzDjquCgwj8d4Y3zDdojW3lpSEqXHWaE
         HfhHtioxoOcYTDCNIpK3pN66wyR2GUUhnSZG1/Ub3m5PoqSP3oM0l3jXFCUnbE+NgKQY
         oFzu9TljfLps5SVyFiihPNJe4+qiVOpjSr5IbStWrxG7f5iKqTK9EGX0KH7gsw/iWLjr
         boW+T6xiMTjLIb9+mPce+V5S9PiX/b9gjfZjmjfevVQdzQSTIjVlaJLAfrJtnGMCOT1E
         oPbumCg7Snj5ntcFf/ZXUI5iXw11+JH3JiYB436JW3qqlVzdXOgLTvwl/3rTcXHHA2PS
         CIHQ==
X-Gm-Message-State: AB4q+uFyL+D2EOy7qdR6CEYhxnTK17s2asbtIb016h7+isYrsrzTfzb3
	pHXjBLw19YSalWsfPjHO61tctkmQghD4NzBgNiHIGQ70oTCz7k7RJKAh
X-Gm-Gg: AZFdTZe0McN97Bj/Y/vIdFbmvu90McMJqeOocE96bxmf3scKB/mLAPYBaBkYZIwSbc3
	JGxb98YhmhsadegHX3ZvAiJkexOhzNncXufHDjWYvNYhTMUmBz3Dl24VyStPIDIFxWF/XVEyila
	mT8mgzX7X1F+YgjBMBlPNT0TpTulCNRwqE6QGFQZNkryyWkPTVCSwf9Aw/Jq2wK8JYlFlGqFPTO
	brlKE5vM5efocAv7GY0NCZ/cz4wMXrkKh35j4VQH37s8yCx0c9/PpdeifohjYuExMvuuXZ9rcnQ
	goKuRLXzOBXN4aXtW7Ob8Obmy6xpLnUju/p1be5apgXyaLsajWlaF7iDUAlgKHoO6f4PHbojPzZ
	2nEj2iiA40l/FR8e2kjxdt9Dr8NkXCz/pH9E2l8vT7ousXOBXAF6MGLnJbPHgQuS4wVf5yRwlsR
	e1/Kp9LKFHOwbgom0DBRWsg8YRWwssvzBNVFaBp3dH6Bd2dJPm6yxPWDfYLjBjxoxV6izZ554n0
	YoQbSF1zxePeF0D+nXJ/0XeBE1eofW3l9G/qOcExD4q/AAnyJMEbIW3nAv0AIKMs4uiVmlx3X4L
	frJBvPYNQwdVA1xUdhRjb+08of2h8SzSpjP8cmql9pEhVp3Fs/PJyUOSjnkOxa/2BtnCgVNt+0q
	UThFdIg3HX/wwCJ83Kg3jFrvuQetXw40GzHQ4J0YT+JmF9eU=
X-Received: by 2002:a05:622a:34f:b0:55d:6cfa:3e85 with SMTP id d75a77b69052e-5606a511463mr75994811cf.16.1797778105378;
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be10facsm11046491cf.26.2026.12.20.06.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 17:48:15 +0300
Message-ID: <20261220144818.1169-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

Handle X86EMUL_UNHANDLEABLE_VECTORING in npf_interception() by preparing
the same KVM_INTERNAL_ERROR_DELIVERY_EV exit used by the VMX EPT
misconfig path and returning 0 to exit to userspace.  Keep returning 1
for other non-zero results, including X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..80857efecc07 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,8 +2039,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		}
+		if (r)
 			return 1;
 
 		if (nrips && svm->vmcb->control.next_rip &&
-- 
2.43.0

