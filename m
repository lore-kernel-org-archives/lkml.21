Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786760;
	b=mYf6wr+TF3ZvcmWNbX0axfmVTEZBoUfzF4NygDvCcrdcmnFJAwyoRtEk6B68g4NgYcq8
	 Gsi2Wq/EjhZEEzgvJD5XwHUpBeyQ+nuvUfhd3KV+QNshYsMuglA4buPJjqt7E7RzPmktH
	 FdtaOFTWVkuZsX+dbcKl1jMg1xIeoCf3vrqwGvf0sB9YREJnoHEeG97ndyeSCyW89PrC4
	 7AasJD1+3Ac/RODYcKV+CAadpeH58Mm7Ioe+p+d689KrjusOnEKZjp7n7MJn9NAhLaBin
	 BXDhN5mSW/YivKBllNeXMzt0KRR2cdbjTuaxa+Rs7aNNoDZfu+JUfUS24FAIqoZhkzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
	b=klvlrW+lXMO9Y+7QvAM+k1N7f4n93bJX0UhFaRpo3bYBrxT1wUkzhd3oTqOMn1LQL+Ln
	 jdaca/5xp5X4Rt9LDpXQh+34pC3v2RnFXaazvUtGaVWGcLD8aLfOmAP2QMF3r9zbJZc6A
	 PrtNBhSmABWJrSf3odMhA1DhBTyTqyLmsAIIn0Rp2j6jrTu82irp1sT+gY+budfRQcw0c
	 gvl54ehZZdRLhAJZR76yL6kT1APYTfnOUBWefAy+XmqQLZMhDocKx1Sh6hnRcaTiesa4R
	 l69MgYQWIEhK1XIQj7HA0QHOJ42wmYr4CWB9XiJAjROIUqX2t4wd+O5K7eoCgutf1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sny8cttY;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741C5606A6B4
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741C5606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sny8cttY
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-951589aea94so164848985a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786759; x=1798391559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=Sny8cttYy5tn6D6HopsAXTtMdccX2eoe2MIsRqhHx6dOJ7wrHvEXLSxWCZfpLtW3ZX
         mnFIG7Ee2F/l6clD4oJ1f+A4ZxtYbfcT3bArN8OSesEB5tAabZejZ4n0xUX/fAtfIfU+
         hxLJ1triiyL+284mM/cF/2XBdyt8mi+ng2Hogi/4809iTcOzlbiK5DmZacstpWisUWQW
         UcvEhM5Ab4Vlwm9EqzPqFDhaD5VwnXYFWzcYbsFkFzJL3dEAoFjm/bZKSHCGhHk+4/jL
         w0NeR2rX6lf3ee5gBJUymPNjQFqg99yIjumWOUxCFDUGv28HDMcNc/7SS++Ud8ESGj26
         mMfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786759; x=1798391559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=txG/xPH+CKwVC0LJdlHkMtGN9+ynJXnYs16Mdo3wBFG5Fg1JeC8UudcKEOs6eTSf0x
         uNsUjCRBVL+Zb2xfW4iehFmNeTUvRHvasP5aIk3sWcHHuXAoE6X9N06rWBXLbHQRt1hb
         R8jwo1a4+DMnbrNNRYYQ6qg+kLsUn75QkqZ900s9BGFyWrsPhUaHY0+cwuFe2RzyKjf+
         kJBdsfu8Ev5PDfk/rzBEaKV0vAUpqIzVYmDv46KR2kGc89u9u4LktbXEVDKOi1qBQgRr
         Vg4PY7+h2WCk5zttRs8ZSeXxC04HjZ8fmykFw2I+9OFSszWw8ItzeGvSb74Hzu5/Wox+
         dQvQ==
X-Gm-Message-State: AB4q+uEwf2/ggbnjIaYSwNkUpGBBrLWqWixjUfZk5topK8neFH+UIPBF
	IOJ3dTu4K93p2EhShqHAXvufEUDUMeq07DvGWpZSwNftFcSSlkZ0Nto9
X-Gm-Gg: AZFdTZdDjJf7lUCC52vmznM/yZMWCorvBsIY9/d6hhBIK4SBAztuUz3vHrgMTHm0FTN
	+UA/xo7EuBPtdw44nmqC5LQ4IDWM1AGHkTAIfDdP2dE1DxKyMfd8/auOyzJWY2W8lIK7/hgZ69K
	vp4St3ZQdavy6PB6hXBwz6F6A9YthMyJBbQkPFRpaDf35MGZFwoSdTdsGXWjOzMmszG7tcR731R
	Kh6fguU2B4bMLu2H7ShlbNByHoe1M/TTdxkJTb4rBY8oqf9imoNY7Dr6pD1fiMPB4XZd2zzAvHw
	9AkuuEIk32hM03+9pcyfQwpANhLSPgGe0UAhtKJqJYDC36RU8rSS8HBOftawOFDcN7K3jPwTmBe
	4KmLKEX4Pd6eqDRfxL1e6h0qnvF+SZy1dvDjU7cNJir2lqULUhki3Pue4c4i8FZQ4TMVxv8LxXo
	j45vu3Hwzgm82MGgyB17Q4qtF7z1nNJtCmy0vWHbnb6qKES5K73zqTKRz99utptHAtL1o3B07pw
	8lus762sA0iA4Hy618FVNVxVus299NdixAfG//jFUkhfadCbxrdGXk3f8FH9CF+V0rYEWjK5SFc
	dLAdTNfq9FYH+Ienm/RmraEjThu2pFfkllAB6jijylMN4ODuDhzlsDS6rpMIaqKtasN2nRBLDKD
	xvH4rorHz8MERmoCseW5eC9WRkg==
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr593045985a.35.1797786759458;
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95426a5efc9sm41749285a.11.2026.12.20.09.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 20:12:28 +0300
Message-ID: <20261220171229.35156-4-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Note: on trees that contain
commit 01cde4eaaeca ("KVM: SVM: Add support for expedited writes to the fast MMIO bus"),
apply "KVM: SVM: Report event vectoring error on NPF" first.  Without that
fix, the newly detected vectoring return would hit the old early return 1
in npf_interception().  Trees without that commit (e.g. 6.18.y) can
take this patch alone.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 65eff5793220..db897a7d70d6 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5289,7 +5289,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

