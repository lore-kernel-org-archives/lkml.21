Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303210;
	b=xMUOQNtGKM4ZYYLMYvzYJ3ORFyNbxs2x/KeVwk682wJUFGhkbcBBMwUj8FHzyYKiLBFn
	 uWACq+mfnzCPa9ZGTH9TlphxNOjj7kJwSRHlXAS68IYn0/QQYZn7LnBr7DNdg4C/BeVhd
	 oVQyi93mekBzbUP+4JQJEqjOYCzEQFVYuPb62T+pdQxQktDdYnXhLoss3QlEcqaTm5n4Y
	 KoBfONvPNK/0y4eYg5nOQiu8RPif6zN/yzsl0fjgwbx/IXsPtz/wXMpwzuyPXPR2KBpDo
	 3N4EZanTPxhpR+M1prKjxuxtmeNIP7j34SZdBSlWdq1mXdBh5/UgqoCZIqD0Iy18dAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X7S9BNULButWm383ZZJ9IM0+T8uhD/NGf8c4rA1ytOI=;
	b=0A8ieFHZS2cgwqA0hrTrVihP4sQhrq+HsP+pNeQRusBq6uFjtkW3xn8M/Mz/cCEcUlO2
	 Ph45EOExVfCwkqDN3vr8F04Deil7orwnrrIB1cABrgu8o+v+T3zLhNQPDN3385S404xkv
	 eKi0tvqyWP4/wJGMFbNCwx9B3zFAwaGxHh9olBHJw8YQPMHy0y9zZ12fe8rKhCAOPrVWG
	 qXS817Sqt0NB8BypCwJQlxck52K3ErtRZ389nAcabpayX9GWlvRQ3RvSbPRVVlT/7zhj1
	 jlPA9TTGWwH0TM21XQnZmSDaIKrY7zOWT2RU+vaHztLXESd/IJR1RmKWtrTAL9FHd8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxZAZT0O;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DD2606A321
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DD2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxZAZT0O
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so912499a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303208; x=1798908008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7S9BNULButWm383ZZJ9IM0+T8uhD/NGf8c4rA1ytOI=;
        b=oxZAZT0O+/Q4R9M+xvXpMKiT+OKa3uCSOZwc943kFUJzer9t6kU3Tx44Y4TpvHIa7F
         pSdOELRmwerBtbCynYkjjRUin5wjAzv3lnOJUbOWc1d9hlNFqzQD2c2yhoB8MLwcIx4w
         UUuJrIemT/NBzPLc9L4b2kyTUC5XpiHQ0w1nVhP9U9U7kGu5XThqQocDGff0tD0WzRX8
         Oqtx2EaTv4oxp+eoK2WrDtHY3VtMjtIMubNlhwlyEonplTOFCOE0StTsfGFottUbByYd
         jEx5k72GzpZtgPHd+vKf+OhlZhxAGUXEGPYy7Y942BK3EcD2nDJHZbk9+wowkTJO+GqG
         NgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303208; x=1798908008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7S9BNULButWm383ZZJ9IM0+T8uhD/NGf8c4rA1ytOI=;
        b=PbXWH9GAc2u0VWJB9pylmYFo68DWg/W9Ry2WhjImfTyPHaHqBpcyfQe9Ut5anqA0AZ
         BZQcQOngHvso5nB2HftSb077hWTbBZo6KIYZof6j+6jeF46dpWq/FU1Mmoe5mrFn+KQ1
         Q526AHCz902Ve82r+2ufWXg0E8BZlrtt49neRDTPrQTNS38vH0C/a1Iwq3JUPcAuyUC+
         Msydc56Bdcybulg3JBsEtsI14sVCKGNYCgPAOuEIer5EqXKIF1vNwJoYgHtL8W7rLFln
         4I4PKkZl1WuJhwIq/1VppKJBn0M8zcFvUETbavaaXFW9dFF1ZpxaJMPLN4lI5g0Yiw8S
         06bw==
X-Forwarded-Encrypted: i=1; AL+hErEndJZI0d0fsVmp4HyYaW6KXv30sRoTS2+G9e7j7DgarxpAKYrnBihwNZxaCQ89tEhcE1KiRYUmcYHWm5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXLrljTZ20WmCDiuKa0P9nc8CEFE2zJMljFnJELBxDoFcwwQEr
	XydsKG2K5IPeGo8HSxHqgq1DCrvliv5ByscGmY8beQMZO9ecrzIHbw0P
