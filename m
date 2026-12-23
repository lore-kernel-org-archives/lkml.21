Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063266;
	b=e4TCcbNXSO1pBMvGT5Iy4VIWjE1yf7uPjlOTvicZ9yZUoojxslMoK3+MLV7/UJbNQkMz
	 rG5FzzFuGIGvmjdynt6ITiRgEMGEFA6y6QWcK6YaIidix/jHeH0r6c+h1prAsbNrok1H3
	 TRqlqn1I1GvjbCrY7oSkdPnOvfD3Mf5MH1LeV1Ug/GY8Q0c1UV4uRRdqa57J8ui5KlcCP
	 4z4T/bZD9A4KoXqYhYMcrfWmAPKeiaznewdFZasRfnMavvuKpko+A3HqKrYWL6ybnbe9r
	 zmwj57QzbtvhfQoWB1OBTLRpSGOHq8LLgPr9IbynmWjEvFHh82LXd2bwAz6iBZu1BNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
	b=Yc1XSy5rNHW+/OpC0QunwaCoeImPm0luTscmz+5hrrID7D99r2h9fYj3CqJv1e7RAzx1
	 DCxsQMnGj25O/JUyYhcwiQjEeD/o+d7+nH6c0V67jR3TKNckEtqIudz0ovlTKYFBHBYCg
	 oRg7JWqr471LejBcNhJi2qP6m2K0rjSAPKpBlvGg4KvKbK32tejvttL5NkCJmBTOCOekX
	 +lU3Hys4RNGtb7D4/ZbbMkJRPxo1bs/B+/Fn+UODFkhptJ08KJlj+EgyM28I5dd0G60BX
	 N8x1txWRFW+QYwBw3e4sXG3Ux4Xj+ai1/f9cND4kIR9WfzoWsqD6a0BOa9ZY36SCOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8RmUY7I;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1842F606A68D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1842F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8RmUY7I
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95275a6db79so227068585a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063265; x=1798668065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
        b=V8RmUY7IQrEsH2QmYjtyfWJHIWI3eqKkc47Qx5wKwzMuL2qlp4AJsvD3N/4jrET0d5
         CK1YIn/d/ZDjcSfQP9Kkj+0aXK19iwpvjb759piuXzv129Tr38oaFQWSHPPaxDM/Cvlm
         8rgRniCbo+1wTqpP9LQlUgmG7xKp79ZMtdo9uQ3CjNQ2RC4eWCTlHTHt5RyzoKbPTpV4
         DRB1y8lRyy3zs9+exut4TGelisAjjQ/iAMVrcb3jMrIX+ZC/7Aied1F9oewmIygFFW8r
         ypKvmZD6+Xt6GEgOe3H5f5G7SVQTOpX4sDpNtwR6T0lH2ZQoIxZBJ5qNS09m5CvJyKNz
         ewog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063265; x=1798668065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
        b=R7474B2tzcm6nNDlzSNQn5P9QD1eQTNqtVpQzkhkE5Oad7uYTDggDP1XbsIElCHDSp
         XPnY4pI6cOiwROSG2GJ5aXsOadRkgybOENk/4uYkYBNuefEIxT+oZKgeOfg3mDoprX2B
         M6WLVHCBa5sNq7iRByr3q+3ewb0g6+F546oDPMpYo4m0rvjSBElf8Gf9NPoNXndispHa
         v+ByB4MpM7DNsSjCU6TeWggZf67DhbIWnnDGxkjJpqvHj3ImdzNL/x5KlQJJt0Lmk/h+
         vcwJU7WPBioUVWIKiVly6z1zyuGz2GFFcsFm1/KV8VjLDyxTTEHHj7cnX3sTo3VF28w9
         At7Q==
X-Gm-Message-State: AB4q+uH5aUbkztrXwWvaeemda4xeAABJPsWhkDhLBT4VntZuAB5WbA4R
	Tv9hKNpcLj06qZVUXRoIq3rSEz/crt2CcguoR9Cn+tW4ad01tLiTsIgb
X-Gm-Gg: AZFdTZfynYjS+75fmHSZt0jDhsTvBC5+hT8TR+StGa4AHq2pjTp9bxq4erAu8e44wTg
	zrCh9HIKRcvg4heLlqpPydEd+sQitkNsZfrXRiFug2terLd3GBVdKGiNutzJEPggfS/iKP2jnQa
	L/WXvzgoi3e005y2bPQHpDj+ps+7VawQeWpQvV7496pJBcW9tY0m8U0/mDbH7ORO9PwYtAeJdt6
	l3bIat2q5s5M1kpTnNOr9lkc+Sj8jdcFH6XDZ7y0rFB/T4juFsnzkdZItXJDNZ5TlEPaaLCmckr
	/1/DMiNVhL5FAYGN9jLdkqgUJqbyQybcap47RsSk2GUcHOREMNaXKIYaKGpk6QIYKBO0AJUPrhY
	lAeglIUsRZQ+N6Cs+DF+xYGMU0FNBvwaIzEBBnkxtda7/chlxDGznZUXDv8LYJhfSgKqQip4sWL
	VtgWJT2k+UxmQMsWVYSHIsuK9djXllYB6kwsNVa+aFcLfa1H7Ibey4iCb+jlJNwOff1nQNKZ85+
	6GTz1M5eOLwrpB3M7ErFiiPNWp0Hl/Yl+fOLLUebrGETxjvpxHGioZRSSi1/eXp8xNQb4T+9SWO
	c0anmpBkgYUQMdkASTwmwyyUu/eHSgUfQCMh9iXv49OseHt7NhEERZ655WXt6OUlQ6q3SkAzK0s
	WpZ8DlBK6rd486373DI+FltYNtg==
X-Received: by 2002:a05:620a:448f:b0:955:58a1:57f5 with SMTP id af79cd13be357-9562c2eca55mr1315704085a.22.1798063264995;
        Wed, 23 Dec 2026 14:01:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm1149620485a.24.2026.12.23.14.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:04 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Thu, 24 Dec 2026 01:00:54 +0300
Message-ID: <20261223220056.58-3-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in the reserved-bit fault path the
same way x86_emulate_instruction() does: report the event vectoring error
with kvm_prepare_event_vectoring_exit() using the fault GPA and return 0.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..4155930ed8ff 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,9 +2039,15 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		} else if (r) {
 			return 1;
+		}
 
 		if (nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
-- 
2.43.0

