Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437417;
	b=cnVPLV8sn4nJ3Zn0HHh1fdwv6nRWUy7HL6DrQe4ICs2momM42sDiPvLN8W7i1wNF4SMQ
	 cr2j0icP+o6Va0yNwOQUSs8qlVhR70zC+S4j4w/iL4vNKj6w/T7yUkxWgDq6HLihJiUoW
	 SKpX4VU+K0Lhn66XJB35qRmKOP3OrAaJ60KSlQHX4grgAr874ghnHXSUFGJgyre9wEmag
	 Xuuwy7MWCnHp9Kp479TT9Be7vMs3wcgaU1fYXkZ1+AOeNu2Zb7jF+xt/eglPYYAwc/ByG
	 adUzG+Nrihwa6qrtChfAKda0dtubGipH2uxIDNV2ySTk4HIDPjAZ040nHJKsfSJg21w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437417;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2WCjlRwKBktbkuUpf4W4o/c5c2H0brmaiL76kQOcbl4=;
	b=a58JlIUYP54QYhc1jmO0ZyhroB+wv9LIyO8m9fnUs2WG+u9IM+DQdb6gjXyELJqfDCsk
	 kD6c2RX25JYHw/6HqW7rATba0onX8dGBsPvU+rmuOp2eXvbPBG0JYTpb4wteOX+S8mXQG
	 3u3vhv7869q5t5a5lE0o230+jw0HR+dKIh32rDZhzc29CQF5Vy6qd7/bvrhuwNuimfAZC
	 x9hnjz55T4AvWQMEqy4vtQ+2JPA39T3vZEDbZZfqX+ol/qyYPQIHHc89LeMhAsnyoYwWr
	 cAacNaFlrkkfKAzssVHemBh59itQJqjXFOnytCzfS3Fxz7NZhqeOKBoyOBd2tagKJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7494606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7494606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f712c0186cso29086165ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:56:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437416; x=1799042216;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WCjlRwKBktbkuUpf4W4o/c5c2H0brmaiL76kQOcbl4=;
        b=twyvXoRPXmw4yDgnAfMxzz8lRdFZAEGiWTn3z2rRRFxeDG+2EEqj0oBn37lkjPoo48
         3ZqseuqLZwPHI+exM4MfqnWpWjzAYURhIpR4PmBzeZRMpYoTxWpAUwdTgatJ2MDOtA6q
         WxHy/mGluGfD9hn2eyQlyhboieI0+k84erD+Ne7PHK7MnWXmvgKQBtg/1tsfouW11H93
         L+Fx2LEz+Jig+atkXVsBOUUV0UsR73IAEtiK/C6UPD7yEQ/FyIVHG+NzvDHSMLnF9MfF
         duNpOoiE/1m7GdXuEm0e5lRNZ3DF2F/QOrAAtsJZ4IorogbmH1nLDOZ4QdK74G+HtY54
         PhBA==
X-Forwarded-Encrypted: i=1; AL+hErEpT9KeOeiqaHX16IrkKjYCM9W+Qbpjg7p6cceOsEmXMvNLt9YGgWdKQCnbBN+Tzq3rhDZepi1AmL9e6fw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhbjtHECG+lob8eD2BNr7FIR8AxK1VADJ/gXP6wk6jK6uL15Ez
	GidAOP+2VtSAXmPkCLR1etH28VYEJW9aEYaBQeONLBeyq63oFv8kOI/q
X-Gm-Gg: AZFdTZeY6nmjDcZAniIJDHmmvE8DpdtTVzquqJHGhVVTEimRSHIJuqW2qvMmRGjgC6z
	l8geVB2GtUjXjFYi1rfwaqFFvFKY5TK0AQSGGJ0Gu2MJQ+U4krhJkMXomdR0I8ThhMvDiGO1U6I
	+ez5Ok45HFnFFMnPR42vjOkO6osPNXo2YO/OPBlYKiaKG961oZU05/0YrFkncwaQLa9Cl8lWjBv
	nr0BIm/mhUggmmOL7DpM4W+iMcWifQrAsP7WL4352pre+Zopo8sd8T06Q2SIEewsS/KmGFXjSdx
	WcByWKT8o4q8YwDyvr7/QrAApSTsscVpm8Qw0MYzHz/JW97VtnFV3XnXWfbm13WDm6ttDKdPRL1
	r2oU0z8Fw3/1+u6Uopv3wqr01La3Qp/iw9snySGBECCGGMBlB0F370vUM30oZETfV9/TiFGXgVJ
	RGNxQJd+2BuMh2zQtFGsJTBEW06K3U5/mIfaCDWYRqNY0aeS9ImDrFC4hqFuEcJVx/Wzj+Lh9Ys
	fXGuutfzcgzzq1WRKnpGHID9s+0AkmkFJen/rjNsj6JMF+DXMIrR0X3vu+JrK05GXzplBsHiRHz
	ul22km1WJ00Jp5O5ZCxTCmxQhjm9aK0bfRg3nt2vzWb9FYGYBlYZUE5W5geykSnTS/Tk48Q3ZGQ
	D
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr15341580a91.30.1798437415960;
        Sun, 27 Dec 2026 21:56:55 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:56:55 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Mon, 28 Dec 2026 13:56:39 +0800
Message-Id: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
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

