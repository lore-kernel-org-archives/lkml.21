Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461558;
	b=W9pEESNVExXYhKq70mQi0CyGwg3ReiLf0Ede5OapuRMo6FNxoBuIjYwBdqysxGyXI+vv
	 dnCt3o741QRFdX5NCdHhXRxa9yGUg9svjPqEU2WGQM5Kg7yhJjn3LhCHaRJ0ehS2rrJVB
	 Er6ZFwVF8OD8D5e0SQzAVsMl/cu5aD5GCXN+E39TNBOV8mGfOAHcLgMufRgdGybXw7Zhg
	 ulB5pl75v76EYtlYVaZY5PSAW97QxM0ZLJYNps61C+EF36QEm/cUZiReZAudG7Afr1DjO
	 dC8sMN8dIuHSvtwT9BWUggv8QglxZWh/FeR5ui+PDcX3zJA2tP4j4t6Qujf80ygR62w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
	b=SIZAMopJJQQEsULSR3ZBDiY0XDpUxHSpcWwK6aEdqww5rOMnM4VnTlKz5Xd72RxlMgE1
	 gKdfP6iqkiLJYONy7zxdQGjiJnJ5t+qeqqbn8ot7DD4fY4SdzadsicqhOtys4p3o0Jr1e
	 6KFEeFOPQOKjCmeF1nMgtTcdGA8BXlZ8DesLe63R45nBlt75Mg83vaDKioEKL949xM9Ov
	 VNCBe/8msrBnEiCZ35H8EfPyjUPf7Vaoa1zMyPVhjr8vZoz7EOqPxchY/xCvspuGQ7IUS
	 HafZyLDt18fUMpHMiAoL8gV1/z3kbmjgPQ57VC5C9+lq7/WvsCV+k9ERq2dKRb2sPlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i/l8Y6nI";
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE048606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE048606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i/l8Y6nI
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57489477aabso146343b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461557; x=1798066357; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
        b=i/l8Y6nIgNxNVR+Pg/HyThMCR6B6ZK+l+RIUwSmb5tXDTe6hdUU48Fynod/HpWA64h
         O39IAWDa3Q2aTDqqgkCRGUfI4+KKA9otM7AbshsiKWjCIfN0tLjsusnJh02gAPkvKYPH
         MW6MNAKmxiMpHnHt2DjPGztr9YTrq9tXalpJyR4G01+t2durb0ct/uvKTqANqr8bGlAN
         lQmf/QhXWkyOq5gSSiDaAk2bb2uW5zBPpiU7MXCXxOP9kS298sOPsB+yuTsD76HiUbEB
         WHQ3poJaaSrWyclkTfTrscQSGJwXzDD7Wt6+Q6vfF3lyb4qhcpy+NKQ9Dffe9DlcTIaa
         jaOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461557; x=1798066357;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lIL7gYsqNs0qZZGEB2l0t6g3ZahF477C+BlRb25ZvEU=;
        b=0bR/EEofcbv9OwGqVRj7b2doaOD6Kjvp5+8l1hh0gmT/HI51hAbH4XNBcOu3glTYIu
         eg+vMvmiHc/egdsMEgk8cDhgmuzul5nrHcyxfQoq29TSjHZuk4Rq8BWHR2o02NphrrmV
         pQeROILIBbjH1hzhXCPbeNS46cGqa8yxyN4kU68MGr236hhyJ12HDGRFM5CtAA4Y4670
         I2si3ihVAPpSiOlD5aOq4QaJRGZJMj/xzHYmVMN/Qez/15XQdI9PpMlrIJCf3wwW/2c8
         Qde4ZRhIXtuZ1EfURXqtdNp2jCfvGXKqzim2HKkmWR+Yf2V/KJ86Z/+xZFU2h/X9DZSX
         eadA==
X-Forwarded-Encrypted: i=1; AL+hErGi7B1KRR2LRSd+/1muapcpNYWv8s6z99nuU1wnq8fe1eQNx2ReCIwMZ1N4djNuwcJkmxpKx8k5PnkWPKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH91ONKOzsX0CGoGzFxapW5n45xqrYSGywKl9h1syRaMZ6A99a
	y7oqV5k2bR2AVJFqVY+hyBIe2bkUV2qsTxbWVZNV3M4NLmLytuGihlpF3Cdim1M/icsTv/xMhKv
	fooXJMQ==
