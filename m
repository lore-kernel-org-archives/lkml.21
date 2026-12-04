Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407445;
	b=Va4onHD6c590TY7hx9DyHSqMcV6BIq61PiIAW8Uc1Dh6unzxjUNZmM1RvgIc47vs3yhd
	 cURNuMh5czBqD+rFozWTrHY6nEeMX3F58riEWNNzRvKBDpv27hqjta1+7pLBWxWW4j95Y
	 s/ug/m0+wJeu9DsZUK4jgtAiNkm4MG9VL/4JTSABNMQKkoPtroGAzZz3Lb62C38KcvDzf
	 oSOcHdxrH++TYMwXa7UKdMgyskET19jyx/9iUkjQHzfRgDG/4N+KI7kzIzQwRHTRYRxaJ
	 WNi1CRGeC/bXHnxrKTHPSHSTv1f9tODFwh2NiLliaRXImCKAKFNIrDINJWiAnZ1l/Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407445;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=x0o5ZTMgv9IRrJ3TsBP6ZGn1VXy2LNBCJkNcM9nFhSc=;
	b=bwzz/EuWd7MTFREyUUu2GnWy8ydNS5TIc6cdBiYYHG1TiWx7HjiLdFOktvS+oAbV5j4V
	 KKCelQY5V4gBtJCVJHMM5j1wRozmFgk6BgAuq0c6dGvbE5YyN1jBe/RnoALu0gYGEZNcl
	 AdCtxsOlJKasDNbQws83LTYZVukQ5my0Iiu7BrG8mL1Q6ZIWuTvtfmmfyejudKLQRyk96
	 O7Hyd0FPGlqh3i+q2JgZDTFzF2fSdXBZR5JRxKbtqqnz3gLUhuNCZ47Dl53fTCa5k0Tao
	 I10dVZxvZCC3RlCb3/sJkbAwaLnOGg/EabGGN0+5T4G+NJyWeHvvTI+5T3MkgR80+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dcdEZ3l0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBC6606D82D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBC6606D82D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dcdEZ3l0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407445;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x0o5ZTMgv9IRrJ3TsBP6ZGn1VXy2LNBCJkNcM9nFhSc=;
	b=dcdEZ3l03SRoCHukUNygY7h0Pin4VPQ5x1neMdjthgRyXw0GG3HrZ096rk3ONwqgyiDbf5
	+k++f4nNEKKZVSgZtrsKRrCnFFL6pJPWZamE+8APFihYWrr2t9o2jyIwcUhoKePqJivvVV
	Xa2hAnzMY0o5nKB96ZP6FClHtEVjmg4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-669-dnqM1K4pMU6WHAmIlQE4sw-1; Fri,
 4 Dec 2026 18:04:00 +0000
X-MC-Unique: dnqM1K4pMU6WHAmIlQE4sw-1
X-Mimecast-MFC-AGG-ID: dnqM1K4pMU6WHAmIlQE4sw_1796407439
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4A35418A9C79;
	Fri,  4 Dec 2026 18:03:59 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 07C7A18019CD;
	Fri,  4 Dec 2026 18:03:57 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH 6.6.y 10/17] KVM: WARN if there are dangling MMU invalidations at VM destruction
Date: Fri,  4 Dec 2026 19:03:30 +0100
Message-ID: <20261204180337.2168031-11-pbonzini@redhat.com>
In-Reply-To: <20261204180337.2168031-1-pbonzini@redhat.com>
References: <20261204180337.2168031-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit d497a0fab8b8457214fcc9b1a39530920ea7e95e ]

Add an assertion that there are no in-progress MMU invalidations when a
VM is being destroyed, with the exception of the scenario where KVM
unregisters its MMU notifier between an .invalidate_range_start() call and
the corresponding .invalidate_range_end().

KVM can't detect unpaired calls from the mmu_notifier due to the above
exception waiver, but the assertion can detect KVM bugs, e.g. such as the
bug that *almost* escaped initial guest_memfd development.

Link: https://lore.kernel.org/all/e397d30c-c6af-e68f-d18e-b4e3739c5389@linux.intel.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Reviewed-by: Paolo Bonzini <pbonzini@redhat.com>
Reviewed-by: Fuad Tabba <tabba@google.com>
Tested-by: Fuad Tabba <tabba@google.com>
Message-Id: <20231027182217.3615211-5-seanjc@google.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index f8f530859eca..c726e6469bf5 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1333,9 +1333,16 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * No threads can be waiting in kvm_swap_active_memslots() as the
 	 * last reference on KVM has been dropped, but freeing
 	 * memslots would deadlock without this manual intervention.
+	 *
+	 * If the count isn't unbalanced, i.e. KVM did NOT unregister its MMU
+	 * notifier between a start() and end(), then there shouldn't be any
+	 * in-progress invalidations.
 	 */
 	WARN_ON(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
-	kvm->mn_active_invalidate_count = 0;
+	if (kvm->mn_active_invalidate_count)
+		kvm->mn_active_invalidate_count = 0;
+	else
+		WARN_ON(kvm->mmu_invalidate_in_progress);
 #else
 	kvm_flush_shadow_all(kvm);
 #endif
-- 
2.56.1


