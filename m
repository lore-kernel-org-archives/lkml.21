Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407498;
	b=PZhAGqME5uwAPN7V/FNHeyu0mGAHxGbBvgIiMMpcUVzUBGDh5/CANOXYriP181zfj1H5
	 6sBXlgDH5EYEzlK1wKAKv+7fQLyzP6CFVq23IWhBgTGfk7lkBKxKhbVHR8l9c59U6B3rC
	 35mu7naDIvRq0ADTmIk7RpKkhFvy8NWpH1zYaoMXt6T0ssX0+MdrZK6j0Z2ApM6Fx0Aoi
	 Bv4/drMLGVfC24IbgCXFH4Fo8xUPnPg4kwZ5M1C6vdVcrTgwioNmk4PKM8iKA8OsTLcjZ
	 KinnSR4MNNqCLmyE+P1K0/mfVvhXlN4gD6ofdGE6rPx//TTuvUu2aAgrAJvlanNfH+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407498;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=G/0jdLW9936r4Tg9mfVndcFDVCWh3oYpOhsCJPGlOUs=;
	b=SKfZnpc3KdKHubDLVqMkqgLtiEhwQw/FhRdXeE/Vxvc1DMN1RPM9xC1KFeBMa114GTSv
	 9l0VNIgRf+PMv0lw+J1etAJxuGELyToSd2aoklLmoB9Z/iSIwDoqEgnSMrLWUgnosyLZN
	 Gv3eBRXfUkCOKyH+o95pYVd54bAN2wEFqFGwwsbt4A3IXW6rrGkM+OHQjVhNbMEpydLSn
	 XOyi9a+rqwCCOUKIXQkRsgGeeJBYLiWH3EBbEtIl3ANZo3hi568fgeDxom7hPjvnE8WnK
	 z2fU72e3NSmZ4G2kUQfWZbEXMtvRLWOGwFG2VKS5QE06YGJbyiBzaSzXTxF96mQUbbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Wr72dPl9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ACC60A2628
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5ACC60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Wr72dPl9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407497;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G/0jdLW9936r4Tg9mfVndcFDVCWh3oYpOhsCJPGlOUs=;
	b=Wr72dPl9/qMcddC/W7uyAT5LsL4Zil2mMWiBUW25vONKS+fIeDJM5FYvCbBSQDY2/zCOwH
	8KOU2qvxSvyu8nMmsJybuWJfZ0ZU9hjp9RskoQBz8bvBP71UEwJltrfXCHVHi33lUpvHL8
	pdUOoG9EUpNFX7d9XjLmghSkp5BM6kc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-149-0q2O00g4OT2FsBxN1ULjHw-1; Fri,
 4 Dec 2026 18:04:52 +0000
X-MC-Unique: 0q2O00g4OT2FsBxN1ULjHw-1
X-Mimecast-MFC-AGG-ID: 0q2O00g4OT2FsBxN1ULjHw_1796407491
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 50CC618BC486;
	Fri,  4 Dec 2026 18:04:51 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6D68B3003EA7;
	Fri,  4 Dec 2026 18:04:49 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Kevin Liu <kevin.liu@openai.com>,
	Chris Mason <mason@kernel.org>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH 6.1.y 13/24] KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield
Date: Fri,  4 Dec 2026 19:04:12 +0100
Message-ID: <20261204180423.2168641-14-pbonzini@redhat.com>
In-Reply-To: <20261204180423.2168641-1-pbonzini@redhat.com>
References: <20261204180423.2168641-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit 27e2443f180a769a6e58a8f3821cacd01325bfc4 ]

Immediately flush TLBs if a flush is pending after unmapping a GFN range,
*before* returning to the caller, if the overall unmap operation may block,
i.e. if a *future* call to kvm_unmap_gfn_range() may yield and drop
mmu_lock.  Because kvm_unmap_gfn_range() starts with "flush = false", KVM
incorrectly loses track of the pending flush if an overall unmap operation
straddles multiple memslots.  KVM will still service the TLB flush before
the *caller* completes, but KVM relies on its mappings being completely
unreachable prior to dropping mmu_lock.

E.g. if a MMU notifier invalidation event runs after mmu_lock is dropped,
but before TLBs are flushed, then the MMU notifier task can observe the
missing PTE and return without issuing its own TLB flush, resulting in a
use-after-free (if the to-be-invalidated page was freed or moved).

Hack a fix into x86, but leave a TODO behind to undo the hack, or at least
make it less awful.  By dumb luck, x86 is the only arch that conditionally
yields *and* utilizes the common TLB flushing mechanism.

Fixes: e1eed5847b09 ("KVM: x86/mmu: Allow yielding during MMU notifier unmap/zap, if possible")
Cc: stable@vger.kernel.org
Reported-by: Kevin Liu <kevin.liu@openai.com>
Reported-by: Chris Mason <mason@kernel.org>
Cc: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119172647.64295-5-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/mmu/mmu.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index d6c83b7611d6..0ece6fe15fd3 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1555,6 +1555,21 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	if (range->slot->id == APIC_ACCESS_PAGE_PRIVATE_MEMSLOT)
 		kvm_make_all_cpus_request(kvm, KVM_REQ_APIC_PAGE_RELOAD);
 
+	/*
+	 * Immediately flush TLBs if a *future* invocation of the current unmap
+	 * operation may block, in which case the pending flush will be dropped
+	 * due to starting with "flush = false" above.
+	 *
+	 * TODO: Plumb @flush around common KVM so that pending flushes can be
+	 *       processed if and only if KVM actually yields, and so that this
+	 *       code doesn't rely on may_block being constant for the entirety
+	 *       of an unmap operation.
+	 */
+	if (flush && range->may_block) {
+		kvm_flush_remote_tlbs(kvm);
+		return false;
+	}
+
 	return flush;
 }
 
-- 
2.56.1


