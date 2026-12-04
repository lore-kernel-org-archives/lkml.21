Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407291;
	b=ERwWwNpWFFzKzqYPW176+q26/x0A5aU+8trkq3zLK+yfkqOo/MEDU5YQCZhudBA5fDvN
	 sSD8WDem9dEsLAQe00/nECxp5sTfItAH2Izcdhrv/rPWdWvElfY4JmnfKfv79gBBbS+x7
	 9s9yfmqlMFzAW1Cf25TusUNGRffx4jEV6zI8ueG0SMILoj34ePatHWtwfRRm/qcoPW2bf
	 Wfx6CgAey2JplDc46ZwvgfjgdQLOjXG5BLFAAVz1O0mnmL1WiwRVQNlVOE7dp6+N8fjb6
	 R16iCySywxeelXjhoCeycKyjC//6K9CAlQnPIDTp+ccFa9bwR3RVriWTE1pacGbIOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407291;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=xegJXTPYKqleZD3Z1drgp3FkATPtIQkQ8yB3G1sUYVo=;
	b=TXHNUngTJ2WojjNkMO42NNemY9M0vPAcsySS9ARd5pSGMH8vvDvA0U/rlRpKW7ijF2Yp
	 l51XHt/s773fDhBFmmccw3LjzMKuGvpRv+khQdeignWvmhi79iVZECAOrz5cU+6nbVpMe
	 c5MI/5DovaUE1OIhPc5V1F5k3rg4GSJwgUr8afkdwYrP6ENOvQw2tp69QJtRg5w+UswzS
	 1Dxd2L9CYQgqG5unxsb4xmpjKPNhiqDV0FG0j+HETB/VqIaJnE4vwWF+KUABCLxAk8lbP
	 bMq4RUEAogwOhf7+6+NHU1oPT/o5U4RVIuS3Y68Rh+ZMYnRLGt6o7EtxqKNKpVpBIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bLQgqAUW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DBD60A5BDF
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DBD60A5BDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bLQgqAUW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407291;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xegJXTPYKqleZD3Z1drgp3FkATPtIQkQ8yB3G1sUYVo=;
	b=bLQgqAUWW7J7ULxJ0hO7gktX39mGXatwcUgFvdeelCUkox8brtue3GypuXmh1hWh4wvbrP
	Ezk1fxpIe1x3IM0Hj6nO3XZsoWQ450556qgCUatrua0B5IiB1e4ejq/LOFkhfKDr3/IyEb
	Di6cc7VN0K0Z83VZUCc1EZnwxi51fR0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-146-pzKbzRtePU2fH4s8IP8DMA-1; Fri,
 4 Dec 2026 18:01:26 +0000
X-MC-Unique: pzKbzRtePU2fH4s8IP8DMA-1
X-Mimecast-MFC-AGG-ID: pzKbzRtePU2fH4s8IP8DMA_1796407284
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AB312193A3FC;
	Fri,  4 Dec 2026 18:01:24 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 698D61955E83;
	Fri,  4 Dec 2026 18:01:23 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org
Subject: [PATCH 6.18.y 12/17] KVM: Set mn_active_invalidate_count when the VM's mm is released
Date: Fri,  4 Dec 2026 19:00:54 +0100
Message-ID: <20261204180059.2165490-13-pbonzini@redhat.com>
In-Reply-To: <20261204180059.2165490-1-pbonzini@redhat.com>
References: <20261204180059.2165490-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit fca5e4804655f39e40cf302ca37f6bd35445881b ]

Set mn_active_invalidate_count permanently (until the VM is destroyed) when
the VM's mmu_notifier release() hook is called, i.e. when the VM and/or its
process is dying.  This will allow using gfn_to_pfn_cache_invalidate_start()
more or less verbatim to invalidate all GPCs on .release(), without having
to play games with the sequence count.  As pointed out by Sashiko, a racing
hva_to_pfn_retry() could set its GPC valid after re-acquiring gpc->lock if
it's not forced to retry.

