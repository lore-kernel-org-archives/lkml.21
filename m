Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036190;
	b=3QPfB7ik+hR1fBd1XDHCciiN1R3gtcRBy7RlFct5qSj1vP+oHhbf8K5YLK4ndwnczP5P
	 qbb5DcaXrKT+go/Hbi/K8PSrh9FfFcOLX+dgOBhyeSrsHWI+VlNiimVE/dhewZeCPyLAR
	 +ofw4T18y1XfB8BZsl/nGwBeW8wj/kjzP8QVE6cD8TjqhhdYgLk2m+899qSqzEp9CrfuH
	 T9tI3YD4h0rORRja4qTKuEWZoYMK+CDRhmQkMr9Y4geWqauajHzoBUnebOb/9cmfr0pyo
	 a104k+JPTQNvCi58l+uHQ8hKTadmygDucsnPV/5wnsw7LucdiVeGCaDSerKIpXEkIWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036190;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yayUl7dLGynyzDwLr7C++oUu3s/+PwvRtTk+Qk6dtbI=;
	b=rqokpAl03TBokUiAtsMKc1a/C2Gh7wuyfr6egVMmwHjfVtGwrNF/T/Fu/cD45FFDEKvJ
	 VIvwD+zLIg0H6mjoIN7GNp3tuUpiOp7RhmVmZThpE2pZn4Tne2eflkNRAMFvzf4+umR3p
	 SvYCm/AuExGtqhkWdit19Er8Of+R+k9H0afQA7w0VA9KvaKvqp5FNIX+TN97ffsBGZ51d
	 m2we/2pNrDFxUp06pgGdPDD1FdXDtlOFARNMxOW/8Hqp1JlNovYCqbaqtkAi1WxNNW3uA
	 wJbR1hhU4P/1WcLx9xY9anHmNKxYu55jpuSj2c55ulhDnArc0vqOmW7BelRg+nEV3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDfa+8OR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 548EC606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDfa+8OR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A9B8A1476;
	Fri, 11 Dec 2026 16:43:05 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9AB203F86F;
	Fri, 11 Dec 2026 16:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797036188; bh=rgnBmKIewv0ObbQ0gd+1NhA9b6VEcf+YK7WeZp8MRvQ=;
	h=From:To:Cc:Subject:Date:From;
	b=tDfa+8ORlFvCMB842hbVlbtXI6FZluL7MIvIje6wBfl1TFHjukh3uWUUj2haxh6Ov
	 sYF6TQdzhYd1QdR95ggktGOavMklLPgODfTcqCLQRYNrBbpOv0P2/gNRzdLCJ5uiTT
	 wdEY+Bpwufegv9z8WfaGR1wWVWRwyo6sF2eszW94=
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
Subject: [PATCH v2 0/2] KVM: arm64: gic-v5: Fix irq_desc locks taken under the runqueue lock
Date: Sat, 12 Dec 2026 00:42:48 +0000
Message-Id: <20261212004250.1405546-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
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

On GICv5, lockdep reports a false dependency between the host timer
IRQs and the runqueue lock. A separate issue can deadlock the host
when a vCPU migrates during WFI and its doorbell IRQ is threaded.
The timer fix applies from v7.1 and the doorbell fix from v7.4.

Tested on v7.4-rc5 with PROVE_LOCKING on the Arm GICv5 FVP (Base RevC
AEMvA 11.31.28, 8 CPUs, VHE). The vgic_v5 selftest and WFI migration
test passed on non-RT and PREEMPT_RT. The non-RT run used an affinity
notifier on the UART IRQ. The RT run also needed IRQF_NO_THREAD on
GICv5 IPIs.

Changes since v1:
- Move the timer lock class keys into kvm_irq_init().
- Skip the vPE load during WFI so sched-out leaves the doorbell alone
  (Sashiko).
- Rebase onto v7.4-rc6.

v1: https://lore.kernel.org/all/20261116071304.2037895-1-justin.he@arm.com/

Jia He (2):
  KVM: arm64: Give the host timer interrupts a separate lockdep class
  KVM: arm64: gic-v5: Don't make the vPE resident while in WFI

 arch/arm64/kvm/arch_timer.c   | 6 ++++++
 arch/arm64/kvm/vgic/vgic-v5.c | 9 ++-------
 2 files changed, 8 insertions(+), 7 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

