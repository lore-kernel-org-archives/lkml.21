Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655986;
	b=g6GbvkvMGSoeZXLAzvtEemL+8I+7rPYfskDAvzZGFFe+HkDD7kvQOmh+USuLSrYXef+e
	 wbNyv3q2eJX9BiQTh7b6NyHIhXdkf/pwi2l5gIpjtjmhg45OtTSLo92Z8usGO+C0SyEpa
	 gAGfC9Kj8j8WPymQs5qGErxB/4NBncI75P4Ofa4Xdh4T023X1tMHjqcSCOH1KVEbSebs2
	 z/AuIgFPH8ZJ8EBg8aOHzGf34EBqSAtXoGgfHzm57PkyCaCURsTXR5fiMcA4i5qQGZML1
	 /SpRTvO0Mmbo34vJN4WgVE4bTE09gIDd3uOEoz9rGvckJmyeOj9QsnT/uOF+nXxGZwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655986;
	h=DMARC-Filter:DKIM-Signature:Received:X-Lms-Return-Path:
	 Content-Transfer-Encoding:X-Original-From:To:From:Date:Mime-Version:
	 Cc:Message-Id:X-Mailer:Content-Type:Subject;
	bh=Zll6MRUMB3C4t4h4HP5u9QQUqz9KoOjFPq+1WowKNeQ=;
	b=XJZNsArxDDJ3Lm2f+6wS/G32W/WN84IZic2HLVyVONHr9ZRsD+JiTbk97IPzONI81KSw
	 7bfyN5QNHwa90MHoDYcUoLK38SqU3ROg0k2I4lXyHGabtDze3w2SfhgPBJaFtHeHr+kWh
	 lYtrfAAriLKtHsAADV3DxCtkeb7pWA7Qka1LIt1IIsWqU0Y/w+ADoCtwxBV0UY1rxezo3
	 srZzwJ9G08dR3SQR6qyu+2zXeHt+utiJb091BtUHIM8Zwt/+sJT9FopwQ3diEZIdFKvB2
	 vDlC4d99pGp8AcHyY5m1Q4aGIsOlEGUl2NbGlnbNfyx+LRSeZs/6CvTAEZ7VdcvEf+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=TH8OXkJf;
	arc=none smtp.remote-ip=209.127.231.29
