Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592065;
	b=qd6EmSfIxsebwuU6+6+Fn/DWkbQLjlA4Pxcs60wZtL007ZxaN9dF5yPVdF0hK6DPeqfH
	 cyzrVfmRjPSehEI7dgjrCQtkTUoC4lCK4GNA9HBK2HeBi4zJlGnPvbwO2HVvY3uHjoxfJ
	 dsOWD+Ce1NVRCJU4rS5MIqbz56CgHXdcQj+ZEEsDmaKOZaPljYCyKq7WPqJRACboD++bl
	 gPsewQK3lLMDDz/kgIf2dPEB246Jvj174eD/hlkKPWisxRs0wpZgT5fdLvh9pFovAelRZ
	 LjWfTpkWnUflujPA/rNevC8rNewIiXx9a6aD8Et5ArvTM8qCINr3tXE/xj75bST64vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592065;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=nBNHmhTNmtCJAdAagnjPkb24NA/9V39XDY7AYALXzJk=;
	b=q0Dvjd/APMN2clbzG/Lby30vtJH7Eikhaf4+rTQM20WvRG7a1Seqg/dYmRPfEH8RbM4h
	 JNh6Zy6P1TFbhhkdNi46XitFEiRWGo/I+BjJ34zDs14GA8Ey8bhlLl7TMVbgNpPTTeR+X
	 GBOX0N1Jbc+JTWnRbt3lZikhRjsLHMddLBOoLcgCCECLldS7CK3iaXcp2Xtj3ZJwNykVJ
	 dQmp+AsrJsdG1yFyOIJJHbftRbfJVjSobrZJLIrkK1hw1CsDOoJC4eR47ccmUjY1rBUrl
	 eNomWggJtHIFbbnDH+n4K0vrgtNpONdTnyFhRPmonALSQ8lujtVTGoKzrXHIOJP9/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVR3zfqg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C4E606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVR3zfqg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83AE61F000DC;
	Fri, 18 Dec 2026 11:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592065;
	bh=nBNHmhTNmtCJAdAagnjPkb24NA/9V39XDY7AYALXzJk=;
	h=Date:From:To:Cc:Subject;
	b=kVR3zfqgoLuulQ2v41HV96NklcT1iUrGOmblTQaoIoFU/zc0uE3xGwb+TwZX3NAOO
	 wJBCtwoWB5FIMEESC/HFeSU4GkQKatCjzaATeoj4oRVFOMyvKQALMFycgLh+vPmWum
	 D1R4ED4ysDDRO9y2pSY8Kd0S+u0jNjp305z0psDTByg50PzymoZLQ58D3IO+zrVudS
	 SH0YAJSGKBhzZbEwzk7Cms6GyM67HYRY99IxNQJ8AWJ3v2p+kwxnpIFc9JFSrt0xZj
	 VLrnT7snbKPLi5mIn1A+xkWTnWSH7hkLZYe7o7uuqEpdZBKSAdocHURR6kqFMl2HR2
	 kqL+QxduxBXZA==
Date: Fri, 18 Dec 2026 11:07:39 +0000
From: Will Deacon <will@kernel.org>
To: torvalds@linux-foundation.org
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, maz@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kernel-team@android.com
Subject: [GIT PULL] arm64 updates for 7.5
Message-ID: <ayUT-2EEf2NH_cwq@willie-the-truck>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Linus,

Please pull these arm64 updates for v7.5. The usual summary is in the
tag but, to no real surprise, we also have a lot of non-critical fixes
and general cleanup thanks to the ongoing AI onslaught. Highlights for
me include the new atomic_cond_read_*_timeout() API from Ankur (which
will be used later to optimise our idle polling and parallel CPU hotplug
work) and also the re-enabling of in-kernel BTI from Ard, which has
effectively had an amusing Kconfig dependency on !GCC and !CLANG for a
little while.

