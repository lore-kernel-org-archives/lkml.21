Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845360;
	b=GmBbFrNItozbhx7O2+AEPC2t599LBpibf/WbX473ZllnxzU+vLyooLi55gZe66Piam6w
	 0QW7ziVuattzE/rsXqJakR/OJqJ3LbQDtvxNK74F3AlVMWVQ9K78Y4MNGqsSPPNQzVI9m
	 t0GOWBKUFiLEu3+xdfS3idVKrO042fSa9580WHAT+nwKrhN0XTfFqvsQY4dgNh5LKqmIG
	 M9+VOxom45fiHBjmqD1kB9CY6YKkjr7PiXtWd5SSydkQIAHhCpeoDNKRdZwlPPyotkEN0
	 ZKIvUGWWUB+QThK/rr8zPs6yth/zt5a2Pb1HKlbG0gWjsKtRS5Xkd7rhRXrINh8GIbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845360;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5EK6ZIOUrT/4et1l5f4a7msborRY8VOfUef9HvqbBNU=;
	b=HONjy6hK4/te6Xz0aZbPDI9rf7ROyZkkuRBqxMnQYzbgvYgEP7hHVASv8o67UtKLz8iA
	 8TaZQBEOCsAv8pnXiCDkDvekzzsUkNbbdIx455MV6IBg3CdINou7COT35ySZGn8ljPjuG
	 dg67VwLAWdQH/qVYAJKItTKnZb2XwcebJ3TrLj8bADaXLfSv0ZeeAFYF/3eeFP6bY0H3o
	 3MxZTxbyjx/+r1NopuoSQ1vbrnKr9Z2hACJeHJ+y+J0unGkdNzv7zGKT1/oBUyLgfxWHE
	 chOiVvKJeRJGdHLZ8n4pizzugjcMy/Gru5e3cfyTsvCbzI5bchavQuXZ4NYWkxuq4Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CB5606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09722152|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_social|0.0170896-0.000473912-0.982436;FP=8482560787569216571|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=fuhao@open-hieco.net;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kSeG-4N_1797845334;
Received: from higon..(mailfrom:fuhao@open-hieco.net fp:SMTPD_---.kSeG-4N_1797845334 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 17:29:10 +0800
From: Fu Hao <fuhao@open-hieco.net>
To: puwen@hygon.cn,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com
Cc: linux-kernel@vger.kernel.org,
	tingyin.duan@gmail.com,
	Fu Hao <fuhao@open-hieco.net>
Subject: [PATCH v6 0/3] Add support for Hygon family 18h models 4h-8h
Date: Mon, 21 Dec 2026 17:28:28 +0800
Message-Id: <cover.1797842595.git.fuhao@open-hieco.net>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

This patch series introduce support for the new-generation Hygon
processor models 0x4–0x8, addressing five key areas:

1. CPU Topology Updates
The new processor introduces a revised CPU topology hierarchy
compared to previous generations. This patch updates the kernel's
topology detection logic to correctly identify core/socket
relationships and cache sharing patterns.

2. L3 Performance Monitoring Updates
The L3 perf registers of model 6h differ from those of the
previous processor.
This patch will be submitted together with the DF PMU patch,
so as to decouple the Hygon uncore PMU driver from the AMD implementation.

3. Microcode loading
Add microcode loading support for Hygon processor.

4. Audio Controller Driver
Add initial support for the integrated HD-Audio controller.
This patch has been accepted and merged into mainline.

5. New SB IOAPIC information support
The southbridge IOAPIC of Hygon's new-generation processors is
located at 00:0b.0.
This patch has been accepted and merged into mainline.

v5->v6:
  - Rebase to 7.4-rc4.
  - Rework the logic for retrieving the LLC ID on Hygon CPUs.
  - Drop the patch concerning the Spectral Chicken comment.
  - The L3 PMU patch will be folded into the DF PMU patch when posting.

v4->v5:
  - Add HYPERVISOR check for patch x86/cpu/hygon.
  - Refine the commit messages for the third patch.
  - Use per-CPU MSR read for microcode revision retrieval.
 
v3->v4:
  - Rebase to 7.2-rc2.
  - Refine the commit messages and comments for patch x86/cpu/hygon.
  - Add bounds checks to the microcode patch.
  - The HD-Audio patch has been applied to for-next branch.
 
v2->v3:
  - Refine the commit messages for patch x86/cpu/hygon.
  - Update the logic for deriving the LLC ID from the APIC ID on Hygon
    processors.
  - Clean up and refine Hygon microcode support code.
  - Refine the code of Hygon HD-Audio device ID.
  - The iommu/hygon patch has been accepted and merged into iommu branch.

v1->v2:
  - Refine the patch x86/cpu/hygon.
  - Do a separate compilation unit on hygon microcode loading support.
  - Use "access_sdnctl_in_dword" instead of "hygon_dword_acess" for
    accessing the HDA registers.

Fu Hao (3):
  x86/cpu/hygon: Adjust the die_id and logical_die_id for Hygon models
    0x4 through 0x8
  x86/cpu: Get LLC ID for Hygon family 18h model 4h
  x86/microcode/hygon: Add microcode loading support for Hygon
    processors

 arch/x86/Kconfig                         |   2 +-
 arch/x86/kernel/cpu/cacheinfo.c          |  31 +-
 arch/x86/kernel/cpu/hygon.c              |  14 +
 arch/x86/kernel/cpu/microcode/Makefile   |   1 +
 arch/x86/kernel/cpu/microcode/core.c     |  17 +-
 arch/x86/kernel/cpu/microcode/hygon.c    | 860 +++++++++++++++++++++++
 arch/x86/kernel/cpu/microcode/internal.h |  20 +
 7 files changed, 930 insertions(+), 15 deletions(-)
 create mode 100644 arch/x86/kernel/cpu/microcode/hygon.c

-- 
2.34.1

