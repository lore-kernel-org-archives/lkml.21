Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672234;
	b=p18w3cdZBSAaoG8v5KRv3r4It+opWfZ8w4YBe3u6PymZXMGFJQFitgS8POSQqIxlOr5o
	 smEh9ArzJFG8C9UKV04PapP6ehYNvy0Rslv6Zr3mDLRsWTIL0rHU1DzjXqcWE4nVo+sSZ
	 JLq60u75boUYHEjkct5iFNsvyLRHVjFcKh0WxFQ9WxWxwM4sUGYFSSLtObYvupeiFU9Ni
	 qayLfURRXF39tED9KH+ZDBqY1k9Gk2+nTeGaaVxETTHIa7CRDP2MwdybhTAHnfxnFH4wj
	 Hun65axyKHcv9uxC72kZGpddLVPEnFglOsQxTQr3Gf4nUGmyXDZHf4lNS4u2jhdZ+IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=J6OEKeLLcLNjgOLIk+6TFFWu002IsVzjn9kfprICkEc=;
	b=GcjH1gRfsg+BZcrWnyNGbosvulvy09cWsI7gevfQrefME3iSwUkfNdMMHlqUUaZUuCcw
	 6NtbbMI3O7sPSJI/OC0eTMvy+S4p5k9Uy43V3YxtETSSZwqNJbpl9lHj9Egud5FMqun/w
	 h+SPVj/dluAou28y+5D30C7i8ISqxior4058cFcVFFBFswx0lhazidPUUi1m3UZFvmKK+
	 m/AWkWyk9H1Ae4XKXO3aJRA5msIjtC8bqipmHp+sqMz4+kA9/w2m/I3W7ucPSGnVCcOUx
	 QsCRzppMmpcbguIaiLw/wc++lQwXVodKqpqFo2dq28FSjy/Me8g1DWKkcs+wXciVjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04lnWP68;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBE1606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBE1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04lnWP68
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5198302d38so428831266b.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672232; x=1798277032; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6OEKeLLcLNjgOLIk+6TFFWu002IsVzjn9kfprICkEc=;
        b=04lnWP68xEYlEY40GQibKtck7D5509CCHy9Y62mjvmqhI/iqdNY3vBYMMLLjglASn4
         IJzNz5z1YIIMxTnvgcCib6xzR7e3seI7xzVvehdT6IlAGsMdOuhGSGJn030MJCqHe/gb
         1E/Q2aPnkZYB8lv5a9r+gqcrIIknsXrLd/ZBglnrigOypIJk0JhCe4CjOqEohTztEaV5
         7XTCqIKtbSlbcikl03V4SENscrbW8+gcQA6/HMaI94sZBRgWMpJfGfcpLEA0U5AuuP47
         WH5Mnvao0+1r39khb19megSMIVIbwhRKxJUiVuQpltmAotCGdTnJAuzjl0MH48F/5/uI
         WyXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672232; x=1798277032;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6OEKeLLcLNjgOLIk+6TFFWu002IsVzjn9kfprICkEc=;
        b=du76KvlTc3pZbhKspP1AqvYYPLv26lI33WTYwHHcDfLT4fa6Il6njr6p0MDq+m0lLB
         dTpT+ZBV0fRC/XCfhMc0O8rZ+SPxmWydBCoQi4B6Rku3wNHV9DuNVc5kWZu0IX7LkuHM
         AH2Y1YzWzMumWQ2oc7Q38C+lD32ERtLUNNFTWJNCLq81NHH1jYKisycchbjLDqTzxiiC
         Ind1Ig7Xm6EUvlDfQE3Na57TYAX+5p+FWsyKeFWrmzSD/pYkBLXRm8EuI0mIhOhkgwT+
         kw1ZxojCPIvYbRdO1vLn+RusrZLvy1yJZmGXYToPYK6M8v5yYzgls3Pgaq3ktlUZBftz
         Ys0A==
X-Forwarded-Encrypted: i=1; AL+hErHrXmwsjJIiVDcHtwL3Y9WIsGjPZH/d+LmjkWRaULAkxKxuc/x0ZE6rqm7GBE2Hro8lCDXT2BxJB6uF5SI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAIjT+gXFk7JpAcdfDuvCLLVunG0tcylYjwdOxpOnc5liNO/g+
	88gCmVFcQ5KqrFy4rYv0w/lYBA+3fYmTn9YW33LrHTXhqD0hLtDPJQXn