Two conflicts were reported in linux-next. The first is a trivial
conflict with the EFI tree where we are removing adjacent hunks from
image-vars.h [0]. The second is a more annoying conflict with the BPF
tree in our instruction encoder/decoder library [1] but the correct
resolution is simply to go with the version of 'enum aarch64_insn_mb_type'
that we have here.

Cheers,

Will

[0] https://lore.kernel.org/all/axAnSTrDp7DS62lO@sirena.org.uk/
[1] https://lore.kernel.org/all/ayAPBqgTKrRA8nLB@sirena.org.uk/

--->8

The following changes since commit caf9636865a8d7ca367d119d68459fc20d627077:

  arm64: Fix transient negative image size observed by the linker (2026-12-01 16:11:30 +0000)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git tags/arm64-upstream

for you to fetch changes up to c2909bf76d28c4182bf5916bc15ff27544c5b3cb:

  Merge branch 'for-next/sysregs' into for-next/core (2026-12-17 11:41:59 +0000)

----------------------------------------------------------------
arm64 updates for 7.5

Atomics:
- Introduce support for atomic_cond_read_*_timeout() alongside a
  WFE-based implementation for arm64.

Booting:
- Time and space optimisations to relocation processing code.
- Fix Image.lz4 target to be compatibile with u-boot.

Confidential computing:
- Handle pKVM environments where the host pagesize is larger than the
  guest page size.

CPU features:
- Rework placement of executable init sections for modules and re-enable
  in-kernel BTI for linkers without known issues.

Entry:
- Convert over to the generic entry code, fixing some long-standing
  ptrace bugs in the process.

Instruction patching:
- Add symbolic constants for the confusing NZCV immediates used by CCMP.
- Remove deprecated barrier options for DMB and DSB instructions.

Memory management:
- Fix handling of MTE tags across hibernation.
- Fix handling of kernel uaccess routines when enabling user MTE.
- Enable BBML3 for Qualcomm Oryon-104 and some Arm Cortex-A CPUs.

Miscellaneous:
- Optimise clear_user() by avoiding a backwards branch into padding
  NOPs.

MPAM:
- Track number of probed MSC in an atomic counter to avoid repetitive.
- Fix a couple of off-by-one errors in range checking.
- Fix the error handling for CSU monitor allocation.
- Rely on resctrl to provide the correct mbm counter indexes rather than
  using the wrong scope in the driver.

NMI:
- Preparatory work for enabling FEAT_NMI.
- Prioritise NMIs over SDEI events for per-CPU backtraces.

Perf and PMUs:
- Add support for Arm system PMU and Arm Bus Monitor Unit.
- Add support for Broadcom BCM5301X AXI Trace Module.

Selftests:
- Extend GCS tests to cover SQPOLL worker threads.
- Add test for atomic futex uaccess with POE
- Add additional test coverage for ptrace single-step and rseq
  syscall-exits.

Plus cleanups and minor fixes across the board.

----------------------------------------------------------------
Abdalla Eldoumani (1):
      kselftest/arm64: Report test failures in vec-syscfg's exit status

Ada Couprie Diaz (9):
      arm64: insn: clean-up memory barrier types
      arm64: insn: make `aarch64_insn_gen_d{m,s}b()` alternative-safe
      arm64: sysreg: generate TPIDR, SP and DAIF encodings
      arm64: insn: fix system register inconsistencies
      arm64: insn: operate on MSR/MRS sysreg field via defines
      arm64: insn: clean-up sysregs handling
      arm64: entry: sdei: always set VBAR_EL1 on SDEI entry
      arm64: entry: sdei: save and restore PMR for pseudo-NMI
      arm64: head: set __entry_task along with task setup

Andre Przywara (1):
      arm_mpam: avoid hour-long timeout on invalid ACPI table entry

