Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625332;
	b=GiiD1Xo8ppeX4f7kX8BHVB4SBLgswei2WE/aP8h+qEoHiqGnmeq7ms5HdeyvFXtmsz6D
	 SkIQ+xioT5agxouLFm9r9BN0DvW6CBnAQW8Uv0GfBmH7Dlj1tgmQ6xH8/73OkJaVCFhCb
	 zftvoOGcVmv/RssjbmL5VaGVq9bVhcwiJBStHXOkdRJR6bqcF0v3qTDYJTcVMSkiKZ3SD
	 6EbUvyKb1eHUJ+UicdrB0lb6jmdS91z43wu5kk0oC9NN/PY8pfxRDrqt+uVFLpl6rLOVP
	 Tt0CE97uyD/kM4e4cKzKm8SScDR+GoIuCkpbnNLNoihDjqwq2hgjjNpiiTJQJBlmahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JI908djOuhbBkfW0dJC4IWEZqsVQPF0hUpv3WH8Fljw=;
	b=CdMVDH2UtjO+rtJpHgBkM0CsA9liuTcZwpk/MhSmJPb4kHZLieIOFTjYp5cOw39MP/E/
	 vjcN7MPxmZH3TTVFux6F1sucSNpVLzKnOpnP0gmskQAppBLz3r4sf7uLmk9b3yuFA9AOH
	 e5BMZEM55YXm4xQD4QRQmiX3VF5XKVm6zeeeenZ1GW3Q9hgOL8SQzxNJPeTAKieSQwbTH
	 6ED++j5CbCySUqtuj5QHblkYXPTqUzOXtMezQ1U3/1Zvuh6Cd8HLNetPAWu+O2tFMUjTD
	 pLlo6jxzijp7HN8gUzc9b9vn7F27Z9hA9uJ4BGMifO2e1fivpNVmjmwT8Lhas5rk0DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzO9vF2p;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF0A606A33F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF0A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzO9vF2p
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38753d0732aso1201072eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625331; x=1797230131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JI908djOuhbBkfW0dJC4IWEZqsVQPF0hUpv3WH8Fljw=;
        b=IzO9vF2pJ466Z3Jc4FZxaRfI/MvAWiR6xE6WvpaGe7X/7I4JS6/fDJ6LQKEC11ve3p
         iRpfeQ0LtY7XsC3HNfOKtP34NuQDDrrk3cg9MuqHRbOouUlDwgMtVOZw85fq5u7+dUEH
         j16M8LDAsNWsr+7W4GWbnkWcfFuXaDIhlUCHravQCnn2skBKhHzyBQwh2SFbvnwGRCaj
         eDl+wdxe5cJaIpY62wQx7t1BI13EKBcgMHIXr7UetOackVE7LUlCGzWIGWeFxj3/9dgc
         BdjlKhuCkr/iaqTa/hWL8remwTT+kE1S09JcVnHuCa861rSo6VkXGRV+Bn6D9XqSi6P2
         KTHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625331; x=1797230131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JI908djOuhbBkfW0dJC4IWEZqsVQPF0hUpv3WH8Fljw=;
        b=bSy79oQOv6iUkKRLcMs9WgOcteFVmVMbcdD97+cn8gQK3O3q1o067j6fZt1oU86793
         mr7K0mRLqCykvh9P4rFc1SobZl+D4XNXU3DuvrXDUFjdwf8czLWKog1knv3cOAz+32NJ
         NBhxHgTS9CukZPVjn96JxIHXLt7Tfhth09XsIdetWSZi5Mob3cvtjaOsyvzD2EE+eeqm
         3uNuRu4+GUvEN9dhz4/tBTa311WJdQQZ8+aU5PbeWSR0jQVR/9cOP+GkJJ4TDragvLOw
         Qku/diqp9zVspEyyCaAfoORzeohhmgqYs0w2FR2mD/AXAihtVrhVZPwg2ay1xdjV7etc
         CyvA==
X-Forwarded-Encrypted: i=1; AL+hErEdXpZlxgGhwzUT6kDvX/D5wcqUluhbsj8ocnFR8TdMyYtsw7RbPI417kYzI4vLhPyu8szkXN5/g2gBpGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgrfjQrVHOeWDklkZS4vpc+qyhgXVoGhf73Jis/KbmGvVSNVIr
	zawDOqKyF7wCiv9idspuzNjHv8SY9JRD2x+Kd/ByfLHTo0EjQ1OWg1N8
X-Gm-Gg: AZFdTZfDvkm51M2NSPREz+miTzuegufxsQWQJpha+soGdtuN2GAWTAyLugcBZtstwkg
	+32Gs7BEHphoQxh6gAslxLlFyEuIxlCCpXPKWvKQdbcCEFBbbPWwOBdJM31l2JEXhGh8tkr2RxK
	WHYU01E4I70uzAOpS0rdyH44OYE5DLdw3z3i64xCp2admhYWTqO5GrD54tfbhFBaEuZ2NwdnTxs
	D4UbymbaDTCGJrdi+JrCiWhS0Qv0i8xzBmI7XoD1hnSUFO9Yl33hd/OED9L4EzJbbFmhFxlQYIJ
	e3LldDG5Cio9VsSCOceFSNeIgvvYAT7fEqZsYAelcsCI242qAZoR+XK5bX56xgzqJJ6pu7bOOQj
	bRoGcNuZUebcMaov29Msl+mF9sGPSw8rsg5FfM/zCvr1OQW66s29q6mKIvfHXpTQ/A7ds+MB0Nt
	ZrJ1UopmboltKbwWJxf0GedBLb7e8zXbRbnPNuZtrh6UsCQHrZXiY0nhtO/tiDrnGJ2PuqIu7qs
	fGhFj4ZxuH3cH9B9fTMPjy5hlvg/HA8n6liCVO3hHiSNu9t5D1mSeM9wyN9Lxnk+BUYncaFgv/O
	S98K8oTAuEThPdkTQx4y3oW1rUVaQIpPx0Z9gZWjbBcE3kIwdKpI5ZAnRcAYatnJjgn2G9kHADZ
	pj4cYdGgEs2QEx8ddYahOKgv++SfP
X-Received: by 2002:a05:7301:5157:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-387521cac3bmr8571206eec.41.1796625331355;
        Sun, 06 Dec 2026 22:35:31 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm42889309eec.19.2026.12.06.22.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:31 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
Date: Mon,  7 Dec 2026 06:35:21 +0000
Message-ID: <20261207063522.3605425-3-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5: "The activity-state field must not indicate the
HLT state if the DPL (bits 6:5) in the access-rights field for SS is not
0."

nested_check_guest_non_reg_state() only checks the range of the
activity state. The hardware cannot catch this either, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 gets a successful VM-Enter where the architecture
requires a VM-Entry failure due to invalid guest state.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index fc459ae82349..fe7dce3879b8 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3289,6 +3289,10 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_WAIT_SIPI))
 		return -EINVAL;
 
+	if (CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
+		return -EINVAL;
+
 	return 0;
 }
 
-- 
2.43.0

