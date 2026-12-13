Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156280;
	b=MjSWiiwZD6qzJ86LNkJQQEAWzbZByt6/Tp507UisZMtwU9gQrcfY1CD6aXxI1k3Qb7+9
	 S8ka8XBBlFXJv3kXJVGLhwW9ADlkZmYcCvxoXjZxT0j/KuV4Z9IYaSpZdVn9uqyfVZddq
	 4kjXD+9/BiE3xeA4vlmdlb6cOcnr/s1HgH+4CEvybpr1VotG2XQ50XnAEdY1Ok6Hy8XP7
	 zPEAT3+/QIw+VropsONN3Tj34JK1Ge2XP2MeLOmE3i0fr3gsJO6U5rUAq780iQNTEySju
	 ux6Ey6w8VWNJFQmMUYqV2o9h1vHhC/MQKvbtetEBV91FzFrH0mqF0VWdfB+my1YEQfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156280;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RntB3NryAVXd8qbKp+kFC4HBtdVe7BL0T5pryn0VUvw=;
	b=V0J9iwSLfI6uOGoFLavGm3Q4RRzERt5k2Adl1xrFVwPZ+MoSNHlJZMRT9gD8oKjrDgqC
	 KkOYGYNHWsecFhdXR1H2pTv9q4cK7f0BNEBZxVto2WN3FAmz2xqvwvsuDl03gUT05znCS
	 lIXnEcLLmJAhavU7s690N3UbyAcz8/FFDA3K47h/WKim+YxHQstfIfvdLgrTMr93S2OEC
	 BSAPjjd0UgYP9kGMV43xKJkJFSpjLuA0SWnEHXJ8cdKaY6lxrFemM3MaKwh/bZMkZVWP2
	 KD+BaiDs8rMLUfd9lyutSU5l3qho9TwgqAqaVGuqQyVR9zx+ri6EmXXAqzGubVfdJ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mTdH8AMV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A77C60A260C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A77C60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mTdH8AMV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C465B1476;
	Sun, 13 Dec 2026 02:04:36 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DAC893F959;
	Sun, 13 Dec 2026 02:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797156279; bh=9mdVNpseBXdZAv1wPOUYmpdj0usU8CjczN33G+0IO2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mTdH8AMVXMgQxk1jiQVoD95wmsxpxWwKz+8M5bK++ONHuSYFBNmIp4z5KFJtiaAx1
	 XOWV/9MjjkM77hftyIwRQOfNydkHkaobxKzW+/25tEuHg4TczrpwnwYKwYAOJQIFQz
	 NNXtRLDyHSmXMP35MGtoyrRfSlQ7rqHnSqQ3w9bA=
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
Subject: [PATCH v3 2/3] KVM: arm64: gic-v5: Leave WFI on an IRS reload request
Date: Sun, 13 Dec 2026 10:00:42 +0000
Message-Id: <20261213100043.741587-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261213100043.741587-1-justin.he@arm.com>
References: <20261213100043.741587-1-justin.he@arm.com>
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

A vCPU entering WFI with the IRS disabled does not request a doorbell.
Enabling the IRS on another vCPU wakes the thread, but the block loop
can put it back to sleep with the reload request still pending.

Let a vCPU in WFI leave the block loop on KVM_REQ_RELOAD_GICv5. Test
the request here and leave it for check_vcpu_requests() to consume.

Fixes: 0829416d816e ("KVM: arm64: gic-v5: Set IRICHPPIDIS based on IRS enable state")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/arm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..6b5587330ae7 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -966,6 +966,10 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu *v)
 {
 	bool irq_lines = *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF | HCR_EL2_VSE);
 
+	/* Leave WFI to reload the vPE after an IRS enable change. */
+	if (vcpu_get_flag(v, IN_WFI) && kvm_test_request(KVM_REQ_RELOAD_GICv5, v))
+		return vcpu_can_run(v);
+
 	irq_lines |= (!irqchip_in_kernel(v->kvm) &&
 		      (kvm_timer_should_notify_user(v) ||
 		       kvm_pmu_should_notify_user(v)));
-- 
2.34.1

