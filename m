Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303213;
	b=mdHoX3zCyi8hxhSFR9WpsqNJE9R5JIty1j8iskztlyydo0TJvEL2WrsARJ25LJDj5jX3
	 le5TBPY3II96uLAOmHByY061Xb9rdoMzJgU4pXRMZX76WWVMwmf60mjHRKDgFcp10zNnf
	 62jx5/LeRQSjqXFgJq0sO3kIO5Fd4zPT2dEbAlvcJ/PzlCj1whdnq8RGz81/YTlgAVYqy
	 9BxklcfEtiGJEqEBikhXaUfdZjT+YzF5ki8U36uivZF9/ZvMMs4hjewQy9cRUlzNh5F2d
	 eONST7pCYq+KalAHWj3FlLwV726PHI4T/a+1vdBB1kZhtvqdxyABA1FnYcC1DT27iKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
	b=JjFlsiX0sfpzg2UnE70XehUtoRb3FuNQNwDcsQwYCaI9u53w+rrKmBYmmqKMYAvJvjMZ
	 MISU4ws+ERMaOAhl+dffipXCx51rbYEYMZ/yOsQq747YjkrLA7geewLWOdD1W0gSJxOZw
	 5FoVHHpXdUPWeF4IP/SrZmvKy/WIYWG5XWM2Mk+0+V6tZnUHYV297goGxEtpk1Z4LMvBT
	 rsvatbh83RCXKGLGopDpONTvx0Kp8xAj0zXks9XQgwoV+MzP5n1lGZAWHiP/UzPv/GTcQ
	 pzjM9yEBGlRicSVp6IZpe+fIBlouT2AxBbgC6NhLHSLFxB61CVRPq2fXb9HtdY+S+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB3oKBy+;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A684606A323
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A684606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB3oKBy+
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f72401e697so17076805ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303213; x=1798908013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
        b=QB3oKBy+CW3/YmL2DPajMn2JQ+aQYR+j5X8/nFio9mP+358kZapYGoxEEngu9i835h
         eanSWNThdhdxNrs5OKeVPMee4k9l2Uw1iicAWMc1kZueLYXql7acYIenay4wyWSEZAmN
         L/dukq5HdN5cex29Drlw4gUeStKcZUTvrLFZ+15QvNpEDiCKvJpc9OcFv8NTxM9/IrT1
         5dgZPUv9TBFjgHbQtX7a+aoaBFm2vr4V9OTe/sXUJnbSr3tOl83SHFmOHJbMFjDOT/U2
         A19Y/bE1k3vtaeNVPIF8PZjZ/IaMz59XIA/T3UALJt8LT51fRaMarwK+FIPEoG4zuO5z
         4a4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303213; x=1798908013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
        b=FpjkToSPgnLv5GV1bVyetueHCl2rkfRKLL7GYGJ7ZC4Ivci1GwDXoa9sV92uQOjrK5
         5nK/CmumF1vxPslFTEEPMurDPJpAugoN9vc6OyElIfSVI/Wj7cGbLBAo2Cme89ZEmzI5
         kbth9pXjzfHobwirMpgU9n1a/Eq1oiPUVeUJCLadbzGAVBlbbSy0x5lwComMfWDv1HSA
         ppHJYX8tYLPly55AS5pC9tweo4Vcm5hbdxB8/FexHYJQADEDswKbpqrrPCBxJRKf6iVg
         o/Q/PuAZMU4IIyhCjtLsiWP/2eo986KEp+0XlrQqSC57zgDIcM121cg6Mx/OfCJPscwH
         YUAw==
X-Forwarded-Encrypted: i=1; AL+hErEIsVePJsLUUJv3PPtmxa8BqBlS4LiSzwytjYh4tFe/zyytPFHIHjxNq598nNM11lHvotv4OSIyiRs1eEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGedLfD+8/TmH7HldtOVS0H23GTQqhwnZ3ueV9NgH4HH1U+QxiZ
	wPeJ1+xfT6UKNahCndpnwk4ckcn3xGWg9gMCV6IUBQrGOMg3Gw+e5RtA
X-Gm-Gg: AZFdTZccVs3xbZ5Q1u1r3ZSXJ9hA1FBqgoXmzXaiE2nuHowmaTuv+GPCYUrk869HlfL
	hGmvK4/fQax7Uet+gNDyDSAZl9x4aAuN8Il19C1QzFIY11SBLHf39Rs4iUII+YQmBc6b33ZL4aN
	29eisw3Ro/fFYLU6cfwekxD4W1KlmZt9KXPEbnPuXZP/hpkhgUgJnYB+Ea0kHD2npdBOcxDFhBb
	9DA642KEZ3glajH/iD9egIeHofbbrbDfe7wsuSTYB0hm8EpecKjLDdBpCadIQJLTGkvNkqOGawl
	Q6QUAE9P6mp6bMEZD8dAJuBO08LeeHiA5sMdfeprG3YUdrh/F+rncMjl0j3kvg/MrI4qUBg/nyz
	zL8ChEkJ9NiRr2WYRVHF7+Wzj3X1PPEQ28FLhS6FKXYjnW5v9RdOGTJ9+HHgK8nTOJQqwp7EwEs
	2xI3ignkIE/lddvMB3oNgmDnI4JP4hjVu+Fv/0Dm/DziTSsbSCbMEpKDsYOxvZympMEEIRjjCKD
	N/WE1CBZqL2MRb5HHTDg5BUBtgCOw1r1wU6NgTHUfjrOj1XUpBGMGOUUTmB5Vqmcm1Wa4Q88XBI
	Dw/LXslgjFmWzrAbBMgAmEBrSQWJyDYegNh1TCZNLn3pW0q/hN4DWL20IMpiKt/VGzRO6/gbbIR
	bFrDT8tdxzIS9xvaXpr4Q+Gnhw5MV
X-Received: by 2002:a17:902:e948:b0:2f5:4c9b:706b with SMTP id d9443c01a7336-2f77236f990mr115519755ad.40.1798303212607;
        Sat, 26 Dec 2026 08:40:12 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:12 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/5] KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
Date: Sat, 26 Dec 2026 16:39:58 +0000
Message-ID: <20261226164000.766825-5-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226164000.766825-1-youzih27@gmail.com>
References: <20261226164000.766825-1-youzih27@gmail.com>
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
index b74a8d7e2d2f..be2fe8fd89df 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3259,6 +3259,10 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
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