X-Received: from ioben29.prod.google.com ([2002:a05:6602:3f5d:b0:9ea:3f2b:3781])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:3448:b0:580:36ec:ef5b
 with SMTP id 5614622812f47-5824266ffcemr2986915b6e.29.1797461556520; Wed, 16
 Dec 2026 14:52:36 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:14 +0000
In-Reply-To: <cover.1797456751.git.avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216225235.1537849-1-avagin@google.com>
Subject: [PATCH 1/3] LoongArch: KVM: Disable preemption while updating
 steal-time cache
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
	Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
Content-Type: text/plain; charset="UTF-8"

kvm_update_stolen_time() runs from kvm_enter_guest_check() with
preemption enabled while vcpu_load() has registered kvm_sched_out().
If the vCPU thread is preempted during kvm_update_stolen_time(),
kvm_sched_out() -> kvm_arch_vcpu_put() invokes
kvm_vcpu_set_pv_preempted(), which also accesses vcpu->arch.st.cache.

This creates two races on vcpu->arch.st.cache:

1. Preemption inside kvm_gfn_to_hva_cache_init() can expose a partially
   updated cache to kvm_vcpu_set_pv_preempted() (e.g. updated generation
   with a stale memslot pointer on a memslot change, or updated gpa with
   a stale memslot once kvm_gfn_to_hva_cache_init() updates *ghc via a
   struct copy), causing a stale memslot dereference or an out-of-bounds
   set_bit_le() in mark_page_dirty_in_slot().
2. Preemption after kvm_gfn_to_hva_cache_init() succeeds and before
   mark_page_dirty_in_slot() can let kvm_vcpu_set_pv_preempted() fail a
   re-init and set ghc->gpa = INVALID_GPA, causing
   kvm_update_stolen_time() to pass gpa_to_gfn(INVALID_GPA) to
   mark_page_dirty_in_slot().

Disable preemption around updating and snapshotting @ghc (hva and
memslot), and pass the snapshotted memslot and local gpa to
mark_page_dirty_in_slot(). The memslot remains protected for the entire
function by the SRCU read lock held in kvm_enter_guest_check().

Cc: Tianrui Zhao <zhaotianrui@loongson.cn>
Cc: Bibo Mao <maobibo@loongson.cn>
Cc: Huacai Chen <chenhuacai@kernel.org>
Fixes: 9b486cdd032a ("LoongArch: KVM: Add paravirt preempt feature in hypervisor side")
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 arch/loongarch/kvm/vcpu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
index 76afd386abd2..32042e65fa12 100644
--- a/arch/loongarch/kvm/vcpu.c
+++ b/arch/loongarch/kvm/vcpu.c
@@ -155,6 +155,7 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 	u64 steal;
 	gpa_t gpa;
 	struct kvm_memslots *slots;
+	struct kvm_memory_slot *memslot;
 	struct kvm_steal_time __user *st;
 	struct gfn_to_hva_cache *ghc;
 
@@ -164,15 +165,24 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 		return;
 
 	gpa &= KVM_STEAL_PHYS_MASK;
+	/*
+	 * Disable preemption while updating and snapshotting @ghc so that
+	 * kvm_sched_out() -> kvm_vcpu_set_pv_preempted() cannot observe a
+	 * partially updated cache or invalidate it before we read its fields.
+	 */
+	preempt_disable();
 	slots = kvm_memslots(vcpu->kvm);
 	if (slots->generation != ghc->generation || gpa != ghc->gpa) {
 		if (kvm_gfn_to_hva_cache_init(vcpu->kvm, ghc, gpa, sizeof(*st))) {
 			ghc->gpa = INVALID_GPA;
+			preempt_enable();
 			return;
 		}
 	}
-
 	st = (struct kvm_steal_time __user *)ghc->hva;
+	memslot = ghc->memslot;
+	preempt_enable();
+
 	if (kvm_guest_has_pv_feature(vcpu, KVM_FEATURE_PREEMPT)) {
 		unsafe_put_user(0, &st->preempted, out);
 		vcpu->arch.st.preempted = 0;
@@ -195,7 +205,7 @@ static void kvm_update_stolen_time(struct kvm_vcpu *vcpu)
 	version += 1;
 	unsafe_put_user(version, &st->version, out);
 out:
-	mark_page_dirty_in_slot(vcpu->kvm, ghc->memslot, gpa_to_gfn(ghc->gpa));
+	mark_page_dirty_in_slot(vcpu->kvm, memslot, gpa_to_gfn(gpa));
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

