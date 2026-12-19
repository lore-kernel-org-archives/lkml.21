Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672592;
	b=uEk5C5n/1RwBXA5HK61UaIdz426ejoystzVcP5AdlZhFMosEEdDpziIqtk7qmQyYUHkS
	 9BtFmndNDfwPNliQmRNw7tYjZMv59A7e6indeCFPJh+5hDBY9UqFQdbFDNBjRqPMwrC/h
	 16w1wQcmAHdmvwip5YJ1KyHYijwPiFU+sNbkUeYSuovBm4bW9tMOkqU+SdGyTKZnAsbBy
	 MOjpi/kUL17k3rkYxR3wrFKnIK6ojnr4tufS6yGtAqHW9FNYgsvdmJGEpj0geK3KbifyU
	 zegApIL/S7GKncrqJBewNvgwXciaN/Opx+p0w/BnXMUEJFmD/O/RrqNk46Mc5y2LuWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672592;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=s9m4u3fEr+1e3IGNhdmERY0wCxjWCiEcVkXkqZqVoRk=;
	b=f+C7BhUzxZLM56bDyToFbZCzwwxyzcApROlyrHgiDqti8M+El0bge9td1S53RQx415l+
	 W88K/9LekRjoEkIXysosaJ08XL4VcJ2JWpGKrjY4pmJYfY8Lw7jjcMvH+0aSJ3peVI3X7
	 vxqbQZZyKpaE40bsC2ZxWvatUv35VwrrM0q4ThXn+yoOVEIUMiV+gFWv3JWinc5BOLRMC
	 F3+kkUlkJC0MulllqUC07x39jOx41sVxWG+BAPKFZykEDisFLFMTbiUkLhsOoflzxU4f1
	 LKBGRdXNvSYGr03tcK0MAsDqQMb5jFYd3SsWdxbVaIZWbZHh26DtnmqRqhKtlamxlZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCDVHXii;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DF6606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCDVHXii
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52DC81F000D9;
	Sat, 19 Dec 2026 09:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797672592;
	bh=s9m4u3fEr+1e3IGNhdmERY0wCxjWCiEcVkXkqZqVoRk=;
	h=Date:From:To:Cc:Subject;
	b=KCDVHXiilqgvaIn76M5El6KWCWD9C0PbZuSKIwQftdOtz6Fnp/v2vwz5cp3RtWCT/
	 mujrOE6yGqnf9EMhwy7+vQReNHTdWzKhs7KImsNayzOUIAqZrIdVlIPRFwkftK0ZOY
	 qxnt0tzkmabp0UPUWhJCOuYQ0b/yJci++t/+VDY0g82+FK19OsJ6l2C/zhpFL6+98B
	 ebHgY3EdXF8ytLAKqq6Qm2IGNrmzoRjiar2cs4JHyghOLMu016jn5YtOimOsNX3GGz
	 tD9RJgB7S27JGAiOnlZG/3+ziiEu+uXY3y66iArf3FpJ5uuSL5Pqg790LKRZhPPSTw
	 N9zGDf6ZeGRHQ==
Date: Sat, 19 Dec 2026 10:29:47 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, the arch/x86 maintainers <x86@kernel.org>,
	Peter Zijlstra <a.p.zijlstra@chello.nl>,
	Andrew Morton <akpm@linux-foundation.org>,
	Juergen Gross <jgross@suse.com>
Subject: [GIT PULL] MSR API updates for v7.5
Message-ID: <ayZOiyz0sN1rZINK@gmail.com>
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

Linus,

Please pull the latest core/msr Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git core-msr-2026-12-19

for you to fetch changes up to 88f56177794cc5043458a34c59af9988e0bcd2a3:

MSR API refactoring/cleanup/simplification, by Juergen Gross.

Remove the old 32-bit APIs and their residual usages, and modernize
the 64-bit API.

The largest change in the 64-bit MSR API is the change to a more
regular function call syntax:

  treewide: Convert rdmsrq() from a macro to an inline function

  - rdmsrq(msr,val)
  + val = rdmsrq(msr)

