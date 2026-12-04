Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407200;
	b=iCbQKgTdCiAPiBrVCyrRnfO7RuKGIX8jlzHJ8/06gnn0csQ7vpVhKd/j/XBFuVaxp5Yh
	 TSLfJuL4fJ350+P7OdtVS1tJ4MmwzR5PvktlcH9HGlQdXailezRvuQLY13Z1bIxjgprnl
	 Yjsd10Mf4COekxg1q3HYNjc3Y/c6yHIQk/i3j8b2TKjMANi+TqYf4ve9aq3jdhJ5957iR
	 hsElXEackozvpNeyBz4UJRNz8gVDQBpnffzJQZAAyl9vNl76O1a6d6JvFPHgVwZhENbFz
	 7SqNCmN5wdDr1ODxV5Ta6TRVxeNEpBiLQJJlbu5BeKlMRafeW64HnehLcIK0CPeLWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407200;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=iYMhI+0oJRnvD5s2BpLQqkD0Pw0n94CjmmS7/MsZNIc=;
	b=qmUFKICbbZnFhymtnvu8TCUIZNpb0Xm/jA8dhIpX9gvQXa+Dcqkso36jqgKaxj9pe/PF
	 b7d9AhyQ8HRQrUZN7nRg6JLHnJVOHxcL/Be90ejBMfkseDUTyx8OeugIyV1B3a8z9d2Oa
	 8NCVwmr8RZXuHnWg5lfOCL3Jn7k5t8zdwDj9JxG1L+YlJdjW6zGY1c5ipqUJt62LIdNir
	 vcK8rgO9vRgic/+ZOS2M2f/hZb4jKiWUNhmhVp7YkgDM6Kz3G+uYs9oht2ljsu8jKk0XJ
	 lRpwV9Vtn6E5kygFKyzOLDZ62BQNHknvpNMzl+op3DGJ5THzu2ztgp1qCzXfmE3NF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DUl0+dOq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8C2606A682
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8C2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DUl0+dOq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iYMhI+0oJRnvD5s2BpLQqkD0Pw0n94CjmmS7/MsZNIc=;
	b=DUl0+dOq2fqM8FZXf/sKetH/jwg7xb2o/UrydvJQzOLzek7evfTMxgiZaez5/rd2kIyKr9
	kgmoSR+Nfx0g1JDIprak9gR1A/DoMHI0IX8JNQhnS5NxyxsrGHtxeT8mLh33NjpM7ZIfzX
	qztxsCR9Kx3aw8RwrCPE4XpJbhgm5vw=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-401-FK_L8IdIMtijxRXMgG03PQ-1; Fri,
 4 Dec 2026 17:59:54 +0000
X-MC-Unique: FK_L8IdIMtijxRXMgG03PQ-1
X-Mimecast-MFC-AGG-ID: FK_L8IdIMtijxRXMgG03PQ_1796407193
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A689E193901B;
	Fri,  4 Dec 2026 17:59:53 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 35F07BAC;
	Fri,  4 Dec 2026 17:59:52 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org
Subject: [PATCH 10/17] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Fri,  4 Dec 2026 18:59:23 +0100
Message-ID: <20261204175930.2154542-11-pbonzini@redhat.com>
In-Reply-To: <20261204175930.2154542-1-pbonzini@redhat.com>
References: <20261204175930.2154542-1-pbonzini@redhat.com>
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
---
 virt/kvm/kvm_main.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 83e727bf6452..4f62287d4dd9 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -346,12 +346,6 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 	kvm_flush_remote_tlbs_range(kvm, memslot->base_gfn, memslot->npages);
 }
 
-static void kvm_flush_shadow_all(struct kvm *kvm)
-{
-	kvm_arch_flush_shadow_all(kvm);
-	kvm_arch_guest_memory_reclaimed(kvm);
-}
-
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
 					       gfp_t gfp_flags)
@@ -889,7 +883,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.56.1