Ankur Arora (7):
      asm-generic: barrier: Add smp_cond_load_relaxed_timeout()
      arm64: barrier: Support smp_cond_load_relaxed_timeout()
      arm64/delay: define arm64_wfet_deadline()
      arm64: support WFET in smp_cond_load_relaxed_timeout()
      asm-generic: barrier: Add smp_cond_load_acquire_timeout()
      atomic: Add atomic_cond_read_*_timeout()
      locking/atomic: scripts: build atomic_long_cond_read_*_timeout()

Anshuman Khandual (1):
      arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 23 for 42-bit VA

Ard Biesheuvel (5):
      arm64/boot: Handle RELR relocations more efficiently
      arm64/boot: Discard NULL relocation entries
      arm64: module: Keep executable init sections in the core text region
      arm64: Re-enable kernel BTI for compatible linkers
      arm64: module: Revert separate init PLT and init ftrace trampoline

Beata Michalska (1):
      arm64: topology: Reduce the skew for AMU feedback counter sampling

Ben Cressey (1):
      arm64: hibernate: use a typed entry to drop __nocfi

Bradley Morgan (1):
      arm64: entry: drop the unused tmp2 argument of mte_set_kernel_gcr()

Charlie Jenkins (1):
      arm64: traps: release die_lock before oops_exit()

Colin Ian King (1):
      perf/arm-bmu: Fix spelling mistake "oveflow" -> "overflow"

Dmitry Antipov (1):
      kselftest: arm64: fix README typo

Florian Fainelli (2):
      dt-bindings: perf: Describe the Broadcom BCM5301X AXI PMU
      perf: Add Broadcom BCM5301X AXI Trace Module counters

Fuad Tabba (16):
      selftests: breakpoints: Ignore breakpoint_test_arm64
      arm64: cpufeature: Check the override in __read_sysreg_by_encoding()
      drivers/virt: pkvm: Handle a granule larger than PAGE_SIZE for MEM_SHARE
      arm64: Use symbolic constants for the ccmp NZCV immediates
      arm64: sysreg: Map MPAM1_EL12 to MPAM1_EL1
      arm64: sysreg: Remove the dead range check from parse_bitdef()
      arm64: sysreg: Reject a Sysreg and a SysregFields with the same name
      arm64: sysreg: Don't run the end-of-file checks after an error
      arm64: sysreg: Reject a Fields or Mapping line with an undefined target
      arm64: sysreg: Drop the leading zeros from the TRFCR_ELx.TS values
      arm64: sysreg: Reject an enum value not written at its field's width
      arm64: sysreg: Reject a macro name defined twice
      arm64: sysreg: Reject an out-of-range register encoding
      arm64: sysreg: Reject a bit position written with a leading zero
      arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
      arm64: mm: Convert the temporary KPTI pgd address for TTBR1_EL1

Guangshuo Li (2):
      perf: starfive: Fix potential per-CPU memory leak on probe failure
      perf: qcom_l3_pmu: Remove CPU hotplug instances on probe failure

Iván Ezequiel Rodriguez (1):
      selftests/arm64: GCS must survive io_uring SQPOLL worker exit

Jiangtian Feng (3):
      perf/arm_cspmu: nvidia: Reject missing TGT address-filter resource
      perf/arm_cspmu: nvidia: Fix TGT address-filter slot lifecycle
      perf: nvidia: Fix C2C OUT_STATUS register offset

Jinjie Ruan (19):
      arm_mpam: resctrl: Leave CDP off when there are too few PARTIDs
      arm_mpam: resctrl: Only enable CDP on a resource that supports it
      arm_mpam: resctrl: Limit num_rmids to the CLOSIDs in use
      arm_mpam: resctrl: Choose the mbm monitor index using the cntr_id from resctrl
      arm64: ptrace: Fix spurious pseudo-single-step for PTRACE_SYSEMU_SINGLESTEP
      arm64: ptrace: Check rseq critical section before reporting syscall exit
      arm64: ptrace: Add syscall_enter_audit() helper
      arm64: ptrace: Open-code seccomp check in syscall_trace_enter()
      arm64: ptrace: Rename and clean up syscall_trace_enter()
      arm64: syscall: Invert the exit-path flags check in el0_svc_common()
      arm64: ptrace: Pass thread flags to trace enter/exit
      arm64: ptrace: Extract arm64_syscall_exit_to_user_mode_work() helper
      arm64: ptrace: Only run syscall exit work when exit work flags are set
      arm64: syscall: Use exit-specific flags check in el0_svc_common()
      arm64: syscall: Simplify el0_svc_common() syscall exit path
      arm64: ptrace: Return bool from arm64_syscall_trace_enter()
      arm64: entry: Convert to generic entry
      arm64: Inline el0_svc_common()
      selftests/arm64: Add ptrace single-step and rseq syscall-exit tests

