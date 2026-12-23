Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063270;
	b=5kETsj3gNnvjhPAgkcp1FqU2OmK8i3+2dj3gL7IgqMz6CW2FLFNeL6RFCrfslvVUGtFa
	 Q40kbkYKGAXSX34rCe6tn87vIScPF06fGMXxVhlTnyvNlBBMyyhJS88kbpnYZs8U0rn0u
	 MKPGEEX/kQX+nvyeE976rvFEn65Cgdvd9erZDeJRubFusgIfA+8frV3ZREwNG4DOTpSll
	 mJMFfbu+Musx1SHyB9IVsMJjB1Ko0cvYE/PPwWvcToJ4Y4ccPtcKuwOOXUncplppxP9mq
	 A4JWKwfOFNq6KO0CGUOaRPemK9BjKiqeHgKpA7LtyXjBb1re8Y/WSRU1rss7NWuUFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
	b=CuHiUAFkCy2yAE3xocquDhrRcYZEVVoTExUiQrEjt2e+8aftu4cJvLXULFPginQ1QzY3
	 WKNmNXCdaUwaTgKzRVt2lKcbDqHhW22PoFQx4GmaWL1CTMAJ9gRMT9UqqecV8arn+YZmo
	 LJOuCVAVDnPnyJ4jb30qY0WFpxj9jUiYynDHfgvyENs0yhkEoyon7NdFKWlBJIeyDs3Gb
	 qOMocKgymg0rpJKS8REcfUtLyQClRxI3v+nTESmMLcDOJlS75hUPkWB7/G3n6mrnA9PLP
	 l9/Oe2Y9vJGebPii1lUs8lPMPEh5qtOtqs1TMCAsct3QLGSdWDCBaH3cvpjrZFDxq3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb1x7lqw;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0F3606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A0F3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb1x7lqw
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5608cc01925so25210671cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063269; x=1798668069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
        b=Qb1x7lqw1erwMi95V1xBbnY3Fq2wNzWop2qk5qsyg+GgYMgl12iagXcnyb1HEX8Lxt
         c8UfLAZW5NdY2RwVI99+jexGsTPwcXfeVGwm1lAXrt1kyDDyM3MElvsqG5wFNdrpfYaR
         DLF8nL2B3j6fcXS/q/iz5gieZQo9drFmAzJV2n2xSEaihPWS35XIv0XeVJPNJ6Xo2SfD
         TDZxkQ1pX3pKENAxd9miAT0+fDIjdj/oiMOIzS9iPk9z0DRfSqVtfMNC2uXGLRJVyITg
         51PW0+/ROmY6W/+vpSCZFzRMZyijnpIYeb6fBXJViz1yFmGJ7YJqttPrInY1yFRGr25e
         N2Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063269; x=1798668069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
        b=NQUpvskFncr6ajOalD1Q3ng1SoL2Rl4T1L/2Opbn12dTfI7nMVUSArxad+0JRlcBK6
         YE2iknE1wkweMltdlocB2ifzHClFeSOeVWAq2/jlSuAiddtH+yCCIrXKso2PF5RwyVRw
         LYbbhtU/mnZCYbvffVphTnIclr05xXS9d+2RhvDfcWkeRF2A9lT/ScVwNeOt8cG7ygpp
         Bul5ArGQcqZdfaQmw2bLTvz9oCDCP21L5OZTJ1nqepY5VR12CZAkaBpxmYBgOxqJYOoA
         Yu1TxL+nIg8tvvOu0n1eij366WCIAkAe7ll4q8ef49u2qkkJDOfFbWLO4W06KRf04VDE
         mCfw==
X-Gm-Message-State: AB4q+uGbnqWFhu5+lyxAdlrCmkl2XYWt8FwCzUCemjQSzfeGItPr19Ej
	vO3n96qQAMPSmzGsXCA3QjE4vy+uTgkkj07xI8DhWMeC8RAH2xHZum6J
X-Gm-Gg: AZFdTZeq9WtecbZfVD2yloHHtyUff/A8LkAkjETyXtxJCvEwAXugoPRoVM0P+N8zMGE
	SBvj13FU0HqqyP6/eac2PeHtzHErP5Xz7vqxTiMsOZpRStmuewerbUAUtOVujhzSmsEthuhVbK0
	2PephfVcuj5cZ43E+sKro4cJx2/UviiAemUf2yAXoPTTLSo5oAFa8DYAlNrBbaOqemyhfteJgUL
	uM4bkiSP/zBVo+tseKRTdgBGPSYKVEetesfyRLypRwZAztL3LC6RqWvANWsEmC6k+GKXahuiNe6
	NwxzqYxLD9GKEzSk+46RyGOQCz0wtq+2R+9MtAIR3fR7ZaBi/sDTg0HihuYUgIN0j2EqfvrCRne
	nOpAUi+U9EgwEsu2YzUNpI9u1kG3uC6vUT9Kpt+rEhtkrucrNsDf2GlMekVAaWC/yc6oZBVv+rs
	mqzG9dvBjQ4UdzITAtZZUjjkck9FZt65rbf/vhGc3Yf9ruK+SV6ygz+CAc1fGfK8pJouGnljH4m
	lQrnsq6AZ5M0Dp3rvwcFfkFyKRDNe74Prissqcv7p5+cJhsNvN93a9WJwn5WZCzyLnOfveYISwp
	AuMt19kdICAu2ByoB+FEaQsfHLsErr+KDR8uPg+6XmRglSKAGhWqWQyQaJEqpgTF2JPfa2+MVmc
	tLsHMQt36ngTV5k12bFrwzzofbA==
X-Received: by 2002:a05:622a:647:b0:560:50e7:34be with SMTP id d75a77b69052e-5608f46fd63mr129636711cf.54.1798063267937;
        Wed, 23 Dec 2026 14:01:07 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653e22sm128646961cf.14.2026.12.23.14.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:07 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Thu, 24 Dec 2026 01:00:55 +0300
Message-ID: <20261223220056.58-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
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

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 4155930ed8ff..2a368654e99a 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5293,7 +5293,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