On arm64 servers running Linux mainline (v7.4-20045-ga79543c10b20, commit
a79543c10b20) with the Buddy hardlockup detector, SDEI cross-CPU NMI
service (drivers/firmware/arm/sdei_nmi.c), and SBSA GWDT resume WOR
restoration (commit 2c79eb9cc6b6 ("watchdog: sbsa_gwdt: restore WOR on
resume")), several structural blind spots and lifecycle gaps remain:

  - Touch livelocks: IRQ-disabled loops calling touch_nmi_watchdog()
    can blind the hardlockup detector indefinitely.
  - Virtualized guests: arm64 lacks kvm_check_and_clear_guest_paused()
    and can emit false-positive lockups after host pause/steal bursts.
  - Panic/kdump window: hardware watchdogs such as sbsa_gwdt lack
    WDOG_STOP_ON_PANIC to avoid resetting the machine mid-kdump after
    a kernel panic.
  - CPU hotplug stalls: wait_for_ap_thread() waits indefinitely without
    reporting the stuck cpuhp step name or dumping the wedged AP stack.
  - PMU counter contention: pinned userspace cycle events can steal
    PMCCNTR_EL0 when CONFIG_HARDLOCKUP_DETECTOR_PERF is enabled.
  - Idle / nohz_full blind spots: remote hardlockup reports omit target
    idle/tick context to flag illegal WFI hangs, and isolated nohz_full
    cores lack a zero-jitter external heartbeat watchdog.

This 7-patch series closes each gap without touching steady-state hot
paths, updates sysctl/kernel-parameter documentation, and adds 12
per-patch KUnit unit/white-box tests plus deterministic LKDTM
fault-injection triggers.

Architecture compatibility:
  - Baseline: complies with the arm64 single-image model and runs on
    ARMv8.0-A and later without compile-time architecture version gates.
  - FEAT_PMUv3p5 (ARMv8.5+): arm_pmuv3 probes 64-bit counter support at
    runtime via armv8pmu_has_long_event(). On pre-ARMv8.5 PMUs, standard
    CPU_CYCLES events fall back to 32-bit GP counters while 64-bit
    direct user-access cycle events return -EOPNOTSUPP/-EAGAIN rather
    than truncating; arm_pmuv3.reserve_cycle_for_watchdog=0 restores the
    legacy PMCCNTR_EL0 allocation policy if needed.
  - PV_TIME_ST / firmware / GIC: kvm_check_and_clear_guest_paused()
    short-circuits via static_branch_unlikely(&paravirt_steal_enabled)
    on bare metal or hypervisors without SMCCC PV_TIME_ST. GICv3
    Pseudo-NMI, EL3 SDEI v1.0, and SBSA GWDT are probed/enabled on
    demand and do not block platforms lacking them.

Testing:
  - Platform & configs: qemu-system-aarch64 8.2.2 (virt with EL3 SDEI
    v1.0 / PV_TIME_ST and sbsa-ref with SBSA GWDT) across Buddy+SDEI,
    Perf+GICv3 Pseudo-NMI, nmi_watchdog=0, and nohz_full=2-3.
  - KUnit: watchdog-hardlockup-debug 12/12 passed.
  - Fault injection (LKDTM + QMP):
      * touch_nmi_watchdog() livelock caught at budget=2 (0 alerts at
        budget=0 legacy control).
      * PV_TIME_ST + QMP stop/cont VM pause suppressed false lockups.
      * sbsa_gwdt WDOG_STOP_ON_PANIC prevented hardware reset during
        panic (wdt=10s < panic=15s) and preserved ramoops across reboot.
      * cpuhp AP stall reported the exact step name at 3s with an SDEI
        backtrace and completed cleanly once unblocked.
      * arm_pmuv3 PMCCNTR_EL0 reservation kept 4 concurrent userspace
        pinned cycle events working via GP counter fallback.
      * Illegal WFI, PSTATE.I=1, and nohz_full heartbeat stalls were
        detected with accurate SDEI cross-CPU backtraces.
  - Sanity performance check: 5 interleaved A/B QEMU TCG runs (base vs
    patched) across getpid, clock_gettime, pipe context switch, 4-vCPU
    compute, perf_event_open(CPU_CYCLES), and CPU hotplug completed
    with 0 errors and no measurable regression; all added logic sits on
    0.25-1 Hz slow paths or behind static branches. In-kernel
    microbenchmark medians (debugfs watchdog_bench): touch_budget_allow
    123.94 ns/call, kvm_guest_paused 3882.08 ns/call, nohz_hb_kick
    183.64 ns/call, nohz_hb_check_one 111.41 ns/call.
  - Static checks: scripts/checkpatch.pl --strict passed with 0 errors,
    0 warnings, and 0 checks (except the 2 expected FILE_PATH_CHANGES
    MAINTAINERS notices for newly added arch/arm64/include/asm/kvm_para.h
    and kernel/watchdog_kunit.c); scripts/kernel-doc -none reported 0
    warnings.

Hongyu Xie (7):
  watchdog: add touch budget limit to detect touch_nmi_watchdog()
    livelocks
  arm64: paravirt: implement kvm_check_and_clear_guest_paused() via
    PV_TIME_ST
  watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
  cpu/hotplug: add AP state transition stall timeout and backtrace
    diagnostics
  perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
  watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat
    monitor
  lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup
    fault-injection tests

 .../admin-guide/kernel-parameters.txt         |  46 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  28 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 ++
 arch/arm64/include/asm/paravirt.h             |   7 +
 arch/arm64/kernel/paravirt.c                  | 110 ++++
 drivers/misc/lkdtm/bugs.c                     | 103 +++++
 drivers/perf/arm_pmuv3.c                      |  41 +-
 drivers/watchdog/sbsa_gwdt.c                  |  10 +-
 drivers/watchdog/watchdog_core.c              |  62 +++
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  18 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  15 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 102 +++-
 kernel/watchdog.c                             | 326 +++++++++++-
 kernel/watchdog_kunit.c                       | 485 ++++++++++++++++++
 lib/Kconfig.debug                             |  14 +
 19 files changed, 1397 insertions(+), 26 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0

