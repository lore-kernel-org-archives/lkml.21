Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719585;
	b=HDkQuYstZmr1nhybvKU09XIMrIWYimnsBY54YBNdt2UAe2j3VaKiWMa4TL/N5jhMpJY0
	 Q2hUtlvE7H/fWsw1/RVpBsiW4lBELDZWPBbnQc6UMye5hSod1nSS8joiRphOkmrbKO4nz
	 QoeJ9BBVPxYOzGnStPjBjsNUhur3sywhyvDXSYVIXN6xgKyu5ZIDjezuV0xt8DW7dXm78
	 shl2d85ujbd+6dYNOGuOfE9bVGGOMhPMBpIyObc8VAnFR5eF2+ZNYTu3goTlQ7ApzIFpX
	 lC+0BzfXbQBQbPM6tQ7yEE/UVRMxs7AF5tMrWsu40iVrZk2cs5HlLYoTtzIAQipFTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719585;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ezKcVJPJgxKTVnBuphpjFzt5CyO9PQC2BY3PXoLAUZg=;
	b=fXpzupuuPytDFx5e86Igi/Yzu4n5K5Jx4bs9k4H7TzTdtMzBTcLxHlr/i0ldh+AYqRrr
	 DQoHZNe5WXCNuAX9bB2u4Db/AswnFR1a5fM7r6iU55yr9jUVoVTaM9pjVHPus8++2n58T
	 StdciUdNDypRK1ei0EU1ZIcbI8PrBJNPJIVfSofcHOTEW1U+W64AtwKVx0nUFQVelQT4v
	 44uBHuh8eidKcjysvic7RrQWYcOYpduYLzQUhk5nocVoyNuVzb/synlabEom6rK5uWv/v
	 fksiUq9w5j6dVXgU6JO09cIX7un0gOgAx5C16ikiD8PHMEzW9owjtfOdH1+hg70SbaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JcNFqzcX;
	arc=none smtp.remote-ip=91.218.175.89
Received: from mta0.migadu.com (out-89.mta0.migadu.com [91.218.175.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08365606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08365606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JcNFqzcX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EJnlU54/mGcNDqTnW96hOz863RihLxfHoTROmhUCRyc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719583; v=1; x=1797324383;
 b=JcNFqzcX9Xjol/ravxc5sU60+aXMynl6g4oilmO98PgWPzB+V0FlmQphi8FnAf2AD6KAMazt
 7DWER2pZNO7zLBs7gWNpWHYwrqvtFyG0QIXZeCcAMvc7D6x+idyHiWRGTSEe56He+mozN1WtaU/
 BxhVK94+hC4OROBDRsgAWm0c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 98389048b1aec167;
	Tue, 08 Dec 2026 08:46:22 +0000
X-Mizu-Trace-ID: 98389048b1aec167
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] KVM: arm64: Fixes for a vCPU caught in a disallowed AArch32 mode
Date: Tue,  8 Dec 2026 08:46:14 +0000
Message-ID: <20261208084618.2006915-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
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

Hi folks,

Changes since v1 [1]:
  - Kill the VM if a guest enters AArch32 when it isn't allowed. (Marc)
  - New patches to kill a protected VM in that case as well.

If a guest enters AArch32 when it isn't allowed, KVM lets the VMM
initialize the vCPU again. With NV, that can free the VNCR page that
the virtual timer still reads. This series kills the VM instead.

The series kills a protected VM in that case as well, which KVM doesn't
do today. For that, the host tests the VM's ID_AA64PFR0_EL1 for AArch32
at EL0. This also kills a non-protected VM if its VMM removed AArch32
from the register and the guest runs AArch32 code at EL0 anyway. Let me
know if you'd rather keep that guest running.

Tested on QEMU. When a protected guest drops to AArch32 EL0, KVM_RUN
fails once with -EINVAL, and with -EIO from then on. Under KASAN with
NV, v1's reproducer gets -EIO from the second KVM_ARM_VCPU_INIT and
KASAN doesn't report anything, also with only the first patch applied.

Based on Linux 7.4-rc3 (aebb727447640).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261130144438.3176276-1-fuad.tabba@linux.dev/

Fuad Tabba (4):
  KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't
    allowed
  KVM: arm64: Remove AArch32 from the host's view of protected VMs
  KVM: arm64: Update the host's copy of a protected vCPU's mode on every
    exit
  KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is
    allowed

 Documentation/arch/arm64/asymmetric-32bit.rst |  4 ++--
 arch/arm64/kvm/arm.c                          |  8 +++-----
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            | 16 ++--------------
 arch/arm64/kvm/hyp/nvhe/switch.c              | 11 +++--------
 arch/arm64/kvm/sys_regs.c                     | 11 +++++++++++
 5 files changed, 21 insertions(+), 29 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

