Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036194;
	b=0HURZfCxGVEwt5uAOCdAhXfNmGf5U/UyyK6dNi5cis7mmfXVi7gaTr3n6dHxlmxh8DIN
	 3syXydf0eMQo7ggCIVZKyNCGB1vGk4n/rdJr/kKY2+SYTOO3WLL/BzTllY1joFJyz9Boz
	 Raw0utqw56dZvBY5aRtzMgZptGAMMNdS55mwR8qvjCOHnG8XfSuadsmrXVN52AtSXiPMh
	 tovsDmpuRuTv6K0JN49VH1/4LXY/bzuZ96458ZJ2ZLwkqRwE1LSCGOMgbsCvJC+j5oPvI
	 gjGVAaHhyc0ksL5t/fXCky3Fz672Go9jwoM+v1UjVUO0PBaCZ+OPm/8/JUueIUQ8g9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036194;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fEHu3EFj+2vleo5GHy9pTj1R9ogVw6A9hEBZvSenS6Q=;
	b=ZwTmt3TVi+rNytJhu/a/AmtfdjnvCm+Y/SRRYSHQAgaw8gy8jBFX4pLxl6fhsOlxCF1S
	 NhQ2a4jM0c9e6UEJiIykAvgAJmUS2q8Hg3sFLduwirjidKw2QWu2xlRi7t0RBmAZg2Ipl
	 FnoABjeCvxHO4fjNf6724f2Ni29mqiAmfdYrUE9uY9J0tBNBiFdpo1Z45cWEupAVQD6KB
	 r/mWnz0239F8tm8kJlzJbQu32hvVYW8BmrlYBx19bSMSuXh6YC0c+TKOnfwEPS8B2CaPO
	 uQn9iDqaLOaM5EuQ20kn+8Gm+Mn5GfSn4xVLQSBy/vn+YfYN652zbi/nicD4co8/Cfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eTCKkt6+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A9CE606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9CE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eTCKkt6+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F379315A1;
	Fri, 11 Dec 2026 16:43:10 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id F14AB3F86F;
	Fri, 11 Dec 2026 16:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797036193; bh=7Y5lTbgOsdGINdTEHwjNROdpg9HD7x62DJfA2bNpku0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eTCKkt6++BdsV8rpZaGoqhyKOutCJMde0DJ2si92lT849iROAW+robpLYDqk0J6Fb
	 6wRMM0y1mDw2lMM8uKv0QoeXD0hZlUGb+dWDEFfTbkd3TJiegS3/GO1fOtk9d1QGsG
	 AkpKz6WET8m0uRQYbdp+nrBOuYoY6CPuxnNpco88=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 1/2] KVM: arm64: Give the host timer interrupts a separate lockdep class
Date: Sat, 12 Dec 2026 00:42:49 +0000
Message-Id: <20261212004250.1405546-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212004250.1405546-1-justin.he@arm.com>
References: <20261212004250.1405546-1-justin.he@arm.com>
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

For a GICv5 guest, kvm_timer_vcpu_put() takes the host timer IRQ's
descriptor lock under the runqueue lock. The descriptor shares a lockdep
class with device IRQs. An affinity change on a bnxt IRQ can queue
notifier work under its descriptor lock, closing this cycle in lockdep:

  rq->__lock -> desc->lock -> pool->lock -> p->pi_lock -> rq->__lock

The timer PPIs have fixed affinity and no IRQ thread to wake. Give them
their own lockdep class in kvm_irq_init().

Fixes: 9491c63b6cd7 ("KVM: arm64: gic-v5: Enlighten arch timer for GICv5")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/arch_timer.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba499aa5..6cd1f23f7017 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1364,6 +1364,8 @@ static void kvm_irq_fixup_flags(unsigned int virq, u32 *flags)
 
 static int kvm_irq_init(struct arch_timer_kvm_info *info)
 {
+	static struct lock_class_key kvm_timer_irq_lock_class;
+	static struct lock_class_key kvm_timer_irq_request_class;
 	struct irq_domain *domain = NULL;
 
 	if (info->virtual_irq <= 0) {
@@ -1374,6 +1376,8 @@ static int kvm_irq_init(struct arch_timer_kvm_info *info)
 
 	host_vtimer_irq = info->virtual_irq;
 	kvm_irq_fixup_flags(host_vtimer_irq, &host_vtimer_irq_flags);
+	irq_set_lockdep_class(host_vtimer_irq, &kvm_timer_irq_lock_class,
+			      &kvm_timer_irq_request_class);
 
 	if (kvm_vgic_global_state.no_hw_deactivation ||
 	    kvm_vgic_global_state.type == VGIC_V5) {
@@ -1401,6 +1405,8 @@ static int kvm_irq_init(struct arch_timer_kvm_info *info)
 	if (info->physical_irq > 0) {
 		host_ptimer_irq = info->physical_irq;
 		kvm_irq_fixup_flags(host_ptimer_irq, &host_ptimer_irq_flags);
+		irq_set_lockdep_class(host_ptimer_irq, &kvm_timer_irq_lock_class,
+				      &kvm_timer_irq_request_class);
 
 		if (domain)
 			WARN_ON(irq_domain_push_irq(domain, host_ptimer_irq,
-- 
2.34.1