Which we handled as a tree-wide change, as it affects drivers too.

MERGE NOTES:

A single semantic conflict was found in -next testing, when merging
with the linux-pm tree:

 https://lore.kernel.org/all/20261124145646.3655959-1-sashal@kernel.org/

Which is due to the introduction of a new rdmsrq() use in linux-pm.
The fix patch should be picked up when pulling the second one of
the linux-pm and this tree.

 Thanks,

	Ingo

------------------>
Juergen Gross (18):
      x86/cpu: Fix coding style violation
      x86/msr: Remove unused wrmsr_safe()
      x86/msr: Remove unused rdmsr_safe()
      ata: pata_cs553X: Stop using 32-bit MSR interfaces
      agp/nvidia: Stop using 32-bit MSR interfaces
      fbdev/geode: Stop using 32-bit MSR interfaces
      hw_random/via-rng: Stop using 32-bit MSR interfaces
      drivers/gpio: Stop using 32-bit MSR interfaces
      x86/msr: Remove unused wrmsr()
      x86/msr: Remove unused rdmsr()
      treewide: Convert rdmsrq() from a macro to an inline function
      x86/msr: Simplify some rdmsrq() use cases
      x86/msr: Switch users of native_wrmsr() to native_wrmsrq()
      x86/msr: Remove native_wrmsr()
      x86/msr: Switch users of native_rdmsr() to native_rdmsrq()
      x86/msr: Remove native_rdmsr()
      x86/msr: Switch native_wrmsrq() from macro to inline function
      msr: Replace rdmsr()/wrmsr() in comments


 Documentation/arch/x86/microcode.rst               |  2 +-
 arch/x86/coco/sev/core.c                           |  2 +-
 arch/x86/coco/sev/internal.h                       |  7 +--
 arch/x86/events/amd/brs.c                          |  4 +-
 arch/x86/events/amd/core.c                         |  8 +---
 arch/x86/events/amd/ibs.c                          | 32 ++++++-------
 arch/x86/events/amd/lbr.c                          | 16 ++-----
 arch/x86/events/amd/power.c                        |  8 ++--
 arch/x86/events/amd/uncore.c                       |  4 +-
 arch/x86/events/core.c                             | 20 ++++----
 arch/x86/events/intel/core.c                       | 17 +++----
 arch/x86/events/intel/cstate.c                     |  5 +-
 arch/x86/events/intel/ds.c                         |  2 +-
 arch/x86/events/intel/knc.c                        | 10 ++--
 arch/x86/events/intel/lbr.c                        | 31 ++++--------
 arch/x86/events/intel/p4.c                         |  6 +--
 arch/x86/events/intel/p6.c                         |  4 +-
 arch/x86/events/intel/pt.c                         | 12 ++---
 arch/x86/events/intel/uncore.c                     |  6 +--
 arch/x86/events/intel/uncore_nhmex.c               |  4 +-
 arch/x86/events/intel/uncore_snb.c                 |  2 +-
 arch/x86/events/intel/uncore_snbep.c               |  6 +--
 arch/x86/events/msr.c                              |  2 +-
 arch/x86/events/perf_event.h                       |  6 +--
 arch/x86/events/rapl.c                             |  6 +--
 arch/x86/events/zhaoxin/core.c                     | 10 ++--
 arch/x86/hyperv/hv_apic.c                          |  9 ++--
 arch/x86/hyperv/hv_init.c                          | 26 +++++-----
 arch/x86/hyperv/hv_spinlock.c                      |  2 +-
 arch/x86/include/asm/apic.h                        |  7 +--
 arch/x86/include/asm/debugreg.h                    |  6 +--
 arch/x86/include/asm/fsgsbase.h                    |  2 +-
 arch/x86/include/asm/kvm_host.h                    | 10 ----
 arch/x86/include/asm/microcode.h                   |  6 +--
 arch/x86/include/asm/msr.h                         | 55 ++++------------------
 arch/x86/include/asm/paravirt.h                    | 26 +---------
 arch/x86/include/asm/shared/msr.h                  |  2 +-
 arch/x86/kernel/apic/apic.c                        | 14 +++---
 arch/x86/kernel/apic/apic_numachip.c               |  6 +--
 arch/x86/kernel/cet.c                              |  2 +-
 arch/x86/kernel/cpu/amd.c                          | 14 +++---
 arch/x86/kernel/cpu/aperfmperf.c                   |  8 ++--
 arch/x86/kernel/cpu/bugs.c                         | 12 ++---
 arch/x86/kernel/cpu/bus_lock.c                     |  8 ++--
 arch/x86/kernel/cpu/centaur.c                      |  8 ++--
 arch/x86/kernel/cpu/common.c                       | 12 ++---
 arch/x86/kernel/cpu/feat_ctl.c                     |  6 +--
 arch/x86/kernel/cpu/hygon.c                        |  4 +-
 arch/x86/kernel/cpu/intel.c                        | 12 ++---
 arch/x86/kernel/cpu/intel_epb.c                    |  4 +-
 arch/x86/kernel/cpu/mce/amd.c                      |  4 +-
 arch/x86/kernel/cpu/mce/core.c                     |  8 ++--
 arch/x86/kernel/cpu/mce/inject.c                   |  2 +-
 arch/x86/kernel/cpu/mce/intel.c                    | 18 +++----
 arch/x86/kernel/cpu/mce/p5.c                       |  8 ++--
 arch/x86/kernel/cpu/mce/winchip.c                  |  2 +-
 arch/x86/kernel/cpu/microcode/amd.c                |  4 +-
 arch/x86/kernel/cpu/microcode/core.c               |  4 +-
 arch/x86/kernel/cpu/microcode/intel.c              |  2 +-
 arch/x86/kernel/cpu/mshyperv.c                     |  6 +--
 arch/x86/kernel/cpu/mtrr/amd.c                     |  4 +-
 arch/x86/kernel/cpu/mtrr/cleanup.c                 |  4 +-
 arch/x86/kernel/cpu/mtrr/generic.c                 | 32 ++++++-------
 arch/x86/kernel/cpu/mtrr/mtrr.c                    |  2 +-
 arch/x86/kernel/cpu/resctrl/core.c                 |  2 +-
 arch/x86/kernel/cpu/resctrl/monitor.c              |  4 +-
 arch/x86/kernel/cpu/resctrl/pseudo_lock.c          |  8 ++--
 arch/x86/kernel/cpu/resctrl/rdtgroup.c             |  2 +-
 arch/x86/kernel/cpu/topology.c                     |  2 +-
 arch/x86/kernel/cpu/topology_amd.c                 |  4 +-
 arch/x86/kernel/cpu/transmeta.c                    |  8 ++--
 arch/x86/kernel/cpu/tsx.c                          | 10 ++--
 arch/x86/kernel/cpu/umwait.c                       |  2 +-
 arch/x86/kernel/cpu/zhaoxin.c                      |  4 +-
 arch/x86/kernel/fpu/core.c                         |  2 +-
 arch/x86/kernel/hpet.c                             |  2 +-
 arch/x86/kernel/kvm.c                              |  2 +-
 arch/x86/kernel/mmconf-fam10h_64.c                 |  6 +--
 arch/x86/kernel/process.c                          |  4 +-
 arch/x86/kernel/process_64.c                       | 14 +++---
 arch/x86/kernel/shstk.c                            |  8 ++--
 arch/x86/kernel/traps.c                            |  4 +-
 arch/x86/kernel/tsc.c                              |  2 +-
 arch/x86/kernel/tsc_msr.c                          |  6 +--
 arch/x86/kernel/tsc_sync.c                         |  6 +--
 arch/x86/kvm/msrs.c                                |  2 +-
 arch/x86/kvm/svm/pmu.c                             |  4 +-
 arch/x86/kvm/svm/svm.c                             |  6 +--
 arch/x86/kvm/vmx/main.c                            |  2 +-
 arch/x86/kvm/vmx/nested.c                          |  4 +-
 arch/x86/kvm/vmx/pmu_intel.c                       |  8 ++--
 arch/x86/kvm/vmx/sgx.c                             |  6 +--
 arch/x86/kvm/vmx/tdx.c                             |  2 +-
 arch/x86/kvm/vmx/vmx.c                             | 40 ++++++++--------
 arch/x86/kvm/x86.c                                 |  6 +--
 arch/x86/lib/insn-eval.c                           |  6 +--
 arch/x86/lib/msr-smp.c                             |  2 +-
 arch/x86/mm/pat/memtype.c                          |  2 +-
 arch/x86/pci/amd_bus.c                             |  8 ++--
 arch/x86/platform/olpc/olpc-xo1-rtc.c              |  6 +--
 arch/x86/platform/olpc/olpc-xo1-sci.c              |  2 +-
 arch/x86/power/cpu.c                               | 10 ++--
 arch/x86/realmode/init.c                           |  2 +-
 arch/x86/virt/hw.c                                 |  8 ++--
 arch/x86/virt/svm/sev.c                            | 22 ++++-----
 arch/x86/virt/vmx/tdx/tdx.c                        |  2 +-
 arch/x86/xen/suspend.c                             |  2 +-
 drivers/acpi/processor_perflib.c                   |  2 +-
 drivers/ata/pata_cs5535.c                          | 24 +++++-----
 drivers/ata/pata_cs5536.c                          | 17 ++++---
 drivers/char/agp/nvidia-agp.c                      | 32 ++++++-------
 drivers/char/hw_random/via-rng.c                   | 29 ++++++------
 drivers/cpufreq/acpi-cpufreq.c                     |  8 ++--
 drivers/cpufreq/amd-pstate.c                       |  4 +-
 drivers/cpufreq/e_powersaver.c                     | 20 ++++----
 drivers/cpufreq/intel_pstate.c                     | 26 +++++-----
 drivers/cpufreq/longhaul.c                         | 12 ++---
 drivers/cpufreq/longrun.c                          | 16 +++----
 drivers/cpufreq/powernow-k7.c                      | 10 ++--
 drivers/cpufreq/powernow-k8.c                      |  8 ++--
 drivers/cpufreq/speedstep-centrino.c               |  4 +-
 drivers/cpufreq/speedstep-lib.c                    | 14 +++---
 drivers/edac/amd64_edac.c                          |  6 +--
 drivers/edac/intel-bff.c                           |  4 +-
 drivers/gpio/gpio-cs5535.c                         | 10 ++--
 drivers/hv/mshv_vtl_main.c                         |  2 +-
 drivers/hwmon/hwmon-vid.c                          |  4 +-
 drivers/idle/intel_idle.c                          | 26 +++++-----
 drivers/misc/cs5535-mfgpt.c                        |  6 +--
 drivers/mtd/nand/raw/cs553x_nand.c                 |  6 +--
 drivers/platform/x86/intel/ifs/load.c              | 15 +++---
 drivers/platform/x86/intel/ifs/runtest.c           |  8 ++--
 drivers/platform/x86/intel/pmc/cnp.c               |  2 +-
 .../x86/intel/speed_select_if/isst_if_mbox_msr.c   |  6 +--
 .../x86/intel/speed_select_if/isst_tpmi_core.c     |  2 +-
 drivers/platform/x86/intel_ips.c                   | 20 ++++----
 drivers/powercap/intel_rapl_msr.c                  |  2 +-
 drivers/thermal/intel/intel_hfi.c                  |  8 ++--
 drivers/thermal/intel/therm_throt.c                | 22 ++++-----
 drivers/thermal/intel/x86_pkg_temp_thermal.c       |  6 +--
 drivers/video/fbdev/geode/display_gx.c             |  8 ++--
 drivers/video/fbdev/geode/gxfb_core.c              |  2 +-
 drivers/video/fbdev/geode/lxfb_ops.c               | 50 ++++++++++----------
 drivers/video/fbdev/geode/suspend_gx.c             | 24 +++++-----
 drivers/video/fbdev/geode/video_gx.c               |  8 ++--
 include/linux/cs5535.h                             | 10 ++--
 146 files changed, 598 insertions(+), 732 deletions(-)
