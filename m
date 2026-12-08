Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771038;
	b=muOB0T3nfCnvVm0M0tLVJjSWL0ZJGoLSU/D9P9EomL8TqR2e/1cxQOlME5/g39LqIr7s
	 hsdjQzf8ImXTDqm5wcjybW/8H01v2loRQHLVQND+Tz8EQ/Z0SDoXIq+UxcSFbdr3ay3v5
	 jO8hw2LIY1WLmzhUDlE4vMuXPCJVakGZbdCZ9Icm2iQDYL+FMs14cFxOQzTa8MNbJNO5y
	 XSp6JRaLA3T/SgYA1x7A091OSO0HAUJjeDgJ6QV5w4KRqYkZwQ00vH60pnVZun0ZmUKjX
	 4rXpujhAiSH7d+DL8ajuKHDHpnv/Z4XsU3INHndlbXrcVJY2vX2nRNk5ZhZ48s6CIfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
	b=t8XzZgDr2jPjq/DHdfdZHvATbnpCQtg/wC+hC4JC2EtpKTZwDU1BV3dJgsC7uGy8IFV3
	 ICSUlEt1CKBXBTcBblmUoTnyNZqZYIisUw/A02y1CgnfV6ck3DFiC26yghlKtdYAZOK1A
	 cvib8cyc/UX5bcteVb179X473t+hxgPqtHnfneLQgyJmzaOWYTyds+3ncsetzpcCZwqUm
	 bvc/wkjHxPHGsWbWLBuswqXGpKpd5pFRy+d91lkZ/YHqSuhQcPnRXeTHlWuQZ5m6vkxLu
	 ZRqalrQJFeU6rIlUVynm+Z7/RgDFH4Y9Scr0ibzOYHvnfyv1hwiwcckWMFPaTnpas0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jd1IbKJI;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A373F606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A373F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jd1IbKJI
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57eac2a0602so306382b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771036; x=1797375836; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
        b=jd1IbKJI3K0sIBdtf620F5WlW0WfzvC79M0Zw/XFmnho7VJ73FtukCrKldPzaOk8Q+
         J8yNPNp5/DDiRd5M88ZuEKVIxMXvRfVJAsmSaZk+dtNc1CAXJedNsBqcQBA8ZVMx1H/B
         dTuQCKS7vjIF3B+hVaKtlOnT4GDZEedQi4OfKPgdSj3CXY137JYs1MMXKAF0RMoqIU2Z
         dCFpGmsdYCNfYCYybOVq5xmUmLRQ89AelyqbmbCu/ibZthuC3hdN3j765xgWzNFIPF9h
         b4lQLMbASVbQ6+5P+yCgC134OisdL93/Kl4gHvWCUIK82rX2PCfXjVeg1QOGmuHZG1UW
         AFSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771036; x=1797375836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
        b=t1woYi4FZLQn4mSAVxYz+HAPZowzjc669Qmqj/vOz3Q1wo0jEAXwYdw+dfNmY7LYZO
         zFK1EKvY//01SOWf/V0QopAjuN+ITLjtcRzd1OtT88iRu5XyorrlE1v5C7gqTnT5t+sI
         VhJ6l8fis66c8Uks1vP+jQ3/xidmutfeuBS28hmGht5VqXsl+ufjt5hT3cScTbxMuuxq
         LqnrFn2c9NhVIWofSQ/Sa+gAD7nRhxq9i4XW0lI+3G0PhnmfjEB48fx73mjVSTtET2yY
         wU+HnS08QGaE6/+y7pV8i2XfrCzfI2bRhSyif70eoe8m3UAPi3TKpEKkM3yjE2tggHvI
         LayQ==
X-Forwarded-Encrypted: i=1; AL+hErGgJ+Q6R6WpHwuYC7/h2MTSmSjcyR7147F+UEwWwsSwH8VaNeH9FQI9aVtS5YI5z+yaDKizoyPhW14LpF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kxa5zokeQKskdJI+8OVvzTCj9cjT1FTaH77lYdHF15RijgBTG
	+9IM4/f60eLDnIfyXrVc7eV1k2JgKtNn/eHzcrNpQU7Fmq0/LER1LN47o7jX4HkBKcHoHFIKVv1
	OvD4iMY1zO5xSszuM+3AK9TKC3w==
