Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407277;
	b=Z5jW0tq/najhSwRGpRIZvBajAYoQTinWvk5I16g4CEaZC1E6YzI/d09sfkMAZiu50zxv
	 KJ/h5IwPvHvEdB6/SzdDZ5ka/9lyE9iyIaPjRf/Inx34fIzlg4TGbtmZDv3K9m0FxdWaF
	 sbt1HI1zcAUOMG1F93h/IyrmvhhoZXcYRnBpb42pwbRq4srJt7Z7PPZoa6Z6+L9AYlIjU
	 HB09gbHE9XQmQ+zfAXyc/Ihd8Xxz6eLVbgw8j1IVAF2LZDkBPUWwcyRr6fBUVtXhRiIIi
	 zBWW7P3h/EcSMrDNYhMe1pYvi7snJJXhstG58Wc0eeCfParT+BQRm4zMFwxVah/paxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407277;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=qNX09iEmGpXJgZHCfki1EPmnHw3wluvk2FFubvzjGyw=;
	b=e4VgxZT3XEjURHQyU3yhaZ6XPci4WOxza2tbt6UI0Pxz6O10hIB8Es2Y4LtA4KO6qjgF
	 Jc+RkIZcniGHgSpkycAc6mcJ73/ErlFQSZDKp1pXpM8OvcdVfvgBPBPrmIhNuyf6PCSVn
	 ZgH3fUJXeFqHQQxc/whO1f6xjNKEN/UQx8NXSSPMYcICtQ2ajzo2J4/c9f1rWyf1LLNmZ
	 LVWD3DihfO3R4YVZo3eG4+fseU2cI2Nez2u+jWCR3bCmNQ7VKjM0QnVCjHfjXbDveJRNr
	 HdxMtS/APIsrD5NB99WVfDFLBZFujOkv8tpHURTT2E7VKbV6NUmBAze17Rj3SGjB1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="WJCL/UWM";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD45606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD45606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WJCL/UWM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qNX09iEmGpXJgZHCfki1EPmnHw3wluvk2FFubvzjGyw=;
	b=WJCL/UWMerxabcQhF+ETLmS+TWJlIwktebOfsD6bLkMweREmamjb0KJGuYYPbhK2S+Fomx
	sZm345kbJDrAjXc692g3itVKILI9+CNZl9PvUE+XbHm3xP79JCsiZHkunvyc63BVZgS7fB
	lP3zEtb7zCEc4NgJ9JcmWr1eAPuLUYA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-66-DM-7IOdfOvyWcs2folk7Cw-1; Fri,
 4 Dec 2026 18:01:11 +0000
X-MC-Unique: DM-7IOdfOvyWcs2folk7Cw-1
X-Mimecast-MFC-AGG-ID: DM-7IOdfOvyWcs2folk7Cw_1796407269
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7821318BE35F;
	Fri,  4 Dec 2026 18:01:03 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 60E0D1955E83;
	Fri,  4 Dec 2026 18:01:02 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>
Subject: [PATCH 6.18.y 01/17] KVM: x86: Grab lapic_timer in a local variable to cleanup periodic code
Date: Fri,  4 Dec 2026 19:00:43 +0100
Message-ID: <20261204180059.2165490-2-pbonzini@redhat.com>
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

[ Upstream commit a091fe60c2d3943b058132a64682a509d55bd325 ]

Stash apic->lapic_timer in a local "ktimer" variable in
advance_periodic_target_expiration() to eliminate a few unaligned wraps,
and to make the code easier to read overall.

No functional change intended.

Link: https://patch.msgid.link/20251113205114.1647493-5-seanjc@google.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/lapic.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index e6e747507fd3..70b493dc5582 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -2207,6 +2207,7 @@ static bool set_target_expiration(struct kvm_lapic *apic, u32 count_reg)
 
 static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 {
+	struct kvm_timer *ktimer = &apic->lapic_timer;
 	ktime_t now = ktime_get();
 	u64 tscl = rdtsc();
 	ktime_t delta;
@@ -2218,9 +2219,8 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 	 * over time as differences in the periods accumulate, e.g. due to
 	 * differences in the underlying clocks or numerical approximation errors.
 	 */
-	apic->lapic_timer.target_expiration =
-		ktime_add_ns(apic->lapic_timer.target_expiration,
-				apic->lapic_timer.period);
+	ktimer->target_expiration = ktime_add_ns(ktimer->target_expiration,
+						 ktimer->period);
 
 	/*
 	 * If the new expiration is in the past, e.g. because userspace stopped
@@ -2231,17 +2231,17 @@ static void advance_periodic_target_expiration(struct kvm_lapic *apic)
 	 * past will do nothing more than waste host cycles, and can even lead
 	 * to a hard lockup in extreme cases.
 	 */
-	if (ktime_before(apic->lapic_timer.target_expiration, now))
-		apic->lapic_timer.target_expiration = now;
+	if (ktime_before(ktimer->target_expiration, now))
+		ktimer->target_expiration = now;
 
 	/*
 	 * Note, ensuring the expiration isn't in the past also prevents delta
 	 * from going negative, which could cause the TSC deadline to become
 	 * excessively large due to it an unsigned value.
 	 */
-	delta = ktime_sub(apic->lapic_timer.target_expiration, now);
-	apic->lapic_timer.tscdeadline = kvm_read_l1_tsc(apic->vcpu, tscl) +
-		nsec_to_cycles(apic->vcpu, delta);
+	delta = ktime_sub(ktimer->target_expiration, now);
+	ktimer->tscdeadline = kvm_read_l1_tsc(apic->vcpu, tscl) +
+			      nsec_to_cycles(apic->vcpu, delta);
 }
 
 static void start_sw_period(struct kvm_lapic *apic)
-- 
2.56.1


