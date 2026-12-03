Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276101;
	b=C/1uMT8GqhtSDJruJfmZKOIDTGK+RBIg6GYjznRn5K+R4KzSWUzytydPzYTEey0Wz41E
	 iTCQNRiwCTo7wskEH10ss6BvvqJ8wvnTbB8m+xd0bgPzmBAEL4WF82VdS3d8013ToBUwV
	 wnLBBB5VEGRy4DDEPJtZAPb8dQ2CCbxms58Zf5RD2bW1VEpehCttPoilyCtd+PSWrorMk
	 geInOWN/mHB/iao7lDl6jRyFkjFgZDUwnvNL2taeq43JamTAfhYBWv9X4PA40/dhK/1lL
	 DzNQNJ62ABzYGG73PJ+TW9A2aZ0VkVA/d4m8poMFFJzKZDLiePuKVzBLBtyh+K9c/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=442M2KN0ggukULeQ1HQAdOL9UwE02NyL9RpvHYqxt24=;
	b=G29un1qJx58PjMKU784PkqciVLJe9Uznly2etS/JGNQbrkX2j9z/bAwtoFMeynpLOTUG
	 /ZJvITAijT5W2PBXCzUCIQATaJNpoE9hRT/jrHQDBRvawm5qzVepxvp75pjdSXVOz/+dW
	 oPe5OTsADqQXOluNEAFSjQ/s/534lBGdiQ3YLpC7Ea52CO5u9Pp8i4GF3R70khxQ2KqI2
	 KLTGMCvENgWQlot9+N749kB79v/c2j6ASjdTANcAGdprOCnM3c50NV5CuoPu117kYwjNv
	 aIRXjD5puKZ8zB2eI3xKU/X7CAVM+ANIx99yFyL3GuqjXeFHPO1ryYQ/w/xdVFhXFfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh49qM+3;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E7C606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E7C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh49qM+3
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so10575122c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276100; x=1796880900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=442M2KN0ggukULeQ1HQAdOL9UwE02NyL9RpvHYqxt24=;
        b=Zh49qM+3QX0uRR+eRVot5SikeWmH8NgExKPbQTOO0noA5QnW68COCQR1QLStZBP9QP
         0TJiUnbbXWxFG4/nNLJuw85xvEXeWT4i6oY1qs92pHNGlueO7tG4oyJMNwicShj7MvIN
         ZraUEg3r9yLmGp29rv5FACO4ox0IJSxe84ITJfvgw5cdAFT4X1eNWkfZNIkZ1KRiqY2m
         /+YDSHUkXk2bbLCYxjcGumEbqGPWHKwd8QIx+4NumOoL/DEKNjq5+RNz3Pl04VOHiq0t
         bxSqDz+qPmdZE9Lks/a3OTi2NASC9LvMVox/x2ktTOgOO9+VSGqceCr84xYle81pw4/y
         bI6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276100; x=1796880900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=442M2KN0ggukULeQ1HQAdOL9UwE02NyL9RpvHYqxt24=;
        b=RQvry9BFb69X1yNfV6fdwhI3aCHmNjfYf3RDGXAceX3oGtXiYhUWKRwETwABBAhcHW
         om0XIEoMhIf99y0/UwTlHg+NMSgEf75jNAZzdnxfUHOxYAIhFD5AnG6RLAAzgg9guq0n
         PEBNDCbgF+2QGkoel/yepa5hzEjfXppTB2+pesO6j4cVSTjnj4HgU2tyiabNkvj7hU2T
         PnfJmqyk1ze8f5xxPq9IhFTVr0AuDFRjK8Wi8OZfxDYrag2z5KnqdmPFTSKYN3sX8jtT
         HUXkeTZLZg/4aKzk+zCPc09KYR8r+n1z00Ds6boHF4OZ9+2AxfhPunxRwnoeSdBbORWf
         YN3g==
X-Forwarded-Encrypted: i=1; AL+hErGXY4nz9oD6ve7VniU4qy5sc5qlZXEZ7iD2fnyO31P39ShHajnQa3uItIKn+T4vZHEIbjO1klS87+s02Wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+I+150byGKQ2MAX3789woZXO/G50d3eY2sWfRcZa8/S4Ixpcmk
	5dn4psI8m4fzTUzKajZ+xPhEgHgdzoHH1wPTEacQMAP5rRxmPjrmyfDZ3MdGi3ZhvFnWyg==