X-Gm-Gg: AZFdTZfCjnlnXGTtIzkHU3TWSGj09kg97ynwFc+ekbodtjIMyYDgMHJDPGM6ES+FqH7
	YGjktDZCpGHNlCOOnLPMcXQjnnWCDgNBuO9x1Gu1OK6KIi+ATIcbFJ4cF/swBNNI/9o4fw5OmrK
	u/dFVVQCCfoXRsuOUeeHOdrgfo4N5pZsp+dd3zY7SCMK2zCO2RgrEGuywmcIdsZVBO3TPOn5+sB
	p2+Vopm8/kkKOX3obvs933vE9TBLbeUgKvldMI67uDFNFSjhylTE0LQIihNQMu0B+TwwVU+Oqtf
	ErkPmlfeDL9D9hVkVqlZ8+cNo7zAQ6iU+BaPUmf7ZHfbrGLovs6DFRB+R7ig3RYjRegyM1pE1Ks
	tBfhLu2EJU7uya4pazfCKtT3UGUlNU0hPLbrxVkx5kCb1uucL621AVXL2I3rzaB6bHq/O5UvZqS
	k9VdqeESMDnpzL/BvLHDFT4snNhEnhATxS2MsuN5h6Tu6fSVu2NwCMli7n0CyKKC23IjiyuIV71
	R9naOGJCUpf/l/NM7gWQwAUP7MX9cXoa1Ql9Hlh8aq7Ho3DMihbBicrolHJf1elSMZIgqqWo4s+
	LfJk9Auk617IYhrINh0NrK013o/oGWpLyWQQpH08EpORft/hHn966Y9YJc6U+z4hmoLRz+J6I1a
	cJSFOxxfhuL4My8qJmHG1RhEfjjctHg==
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr3953322a91.18.1798303208393;
        Sat, 26 Dec 2026 08:40:08 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:08 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/5] KVM: x86: Don't require a 16KB-aligned legacy bitmap base in {U,S}_CET
Date: Sat, 26 Dec 2026 16:39:56 +0000
Message-ID: <20261226164000.766825-3-youzih27@gmail.com>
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

kvm_is_valid_u_s_cet() rejects values of IA32_U_CET and IA32_S_CET
whose EB_LEG_BITMAP_BASE field (bits 63:12) is not 16KB-aligned. The
SDM has no such requirement: Vol. 4, Table 2-2 only says that the field
holds bits 63:12 of the bitmap's linear address. Chao tested on an
Emerald Rapids machine that the CPU accepts 4KB-aligned bases.

KVM does not intercept writes of the two MSRs when the guest has IBT,
so a guest can set a base such as 0x1000, but KVM_SET_MSRS then rejects
the value when userspace restores it, e.g. after migration. Likewise,
the nested consistency checks fail a VM-Enter whose IA32_S_CET field
holds such a value.

Drop the check, and CET_US_LEGACY_BITMAP_BASE(), which has no other
user.

Suggested-by: Chao Gao <chao.gao@intel.com>
Link: https://lore.kernel.org/all/ayuOxqqzcCo-7vtH@intel.com/
Fixes: 8b59d0275c96 ("KVM: VMX: Emulate read and write to CET MSRs")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/msrs.c | 2 --
 arch/x86/kvm/msrs.h | 1 -
 2 files changed, 3 deletions(-)

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index 0312708b145d..f266f692c33d 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -719,8 +719,6 @@ bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data)
 	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_IBT) &&
 	    (data & CET_US_IBT_MASK_BITS))
 		return false;
-	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
-		return false;
 	/* IBT can be suppressed iff the TRACKER isn't WAIT_ENDBR. */
 	if ((data & CET_SUPPRESS) && (data & CET_WAIT_ENDBR))
 		return false;
diff --git a/arch/x86/kvm/msrs.h b/arch/x86/kvm/msrs.h
index 9ff9c8964ab0..88f950bea0ff 100644
--- a/arch/x86/kvm/msrs.h
+++ b/arch/x86/kvm/msrs.h
@@ -131,7 +131,6 @@ int kvm_spec_ctrl_test_value(u64 value);
 #define CET_US_RESERVED_BITS		GENMASK(9, 6)
 #define CET_US_SHSTK_MASK_BITS		GENMASK(1, 0)
 #define CET_US_IBT_MASK_BITS		(GENMASK_ULL(5, 2) | GENMASK_ULL(63, 10))
-#define CET_US_LEGACY_BITMAP_BASE(data)	((data) >> 12)
 
 bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data);
 
-- 
2.43.0