Received: from va-2-29.ptr.blmpb.com (va-2-29.ptr.blmpb.com [209.127.231.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2CD606A6AC
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2CD606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=TH8OXkJf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796655970; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Zll6MRUMB3C4t4h4HP5u9QQUqz9KoOjFPq+1WowKNeQ=;
 b=TH8OXkJfbAdvjQ3oP4pQ2A0ypsv707Sb1ywkXcuLbMtfS8W1Tl51vkDS1QYtHLqpq7kQMH
 Tnx6P/24k9gzf8ky1xCo30iCuCpZDs5rB4XqqaYuAaLsGRL7kL1syK7B3PS0cHweZ7rMQD
 p6+RnFFA0zNXe1V4ta8XWDAvvKCvsp5WeIJvpOfcmyGFrIH12p2uynLAyKXdbcW9alZhLO
 5CWmitldcjoFdnobsLLZ9pEAXduCidYPWOLHgC60IyKPPUwdAmkxmGRwkqkkJvDRuHWNjF
 2+9Yw2aBvNwwJ2yeMD+SKJuo8I15NOvD1ls+UQsQV3FmcyAOLZpNWzwUiQZ2kA==
Received: from G9WYR9K0VW.ramaxel.com ([61.141.241.108]) by smtp.feishu.cn with ESMTPS; Mon, 07 Dec 2026 23:06:07 +0800
X-Lms-Return-Path: <lba+26b16cb60+fca170+vger.kernel.org+yang.yicong@picoheart.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<linux-riscv@lists.infradead.org>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Date: Mon,  7 Dec 2026 23:06:00 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: <conor@kernel.org>, <wangruikang@iscas.ac.cn>, <ganboing@gmail.com>, 
	<alex@ghiti.fr>, <cleger@meta.com>, <geshijian@picoheart.com>, 
	<niehaitao@picoheart.com>, <cuiyunhui@bytedance.com>, 
	<gaohan@iscas.ac.cn>, <yang.yicong@picoheart.com>, <jszhang@kernel.org>, 
	<linux-kernel@vger.kernel.org>
Message-Id: <20261207150604.44872-1-yang.yicong@picoheart.com>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH v8 0/4] Add workarounds for Picoheart errata

This series adds an errata framework for Picoheart SoCs and workarounds
the unreliable cbo.clean writeback.

On affected CPUs, use cbo.flush for kernel cache writeback and trap
userspace cbo.clean/cbo.flush instructions to emulate them with cbo.flush.

Patch 1 and 2 do the preparations, factor out the instruction-fetching
helper between fault handlers, add MXR support for execute-only mappings,
and add CBO instruction decoding definitions.

Changes since v7:
- Remove the AMOCAS.Q workaround.
- Handle the page fault of execute-only page during get_insn(), a rare but
  possible case in theory (patch 1/4).
- Refactor the fault handling in CBO emulation (patch 4/4)
  - execute cbo.flush with local IRQs and page fault handling disabled to
    capture the original exception cause
  - reuse the page fault routine to correctly handle the file-backed page
    faults where need to raise the SIGBUS
- Address additional feedback from Sashiko's v7 review.
  https://sashiko.dev/#/patchset/20261202141826.45757-1-yang.yicong%40picoheart.com
Link: https://lore.kernel.org/r/20261202141826.45757-1-yang.yicong@picoheart.com

Changes since v6:
- Rebase on riscv/for-next
- Move override of system_has_cmpxchg128() to errata_list.h to restrict
  this only to vendor codes.
- Refine the commit in PATCH 5/5 for the reason of retaining the Zacas within
  kernel space
Link: https://lore.kernel.org/linux-riscv/20261104075706.73657-1-yang.yicong@picoheart.com/

Changes since v5:
- Rebase on v7.4-rc1 and drop the obsolete RISCV_ALTERNATIVE stuffs
- Use the simpler v4-style get_user() wrapper in __read_insn()
- Add Tested-by tags from Han Gao. Thanks for testing.
Link: https://lore.kernel.org/linux-riscv/20261017083100.40157-1-yang.yicong@picoheart.com/

Changes since v4:
- Rebase on v7.3-rc7.
- Make the CBO erratum depend on MMU.
- Limit MXR enablement to __get_user().
- Restrict Picoheart errata to 64BIT and skip alternative patching during
  RISCV_ALTERNATIVES_EARLY_BOOT.
Link: https://lore.kernel.org/linux-riscv/20260915083305.81913-1-yang.yicong@picoheart.com/

Changes since v3:
- Work around AMOCAS.Q by patching system_has_cmpxchg128().
Link: https://lore.kernel.org/linux-riscv/20260907072149.72031-1-yang.yicong@picoheart.com/

Changes since v2:
- Rebase on v7.3-rc2.
- Merge the MXR fix and get_insn() extraction into one patch.
Link: https://lore.kernel.org/linux-riscv/20260728094627.94975-1-yang.yicong@picoheart.com/

Changes since v1:
- Factor out a common get_insn() for reading userspace instructions.
- Fix instruction fetching from execute-only mappings.
- Apply cleanups and coding-style refinements from review.
Link: https://lore.kernel.org/linux-riscv/20260715084724.26578-1-yang.yicong@picoheart.com/

Yicong Yang (4):
  riscv: Make get_insn public for instruction fault handling
  riscv: insn: Support decoding of CBO instructions
  riscv: errata: Add init framework for picoheart errata
  riscv: errata: picoheart: Add workaround for cbo.clean errata

 arch/riscv/Kconfig.errata                    |  23 ++
 arch/riscv/errata/Makefile                   |   1 +
 arch/riscv/errata/picoheart/Makefile         |  15 ++
 arch/riscv/errata/picoheart/errata.c         | 222 +++++++++++++++++++
 arch/riscv/include/asm/alternative.h         |   3 +
 arch/riscv/include/asm/csr.h                 |   1 +
 arch/riscv/include/asm/errata_list.h         |  23 ++
 arch/riscv/include/asm/errata_list_vendors.h |   4 +
 arch/riscv/include/asm/insn.h                |  63 +++++-
 arch/riscv/include/asm/processor.h           |   2 +-
 arch/riscv/include/asm/vendorid_list.h       |   1 +
 arch/riscv/kernel/alternative.c              |   5 +
 arch/riscv/kernel/asm-offsets.c              |   6 +-
 arch/riscv/kernel/cpufeature.c               |   3 +
 arch/riscv/kernel/entry.S                    |  14 +-
 arch/riscv/kernel/traps.c                    |   4 +
 arch/riscv/kernel/traps_misaligned.c         |  52 -----
 arch/riscv/kernel/vector.c                   |   6 +-
 arch/riscv/mm/fault.c                        |  14 +-
 19 files changed, 389 insertions(+), 73 deletions(-)
 create mode 100644 arch/riscv/errata/picoheart/Makefile
 create mode 100644 arch/riscv/errata/picoheart/errata.c

-- 
2.54.0 (Apple Git-157)