X-Gm-Gg: AZFdTZf0toe+zr0SmtokdAvCk0TW1nVEwOoSSE2ehdLZ/swjGpSc8b4472jeB9BwI4v
	MyMFPNV9BaDOFoCDLRTYe7/oCf5IPTgxSFrIRPPsn4IMe0u2ntUqR0RIq5KvuqXIeLvYLupwMPV
	8sxqyBP3tkYvnQodfkA1Sv+ZMiADFfnr2TGF15BqMiR4LVNficzVDy1Ki1ZOP9rOhAJExtWhPnd
	9rIpTLgkANdAa/vIK7FKVGkxaAawlHt+UgmxVYEInF59fw3IQCH7YUUt0yuXZdx9uVZciwIwRId
	H0JxUl7jZFaihApCFaDm2JoR+K4jUxxvXoKwK/jyXVNqAIQUE2wzlBqcQoHRwuMa9s5gZgvSQG/
	iO/USsvDfdVAd9Lee7gf4DIDnotT1bJ6o9ZZzVvLj8Vp7g9MFjLVuI6CQnWR3ldkbXAHH9O3SS0
	Pl9XM1QQs9qq3e3EEI9wl7zus2fpnpIcQ3t93b42XvvUg0GSrtWP5yRwjJfF6dIgp6za+Zd+vxu
	wJbFSdvPTxbuiFgay6fWTuQcZExnGqIlk08FvwibaTMrqDp8YQEiMysmToLpmFOH1YYB2FLQKOA
	qS0g8ktb83AvykFmFzYVpCIBVOyyq+IGe4YXXOqh2i5HFwtwWGl1qG9Lzhf2tq9IZwp2V/iuA0v
	EymRsgw0=
X-Received: by 2002:a05:7023:e5c:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d170c02amr73546c88.14.1796276100011;
        Wed, 02 Dec 2026 21:35:00 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm122877169c88.5.2026.12.02.21.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:34:59 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Thu,  3 Dec 2026 05:34:48 +0000
Message-ID: <20261203053449.25917-4-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053449.25917-1-youzih27@gmail.com>
References: <20261203053449.25917-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5 allows only these injected events when the
activity state is HLT: an external interrupt, an NMI, a #DB or #MC
hardware exception, and the pending MTF VM exit (other event, vector
0). KVM does not check this, and as with the SS.DPL check the hardware
never sees vmcs12's activity state, so L1 can inject, for example, a #GP
into an L2 that is in the HLT state and get a successful VM-Enter.

Add the check.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 82618f74d4ad..2712648915a9 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3281,6 +3281,24 @@ static int nested_vmx_check_vmcs_link_ptr(struct kvm_vcpu *vcpu,
 /*
  * Checks related to Guest Non-register State
  */
+/* Events that may be injected in the HLT state (SDM 29.3.1.5). */
+static bool nested_hlt_event_allowed(u32 intr_info)
+{
+	u8 vector = intr_info & INTR_INFO_VECTOR_MASK;
+
+	switch (intr_info & INTR_INFO_INTR_TYPE_MASK) {
+	case INTR_TYPE_EXT_INTR:
+	case INTR_TYPE_NMI_INTR:
+		return true;
+	case INTR_TYPE_HARD_EXCEPTION:
+		return vector == DB_VECTOR || vector == MC_VECTOR;
+	case INTR_TYPE_OTHER_EVENT:
+		return vector == 0;
+	default:
+		return false;
+	}
+}
+
 static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 {
 	if (CC(vmcs12->guest_activity_state != GUEST_ACTIVITY_ACTIVE &&
@@ -3292,6 +3310,11 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
 		return -EINVAL;
 
+	if (CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       (vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK) &&
+	       !nested_hlt_event_allowed(vmcs12->vm_entry_intr_info_field)))
+		return -EINVAL;
+
 	return 0;
 }
 
-- 
2.43.0

