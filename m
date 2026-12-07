Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625334;
	b=rnCNZdAQZ15pnBH1xyDr8mYuD0oAOiSSK9icchKxfxKuvQ57IKpMpmxBM8IwrwE5LC6Z
	 VAZ4kmLkq0gobAaDekb5GRKFMmZ11fLyl2XGxortpcHYaHH0hcIB4fRfO3nvNFnlQfC9i
	 4aYuak6ZIlB/4HEfcEmSJT3ylvZXklkYCpWzzXwEYBQYM9DU0hVqPgfSSeA3JMBpmb4wV
	 JwYLb0gA2NisvZLFfZ0CoNoxCxIylb2HSRqmstaZNWuXVptKnnO6fErQYffuuUFkjGAtZ
	 mhfoZY2D6BHYn4djJcBX6/SdcHoUJ8vhi4hqvZi+2sxD9IGSQ7uhvDUTHGcMl8qIVcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w5+KacZ3PvGsabrmiNu4Y5pKiScd0G4yGPlyflKuJJU=;
	b=LM9+oOIeKyRFjAPATGyck11Uir7s1rnkOA+iKLv2Sjs7OEWNWY2q6LEAgocoDGxhCaEg
	 5pMD8zst+WkqyTh1OEdwQcmNwC+YyIWynzjovEknyp4X6/9RZmD8Zo3N69k0xN9hulYmy
	 0mkuATFXDoCmZzKr2GWimc+m5eHTcHIrtTFj/vt6TQijxpEV3yupYIqioQSLf4ZYhul19
	 7G8Hlp8+lPdAFTapN+k2+J/s8p72+JvJJhuaultP7RJh68zdc5XrbGdk2yUIbNSj7lzFq
	 phuA2x8QsAm7PCR2t54fQZaHY5cWDca3uH3RLmR86zrqvHDDrdFlFj68avD2YH0oEug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMrUBLRR;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B58A606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B58A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMrUBLRR
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so849828eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625333; x=1797230133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5+KacZ3PvGsabrmiNu4Y5pKiScd0G4yGPlyflKuJJU=;
        b=MMrUBLRRXtpxn1zwsXpEL2GLU8FAOax9bmjbdz+uIXGIMjTZag/7W9sMR02UBTkTNf
         QAuxB8VarpOc915jVxY2wOwpXkbwrKoxuUFMYNkmZPTd+Mt3ZWZinY8GFBlhb2z7S0+5
         ab3/6ECUQC5o0tUVKxL9QzkwjvVAXds52Xj747AY/5dGxVp0U0ywK17IA6KPxAoEieCh
         Qdal+SXPoVHsmDf0rRbjqwGgMzVdHGDdJJS6nkWk0LEYf2vlHTGDKRU8tDAsOuzW2rAf
         r9sMAZs30nJXHxQcdzJO1JQc75ZfNFyR8TzFn3ZkJFGnyhqOQJh5X1LAYPOev9m6AAg6
         i+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625333; x=1797230133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w5+KacZ3PvGsabrmiNu4Y5pKiScd0G4yGPlyflKuJJU=;
        b=xNsCBYPxw7EeEFQsIv4wmWYV1N7Lkr97rH8OZQ6Drz9ESQ3sNjlYmFokj+CzTsIyJb
         QqXSU5oxDJzsd8Ex5UUZGjQAaj3inItiOwpEKIGqgQu7Fa+opb83ZK8nKOSHFSJPA2yM
         z5Jp14WRT0jkA0VtCcrugS8PbqvWse+ZpOeXPVFcgG+oemnKEm6uL2VtEOzMad1WKYms
         ECpYnWTo0SqW1Acts6x0mMcdAwtCm8QiBMBH5hI2wx7AwqFR+irK7eLns0VnQRPkNQJh
         mDKixMeCnM9gPbMTmEJihOdM3xll2T4JUDtQh7GpShp6aioCTh7OigD3CJq2VaXpu9+B
         ikrQ==
X-Forwarded-Encrypted: i=1; AL+hErGNytQy2rlRVe0Zc92S2anph0XJfbPu/X7yKhkKpMYLyS6RN5YHB3UWavUQi8sIwRLpRnrDoiZdYgxZ7l4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdKVRm1UNDTmmhd8otiejY8jKFmDsy3WWjUR8liOrnN0ncr2HC
	ezDVCq5zY+gThEjKkk/q0bJplW0bz9bU2AmRe/0+E/jQnx2tP53aZ6gFEIOX33+nyT3aBg==
