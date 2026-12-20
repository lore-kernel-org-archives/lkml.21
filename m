Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778104;
	b=ov3niU5qr5u2hnMN2hrO90hodOov7gv1rg9NMh9atHrHFrcEvvsdcM6womYuNg8iQtB0
	 HFDSl0JzCfI+SBpFTWqYtFT9/PHZxDIDWuycPr6WQp+LgljUzPAUkMK0zBR7enApV0vAy
	 I6np4tQi8NgRvZEDmvvuK6+F/9+rn1Y0K6XFdJAdbpDy7xEC3SPODbXaqv2lPcQiyzfna
	 IVDeQvXc6H/pmiUloO35syfkLO4fn3Y+hj+F45zlSXvZJQRvlSXCkfekQMAXZ543gSWE4
	 CPtMKfGuDAHEvKp2D+xlPGgYf3Sf+B2jhoDUsWbnO1k6p4apoUO5Hr5RlLTTMoI8slQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
	b=Rw2Xug4WQ60VHN1XWGjYAMpeFO+w5ThIhRM7BnLpMUwvhfKEIrU0XlF0CS0idr8okbGd
	 QdIGPmYbuzz/g6Me5R0oGcWMTAdqPNM/ti8ILVy5kVGMFBbCKeXlNDl1uJBPQ/PCPi7uC
	 fgtqKINWcXcwlWRBcLA0cSE5mW5cke1jFqsj5I/cFBHFDn0z39gv7+EIPtdy0P70GTMw/
	 MBaE6EJhUqgIo4cOFmg23I6DIPqHEf90ogNFiYKvP1lwxf5xjwcS9SOqSYh2CT1W3lWkG
	 pejdBb+dKR0ypDFIPOaEd3vADi3pz9i1mZZLnTsBFThpwKpKO9zlbF8QZQr29okRHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKBbxaO4;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECA0606A68D
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECA0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKBbxaO4
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92106d5371dso28371906d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778103; x=1798382903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=ZKBbxaO4l6Isrv1LYcPro/4ZwhufzHrG06SaaPUQoAgYhoSBL6FzmyziJ6Iy2rkToy
         G1fSPMD7NZG9OGOpY3ekBQBWXixssj0UbOwIJx6RIvC2uq+fdYTRCbHxgw1JBREPwKL4
         cN0zP/AXJtXn5uCQTCpgjuyET/iZ4IOF27oPdR+naYT5Uh9owjMdx6OuueQ0UH2qjvyw
         fAOuvL7GuDkxtTy5qBUPz+Csgkx1CfiMzf+nZvDHLxSVpWP5NX0qXlS3DFWCjPctlIxy
         RhYwczBYTGvBS/7yxuGzbinc5MW3xtUGDlXbJpiCQI6JPAVxu309vhbeXkGYZW6wc5xr
         zrTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778103; x=1798382903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=L47ATXj0KDC0n7sPtmnAVync6KPpimBz+Arr+NoCpfH/f52xlgpthHbA6LW84sjQQW
         LVH86ehoaC50BCP1UgMzi+kvuHAinA75NO01Zf4mWXVtbpqe1/3KMoc/TJ5fHYaJOHee
         2xMiqwcIH5BiCfuUDIZfHw//HbtclbPqyYK5F0cvmuVGuvYbVStCL0B5J4DTa1Q/545T
         9SUpZZQf/LHgIUxJzPfiSKHov1cLWCgz60U+TeOmoJxOor9PyMpfzGsZem9wa8EsO/0R
         Dp5gU0vWoG6QpftCHMSCaqIOV7AncHMNSwtHZ9dB3dH7QYVwCgi07M0v1Q9rm/NUwSzO
         BQHQ==
X-Gm-Message-State: AB4q+uG7JLdUGTdUHJNDgjMulMo4DCEvgSrlB1L1J/HGYy1z9PZen+zI
	qZIzQSOfNJBirSBEaQ/Vtis2OWCR/QoR+XNYeEKKT6YCbfcAp/4Aa5Pw
X-Gm-Gg: AZFdTZfPZd4cWVuf0mSVV6EJJlmCGyyh80iLdUuWTRMUE/qhbufzDtB5vchhagZW81H
	yNPRCgFJZ8djnuIGtoV+AVGqZGDbJfvPyFxBMFPnHesAb3aOhMc4OspYuKoBTqYhZd1BcGJrX1P
	ZCljTPjqFBJ0OxCmuh3TECtGj5wJRQ2R4T4JB5zn8TtOPwJtEI51kKY/eyd/33j/viLVBEMaCnd
	S/Bt7JFayaGtWTpL4HypyP8Z6sl77OiEInH8+qevo4J+7CLyFw1ihwKIpVSnr8af5OnU3eLGltT
	2TFNGIMUe1emY8ftxKKVaBZyqb5uVerEg8PaImER3KU691Y7HyQ1l/9FnsqQ2YfGrgbsqmmO3bC
	ZrDRKO05rK5yJZ/6ODoqWQQQfXk0VU5ezRKRXhNsONL/1fbfJ3gQDFNo4uZAFDDN3i8O9Y8O6MF
	EemPYEYk02aSZ2oODzMrHjbV1fnKDtgG0cj3hugETZi/vYxd63T9PO/6yvKfXgcpwyt8/Sq651R
	XHfvN4QyNkvlm2J3D0SCW8PHu1Qbr5Co02EX9A2DQZ4bX/t3iQTPZjWWYSBibCPdIi0ss90zs7z
	hV/IkcdxsmsA26infQmR7nmC+qa04tYCjsRh9FFsfJVWBQRTuhWbZdmxbwkeU28Nve9rFB0UOO5
	1w5EYnnsEAPhFC5PRi5iJPQ6xoA==
X-Received: by 2002:a05:6214:c6d:b0:924:859a:3b59 with SMTP id 6a1803df08f44-924859a3b9emr27641976d6.20.1797778102857;
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm33855206d6.42.2026.12.20.06.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 17:48:14 +0300
Message-ID: <20261220144818.1169-2-ndokutovich@gmail.com>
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

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig() by
preparing the same KVM_INTERNAL_ERROR_DELIVERY_EV exit that the EPT
violation path reaches through x86_emulate_instruction(), and return 0 to
exit to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..c28892bf10aa 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,15 +6009,22 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	}
+	if (r)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
-- 
2.43.0

