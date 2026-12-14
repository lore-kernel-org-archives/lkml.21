Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290239;
	b=vPOv+AggsiBGpCcFK3KERLKLXdpSm3vQB/ZRhyWUA57u6aghQCT3DDFSR9jVfPbzC6pp
	 OVXeNXLjk/rD/cExfYPAtYHF4wl+Fb/ubb7vNo6MAMkqXElQODkuCjgJ6jEo2aNTT+WFX
	 APJg7HLBAeKrE1MliAeB2wvoRQI/VmVXxPikrcOwEfnvhWZJupnDPQPrcGVgXZXR/mo1f
	 Iz1Jq9y/RfNoiqRFyj9U3Ynt99qJvQpzYUg1Q3c9EYa30VPUY3djYEzH1LoWC587g+g29
	 VfVhZxJSLew728GQNBGzDOHrlTySu2N4h/Oph2pLXWglyQv+5Szv0bjm4w73tcItPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
	b=TqEcCOAikFOqnmm0q4sZn3tbYs3fEyvtl0eIHsl/iMisZHYZxoma2js5H7uCKDHCFUmX
	 SXaECFCS9vyO+cZCZ5VLTZp0XH4+ZbDmQ7F+DKRv2tI4s3c8jqL/UJqN3Niahh8S70USA
	 hgLhAfEYpUnZrR7bbQtuF9YmVqTZHgveFBO3Dscf9aC/EYMUIXkEIYMgJst7b/jEl6LhB
	 7cCXmcnyXAd+XudXC6gqUMMbfOgidSQGVGr94ZJlxdqqfdm3nfVPyOm6opopGASzjgOat
	 HoVpy1hd7uQlsaLRPqN7At0SSySVJnSaEZ0zxlXJh9bmITafiNzNiiSCHRK2Nkgp9dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FeZQfqDB;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B696A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B696A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FeZQfqDB
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6f4d828b9eeso183108eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797290237; x=1797895037; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
        b=FeZQfqDB6nFk3XuEzwqYi24ATut21bvK74CQeyvNW3zUv6zWEUjVe8HJ21GKuXUS98
         KOnY/QYraY6WiPZ8r1ujgd2u8nP+pKzS0YlxuQwAnrqxuaRLX0Vfr9okeJJgLXHe8NhU
         X56ZeG5oGXfBdoK67cso5R1h0za84XQSQ8EH/J++4F3Briw5gDN88ujsvQfpLseRxaum
         H+49RrwV5DsHUm2aclKnrXOtup974BTFogRpNdZXmLVib61YyPkB9+YtWqJ8LZZRDgd4
         Yladc3QayIxDJe7KP+tIKTghPpgdHjvSczBhunLk+5LZPhR62jihXD4Dfj/iKo/EOjkW
         OpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290237; x=1797895037;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
        b=cWKyHSVC1tebysBnRGdHf9ELrO9zpRrfB4BFPOClvRjGzaytGnz5HY5umldfd9rCp9
         5kseARwfLfrMOktUQYenZIKu6IwQeN4w6bxWzQSrIOOgRBUanGR34I21KpCmkek0SB6L
         RtqcGt5WE2b8V9G93q3ksYpXXumDs6OpoRpeTuWscI051RfrBpOefLqUTL5P70sHZajW
         bLDh0Hh8nzg8OO9IEaX4mGmn2AZX5+Ed7QGftD8DLcVtAXWxfYVUYWa8uwKvUuvm5LVt
         GJINh1drHoK4VECSeAstKjXjVlFD3BC7NnKBlKtw1Ep2JJvbzJ7ngAkXbfmYee9pJSpg
         BkVg==
X-Forwarded-Encrypted: i=1; AL+hErGQNAeBYu1D7dhi0H150t8BDvwbhwzfKLD2pr3QFuN9t2RyGJnQw+w2Vi3V03iLJ+As83tgELsmM9Naqu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GczxiCcdr7ZtiwxsNhmhRoU6so9vQDUA5M6fsmATeWOz7oo38
	UFWKJm4k/b4AifRik0u5O+QY+5k11eBfkw2ksuGnATx0k4xudKsyG9b3cMpyB9dJMAlFCPlG40H
	0Pl1L3FYbOe0HBo3AndIO1ToPiw==