Jirka Hladky (1):
      arm64: clear_user: keep alignment padding out of the zeroing loop

Kevin Brodsky (4):
      arm64: mm: Add note about overlays in PIE_EL1
      kselftest/arm64: Add test for atomic futex uaccess with POE
      docs: arm64: Fix RST formatting in booting.rst
      docs: arm64: Document booting requirements for POE at EL0

Kiryl Shutsemau (Meta) (2):
      firmware: arm_sdei: Do not signal event 0 to a masked PE
      firmware: arm_sdei_nmi: Send the backtrace IPI to CPUs with SDEI masked

Leo Yan (2):
      arm64/sysreg: Define TRBSR_EL1.EC event classes
      perf/arm-cmn: Terminate the discovered node array

Liu Chao (1):
      perf: arm-ccn: validate the comparison mask index of a watchpoint

Long Wei (1):
      selftests/arm64: signal: fix inverted feature mask in diagnostics

Marc Zyngier (1):
      clocksource/drivers/arm_arch_timer: Add read_sched_clock_is_arch_counter() predicate

Mark Brown (9):
      kselftest/arm64: Factor Linux syscalls out of asm-utils.S
      kselftest/arm64: Factor shared signal handlers out of fp-stress loads
      kselftest/arm64: Move exit calls out of fp-stress loads
      kselftest/arm64: Use exit_error() rather than SIGABRT in fp-stress
      kselftest/arm64: Exit with an error code on data mismatches in fp-stress
      kselftest/arm64: Factor startup code out of fp-stress load programs
      kselftest/arm64: Remove the sched_yield()s from the fp-stress loads
      arm64/gcs: Move gcs_check_locked() out of the header
      arm64/gcs: Store GCSCRE0_EL1 values instead of userspace mode

Mark Rutland (3):
      arm64: signal: Remove redundant SVE/SME cleanup logic
      arm64: ptrace: Simplify sve_set_common() SME-only logic
      arm64: fpsimd: Simplify sve_setup() format strings

Nilay Vaish (1):
      arm64: hibernate: save MTE tags for all pages of a hugetlb folio

Nirjhar Roy (2):
      arm64: cputype: Add Qualcomm Oryon-104 definitions
      arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist

Pengpeng Hou (1):
      arm64: move CFLAGS_REMOVE_insn.o to arch/arm64/lib/Makefile

Pierre-Clément Tosi (3):
      arm64: cpufeature: Mark DCZID_EL0.BS as FTR_EXACT
      arm64: cpufeature: Mark GMID_EL1.BS as FTR_EXACT
      arm64: Clear PSTATE.TCO when enabling user MTE

Ping Li (3):
      arm_mpam: Use an atomic counter to schedule mpam_enable_once()
      arm64: boot: handle all compressed image formats on install
      arm64: boot: emit standard LZ4 frame for Image.lz4

Qifeng He (1):
      perf/arm-ccn: Set up the DT base before requesting the IRQ

Robin Murphy (6):
      perf: Process subdirectory Makefiles unconditionally
      perf/arm_cspmu: Add Arm system PMU
      perf: Add Arm Bus Monitor Unit driver
      dt-bindings: perf: Add Arm Bus Monitor Unit
      perf/arm-bmu: Add Devicetree support
      perf/arm-cmn: Sanity-check DTC discovery

