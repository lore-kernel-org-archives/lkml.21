Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929585;
	b=ERupJA4AYPM9T86zEJWPBNagMHfr19EBnND3tRBhFT/Nsp1cK4pDTXcDx7jb/qeMafSV
	 xRuwk+x/hzi3DPsJHaF/I7ZI6/MAwZ2k3tGf+cQuo6cpWJUab7jlQUpLn8NtfYdbtMEdK
	 7mPJYfU6vFRa4vHLCW04uzIPyBMHrLTDiymFNDdIRB11c5HkxeDtwvL+EHkuHAGrEDwad
	 Lbo0VyK0ve38mpc/ElbwM4Ccjcj+6PIZXl+nm8bSwvXRXGLJ2p8VKHUQXUSNf/98pmsPC
	 +NVNybevDPkkeGbY/O+Ez50Q6oYmpvloPDJZ+46MzEaOyfVZC2neCXnYnMgb+yTdifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MCGJxRGcg3/8CUhlPkGNj65FKVjuW+ig3CmWsMotH+w=;
	b=gBZvzw13XjZCuBvBGWls6E3U7AUpajeGccP969MA7EHLx39B7iMJb9xCwZ7WGOisOLAF
	 3sMvJeE7y4O46wmOQIk6n3e2cCwIexotEw3YHEr+OIXDzs08EpIbLThu8iNvAsPFtjfIG
	 odNlG0cnfjGPucp4tlp98dRXht5NDnMMczHBjL6rmAxEepigK/sXtfK00fmMUs6/aM2yt
	 MjM2I1GO+k+E11guvc93IQZL34KsDNkqGC2wHOl/YRtqoU9jCRIjKJ02Wirc+T3hLVT+e
	 1jt9LNZlSwKQO7UnaNgcK0rvyNzDmxqlmeDNk+mjjMlvwLltPlE8nOQDpaIOKLiHZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXk63xfJ;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB19606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXk63xfJ
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-46617932071so1758fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796929584; x=1797534384; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCGJxRGcg3/8CUhlPkGNj65FKVjuW+ig3CmWsMotH+w=;
        b=ZXk63xfJwNFahIMmZoWZo7UZgyUAGVKXma2U7bgcFCbRs4koEc3n1XUifx+0ApqGB1
         BOw0qajtKQalKYYvDFb0pqdav6EC2EeRIacM4qBpqNsOs55mIZj1h5GLOUiZajtW57XD
         9CHmom9Bsobun+KNTwt1Z1kbWjCBHHR2U0XViL/I4ARfC7k2yU1CqKufftIm7R7kXRif
         Ld+1BjtpZX0lJRwtByYzRxZ7PoNbt/tcrCLHk1VR8rNioFHdJ4ZEHeJbmTXw7uqcnBwp
         0xXRE7DrubPbHWlyv0zRMMrt7NFoQsO+R1Pv3tZ3g5uDIPT5BP515Y2xG+7/zl4r6sJH
         pxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929584; x=1797534384;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCGJxRGcg3/8CUhlPkGNj65FKVjuW+ig3CmWsMotH+w=;
        b=RzIdEEDPGk7LRvEZSLnGpr6AhVj3RFxq95YIIA93z/cYYdKJDTkCwomoNZNo+CpsB7
         W04GuwztYPyJhykB28OjQ01DEtkjBPLAkGhPKsyTn38ttDPzCna54Cyi34R+07NO2tz+
         uoB8W6Ybw8ZOk8DQSitvp9LwZEMdixjzP62IHzsMyv5yl8D86PfOJ0Xrl1v87kB1R8Cw
         7Rb8Mo6QtiIyYjRXfY4o3uqKwQTOZwgcZ6X4sD2+AM0brlSsNZrJE1qtlbTsbZgVBhkP
         GvvWgEebyWcRKz/O7w+Pp0vbrXbN2BFG1odo3O05zJJdUsy2OH9JbYKY8jPqS9A6CU3B
         WfsA==
X-Forwarded-Encrypted: i=1; AL+hErE58wIhxlvzxdGbRGkAgGXL1BC+4Gi5wlrsiPSnKJjt50klK1PCI0Z0Dun8D1Dgmg1fUkubyUPqbiZMfnU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G57ivcZmW+4MUuZZE3daLCEjyCkRgSDGk4HrdS6Zr6kW6BGY0
	iOnne22iC0l5Nm3EG1EkiRrrRx9p7WOkdhhdoDaOLK48ppe3IfWgb2IXge3h0oCudjT8amKJmUD
	UdeXThG0IsWjmDA==
X-Received: from ilnt16.prod.google.com ([2002:a92:dc10:0:b0:549:da41:90bc])
 (user=jmattson job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c2aa:b0:55c:928:6a0f with SMTP id 5614622812f47-57fc6386640mr317257b6e.52.1796929584030;
 Thu, 10 Dec 2026 11:06:24 -0800 (PST)
Date: Thu, 10 Dec 2026 11:06:15 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210190615.1152287-1-jmattson@google.com>
Subject: [PATCH] KVM: x86/mmu: Use _sptep_ parameter in for_each_rmap_spte_lockless()
From: Jim Mattson <jmattson@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jim Mattson <jmattson@google.com>
Content-Type: text/plain; charset="UTF-8"

Pass the macro parameter _sptep_ to mmu_spte_get_lockless() instead of
hardcoding the identifier "sptep".

This currently compiles and works only because the sole caller,
kvm_rmap_age_gfn_range(), happens to name its iterator variable "sptep".

While touching the macro, also move the assignment to _spte_ out of the
if-condition and into the for-loop condition (matching
for_each_shadow_entry_lockless()) to satisfy checkpatch.pl.

Fixes: bb6c7749ccee ("KVM: x86/mmu: Add support for lockless walks of rmap SPTEs")
Signed-off-by: Jim Mattson <jmattson@google.com>
---
 arch/x86/kvm/mmu/mmu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 842945fb18d2..3c43a5b563a2 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1349,8 +1349,9 @@ static u64 *rmap_get_next(struct rmap_iterator *iter)
 
 #define for_each_rmap_spte_lockless(_rmap_val_, _iter_, _sptep_, _spte_)	\
 	for (_sptep_ = __rmap_get_first(_rmap_val_, _iter_);			\
-	     _sptep_; _sptep_ = rmap_get_next(_iter_))				\
-		if (is_shadow_present_pte(_spte_ = mmu_spte_get_lockless(sptep)))
+	     _sptep_ && ({ _spte_ = mmu_spte_get_lockless(_sptep_); 1; });	\
+	     _sptep_ = rmap_get_next(_iter_))					\
+		if (is_shadow_present_pte(_spte_))
 
 static void drop_spte(struct kvm *kvm, u64 *sptep)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

