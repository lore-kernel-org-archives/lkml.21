Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407279;
	b=iP0VqYcoKEGgz6xZ6oMwjgrgzOpLlFkHkmFX3W7QS4y+yV9KunugNbbpAP4W/CLZFg6B
	 tkmmVpSoslpsNeE72YtaDTy2u0n/tJ7ojTapcAm4GDnsVM5ySD1XwdqcuGIolD9wrwUln
	 O1wIpslN2czI1qCMEb0aDa4+9YPMWGVDxVLQcdE/1V9w/Vb1FRffaD1nXqV2eCFO/7umh
	 z2eQ12S0fZ4AADp1Wsews4HKb7Eg8WzQssBM/1cHcP+BnbsjL4t3RL5DiT3h2FOUiP9JB
	 E8h7jUO3n/WygeeEezAbDGT11N5e1tkB/KQANiUXuTfaGI5ARiX79KHB1jj1GGnPOZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407279;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=WfUA+nEQ1QXRMK4bAvYwWBuVW/Vbd65OumTDbgOYb5E=;
	b=FE1Vl2tD0ow01gtItR+KZijeC9rYl+wHUqjp3SGsoTNZuP6HNzpCRsRYFp2hlagMlYrv
	 FW1rMYEbqaPKjkw8PJuGW4Ts0CaTUaMDFbINBmvdhPgroe5Fy82ZxDK4zl2PlYzh5cZma
	 zFno0kKw0hbd/rHqtz0NUcWhZtJmg1t+VzSLYGODflVNAiLlG/LrN3MD+dkg3f72gx/v5
	 TqyWB7aHipZjtW4e+R6TupCfNhufRhwvOsH7w2KYZa0baujhZdgKh1Z64ojzHnKRvIsjZ
	 CNVqLYV10A9uGW71Miwz3NTjDojAJoaLHCY8R+fC5ShTNbDGWC0YvVW+96bh4oOW2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XBTSFEBL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F60606A68E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F60606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XBTSFEBL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WfUA+nEQ1QXRMK4bAvYwWBuVW/Vbd65OumTDbgOYb5E=;
	b=XBTSFEBLJpF2SXmuYKjFDI8gMRadNCb9UQu57EpprR4b0IiviuLPXdqtjpwJlIV0Hm+tlC
	/HlUa8pqzr4XxcxI38MRIWE1drRDHV7fQuzS+bUA0RKPVG6ulaR4+5ZpW8lfC1+ud03B4v
	pZDbds6H/gKHSeV9h0cTTNmJmQiwMwg=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-84-aMBR12j2MMihvvX-fpWKnw-1; Fri,
 4 Dec 2026 18:01:12 +0000
X-MC-Unique: aMBR12j2MMihvvX-fpWKnw-1
X-Mimecast-MFC-AGG-ID: aMBR12j2MMihvvX-fpWKnw_1796407269
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 02F7218C9F29;
	Fri,  4 Dec 2026 18:01:07 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E86301955E80;
	Fri,  4 Dec 2026 18:01:05 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>
Subject: [PATCH 6.18.y 03/17] KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
Date: Fri,  4 Dec 2026 19:00:45 +0100
Message-ID: <20261204180059.2165490-4-pbonzini@redhat.com>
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

[ Upstream commit 4e29a0c758a9ef3668f7e52305a6727796ff516b ]

When recycling all rmaps, propagate the result of kvm_zap_all_rmap_sptes()
out of __rmap_add() instead of unconditionally returning "true", to make it
more obvious why a TLB flush is required.  Barring a KVM bug elsewhere that
corrupts the rmaps (mmu_lock is held for write), it's impossible for
kvm_zap_all_rmap_sptes() to return "false".  And if rmaps are corrupted,
KVM has far bigger problems then potentially leaving behind stale TLB
entries.

Assuming there are no egregious, fatals bug elsewhere in KVM, no functional
change intended.

Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261113155010.442816-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/mmu/mmu.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 66bec9ee99f6..8c9285779eac 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1688,10 +1688,9 @@ static bool __rmap_add(struct kvm *kvm,
 
 	if (rmap_count > kvm->stat.max_mmu_rmap_size)
 		kvm->stat.max_mmu_rmap_size = rmap_count;
-	if (rmap_count > RMAP_RECYCLE_THRESHOLD) {
-		kvm_zap_all_rmap_sptes(kvm, rmap_head);
-		return true;
-	}
+	if (rmap_count > RMAP_RECYCLE_THRESHOLD)
+		return kvm_zap_all_rmap_sptes(kvm, rmap_head);
+
 	return false;
 }
 
-- 
2.56.1