Ryan Roberts (3):
      arm64: cputype: Add Cortex-A320 definitions
      arm64: cpufeature: Document BBML3 exclusions
      arm64: cpufeature: Enable BBML3 on Cortex-A320, A520 and A720

Sang-Hoon Choi (1):
      arm_mpam: resctrl: return monitor allocation errors as error pointers

Sasha Levin (2):
      clocksource/drivers/arm_arch_timer: Make the read_sched_clock_is_arch_counter() stub inline
      kselftest/arm64: keep building and installing after a subdirectory fails

Sawan H N (1):
      perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()

Sylvain Chouleur (1):
      perf/arm-cmn: Use at least 2 bits per XP coordinate in node IDs

TAKANO Mitsuhiro (3):
      arm64: errata: Set GIC-700 #2941627 Kconfig entry to N/A
      arm64: errata: Fix Falkor E1041 Kconfig name
      arm64: perf: Drop the example the userspace counter section points at

Tal Zussman (2):
      arm64: mte: use a folio in __access_remote_tags()
      arm64: mte: drop the huge zero folio check in __access_remote_tags()

Thorsten Blum (5):
      arm64: idreg-override: Use property length in get_bootargs_cmdline()
      arm64: idreg-override: Detect trailing "--" in __parse_cmdline()
      arm64: patching: Use uintptr_t in aarch64_insn_patch_text_nosync()
      arm64: proton-pack: Remove redundant fallthrough statements
      arm64: paravirt: Mark steal_acc as __initdata

Vincent Donnefort (4):
      drivers/virt: pkvm: Make pkvm_init_hyp_services() __init
      drivers/virt: pkvm: Make pkvm_granule __ro_after_init
      drivers/virt: pkvm: Handle a granule larger than PAGE_SIZE for MMIO_GUARD
      drivers/virt: pkvm: Allow granule larger than PAGE_SIZE

Vincent Stehlé (1):
      arm64: smccc: adjust quirk id to 32-bits

Vladimir Murzin (5):
      arm64: acpi: Drop redundant IRQ state check from apei_claim_sea()
      arm64: Clarify initial unmasking of DAIF bits
      arm64: smp: Abstract SGI and LPI operations
      arm64: smp: Fall back to IRQ when IPI NMI request fails
      arm64: smp: Prefer hardware NMI over SDEI NMI

Will Deacon (20):
      drivers/perf: Don't build Broadcom BCM5301X AXI Trace Module as a module
      selftests/arm64: Fix build for new GCS io_uring SQPOLL test
      Merge branch 'for-next/acpi' into for-next/core
      Merge branch 'for-next/boot' into for-next/core
      Merge branch 'for-next/coco' into for-next/core
      Merge branch 'for-next/cond-timeout' into for-next/core
      Merge branch 'for-next/cpufeature' into for-next/core
      Merge branch 'for-next/docs' into for-next/core
      Merge branch 'for-next/entry' into for-next/core
      Merge branch 'for-next/fpsimd' into for-next/core
      Merge branch 'for-next/insn' into for-next/core
      Merge branch 'for-next/misc' into for-next/core
      Merge branch 'for-next/mm' into for-next/core
      Merge branch 'for-next/mpam' into for-next/core
      Merge branch 'for-next/nmi-prep' into for-next/core
      Merge branch 'for-next/perf' into for-next/core
      Merge branch 'for-next/sdei' into for-next/core
      Merge branch 'for-next/selftests' into for-next/core
      Merge branch 'for-next/stragglers' into for-next/core
      Merge branch 'for-next/sysregs' into for-next/core

Xu Yang (1):
      perf: imx9_perf: correct event IDs for counters 9 and 10

Yin Li (2):
      arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
      arm_mpam: Fix MSC MMIO window size off-by-one with resource_size()

