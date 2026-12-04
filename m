Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407380;
	b=FiaUN7Ss7FESfQAE8NqAmetVNG/8mSsMM4NoI3SD+A+4TeP7xCLFSsWbXuY8r9o+9gjP
	 TwXMjeE9khcWI+0BjhXqr3SMckjGMV8AEltE44AHuyJpqMcLcMjSMr6GnHG5aFVnxhFLC
	 GV+RZZcLpaVWvSYUaRxa/ibdVaQqvLYPOmk8+GwVoA2bDdFP+ZXk6esK+HtaPJ/CH0P16
	 Nhko5zZag62cs7Nh71Uu4vBwvBVhLu7P2rqXEUHNbVt9meEqrbTc8vcvL2kuHrl92wkwI
	 JDSEjl8WGUnmuzbhq+VVQiJuhNqQ9dMl6XhDEH1HDmhHZEWhSqOeAFVj8//2+lZXI1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407380;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=R4yaQ37RcV+06T0cvqyQTsy0c75sj8kxLatQWBtCOtU=;
	b=CRqC6zRvKWucXPOk+ukag3OA7byRqmWUrtU3pvgT6G/Q6g54NCX6fxEo3+UftIG/zAkM
	 hmI/pp1ortZ1LN5DqWKIsMA4BqJ2rzGE92BloHlSnB+FOZlCc2EQhiBD/DQb9p1W2lx3C
	 ibGJq2aAz14pzUwmtpmmamWnL58zb/6OCod//Hr8Ojyqj+fTKg93iEZHUrOhrbvF6PA2y
	 IQaazrzmfQuPAKdpJIcaKsXcOGNBU/Wg+WDNdiXwUwNDjFllhxvPU9/4AgUz7HAKITLCA
	 tNUlKF1WkDHJbnXf4KphOIARSe2rURQ2f1BxJvydORzPjUUxFEfnBjYQCR7HqjukrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VziE0olO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B09A606A6A7
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B09A606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VziE0olO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407379;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R4yaQ37RcV+06T0cvqyQTsy0c75sj8kxLatQWBtCOtU=;
	b=VziE0olOw6YPV6/DJqMCO8X4jSlO+LiG0zcoD7hOZu0JEtEZ/ynYGSpqaEFTBmp1XCY0jR
	0vAiK8CrI2nkG3O5t+DMWxvLBFoT0gmrFi5L0vEeIoddOrFXwlB/M3JsDHceLM3dpWK7QO
	syC1LC571c8PBMxBnCH7lIHNHy8VkOk=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-146-Kfl61tvLNouslvmYtnlsTA-1; Fri,
 4 Dec 2026 18:02:54 +0000
X-MC-Unique: Kfl61tvLNouslvmYtnlsTA-1
X-Mimecast-MFC-AGG-ID: Kfl61tvLNouslvmYtnlsTA_1796407373
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E58F5193A3E8;
	Fri,  4 Dec 2026 18:02:52 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D5E04BB9;
	Fri,  4 Dec 2026 18:02:51 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>
Subject: [PATCH 6.12.y 03/17] KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
Date: Fri,  4 Dec 2026 19:02:31 +0100
Message-ID: <20261204180245.2166967-4-pbonzini@redhat.com>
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
index 0c2bbb9bd301..bf72fd678175 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1591,10 +1591,9 @@ static bool __rmap_add(struct kvm *kvm,
 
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


