Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407394;
	b=FFEmeghboNlcmVjCEv8+bnhVqRmumOX/8OtnDb036aPlTgVXiFnfZAFO0LhwfEJB/InI
	 wtUbvVsqcaz7+dG7plNJkStaKBYAGVB5V9BqJQwmDkyLXbx5SXLcJw0GdJWW8N5JXQ5ho
	 PpJ5rPxp7c9fj89HEp8nRt2HBoDQye37oWbFpO2bQ1BcagVGOSOQ7nljYPLAgewDAj/gC
	 4JqdCsPs2jco9mzY4hSQSVlwNq5l46+rLydOkSGvwZcMLabyfXJELZyH0/rBRiE/6GiKq
	 SgQ7ymtlItvT9B2YUBudfoKgcLtL7U5UmjpC3NwciKGbjOjDBzGYFaB5IXQF7KReGBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407394;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=KvzwGtQafRIugFxIbQNUEwcKCupGGER1wzCF30q31Oc=;
	b=rOOSZ3ve+KD7dJ/3SavFYABsv7j4kDl2dHziDlJeQ+0J2KtiSA1e9Fi6kzPMTr+3uMJA
	 /OHlAdNS0FLhUjtgHbezDcQ91dQ/4Boj9S59UNYg+Ls7C7iRCErDM3W+a430BdKBlKRNr
	 J/hU5p8YzQ6rBTAJzpeynDQ+4IW3765kd2yhXr8VxtASQbw1dKG1PCYOQjvS1XSw6HWti
	 h2s+Km6cNjbmNgbkWMrWe3grB6ybBnEo31aoMqFdh1IASJUYLNy3Cc32lERuKXywiJFd7
	 seZ0zohVO+og3haXgzSkwz1A7NlB7sW3XiZq6Sl/8f3Jx0syARQVUVW7XYTs8LcTFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjO9Ib+2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EE960A3830
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EE960A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjO9Ib+2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407393;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KvzwGtQafRIugFxIbQNUEwcKCupGGER1wzCF30q31Oc=;
	b=cjO9Ib+27/rCzUjOTBjs0UwjF/wuENtlWPQk95UffgFWUyjQOy+eZ2XuC7CRxWQ2t2oLHM
	hwAsBytI6yBiAyg5vkaCdk27nnnkjW3VjQ7e+DXCRn6FrTsLJBhN9vxhQPfgfHhAqAkY/G
	yGuRNY2onsfmCpqKK5HLGQ+LDmur6ww=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-586-V6iIYRIqM6CSCaV3EsjPBw-1; Fri,
 4 Dec 2026 18:03:08 +0000
X-MC-Unique: V6iIYRIqM6CSCaV3EsjPBw-1
X-Mimecast-MFC-AGG-ID: V6iIYRIqM6CSCaV3EsjPBw_1796407387
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 54818189C08F;
	Fri,  4 Dec 2026 18:03:07 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id F14D9BAC;
	Fri,  4 Dec 2026 18:03:05 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org
Subject: [PATCH 6.12.y 10/17] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Fri,  4 Dec 2026 19:02:38 +0100
Message-ID: <20261204180245.2166967-11-pbonzini@redhat.com>
In-Reply-To: <20261204180245.2166967-1-pbonzini@redhat.com>
References: <20261204180245.2166967-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit c9c6a91ce0371a7f951c3d2f2bad7bcead6a4840 ]

Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release() now that all
all architectures use the generic mmu_notifier, i.e. all flow through
.release() when the VM and/or process is dying.  This will allow setting
mn_active_invalidate_count and _leaving_ it set when all SPTEs are zapped,
without having to worry about hypothetical scenarios where future KVM could
invoke kvm_flush_shadow_all() prior to the VM/process dying.

No functional change intended.

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 3fac4fe389ce..a83772ea4cf7 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -377,11 +377,13 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 	kvm_flush_remote_tlbs_range(kvm, memslot->base_gfn, memslot->npages);
 }
 
+#ifndef CONFIG_KVM_GENERIC_MMU_NOTIFIER
 static void kvm_flush_shadow_all(struct kvm *kvm)
 {
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
 }
+#endif
 
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
@@ -910,7 +912,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.56.1


