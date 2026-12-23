Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033025;
	b=PkC4ADp1qwGY/Wz4+QBW6iyn3gxPQE7c83m6zSwEik9Mwl25d4Pjhn/x9IE9caajffPF
	 iEhfw45ChZJIclCgKVzCeSmWWqUlob1pJtl2qdpGiifemJBOomd6NznJJAk4hVdhgy02s
	 1NE59BArID4ntkkCjLGX6yr2VGymgL6n4SN7qlkeV+z7wf2t12+nvKAeMnhdRuRxwjBzR
	 yZVAyNTR1dZWMyT1i/M18Ea5BTGztHVYMmeg+8YGk6z5Zz0GPS72u/Bn5tENeLCkKTLkr
	 ixlwZFHEezOgEJozA4PTmFjc6QXHupqgacv9Q54bIW7nZfwd4L1wzufRPJlsTvpTicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033025;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=hhXLUrR3ohXRg+VyFtcZ0l1kMO1xGH0ZMokpkND00U8=;
	b=hEHYQ4hl3DtDHirZZhjFmu4YETomG09NZxW3udg5AQZxUr4CY1O0ZTOcFhCo4A0d+dPi
	 wCu1LXNCt7anLquG+cnS3Wfva0H7OMgZ8dNySNXR6WTy2tjDSVVUXddUgQfYkgf0WEgWU
	 F7XG0DIr5i1jhRyVppEXBWPVC3APx6e9N/dyrnpY9wmfvhW+br/FDlMZhI6y1sDIBRW8P
	 JWdDBVB549YYBlPJ8bJDbhelKg9CopZ2FfrUifuYIThrHR9J3K8ZW7qvDLGE4gWgVQiuC
	 9OqTlE0kWRheBlpO/jKfYXdTmeffR+du4O8tDlTRx59oUJmMVG3rCiUK/Vt+7WyTAbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HiniH4mP;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22905606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22905606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HiniH4mP
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 545AB1477;
	Wed, 23 Dec 2026 05:37:01 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0A4443F85F;
	Wed, 23 Dec 2026 05:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033024; bh=Uv0q+QTrLCI6ojuGbTHVQLkUa+1sALDDV1RoHopK+iw=;
	h=From:Subject:Date:To:Cc:From;
	b=HiniH4mPSNvf6kEKgALgs4sNRejVN6WJs2+kX747JGQL/wBoopAvlLZTwNwZVzIxI
	 mEsVTqJ+V+ecDus9FsF8WTmeRATz/sJq8G9Z+ZK1LuRWKaCqLFk7vTzsdvMbD+carU
	 V46GAAk8l9lBcnHMnykXphOWeAT98mXhFXr4FfOA=
From: Leo Yan <leo.yan@arm.com>
Subject: [PATCH v4 00/20] coresight: trbe: Refactor buffer and IRQ handling
Date: Wed, 23 Dec 2026 13:36:44 +0000
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGzOK2sC/5WQwW7DIBBEf8XiXFcLGGN8yn9UlbXAUiM1doJdq
 1WUf+/aOeTanmBg9WZnbmKhkmkRfXUThba85Hli0bxUIow4fVCdI2uhQLUSZFuvxdNAE/pPGmJ
 ejjOX68DDka+FEoZ1LjWgbgwk0I3VgmkX/snfh9PbO+sxLzz2cxhvan/9v8emaqh1MjYkLZ3z8
 oTl/Brms9gdNv2kKmn/TtVMNTFKZWLwQZon9f4IUuj6xU2tjzTigmsYuae+apMnAKSYAJ1F6nS
 SESy6EI1VyiQEREV+L8TjQjVTz3ntq9AGsp3lKK1vnDbOYGtiih2QbZwxyXuIUna8wv0Xkm6+v
 rQBAAA=
X-Change-ID: 20261016-trbe_enable_disable_irq_handle_refactor-0a3450f03473
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>, 
 Song Liu <song@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=4566;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=Uv0q+QTrLCI6ojuGbTHVQLkUa+1sALDDV1RoHopK+iw=;
 b=o82mc6CNappsT4swi1yTvhhDTtVIF3gjVrBDlP/JV4bgvdVfjYQu7As1XoBbz5nJznvmmHB2O
 4N0P7GzTgjdA8RkHhyreaV6JL8DPkeM57RT5cllWhL1eRijiea3LMDy
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