X-Gm-Gg: AZFdTZfT/3DnpTJxSbVfG4kZCZcFuk7xwmGs5MAMy6aBe8athcYEwAJrn4b6iH3/HXq
	lA9SG/nN8MEUuR9ajRfoZSgrr6iOu9X3K/JyCTAHpFvYhuJ6Dw1f6r4vtJWwjQBl2xDHNGYXO+C
	OOFhRFw/0MqUPes/b7vXD1HgZyJKhZEomM1bw4ICR6gdupPA11zvQOMHFaVtvBulZADLB8ZSRM/
	iyA96/xShEnvOSwF+55Kr5cf6E61aJTvEmVky2xaxM0eunBkroEN+JJWw2DwUBRexonOQThBYfe
	Ij23IcAcQiAh3UUkYtQET3B2ZVztfy74oPtYLdV4i+tnfhmHHZ8NUqkZu1vWdeMfm4JnPlPN4ST
	iY9JTw9yTa70x1PEtBzyh+Z2UDEAHEVPx2xOuBB958g9OGHWbzdxdV+1v2djYWBGdt1xC0Qu9nb
	eggkdhEiPCbzf0Ayar/VZUWUKd55Ui2nYWfTk4owRwi+46pY6KqpvevGhL2j2ddmxnThJV/ZgOJ
	PSVSIhQsCfSGY35Ms9qEtnDzzk5bjeZDBkCJ/NYoDmam9FpVIjcj1qRyXFqyBYhWSayXq4gU5jc
	RKp1ALSOptOTFFWQ3wZE7dNGGOS2l3VB2yMFKoUSAnO0dz2Su5PDjCLf48tD0F0FdlnnI70mFWn
	RSagW4sA=
X-Received: by 2002:a05:693c:69d9:b0:387:3b28:1b4d with SMTP id 5a478bee46e88-387521619f6mr8528416eec.9.1796625333400;
        Sun, 06 Dec 2026 22:35:33 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm42889309eec.19.2026.12.06.22.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:33 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Mon,  7 Dec 2026 06:35:22 +0000
Message-ID: <20261207063522.3605425-4-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207063522.3605425-1-youzih27@gmail.com>
References: <20261207063522.3605425-1-youzih27@gmail.com>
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

Add the check, and do it only when a nested run is pending, as for the
guest's IA32_EFER. vm_entry_intr_info_field keeps its valid bit until
the next nested VM-Exit, while KVM_GET_NESTED_STATE syncs the activity
state from vmcs02. Without the condition, the saved state of an L2 that
executed HLT after L1 injected, for example, a #PF, would fail
KVM_SET_NESTED_STATE. prepare_vmcs02_early() ignores the field in that
case anyway.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 35 +++++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index fe7dce3879b8..af6d9f64f920 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3282,7 +3282,26 @@ static int nested_vmx_check_vmcs_link_ptr(struct kvm_vcpu *vcpu,
 /*
  * Checks related to Guest Non-register State
  */
-static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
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
+static int nested_check_guest_non_reg_state(struct kvm_vcpu *vcpu,
+					    struct vmcs12 *vmcs12)
 {
 	if (CC(vmcs12->guest_activity_state != GUEST_ACTIVITY_ACTIVE &&
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_HLT &&
@@ -3293,6 +3312,18 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
 		return -EINVAL;
 
+	/*
+	 * The valid bit of vm_entry_intr_info_field stays set until the next
+	 * nested VM-Exit, while the activity state is synced from vmcs02 when
+	 * nested state is saved. Check the injected event only on VM-Enter,
+	 * not when restoring an L2 that halted after the event was delivered.
+	 */
+	if (vcpu->arch.nested_run_pending &&
+	    CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       (vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK) &&
+	       !nested_hlt_event_allowed(vmcs12->vm_entry_intr_info_field)))
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -3391,7 +3422,7 @@ static int nested_vmx_check_guest_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 	}
 
-	if (nested_check_guest_non_reg_state(vmcs12))
+	if (nested_check_guest_non_reg_state(vcpu, vmcs12))
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0

