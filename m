Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407502;
	b=Q2wz4l4GkTAqXQe8mVV6/7AX4ZzchUj1lAsn1aKCIcd9JFwlaFlF6eh6P7sriIjYLlGr
	 8WEocmaEDLXVyg0iXhTlSByPGBITYkh4npVtnSfA+UGzwxrCEjpgOM8TnRxs46HWfNr4H
	 Rq1fzRffmq7gpYkCC8VFmR5bq3zfqr8WouOxoOUMNnGqSi7qW3xa2SygrW4P3mSTHcgg9
	 IAdqcuGWVWwyAWhpKXBtp2HxIv4nAYwuWlwD1MgRfgaefY/XlEjgxS47h/QYa3zqUccwB
	 0Stp30IoGTWyOTadbp0UZqNy5EE+03KFNCvVHmH8TldPDhOszyYJn6UTUfBGghkPaKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407502;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=jLuMqCfHnO17kHF2LI9w42934RSNvACj62FHkBjcpYQ=;
	b=Il73aNBfvoLgBJ75NwnHTwe0fODzxRbg6YgEZ44KGfB6BfoaIjvUl1oClmVr127G6xEe
	 fif5xQNtKGgUaCBc1LpTSCNrssGrwWbbWy0ZUnOyzfHvdXdYNlMv9ulbufKVIJlkDDA9v
	 3K3fvrWJRXwGdvXNRJuZGZIEGrNA0FsYRoc+W99TrnnWSz9Bu7ve5+c26jtp2Rv6NOxM4
	 WpQJwYSv4G3c8aviufDwuX977f844jzX55iDnvPU9dbC8x5gyAtGh1sUnuQBn0udrWcmA
	 Aki3SepfbHWhkJUlFmMoCBUQ+jXvlmlaLqFO99g2batVpMwCD36xk56gTbCFkWXxFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O8eEuzsb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842A76073108
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842A76073108
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O8eEuzsb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407501;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jLuMqCfHnO17kHF2LI9w42934RSNvACj62FHkBjcpYQ=;
	b=O8eEuzsb/TwtyOSXFi3Wiofisw1iGvoqjp/cOUfkMc6ADwwLzsuhygTk64dFJXunA+syRa
	y5Uab5ZJzCHBmzCUv5oSLGtpiwvYKKWNanSnboyGbUnmPU88u4T34BQ6TcAMDqclOjI7VI
	JEKyXeVeDbBHnCuuMGIsHyKjGQRA9jc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-561-MqBoRgySPq-zzD4uDfBXnA-1; Fri,
 4 Dec 2026 18:04:58 +0000
X-MC-Unique: MqBoRgySPq-zzD4uDfBXnA-1
X-Mimecast-MFC-AGG-ID: MqBoRgySPq-zzD4uDfBXnA_1796407496
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 77ADF18B625F;
	Fri,  4 Dec 2026 18:04:56 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 360B73003EA7;
	Fri,  4 Dec 2026 18:04:55 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH 6.1.y 16/24] KVM: WARN if there are dangling MMU invalidations at VM destruction
Date: Fri,  4 Dec 2026 19:04:15 +0100
Message-ID: <20261204180423.2168641-17-pbonzini@redhat.com>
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
Link: https://patch.msgid.link/20231027182217.3615211-5-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 9760348f60ea..7ffe1900ffaf 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -1312,9 +1312,16 @@ static void kvm_destroy_vm(struct kvm *kvm)
 	 * No threads can be waiting in install_new_memslots as the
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