This series refactors TRBE interrupt handling and fixes bugs in AUX
buffer management, session teardown and error reporting.

The IRQ handler and the perf stop path share the logic for decoding
TRBSR_EL1 and accounting for trace data. This prepares the driver for
Wrap and Trigger modes.

  Patches 01-09  Buffer, session and IRQ fixes
         Fix the watermark check and snapshot alignment. Clear stale
         status and guard against late interrupts. Clean up session
         state if TRBE fails to start and report lost trace on buffer
         update errors.

         Patch 05 moves the TRBSR_EL1 clear from enable to disable and
	 relies on patch 04 to clear stale status after CPU powerdown.
	 For stable backports, apply patch 04 first.

  Patches 10-13  Session management
         Simplify erratum checks, remove redundant disables and keep
         the perf handle for the lifetime of the enabled session.

  Patches 14-18  Status decoding and trace accounting
         Decode TRBSR_EL1 on interrupts and when perf stops tracing.
         Handle faults and account for trace across a buffer wrap.

  Patches 19-20  IRQ handling
         Store the perf handle in per-CPU data. Prohibit and flush
         trace before reading TRBSR_EL1 in the IRQ handler.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Changes in v4:
- Drop the arm64 sysreg patch as it has been merged in mainline.
- Clear TRBSR_EL1 on CPU resume even when no trace path is active.
- Add an ISB after clearing TRBSR_EL1 when disabling TRBE.
- Move the perf handle cleanup into the IRQ validation fix so that a
  late interrupt cannot access a subsequent session's sink data.
- Move the patches for TRBE enable failures and AUX truncation to
  the start of the series with the other fixes. Add Fixes tags to both.
- Link to v3: https://lore.kernel.org/r/20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com

Changes in v3:
- Use the arm64 version of patch 1, including the buffer status codes.
- Group the fixes in patches 2-7. Add snapshot padding and document
  the pending interrupt reported by Song Liu during event throttling.
- Drop the unused perf handle argument from trbe_get_fault_act().
  Clarify why WRAP is reliable despite the overwrite erratum and how
  trace accounting differs between Fill and Wrap modes.
- Pass the validated handle to the IRQ helpers and add an ISB after
  draining trace, before reading TRBSR_EL1.
- Defer the overflow restart, source restart and trace-gap reporting
  changes from v2 (patches 19, 20, 22 and 23).
- Link to v2: https://lore.kernel.org/r/20261016-trbe_enable_disable_irq_handle_refactor-v2-0-3f57cf3199b1@arm.com

---
Leo Yan (20):
      coresight: trbe: Make watermark range check overflow safe in __trbe_normal_offset()
      coresight: trbe: Pad snapshot buffers
      coresight: trbe: Clear stale external abort status
      coresight: trbe: Clear buffer status on CPU resume
      coresight: trbe: Clear pending interrupts when disabling TRBE
      coresight: trbe: Check the buffer association before IRQ validation
      coresight: trbe: Validate perf handle before using sink data
      coresight: trbe: Avoid stale session state on enable failure
      coresight: trbe: Report truncated trace on buffer update errors
      coresight: trbe: Use helpers for checking errata
      coresight: trbe: Drop redundant disable from enable path
      coresight: trbe: Drop redundant disables
      coresight: trbe: Keep the perf handle for the enabled session
      coresight: trbe: Decode TRBSR status codes
      coresight: trbe: Simplify wrap status handling
      coresight: trbe: Treat access not allowed stops as fatal
      coresight: trbe: Always classify TRBSR when updating buffer
      coresight: trbe: Calculate trace size across buffer wrap
      coresight: trbe: Keep the perf handle in per-CPU data
      coresight: trbe: Read TRBSR after prohibiting and flushing trace

 drivers/hwtracing/coresight/coresight-core.c |  15 +
 drivers/hwtracing/coresight/coresight-trbe.c | 407 +++++++++++++++++----------
 drivers/hwtracing/coresight/coresight-trbe.h |   8 -
 include/linux/coresight.h                    |   1 +
 4 files changed, 268 insertions(+), 163 deletions(-)
---
base-commit: c6ce787f576b493595a65dfd80e74955fbb0d118
change-id: 20261016-trbe_enable_disable_irq_handle_refactor-0a3450f03473
prerequisite-patch-id: 6fbe00aedf0a97ae83f1d07a9cd57225fa0aa2eb

Best regards,
-- 
Leo Yan <leo.yan@arm.com>

