Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332858;
	b=gHpadEKrJPrrC9dRXUnvG3Lh0vhmQBrLnJ/cDsmSZDsRKCbmbyIwbqRpuDJHjjM+LB03
	 lva67LPkIb0I+DfUCygJ8sioJeor/fl8VrQ45UAXtWACPuO/b/19HGMNkDqEloWts635Q
	 fHDI5/9wbys1CsBdT/gjKvlmW5DA2wvpdC1OM/d2aVSVKyayw3vw5PS4PkEw1w3moCzLA
	 go1H3X5QfJ7uWrV1wbgiby3trjE/14fnHi8fihfw3qL//j3WWfOJTXCXhJzP97XqrLZZF
	 g3x6oxCdcWtMFYMgRmEMLJvjwdgRGGO4THJSFldhM5bfeLF8dT6Ecn8Ic85rsj03UFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1rtgGzXYDF/47LCLx5jSRTolgCwiHbclI3kEMiVcNI0=;
	b=WPuOQ+NV1+5z4MieSj5x+S+QGYrTBbZGTnpsj3wSbDSn9NoRxjuzKtLw6dOHOBtgprLO
	 J9JbHImLv+yt0YVpq1tWfpMK6pLi3lbH9HPmqRemxmyb2KVOua5v4LCA7L2B1HBhp+dh+
	 15ghr5jGMUtntwijLdgeWg0h9Nq2xygrBN9Jlte8pHIWW158eHGx7P/mnVRgXzoNnSyXK
	 eIlD9V4ClqI89ivfRD481N9BLvMbu7h7w6zHQSz3e+jDU7/3XB9wGsd5TmRLFAZubK1lT
	 +TeP6PWjgOgeJjeUrfrXandF03RpvZs4SJtvzgJQMAIa1lI2BdlIgMVNW+TKiCqgJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=epdrA0kW;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972A9606A690
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972A9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=epdrA0kW
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040c6e0ceso2598645ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332857; x=1796937657; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rtgGzXYDF/47LCLx5jSRTolgCwiHbclI3kEMiVcNI0=;
        b=epdrA0kWGQP2j/80+zVzmTTl3pjQoFqQgIawyDe7zYzDpBMq8nfBw136tGVYN7H8ur
         hE5bbUwhD5OcxuHT30aCp2/5usuA1KEbrxiJOTr10itNqauLNyzwOsEcgNxGn0XkunVF
         64wSkPx2+ptSNilTkBqSpjRSjLJKNQn7Yl2agDQVbYOgFlCr/cjgMFgYD46epM8/3zOy
         GjBcKWLy2/QJrz4/4PpBDKCQphd3jE/l+vqIZ7xEgcZb2zyYRL/Bc6NAiqM5ARpzxD5p
         ZkhIw04/FuoZtgDCzbKOZxRRgdupBsLwYM03alLVLccyNXEmu1YGfgXCHt/mfWS9ug1T
         fGEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332857; x=1796937657;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rtgGzXYDF/47LCLx5jSRTolgCwiHbclI3kEMiVcNI0=;
        b=0V25uaEIsIa3LAxqM+JFL9VBchSsrj6IgCypiDkL2I9v4Fh3j/tAOnN/2oaxtpy/0l
         9IdKH3ESXUztuWskzHeUkhsjfPtJbp/+wFL0DYHM3bWNTE/dPyi65ssG7eRAQ6TOUwPm
         Unlx5newGdMRvRo1eq/x/0ClEHkj7zNU8DnGioMJ56cQXLJ3op5vVTCDTc8yr+/RACwt
         tmRroXsAF/t7cV9RoGVrvXL0rLJjpvZm1ELRB/ssEGllZ4BEqwg9rlWjY+jbDNgAoh/A
         5PEo+1BxxVPo+8C9qR28iTdAO+i7w0GpsBRZxLhnRr/XfPetQ/nB9pIwAd/ArrU0qMsU
         StVA==
X-Forwarded-Encrypted: i=1; AL+hErHw43o2M/jyFOpnc8QxoDjXrhbfO2258PHZRqK91S3bHlMgE6rz1TNN1KwDXyufc6ip9712tMlnqTrwcN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SCJyAbYCwExWXAc3VbcCWsl8mFSnRmYScoTWZ402Fxw7u+i4a
	lW1zth68s248ZoniZE0T+MUACR13mJuZkM8n90bN55ytDyzsU/aKwLlbjstEXLoraqV5ITEcLql
	TWBO7fh5w6sTx/9AKpDmUuw==
X-Received: from pllj14.prod.google.com ([2002:a17:902:758e:b0:2f1:456d:641d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ec87:b0:2ef:da34:7575 with SMTP id d9443c01a7336-2f0f4d08cd5mr290685305ad.69.1796332856645;
 Thu, 03 Dec 2026 13:20:56 -0800 (PST)
Date: Thu,  3 Dec 2026 21:20:51 +0000
In-Reply-To: <20261203212054.2957430-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203212054.2957430-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203212054.2957430-3-jthoughton@google.com>
Subject: [PATCH v2 2/4] KVM: Use smp_store_release() to mark dirty ring
 entries as dirtied
From: James Houghton <jthoughton@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Peter Xu <peterx@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+55eaa971f4924b62c9a5@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

Publish dirty ring entries to userspace with smp_store_release() in
kvm_dirty_gfn_set_dirtied(), instead of an smp_wmb() in
kvm_dirty_ring_push() followed by a plain store in the helper.

Setting the DIRTY flag is the first half of a handshake with userspace:
userspace load-acquires the DIRTY flag, harvests the entry, and
store-releases the RESET flag, which KVM then load-acquires in
kvm_dirty_gfn_harvested(). Commit 8929bc965964 ("KVM: Use acquire/release
semantics when accessing dirty ring GFN state") converted KVM's side of
the RESET flag to acquire/release, but left the DIRTY side split between
a barrier in the caller and a plain store in the helper. As a result, the
helper doesn't convey that its store must be ordered, and the store isn't
marked even though userspace can access the flags concurrently.

Now that kvm_dirty_ring_reset() relies on this handshake to observe an
up-to-date dirty_index, make the ordering explicit and self-contained in
the helper, so that all three flag accessors use matching acquire/release
semantics.

No functional change intended.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 virt/kvm/dirty_ring.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/virt/kvm/dirty_ring.c b/virt/kvm/dirty_ring.c
index 8fab75dace76..d0693ef6e479 100644
--- a/virt/kvm/dirty_ring.c
+++ b/virt/kvm/dirty_ring.c
@@ -95,7 +95,7 @@ static inline void kvm_dirty_gfn_set_invalid(struct kvm_dirty_gfn *gfn)
 
 static inline void kvm_dirty_gfn_set_dirtied(struct kvm_dirty_gfn *gfn)
 {
-	gfn->flags = KVM_DIRTY_GFN_F_DIRTY;
+	smp_store_release(&gfn->flags, KVM_DIRTY_GFN_F_DIRTY);
 }
 
 static inline bool kvm_dirty_gfn_harvested(struct kvm_dirty_gfn *gfn)
@@ -245,7 +245,6 @@ void kvm_dirty_ring_push(struct kvm_vcpu *vcpu, u32 slot, u64 offset)
 	 * the entry to userspace.
 	 */
 	WRITE_ONCE(ring->dirty_index, ring->dirty_index + 1);
-	smp_wmb();
 	kvm_dirty_gfn_set_dirtied(entry);
 	trace_kvm_dirty_ring_push(ring, slot, offset);
 
-- 
2.56.1.915.g69d5ec7298-goog