Isolate the mn_active_invalidate_count change on the off chance it causes
problems.  Elevating mn_active_invalidate_count should be a-ok because it's
already possible for kvm_mmu_notifier_release() to run while the count is
elevated *and* cause it to remain elevated, as .release() can be called
between .invalidate_range_start() and .invalidate_range_end().  If that
happens, the matching end() will never occur, but kvm_destroy_vm() will
squash the count before freeing memslots.  Note, there can't be any
in-flight memslot updates when .release() runs, as KVM only does memslot
updates from process context (except for the kvm_destroy_vm() case).

Adjust the sanity check on in-progress invalidations to account for an
invalidate count of '1' now being the effective baseline when the VM is
being destroyed.

Opportunistically tweak the comment to call out that unregistering the MMU
notifier between start() and end() doesn't *guarantee* KVM should observe
an in-progress invalidation, because KVM tracks those invalidations if and
only if there is a relevant memslot.

Opportunistically add a TODO to call out that KVM can stop squashing the
invalidate count once x86 stops abusing internal memslot updates to unmap
VMAs for KVM-internal memslots[*].

Link: https://lore.kernel.org/all/20261030212112.2598640-7-seanjc@google.com [*]
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-5-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 42 ++++++++++++++++++++++++++++--------------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 7972d8dd2d55..99020bf84895 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -890,6 +890,16 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	 */
 	WARN_ON_ONCE(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
 
+	/*
+	 * Elevate the invalidate count to prevent concurrent walks of the user
+	 * page tables from fully succeeding if they race with teardown of the
+	 * page tables.  The elevated count will force lookups to always retry,
+	 * until eventually the lookup fails outright after teardown completes.
+	 */
+	spin_lock(&kvm->mn_invalidate_lock);
+	kvm->mn_active_invalidate_count++;
+	spin_unlock(&kvm->mn_invalidate_lock);
+
 	idx = srcu_read_lock(&kvm->srcu);
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
@@ -1304,22 +1314,26 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	kvm_coalesced_mmio_free(kvm);
 #ifdef CONFIG_KVM_GENERIC_MMU_NOTIFIER
 	mmu_notifier_unregister(&kvm->mmu_notifier, kvm->mm);
+
 	/*
-	 * At this point, pending calls to invalidate_range_start()
-	 * have completed but no more MMU notifiers will run, so
-	 * mn_active_invalidate_count may remain unbalanced.
-	 * No threads can be waiting in kvm_swap_active_memslots() as the
-	 * last reference on KVM has been dropped, but freeing
-	 * memslots would deadlock without this manual intervention.
-	 *
-	 * If the count isn't unbalanced, i.e. KVM did NOT unregister its MMU
-	 * notifier between a start() and end(), then there shouldn't be any
-	 * in-progress invalidations.
+	 * Sanity check KVM's tracking and internal use of start()+end(), e.g.
+	 * to detect a unpaired start() or end().  KVM increments the count in
+	 * kvm_mmu_notifier_release(), so the count must be at least 1; and
+	 * if kvm->mmu_invalidate_in_progress is set, then KVM unregistered
+	 * its MMU notifier between kvm_mmu_invalidate_range_start() and
+	 * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_count must
+	 * have been elevated further by kvm_mmu_notifier_invalidate_range_start().
 	 */
-	if (kvm->mn_active_invalidate_count)
-		kvm->mn_active_invalidate_count = 0;
-	else
-		WARN_ON(kvm->mmu_invalidate_in_progress);
+	WARN_ON_ONCE(kvm->mn_active_invalidate_count < 1 + !!kvm->mmu_invalidate_in_progress);
+
+	/*
+	 * Squash the invalidate count so that arch code can update memslots
+	 * as part of VM destruction.
+	 *
+	 * TODO: Drop this once KVM x86 no longer relies on setting internal
+	 *       memslots to munmap() the corresponding VMAs.
+	 */
+	kvm->mn_active_invalidate_count = 0;
 #else
 	kvm_flush_shadow_all(kvm);
 #endif
-- 
2.56.1