Yingjie Wang (1):
      perf: marvell: Fix DDR PMU polling period unit

Zenghui Yu (1):
      ACPI/IORT: Use the correct ITS node in iort_pmsi_get_msi_info()

 .../admin-guide/perf/bcm5301x-axi-pmu.rst          |  92 ++++
 Documentation/admin-guide/perf/index.rst           |   1 +
 Documentation/arch/arm64/booting.rst               | 156 +++---
 Documentation/arch/arm64/perf.rst                  |  17 +-
 Documentation/arch/arm64/silicon-errata.rst        |  20 +-
 Documentation/atomic_t.txt                         |  14 +-
 .../bindings/perf/arm,bus-monitor-unit.yaml        |  41 ++
 .../bindings/perf/brcm,bcm5301x-axi-pmu.yaml       |  43 ++
 MAINTAINERS                                        |   3 +
 arch/arm64/Kconfig                                 |  23 +-
 arch/arm64/boot/Makefile                           |  14 +-
 arch/arm64/boot/install.sh                         |  10 +-
 arch/arm64/include/asm/acpi.h                      |   4 +-
 arch/arm64/include/asm/arch_timer.h                |   2 +
 arch/arm64/include/asm/assembler.h                 |   2 +-
 arch/arm64/include/asm/barrier.h                   |  24 +
 arch/arm64/include/asm/cmpxchg.h                   |  64 ++-
 arch/arm64/include/asm/cputype.h                   |   4 +
 arch/arm64/include/asm/el2_setup.h                 |   4 +-
 arch/arm64/include/asm/entry-common.h              |  77 +++
 arch/arm64/include/asm/gcs.h                       |  25 +-
 arch/arm64/include/asm/insn.h                      | 109 +++--
 arch/arm64/include/asm/module.h                    |  11 +-
 arch/arm64/include/asm/module.lds.h                |   2 -
 arch/arm64/include/asm/nmi.h                       |   7 +
 arch/arm64/include/asm/pgtable-prot.h              |   7 +
 arch/arm64/include/asm/processor.h                 |   2 +-
 arch/arm64/include/asm/ptrace.h                    |   4 +
 arch/arm64/include/asm/suspend.h                   |   5 +
 arch/arm64/include/asm/syscall.h                   |   5 +-
 arch/arm64/include/asm/sysreg.h                    |  15 +-
 arch/arm64/include/asm/thread_info.h               |  16 +-
 arch/arm64/kernel/Makefile                         |   1 -
 arch/arm64/kernel/acpi.c                           |  28 +-
 arch/arm64/kernel/cpufeature.c                     |  40 +-
 arch/arm64/kernel/debug-monitors.c                 |   8 +
 arch/arm64/kernel/entry-common.c                   |  40 +-
 arch/arm64/kernel/entry.S                          |   4 +-
 arch/arm64/kernel/fpsimd.c                         |  11 +-
 arch/arm64/kernel/ftrace.c                         |  13 +-
 arch/arm64/kernel/head.S                           |   3 +
 arch/arm64/kernel/hibernate-asm.S                  |   7 +-
 arch/arm64/kernel/hibernate.c                      |  24 +-
 arch/arm64/kernel/module-plts.c                    |  98 ++--
 arch/arm64/kernel/module.c                         |  46 +-
 arch/arm64/kernel/mte.c                            |  14 +-
 arch/arm64/kernel/paravirt.c                       |   2 +-
 arch/arm64/kernel/patching.c                       |   9 +-
 arch/arm64/kernel/pi/idreg-override.c              |  13 +-
 arch/arm64/kernel/pi/relocate.c                    |   5 +-
 arch/arm64/kernel/probes/decode-insn.c             |   2 +-
 arch/arm64/kernel/process.c                        |  14 +-
 arch/arm64/kernel/proton-pack.c                    |   7 -
 arch/arm64/kernel/ptrace.c                         | 149 +-----
 arch/arm64/kernel/sdei.c                           |   3 -
 arch/arm64/kernel/setup.c                          |  10 +-
 arch/arm64/kernel/signal.c                         |  17 +-
 arch/arm64/kernel/smccc-call.S                     |   4 +-
 arch/arm64/kernel/smp.c                            | 190 +++++---
 arch/arm64/kernel/syscall.c                        |  34 +-
 arch/arm64/kernel/topology.c                       |  36 +-
 arch/arm64/kernel/traps.c                          |   3 +-
 arch/arm64/kernel/vmlinux.lds.S                    |   6 +-
 arch/arm64/kvm/hyp/hyp-entry.S                     |   2 +-
 arch/arm64/kvm/mmu.c                               |   2 +-
 arch/arm64/lib/Makefile                            |   2 +
 arch/arm64/lib/clear_user.S                        |   3 +-
 arch/arm64/lib/delay.c                             |  38 +-
 arch/arm64/lib/insn.c                              |  66 +--
 arch/arm64/mm/fault.c                              |   2 +-
 arch/arm64/mm/gcs.c                                |  54 +-
 arch/arm64/mm/proc.S                               |   6 +-
 arch/arm64/net/bpf_jit.h                           |   2 +-
 arch/arm64/tools/gen-sysreg.awk                    |  48 +-
 arch/arm64/tools/sysreg                            |  61 ++-
 drivers/acpi/arm64/iort.c                          |   2 +-
 drivers/clocksource/arm_arch_timer.c               |  12 +-
 drivers/firmware/arm_sdei.c                        | 130 ++++-
 drivers/firmware/arm_sdei_nmi.c                    |  30 +-
 drivers/perf/Kconfig                               |  12 +
 drivers/perf/Makefile                              |   5 +-
 drivers/perf/arm-ccn.c                             |  11 +-
 drivers/perf/arm-cmn.c                             |  11 +-
 drivers/perf/arm_brbe.c                            |   9 +-
 drivers/perf/arm_cspmu/Kconfig                     |  13 +
 drivers/perf/arm_cspmu/Makefile                    |   3 +
 drivers/perf/arm_cspmu/arm-bmu.c                   | 541 +++++++++++++++++++++
 drivers/perf/arm_cspmu/arm_cspmu.c                 |   7 +
 drivers/perf/arm_cspmu/arm_cspmu.h                 |   1 +
 drivers/perf/arm_cspmu/arm_syspmu.c                |  67 +++
 drivers/perf/arm_cspmu/nvidia_cspmu.c              |  23 +-
 drivers/perf/arm_pmuv3.c                           |   2 +-
 drivers/perf/bcm5301x_axi_pmu.c                    | 452 +++++++++++++++++
 drivers/perf/fsl_imx9_ddr_perf.c                   |   8 +-
 drivers/perf/marvell_cn10k_ddr_pmu.c               |   2 +-
 drivers/perf/nvidia_t410_c2c_pmu.c                 |   2 +-
 drivers/perf/qcom_l3_pmu.c                         |  12 +
 drivers/perf/starfive_starlink_pmu.c               |   4 +-
 drivers/resctrl/mpam_devices.c                     |  81 ++-
 drivers/resctrl/mpam_internal.h                    |   2 -
 drivers/resctrl/mpam_resctrl.c                     |  96 ++--
 drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c      | 102 ++--
 include/asm-generic/barrier.h                      | 164 +++++++
 include/clocksource/arm_arch_timer.h               |   8 +-
 include/linux/arm_sdei.h                           |   4 +-
 include/linux/atomic.h                             |  10 +
 include/linux/atomic/atomic-long.h                 |  18 +-
 scripts/atomic/gen-atomic-long.sh                  |  16 +-
 tools/testing/selftests/arm64/Makefile             |  45 +-
 tools/testing/selftests/arm64/README               |   2 +-
 tools/testing/selftests/arm64/fp/Makefile          |  17 +-
 tools/testing/selftests/arm64/fp/asm-utils-linux.S | 181 +++++++
 tools/testing/selftests/arm64/fp/asm-utils.S       |  36 --
 tools/testing/selftests/arm64/fp/fp-pidbench.S     |   6 +-
 tools/testing/selftests/arm64/fp/fpsimd-test.S     | 121 +----
 tools/testing/selftests/arm64/fp/sve-test.S        | 144 +-----
 tools/testing/selftests/arm64/fp/vec-syscfg.c      |   2 +-
 tools/testing/selftests/arm64/fp/za-test.S         | 144 +-----
 tools/testing/selftests/arm64/fp/zt-test.S         | 137 +-----
 tools/testing/selftests/arm64/gcs/Makefile         |   2 +-
 .../testing/selftests/arm64/gcs/gcs-uring-worker.c | 255 ++++++++++
 tools/testing/selftests/arm64/poe/.gitignore       |   2 +
 tools/testing/selftests/arm64/poe/Makefile         |   6 +
 tools/testing/selftests/arm64/poe/poe_futex.c      |  70 +++
 tools/testing/selftests/arm64/ptrace/Makefile      |  12 +
 .../testing/selftests/arm64/ptrace/ptrace_common.h | 101 ++++
 .../selftests/arm64/ptrace/rseq_syscall_pc.c       | 130 +++++
 .../selftests/arm64/ptrace/rseq_syscall_pc.h       |  22 +
 .../selftests/arm64/ptrace/rseq_syscall_pc_asm.S   |  45 ++
 .../arm64/ptrace/single_step_signal_handler.c      | 121 +++++
 .../selftests/arm64/ptrace/single_step_spsr_ss.c   |  79 +++
 .../arm64/ptrace/single_step_syscall_stop.c        | 138 ++++++
 .../selftests/arm64/ptrace/sysemu_singlestep.c     | 172 +++++++
 .../selftests/arm64/signal/test_signals_utils.c    |   2 +-
 tools/testing/selftests/breakpoints/.gitignore     |   1 +
 135 files changed, 4276 insertions(+), 1527 deletions(-)
 create mode 100644 Documentation/admin-guide/perf/bcm5301x-axi-pmu.rst
 create mode 100644 Documentation/devicetree/bindings/perf/arm,bus-monitor-unit.yaml
 create mode 100644 Documentation/devicetree/bindings/perf/brcm,bcm5301x-axi-pmu.yaml
 create mode 100644 drivers/perf/arm_cspmu/arm-bmu.c
 create mode 100644 drivers/perf/arm_cspmu/arm_syspmu.c
 create mode 100644 drivers/perf/bcm5301x_axi_pmu.c
 create mode 100644 tools/testing/selftests/arm64/fp/asm-utils-linux.S
 create mode 100644 tools/testing/selftests/arm64/gcs/gcs-uring-worker.c
 create mode 100644 tools/testing/selftests/arm64/poe/.gitignore
 create mode 100644 tools/testing/selftests/arm64/poe/Makefile
 create mode 100644 tools/testing/selftests/arm64/poe/poe_futex.c
 create mode 100644 tools/testing/selftests/arm64/ptrace/Makefile
 create mode 100644 tools/testing/selftests/arm64/ptrace/ptrace_common.h
 create mode 100644 tools/testing/selftests/arm64/ptrace/rseq_syscall_pc.c
 create mode 100644 tools/testing/selftests/arm64/ptrace/rseq_syscall_pc.h
 create mode 100644 tools/testing/selftests/arm64/ptrace/rseq_syscall_pc_asm.S
 create mode 100644 tools/testing/selftests/arm64/ptrace/single_step_signal_handler.c
 create mode 100644 tools/testing/selftests/arm64/ptrace/single_step_spsr_ss.c
 create mode 100644 tools/testing/selftests/arm64/ptrace/single_step_syscall_stop.c
 create mode 100644 tools/testing/selftests/arm64/ptrace/sysemu_singlestep.c