X-Gm-Gg: AZFdTZdPkScucwblLyUCnEAppwbjxkSU6/L3ZiVytGpqRENxGRSzeb/kFNiN6fi9/rL
	CVhANX1Z5XZKTdEnDYTyemXDNIblBydhyjygQsOY3gmLjEdj1oFuGEa4cZSLSw2WfqXd15CbwHW
	z8x0DMMchJ/pw+EUBRl9pDx9VWdYhto0LdQu5gPvrHAYyXvxw3Po0GrxqZP1zZG7MIQ3z81vOln
	w7E8TEyrbYN2/8WAcr5tKMDGes7GehyPjhoHIPL1PTjZ5Nh6OlJasTNU2pFVZt2R0RuuCPjcKVJ
	SwRy36I1AUA/dmUdi9vSpFx4i+PQfg07aEcJSOsFaDFqNVbKXAAEe9/xgsfoG4v80p+B0X0OT6r
	92ozKt08WPbgcBYM4nH7B3SEc9WlNT+ZK3aLUtd79qXktWUZDDk/9koeLpMw5cY9YxjhfDkvsdi
	wL2NuZfK8wWFra4uD1RNu7kL16/AzA0WJBpoWrnfE5cqywWS8l3j13QlzkExTMkWwHuRNiJBhZx
	W/wFXY3oBAOwRNn7vtppb9exhyiFEw/bHogNBTwpWqWalGrDsFgP7MonPQyAFRlx8YpvSd6g9d2
	qdR2UzzOoHdX2MRu68rf69defma0yMjzqUfolDzA4Hp4wlngB/m2Kxthy0Zg81e/CQ/kA/d7gP3
	yZrs3W4ikWiA=
X-Received: by 2002:a17:906:4789:b0:c51:de44:dcdf with SMTP id a640c23a62f3a-c599c6e172bmr58043566b.43.1797672231576;
        Sat, 19 Dec 2026 01:23:51 -0800 (PST)
