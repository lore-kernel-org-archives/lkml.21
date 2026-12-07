Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633700;
	b=kWDMTEeDYJROw78e/MTqqKKk01g98qib5/y90Jepwv/u2DCZZwGimBTp/+3D43eS6MKd
	 td6Wj4C7gflBtyXqKpAdJZCIXciIOVXCBvYvDWhfpK8CrWj2pzIGIOCrSCuypXaSoXcf9
	 GV4A+63HR55/3oB3aitheJu/dX0VgG8tmJD8Qqcj/LbE7d5cHbZ/k65+FZNnbLyCG3ALP
	 j8L1RF90XolWpVapsdJ26NN3ZXNefJqts0bccT7ebDqMd8DnbvCllGPIMoqUDqi74lK1F
	 BJrPWCovB5+pYm+PUu9QlLX0etG5jd1L5Vbp6dlartSQH137fYYe8cRHmdYn81qgwfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633700;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jSYbX2125q6Xd9A/UjSDmw8cTqqeK2ZqpfcyVkRFscc=;
	b=a3JN6nKhhhiawbBbThpjWnYuDVz5SYMTFSoJbCWWSNRyMGiQLn6Gtf4agfZOK6epSvlq
	 mBRTFbipqejJAb9RhCJv18PxSVKBV8y91k1QtDI49OknFrdRHE7H1alyQX+sQ18a9Ayta
	 qQkxJ/FrZ9w9y9gAPMvB321XRfQMTfhD0XexvN9njTqVjPCrHXJMCiAMYZtMHvZiZX9Lm
	 rtsV9srt1iFdw9Vj0g7SKV2/3BUOT5focJeR832lP61DbVIsk+XguDrxgjBQPPhz5BGtn
	 8MndIWrBiUrBS+f863EcQC+zbArhC+D7VFKXjKIZE57pBXrS5mXx+rer4IEx/UE5/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+wvo5ee;
	arc=none smtp.remote-ip=91.218.175.100
Received: from mta0.migadu.com (out-100.mta0.migadu.com [91.218.175.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F159606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F159606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+wvo5ee
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gpzRMJdhrVErBOAnykpIMVEqHIuIgG9Imr5ZaCo+SPw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633697; v=1; x=1797238497;
 b=L+wvo5eet/91KytoFd1SKDkjJ5VlmzeAgq7ljvhKusyk1AmUjXmKCd9YItWnL+P2x/tjNDKA
 U93jE3BIi899iS+HlFsBa0XMXrawMFSGRuwMiqqskVKKmWwBjDjK4OEepxSe3Iz0WVQyVuPO3QT
 tjl0pWiDk6IlC6aZr8oes0JI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ff9e6fe5099c9884;
	Mon, 07 Dec 2026 08:54:56 +0000
X-Mizu-Trace-ID: ff9e6fe5099c9884
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] KVM: arm64: Honour KVM_VM_TYPE_ARM_IPA_SIZE under pKVM
Date: Mon,  7 Dec 2026 08:54:53 +0000
Message-ID: <20261207085456.3756860-1-fuad.tabba@linux.dev>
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

Changes since v2 [1]:
  - Dropped the patch aligning the PGD of EL2's selftest VM. (Vincent)
  - Added patch 2, which removes map_donated_memory_noclear(). (Vincent)
  - guest_s2_zalloc_pages_exact() returns NULL on a failed allocation,
    rather than WARN. (Vincent)
  - Marked EL2's copy of the IPA limit __ro_after_init. (Vincent)
  - Rebased on 7.4-rc3.
  - Collected a tag from Vincent. (thanks!)

pKVM ignores KVM_VM_TYPE_ARM_IPA_SIZE and gives every VM the host's IPA
limit, so the vgic_init selftest fails on any pKVM host whose limit
exceeds 40 bits.

With patch 3, a VM gets the IPA size its VMM requested, or the default
40 bits if the VMM didn't request one. An out-of-range size is
rejected, and so is the default on a host whose limit is below 40 bits,
as they are without pKVM. kvmtool and QEMU request a size that covers
their memory map, and crosvm requests the host limit, so their guests'
memory and devices stay in range.

Patch 1 rejects a PGD donation that isn't aligned to its size, which
crashes EL2 today. Patch 3 lets the host choose the PGD's size and
relies on that check.

Tested on QEMU, with a 64K/PA_BITS_48 pKVM host on a 52-bit part, where
the IPA limit is 52 bits and EL2 sizes a guest's stage 2 at 48. Without
patch 3, KVM_RUN fails on a 52-bit VM's first access to a memslot above
2^48. With patch 3 the access succeeds.

On an M4, a protected kvmtool guest boots with the 32 bits it requests.

Based on Linux 7.4-rc3 (aebb727447640).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261105075606.367005-1-fuad.tabba@linux.dev/

Fuad Tabba (2):
  KVM: arm64: Remove map_donated_memory_noclear()
  KVM: arm64: Honour the requested IPA size under pKVM

Quentin Perret (1):
  KVM: arm64: Check PGD alignment when creating a pVM

 arch/arm64/include/asm/kvm_hyp.h      |  1 +
 arch/arm64/kvm/arm.c                  |  1 +
 arch/arm64/kvm/hyp/nvhe/mem_protect.c |  3 ++
 arch/arm64/kvm/hyp/nvhe/pkvm.c        | 51 ++++++++++++++-------------
 arch/arm64/kvm/mmu.c                  |  4 +--
 5 files changed, 32 insertions(+), 28 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