X-Received: from jabha51.prod.google.com ([2002:a05:6638:6bb3:b0:624:483d:4bf1])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e00f:b0:71a:f0b8:5dc7 with SMTP id 006d021491bc7-71df9e9ac26mr208358eaf.8.1797290237426;
 Mon, 14 Dec 2026 15:17:17 -0800 (PST)
Date: Mon, 14 Dec 2026 23:17:16 +0000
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
Message-ID: <20261214231716.2552730-1-coltonlewis@google.com>
Subject: [PATCH] KVM: arm64: nv: Use FEAT_PAuth2 XOR semantics in kvm_auth_eretax()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With FEAT_PAuth2, pointer authentication signs and authenticates
pointers by XORing the PAC into the upper bits rather than replacing
them. For kernel addresses (bit 55 == 1), a valid signed pointer has
the bitwise inverse of the PAC in the masked bits, while a canonical
address has all ones.

kvm_auth_eretax() checks (pac & mask) == (ptr & mask) unconditionally
before checking for FEAT_PAuth2. On FEAT_PAuth2 hosts, this rejects
legitimate kernel ERETAA/ERETAB returns with an authentication failure
and accepts a forged bitwise-inverted PAC.

When kvm_has_pauth(vcpu->kvm, PAuth2) is true, compute
*elr = ptr ^ (pac & mask) and succeed only if the result matches the
canonical address cptr.

Fixes: 6ccc971ee2c6 ("KVM: arm64: nv: Add emulation for ERETAx instructions")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of arm64 nested
  virtualization code.
- Patch, commit message, and QEMU verification test drafted with Gemini.

Testing:
- Verified under QEMU 11.1.3 TCG (arm64 VHE+NV2, FEAT_PAuth2/FPACCOMBINE,
  CONFIG_PROVE_LOCKING=y, kvm-arm.mode=nested) with KVM selftests
  (hello_el2, nv_vncr_abort, at) and a targeted ERETAA/ERETAB test
  covering valid and forged inverted PACs on bit55=1, bit55=0, TBI1=1
  tagged VAs, and VHE vEL2->vEL2 fast path. Fix not yet tested on
  bare-metal arm64 hardware.

 arch/arm64/kvm/pauth.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/kvm/pauth.c b/arch/arm64/kvm/pauth.c
index bb6c42e780583..299f44deaab12 100644
--- a/arch/arm64/kvm/pauth.c
+++ b/arch/arm64/kvm/pauth.c
@@ -182,6 +182,11 @@ bool kvm_auth_eretax(struct kvm_vcpu *vcpu, u64 *elr)
 
 	pac = compute_pac(vcpu, cptr, ikey);
 
+	if (kvm_has_pauth(vcpu->kvm, PAuth2)) {
+		*elr = ptr ^ (pac & mask);
+		return *elr == cptr;
+	}
+
 	/*
 	 * Slightly deviate from the pseudocode: if we have a PAC
 	 * match with the signed pointer, then it must be good.
@@ -192,15 +197,7 @@ bool kvm_auth_eretax(struct kvm_vcpu *vcpu, u64 *elr)
 		return true;
 	}
 
-	/*
-	 * Authentication failed, corrupt the canonical address if
-	 * PAuth2 isn't implemented, or some XORing if it is.
-	 */
-	if (!kvm_has_pauth(vcpu->kvm, PAuth2))
-		cptr = corrupt_addr(vcpu, cptr);
-	else
-		cptr = ptr ^ (pac & mask);
-
-	*elr = cptr;
+	/* Authentication failed, corrupt the canonical address. */
+	*elr = corrupt_addr(vcpu, cptr);
 	return false;
 }

base-commit: 7cf596e390fba9539a7473e2e2caaf35a1c1cfcc
-- 
2.56.1.987.g2ec0ab4260-goog