Received: from z440.darklands.se ([2001:9b1:ff:d701:2bd1:cd54:e839:9f71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm27451466b.27.2026.12.19.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:23:51 -0800 (PST)
Date: Sat, 19 Dec 2026 10:23:49 +0100
From: Magnus Lindholm <linmag7@gmail.com>
To: torvalds@linux-foundation.org
Cc: linmag7@gmail.com, richard.henderson@linaro.org, mattst88@gmail.com,
	namhyung@kernel.org, m.szyprowski@samsung.com, kuba@kernel.org,
	linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] alpha updates for v7.5
Message-ID: <ayZNJRQEnIL-0G4O@z440.darklands.se>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

This pull request follows up on Alpha's GENERIC_ENTRY conversion,
replacing architecture-specific code with generic helpers and fixing
syscall, signal and register-reporting issues.

Julian Braha's cleanups remove the unreachable ALPHA_LARGE_VMALLOC
option and its dead code, along with obsolete stack-debugging code
that is no longer built.

This pull request also adds ProfileMe sampling and tools/perf support,
carried through the Alpha tree with acknowledgements from Ian Rogers
and Namhyung Kim. Marvel environmental sensors gain hwmon support and
notifications, with Guenter Roeck's acknowledgement. Jump-label and
DMA CMA support are also included.

On SMP Marvel systems, Matt Turner fixes a deadlock by clearing the
SRM console's CPU rendezvous flag at boot while preserving the
console's periodic IO7 reads. His rpcc clocksource improvements enable
its use on SMP systems with matching counter frequencies where WTINT
is disabled or unsupported.

In coordination with Marek Szyprowski and Jakub Kicinski, the Alpha
tree was rebased onto Marek's stable dma_alloc_coherent_node_api tag
at 31f7e12d621b. The four DMA API commits are shared with Marek's
dma-mapping pull request for v7.5, allowing Alpha's CMA support to
use the new API directly.

In linux-next, the perf tree conflicted with this tree in
tools/perf/check-headers.sh. Mark Brown resolved it by keeping both
Alpha entries in the FILES array, perf_event.h and perf_regs.h.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/lindholm/alpha.git tags/alpha-for-v7.5-tag

for you to fetch changes up to cd78cfa52d91ff74db1799c26933796de0689747:

  alpha: marvel: keep the console's periodic IO7 reads (2026-12-14 12:19:46 +0100)

----------------------------------------------------------------
alpha updates for v7.5

- alpha: marvel: keep the console's periodic IO7 reads
- alpha: marvel: clear the console CPU rendezvous flag
- alpha: Synchronize rpcc across CPUs on SMP
- alpha: Use rpcc when WTINT is configured but not implemented
- alpha: Do not oops on WTINT that another CPU has emulated
- alpha: cleanup obsolete stack debugging code from lib/
- alpha: cleanup dead ALPHA_LARGE_VMALLOC
- alpha: enable contiguous memory allocation for coherent DMA
- alpha: parse early parameters before reserving contiguous memory
- hwmon: (marvel-env) Notify userspace of environmental events
- hwmon: Add driver for Marvel AlphaServer environmental sensors
- alpha: marvel: register a platform device for the environmental sensors
- alpha: marvel: notify environmental events
- alpha: marvel: refresh environmental readings through the console
- alpha: marvel: report environmental events without VERBOSE_MCHECK
- alpha: marvel: fix the environmental subpacket layout
- alpha: Add support for HAVE_ARCH_JUMP_LABEL
- alpha/serial: Add include guard to asm/serial.h
- alpha/serial: Use generic BASE_BAUD in asm/serial.h
- perf alpha: Add perf mem support
- perf python: Add alpha-profileme.py
- perf alpha: Decode ProfileMe raw samples
- alpha: use generic CPU device registration
- alpha: use generic getrusage for OSF resource accounting
- alpha: use memparse for memory size options
- alpha: use generic ptrace memory writes
- alpha: use generic syscall audit classification
- alpha: remove obsolete core dump register hooks
- alpha: use generic syscall exit for new tasks
- alpha: use generic entry helpers for interrupts and exceptions
- alpha: dispatch system calls from C
- alpha: distinguish skipped syscalls from invalid numbers
- alpha: fix syscall restart eligibility
- alpha: preserve rolled-back registers for SIGSYS
- alpha: report syscall errors correctly to audit
- alpha: fix saved registers in page-fault oops dumps
- alpha/perf: honor exclude_user and exclude_kernel for ProfileMe events
- alpha/perf: sample only retired instructions for precise events
- alpha/perf: add ProfileMe sample filters
- alpha/perf: report the data source of ProfileMe memory accesses
- alpha/perf: report the ProfileMe window count as the sample weight
- alpha/perf: optionally randomize the ProfileMe sampling interval
- alpha/perf: attach ProfileMe status as PERF_SAMPLE_RAW data
- alpha/perf: implement ProfileMe sampling
- alpha/perf: ignore overflow interrupts the counter does not account for
- alpha/perf: do not report user registers from the entry code
- alpha/perf: clear PERF_HES_UPTODATE when an event starts counting
- alpha/perf: add sysfs format and event attributes
- alpha/perf: pass PERFMON_CMD_LOGGING_ALL to the logging options call
- alpha/perf: do not update an event that has no counter in alpha_pmu_del()
- alpha: Use symbol assignment in SYM_END
- alpha: fix PR_GET_UNALIGN flag mask
- dma-contiguous: pass the NUMA node to dma_alloc_contiguous()
- iommu/dma: pass the NUMA node to iommu_dma_alloc()
- dma-direct: add dma_direct_alloc_node()
- dma-mapping: add dma_alloc_attrs_node() and dma_alloc_coherent_node()

----------------------------------------------------------------
Jakub Kicinski (4):
      dma-mapping: add dma_alloc_attrs_node() and dma_alloc_coherent_node()
      dma-direct: add dma_direct_alloc_node()
      iommu/dma: pass the NUMA node to iommu_dma_alloc()
      dma-contiguous: pass the NUMA node to dma_alloc_contiguous()

Julian Braha (2):
      alpha: cleanup dead ALPHA_LARGE_VMALLOC
      alpha: cleanup obsolete stack debugging code from lib/

Linus Walleij (1):
      alpha: Use symbol assignment in SYM_END

Magnus Lindholm (18):
      alpha: fix PR_GET_UNALIGN flag mask
      alpha: fix saved registers in page-fault oops dumps
      alpha: report syscall errors correctly to audit
      alpha: preserve rolled-back registers for SIGSYS
      alpha: fix syscall restart eligibility
      alpha: distinguish skipped syscalls from invalid numbers
      alpha: dispatch system calls from C
      alpha: use generic entry helpers for interrupts and exceptions
      alpha: use generic syscall exit for new tasks
      alpha: remove obsolete core dump register hooks
      alpha: use generic syscall audit classification
      alpha: use generic ptrace memory writes
      alpha: use memparse for memory size options
      alpha: use generic getrusage for OSF resource accounting
      alpha: use generic CPU device registration
      alpha: Add support for HAVE_ARCH_JUMP_LABEL
      alpha: parse early parameters before reserving contiguous memory
      alpha: enable contiguous memory allocation for coherent DMA

Matt Turner (29):
      alpha/perf: do not update an event that has no counter in alpha_pmu_del()
      alpha/perf: pass PERFMON_CMD_LOGGING_ALL to the logging options call
      alpha/perf: add sysfs format and event attributes
      alpha/perf: clear PERF_HES_UPTODATE when an event starts counting
      alpha/perf: do not report user registers from the entry code
      alpha/perf: ignore overflow interrupts the counter does not account for
      alpha/perf: implement ProfileMe sampling
      alpha/perf: attach ProfileMe status as PERF_SAMPLE_RAW data
      alpha/perf: optionally randomize the ProfileMe sampling interval
      alpha/perf: report the ProfileMe window count as the sample weight
      alpha/perf: report the data source of ProfileMe memory accesses
      alpha/perf: add ProfileMe sample filters
      alpha/perf: sample only retired instructions for precise events
      alpha/perf: honor exclude_user and exclude_kernel for ProfileMe events
      perf alpha: Decode ProfileMe raw samples
      perf python: Add alpha-profileme.py
      perf alpha: Add perf mem support
      alpha: marvel: fix the environmental subpacket layout
      alpha: marvel: report environmental events without VERBOSE_MCHECK
      alpha: marvel: refresh environmental readings through the console
      alpha: marvel: notify environmental events
      alpha: marvel: register a platform device for the environmental sensors
      hwmon: Add driver for Marvel AlphaServer environmental sensors
      hwmon: (marvel-env) Notify userspace of environmental events
      alpha: Do not oops on WTINT that another CPU has emulated
      alpha: Use rpcc when WTINT is configured but not implemented
      alpha: Synchronize rpcc across CPUs on SMP
      alpha: marvel: clear the console CPU rendezvous flag
      alpha: marvel: keep the console's periodic IO7 reads

Thorsten Blum (2):
      alpha/serial: Use generic BASE_BAUD in asm/serial.h
      alpha/serial: Add include guard to asm/serial.h

 Documentation/admin-guide/kernel-parameters.txt    |  10 +
 Documentation/core-api/dma-api.rst                 |  17 +
 .../features/core/jump-labels/arch-support.txt     |   2 +-
 .../features/io/dma-contiguous/arch-support.txt    |   2 +-
 Documentation/hwmon/index.rst                      |   1 +
 Documentation/hwmon/marvel-env.rst                 |  73 +++
 MAINTAINERS                                        |   8 +
 arch/alpha/Kconfig                                 |  22 +-
 arch/alpha/include/asm/console.h                   |   5 +
 arch/alpha/include/asm/elf.h                       |   7 -
 arch/alpha/include/asm/entry-common.h              |  11 +-
 arch/alpha/include/asm/err_ev7.h                   |  16 +-
 arch/alpha/include/asm/gct.h                       |   2 +
 arch/alpha/include/asm/hwrpb.h                     |   1 +
 arch/alpha/include/asm/jump_label.h                |  65 ++
 arch/alpha/include/asm/linkage.h                   |   8 +
 arch/alpha/include/asm/marvel_env.h                |  17 +
 arch/alpha/include/asm/perf_event.h                |   2 +
 arch/alpha/include/asm/pgtable.h                   |   4 -
 arch/alpha/include/asm/ptrace.h                    |  25 +-
 arch/alpha/include/asm/serial.h                    |  17 +-
 arch/alpha/include/asm/syscall.h                   |  24 +-
 arch/alpha/include/asm/thread_info.h               |   5 +-
 arch/alpha/include/asm/wrperfmon.h                 |  36 ++
 arch/alpha/include/uapi/asm/perf_event.h           |  31 +
 arch/alpha/kernel/Makefile                         |   4 +-
 arch/alpha/kernel/asm-offsets.c                    |   1 -
 arch/alpha/kernel/audit.c                          |  62 --
 arch/alpha/kernel/core_marvel.c                    | 163 +++++
 arch/alpha/kernel/entry.S                          | 300 ++-------
 arch/alpha/kernel/err_marvel.c                     |  39 +-
 arch/alpha/kernel/irq.c                            |   8 +-
 arch/alpha/kernel/irq_alpha.c                      |  41 +-
 arch/alpha/kernel/jump_label.c                     |  79 +++
 arch/alpha/kernel/osf_sys.c                        |  56 +-
 arch/alpha/kernel/pci_iommu.c                      |  20 +-
 arch/alpha/kernel/perf_event.c                     | 675 +++++++++++++++++++-
 arch/alpha/kernel/perf_regs.c                      |  13 +
 arch/alpha/kernel/process.c                        |  32 +-
 arch/alpha/kernel/proto.h                          |  18 +-
 arch/alpha/kernel/ptrace.c                         |  48 +-
 arch/alpha/kernel/setup.c                          |  61 +-
 arch/alpha/kernel/signal.c                         | 151 +----
 arch/alpha/kernel/srmcons.c                        |   3 +-
 arch/alpha/kernel/syscall.c                        |  85 +++
 arch/alpha/kernel/syscalls/syscall.tbl             |  10 +-
 arch/alpha/kernel/time.c                           | 267 +++++++-
 arch/alpha/kernel/traps.c                          | 137 ++++-
 arch/alpha/lib/callback_srm.S                      |   1 +
 arch/alpha/lib/dbg_stackcheck.S                    |  28 -
 arch/alpha/lib/dbg_stackkill.S                     |  36 --
 arch/alpha/lib/stacktrace.c                        | 103 ----
 arch/alpha/mm/fault.c                              |  49 +-
 arch/alpha/mm/init.c                               |  10 +-
 drivers/hwmon/Kconfig                              |  12 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/marvel-env.c                         | 678 +++++++++++++++++++++
 drivers/iommu/dma-iommu.c                          |  30 +-
 include/linux/dma-direct.h                         |  11 +-
 include/linux/dma-map-ops.h                        |   5 +-
 include/linux/dma-mapping.h                        |  14 +
 include/linux/iommu-dma.h                          |   2 +-
 kernel/dma/contiguous.c                            |  12 +-
 kernel/dma/direct.c                                |  22 +-
 kernel/dma/mapping.c                               |  40 +-
 kernel/dma/ops_helpers.c                           |   5 +-
 tools/arch/alpha/include/uapi/asm/perf_event.h     |  31 +
 tools/perf/Documentation/perf-mem.txt              |   3 +
 tools/perf/arch/alpha/Build                        |   2 +-
 tools/perf/arch/alpha/util/Build                   |   2 +
 tools/perf/arch/alpha/util/mem-events.c            |  17 +
 tools/perf/arch/alpha/util/mem-events.h            |   7 +
 tools/perf/arch/alpha/util/pmu.c                   |  11 +
 tools/perf/check-headers.sh                        |   1 +
 tools/perf/python/alpha-profileme.py               | 178 ++++++
 tools/perf/util/Build                              |   1 +
 tools/perf/util/alpha-sample-raw.c                 | 156 +++++
 tools/perf/util/sample-raw.c                       |   2 +
 tools/perf/util/sample-raw.h                       |   2 +
 79 files changed, 3119 insertions(+), 1037 deletions(-)
 create mode 100644 Documentation/hwmon/marvel-env.rst
 create mode 100644 arch/alpha/include/asm/jump_label.h
 create mode 100644 arch/alpha/include/asm/marvel_env.h
 create mode 100644 arch/alpha/include/uapi/asm/perf_event.h
 delete mode 100644 arch/alpha/kernel/audit.c
 create mode 100644 arch/alpha/kernel/jump_label.c
 create mode 100644 arch/alpha/kernel/syscall.c
 delete mode 100644 arch/alpha/lib/dbg_stackcheck.S
 delete mode 100644 arch/alpha/lib/dbg_stackkill.S
 delete mode 100644 arch/alpha/lib/stacktrace.c
 create mode 100644 drivers/hwmon/marvel-env.c
 create mode 100644 tools/arch/alpha/include/uapi/asm/perf_event.h
 create mode 100644 tools/perf/arch/alpha/util/Build
 create mode 100644 tools/perf/arch/alpha/util/mem-events.c
 create mode 100644 tools/perf/arch/alpha/util/mem-events.h
 create mode 100644 tools/perf/arch/alpha/util/pmu.c
 create mode 100755 tools/perf/python/alpha-profileme.py
 create mode 100644 tools/perf/util/alpha-sample-raw.c