X-Received: from jats9.prod.google.com ([2002:a05:6638:2589:b0:619:e71d:8104])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:e84:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-57f93e2dd00mr746444b6e.14.1796771036473;
 Tue, 08 Dec 2026 15:03:56 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:52 +0000
In-Reply-To: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-2-coltonlewis@google.com>
Subject: [PATCH v4 1/2] KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

kvm_pgtable_stage2_unmap_tracked() can be called with a size smaller than
a tracked block mapping (for example, from a TLBI RIPAS2E1IS range or a
TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block).
kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
page table, but kvm_remove_guest_s2_mappings() only removes tracking
entries fully enclosed by the unmap range, leaving a stale
kvm_guest_s2_mapping entry behind in guest_s2_mappings.

Partially overlapping entries cannot be removed unconditionally, because
the tracked range may instead contain smaller page mappings in a child
table (such as under dirty logging) that remain valid outside the
unmapped range.

On a partial overlap, look up nested_start in the shadow page table with
kvm_pgtable_get_leaf() and remove the tracking entry when no valid PTE or
child table remains at its tracked granule size (!kvm_pte_valid(pte) &&
kvm_granule_size(level) >= map_size). Since kvm_pgtable_stage2_unmap()
has already unlinked any empty child tables, a single lookup at
nested_start is enough to tell whether the entire tracked range is empty.

Fixes: 5491980c1a41 ("KVM: arm64: nv: Track guest stage-2 mapping removal")
Signed-off-by: Colton Lewis <coltonlewis@google.com>
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>
---
 arch/arm64/kvm/nested.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d6..3dcf2ea54873e 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -928,6 +928,27 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
 }
 
+/*
+ * Each tracked range [nested_start, nested_start + map_size - 1] is aligned
+ * to one host stage-2 granule. After kvm_pgtable_stage2_unmap() unlinks any
+ * empty child tables, an invalid leaf at or above that granule level means
+ * neither a block mapping nor a child table remains in the tracked range.
+ */
+static bool guest_s2_mapping_unmapped(struct kvm_s2_mmu *mmu,
+				      gpa_t nested_start, size_t map_size)
+{
+	kvm_pte_t pte;
+	s8 level;
+
+	if (!mmu->pgt)
+		return true;
+
+	if (kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0))
+		return false;
+
+	return !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size;
+}
+
 void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
 				  size_t size)
 {
@@ -944,18 +965,24 @@ void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
 
 	node = interval_tree_iter_first(&mmu->guest_s2_mappings, nipa, nipa_end);
 	while (node) {
-		unsigned long nested_start;
+		unsigned long nested_start, nested_end;
+		size_t map_size;
 
 		next = interval_tree_iter_next(node, nipa, nipa_end);
 		mapping = container_of(node, struct kvm_guest_s2_mapping,
 				       nested);
 		/*
-		 * Tracking must be conservative on removal, only remove
-		 * mappings that are within the unmap range.
+		 * Remove the tracking entry if it is fully enclosed by the
+		 * unmap range, or if a partial unmap left no shadow mappings
+		 * anywhere in its tracked range.
 		 */
 		nested_start = s2_mapping_to_nested_start(mapping);
-		if (nipa <= nested_start && nipa_end >= mapping->nested.last) {
-			interval_tree_remove(&mapping->nested, &mmu->guest_s2_mappings);
+		nested_end = mapping->nested.last;
+		map_size = nested_end - nested_start + 1;
+		if ((nipa <= nested_start && nipa_end >= nested_end) ||
+		    guest_s2_mapping_unmapped(mmu, nested_start, map_size)) {
+			interval_tree_remove(&mapping->nested,
+					     &mmu->guest_s2_mappings);
 			interval_tree_remove(&mapping->canonical,
 					     &kvm->arch.mmu.guest_s2_mappings);
 			kfree(mapping);
-- 
2.56.1.987.g2ec0ab4260-goog

