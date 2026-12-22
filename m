Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959571;
	b=bTg+KSf4zvdVitnXYCLFKZ8M9BV+BtORW0ks50bIsPt4Rdhb3ifKQqZIvdcR0URO9kPp
	 ldR3pz5AwZZWRAgbKLeV+Pb6exF4sHqwxHsWauY5q8KitLk3h/bC1d+h7iXuGNZD7VXpt
	 GRvsxpmVfIzKGPXLD7J/CK/vLzKLe5fEAbhBNzxEszacteExRDA9QrO6L9/2S/EU8kJpa
	 4nVL+T/hMxAQCDToHdbMgEIl4GSOwRSwDK8tvkyyAcxPLyzPGDmiBN2eORlNa9bmC9Xmz
	 57NiG5Q7ytDWabpQrzz/VMdFWci84TOVZ2skGWqwgDCf/4F5UfdjtTAIaewzCORk0SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959571;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=M9oN8MFIgrJv1SUMn0uWA0f1MrLyXU5fFcZA5D03qFg=;
	b=KTlwcWmytrL+lIrupg+OHwi04XgkwYAPeu3zcmNbmspBxvr8RZ2p6+V622X4OD6Zk9yz
	 mY6FeqfNfZ3iFIGBnISDAtcjsuW4zc3QWXzhmsQZk7DzmDtIsjSLolzkzyUtpioi73KB/
	 6m6UllupwX19CIeP3TgYddFuO3r53NTirGiUPLQpe0/K8fTsXqtBH24wEX5XAfjs9Cl55
	 oFIf6vhk8854u/IgwFMyCH1WZrUm4IEvdhY6KfvhMx+mtFgJnAa1ynfaLh7KmhwE4d02U
	 OgnijK1vHS5kNh1B0COZWYI8jnOnKHIyRtP2go3oCOrggwlznllcHu7fXQx0J04RPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUrSjm9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA4F606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUrSjm9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3061A1F000DA;
	Tue, 22 Dec 2026 17:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959571;
	bh=M9oN8MFIgrJv1SUMn0uWA0f1MrLyXU5fFcZA5D03qFg=;
	h=Date:From:To:cc:Subject;
	b=LUrSjm9mjre90XGXpjgrKpnuUXSq/te7Pepg/SWo57ooeDMI8Ygf/fidRyYZ8U7kk
	 5UC631WNVF/zKhysZcQ9ymtQtJYQgvKGqYzCrOY5E7aMjeyTss7EIEypFeiZtMw+Fa
	 wO9QSr3Wl4qQCgT8ZI5/iK1/RLzbUuLYrM4m991E42p70osOwIMECL6ObsaGq4Dxwx
	 htGm5RFnZH/daaVq9L6PgIDKop127iS6DF65R5HHMVWI03TLnc5/77KOk3jRDRkcO0
	 YEHbJ9ng+s0bu6/B8JcskSX5wh/+cdA5H7UjAh66UO4dpup/Zf+oWMvQqdzwQVRi5V
	 lN4TTTfT7B3Kg==
Date: Tue, 22 Dec 2026 10:12:45 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: torvalds@linux-foundation.org
cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] RISC-V updates for v7.5-rc1
Message-ID: <9fc5b163-4f15-3c9d-f5ab-140655899fb6@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1366516174-1797959571=:322507"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1366516174-1797959571=:322507
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: 8BIT

Linus,

Please pull these RISC-V updates for v7.5-rc1.  Nothing too unusual
here from a maintenance point of view, aside from modifying the DMA
drivers' Kconfig file to build one of those drivers as a module by
default when a RISC-V SoC architecture that uses it is selected. 

Happy holidays,


- Paul


The following changes since commit fc91dacd0c2b4f9ca7e0ce30016f5aee6256cba5:

  riscv: mm: reserve the DTB before scanning reserved memory (2026-11-21 12:27:09 -0700)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux tags/riscv-for-linus-7.5-mw1

for you to fetch changes up to 5789f030ad976beaa78f5231fca6a6c0409853ea:

  riscv: hwprobe: Document that keys describe the user-mode environment (2026-12-14 21:07:38 -0700)

----------------------------------------------------------------
RISC-V updates for v7.5-rc1

- Add support for performance monitoring counter delegation from
  monitor-mode firmware to Linux

- Support write-combining mmap() on prefetchable PCIe BARs when
  the Svpbmt or THeadMae vendor extensions are present

- Improve the way that ISA extensions are reported via hwprobe such
  that only extensions that are available for use by user-mode code
  are reported

- Remove CONFIG_RISCV_ISA_V_DEFAULT_ENABLE, in preparation for a
  larger cleanup of vector extension reporting and handling

- Improve RVA23 reporting in /proc/cpuinfo and hwprobe

- Reduce unnecessary register-based CSR writes of the sstatus.SIE bit
  in arch_local_irq_restore(), increasing performance of some
  workloads on some cores by 4%

- Force on_thread_stack() to be always inlined (similar to x86)

- Several fixes for various bugs, including, fixes in the SiFive
  ccache driver; interactions between KASAN and errata handling on
  MIPS P8700 boards; and a fix for a memory leak in an error path in
  apply_relocate_add()

- Improve diagnostic console messages when a core is not usable for boot

- Reconcile the RISC-V defconfig with the output of "make savedefconfig"

- Remove the concept of "ISA extension bundles," relying on superset
  extensions instead

- Enable the MMP PDMA driver to be built as a module by default when
  ARCH_SPACEMIT is set

----------------------------------------------------------------
Andrew Jones (1):
      riscv: cpu: Output isa bases lines in cpuinfo

Anton Blanchard (1):
      riscv: irqflags: Conditionally enable interrupts in arch_local_irq_restore()

Atish Patra (9):
      RISC-V: perf: Restructure the SBI PMU code
      RISC-V: perf: Modify the counter discovery mechanism
      RISC-V: perf: Add a mechanism to define legacy event encoding
      RISC-V: perf: Implement supervisor counter delegation support
      RISC-V: perf: Use config2/vendor table for event to counter mapping
      RISC-V: perf: Add legacy event encodings via sysfs
      RISC-V: perf: Add Qemu virt machine events
      tools/perf: Support event code for arch standard events
      tools/perf: Add RISC-V CounterIDMask event field

Avi Weiss (1):
      cache: sifive_ccache: skip disabled device tree nodes

Charlie Jenkins (1):
      RISC-V: perf: Skip PMU SBI extension when not implemented

Conor Dooley (1):
      riscv: remove RISCV_ISA_EXT_BUNDLE[_VALIDATE]

Guodong Xu (11):
      riscv: defconfig: drop unused legacy netfilter options
      riscv: defconfig: drop the removed NFS_V4_1 option
      dmaengine: mmp_pdma: enable by default for ARCH_SPACEMIT
      riscv: defconfig: drop the MMP_PDMA entry
      riscv: defconfig: drop IP_NF_TARGET_REDIRECT
      riscv: defconfig: drop default or selected options
      riscv: defconfig: list two crypto options as modules
      riscv: defconfig: move entries to match savedefconfig
      riscv: cpufeature: Introduce ISA bases bitmap and rva23u64 detection
      riscv: hwprobe: Introduce rva23u64 base behavior
      riscv: hwprobe: Document that keys describe the user-mode environment

Karl Mehltretter (2):
      riscv: errata: mips: Skip vendor extension lookup during early alternatives
      riscv: Always inline on_thread_stack()

Pengpeng Hou (1):
      cache: sifive_ccache: create debugfs after driver registration

Radim Krèmáø (6):
      riscv: hwprobe: Report FP extensions only when available
      riscv: hwprobe: Report Zicbom and Zicboz only when available
      riscv: hwprobe: Report Zicfilp and Zicfiss only when available
      riscv: hwprobe: Report Supm only when available
      riscv: hwprobe: Report XTheadVector only when available
      riscv: hwprobe: Report SiFive vector extensions only when available

Samuel Holland (1):
      riscv: Drop CONFIG_RISCV_ISA_V_DEFAULT_ENABLE

Troy Mitchell (1):
      riscv: pci: allow write-combining mmap of PCI BARs

Zishun Yi (1):
      riscv: Fix memory leak in apply_relocate_add

zhaogongyi (1):
      riscv: smp: Report an unusable boot CPU node

 Documentation/arch/riscv/hwprobe.rst               |   29 +
 arch/riscv/Kconfig                                 |   11 -
 arch/riscv/configs/defconfig                       |   21 +-
 arch/riscv/errata/mips/errata.c                    |    8 +-
 arch/riscv/include/asm/cpufeature.h                |   21 +-
 arch/riscv/include/asm/csr.h                       |    1 +
 arch/riscv/include/asm/hwcap.h                     |   13 +-
 arch/riscv/include/asm/irqflags.h                  |    3 +-
 arch/riscv/include/asm/pci.h                       |    9 +
 arch/riscv/include/asm/stacktrace.h                |    2 +-
 arch/riscv/include/asm/usercfi.h                   |    9 +-
 arch/riscv/include/asm/vendorid_list.h             |    6 +
 arch/riscv/include/uapi/asm/hwprobe.h              |    3 +-
 arch/riscv/kernel/cpu.c                            |   26 +
 arch/riscv/kernel/cpufeature.c                     |  203 +++-
 arch/riscv/kernel/module.c                         |   44 +-
 arch/riscv/kernel/smpboot.c                        |    4 +-
 arch/riscv/kernel/sys_hwprobe.c                    |  108 +-
 arch/riscv/kernel/vector.c                         |    2 +-
 .../kernel/vendor_extensions/sifive_hwprobe.c      |   14 +-
 .../riscv/kernel/vendor_extensions/thead_hwprobe.c |    5 +-
 drivers/cache/sifive_ccache.c                      |   13 +-
 drivers/dma/Kconfig                                |    1 +
 drivers/perf/Kconfig                               |   14 +-
 drivers/perf/riscv_pmu_sbi.c                       | 1141 ++++++++++++++++----
 include/linux/perf/riscv_pmu.h                     |    9 +-
 .../perf/pmu-events/arch/riscv/arch-standard.json  |   10 +
 tools/perf/pmu-events/jevents.py                   |   10 +-
 tools/testing/selftests/riscv/hwprobe/which-cpus.c |    2 +-
 29 files changed, 1399 insertions(+), 343 deletions(-)
 create mode 100644 tools/perf/pmu-events/arch/riscv/arch-standard.json

vmlinux size differences in bytes (from fc91dacd0c2b):
   text    data    bss      dec     hex  filename                             
 -37115  -13172  +5472   -44815   -af0f  vmlinux.defconfig.gcc-16             
 +23184   +2992    +96   +26272   +66a0  vmlinux.nosmp_defconfig.gcc-16       
 -35491   -9876  +2112   -43255   -a8f7  vmlinux.rv32_defconfig.gcc-16        
 +22428   +2652    +40   +25120   +6220  vmlinux.rv32_nosmp_defconfig.gcc-16  
  +1225    +124  +6216    +7565   +1d8d  vmlinux.nommu_virt_defconfig.gcc-16  
 -38011  -13012  +5472   -45551   -b1ef  vmlinux.defconfig.gcc-15             
 +23100   +2960   +160   +26220   +666c  vmlinux.nosmp_defconfig.gcc-15       
 -35851   -9704  +2112   -43443   -a9b3  vmlinux.rv32_defconfig.gcc-15        
 +22560   +2624    +40   +25224   +6288  vmlinux.rv32_nosmp_defconfig.gcc-15  
  +1273   -3972  +6216    +3517    +dbd  vmlinux.nommu_virt_defconfig.gcc-15  
 -34323  -13016  +5408   -41931   -a3cb  vmlinux.defconfig.gcc-14             
 +25248   +2956    +96   +28300   +6e8c  vmlinux.nosmp_defconfig.gcc-14       
 -32331   -9584  +2112   -39803   -9b7b  vmlinux.rv32_defconfig.gcc-14        
 +25552   +2596    +40   +28188   +6e1c  vmlinux.rv32_nosmp_defconfig.gcc-14  
  +1201     +60  +6216    +7477   +1d35  vmlinux.nommu_virt_defconfig.gcc-14  
 -42527  -12752  +5440   -49839   -c2af  vmlinux.defconfig.clang-20           
 +20876   +2232   +128   +23236   +5ac4  vmlinux.nosmp_defconfig.clang-20     
 -44955  -10132  +2048   -53039   -cf2f  vmlinux.rv32_defconfig.clang-20      
 +16060   +2128   +128   +18316   +478c  vmlinux.rv32_nosmp_defconfig.clang-20
  +1217    +124  +6144    +7485   +1d3d  vmlinux.nommu_virt_defconfig.clang-20
 -39831  -12688  +5416   -47103   -b7ff  vmlinux.defconfig.clang-19           
 +24324   +2696    +40   +27060   +69b4  vmlinux.nosmp_defconfig.clang-19     
 -42663   -9556  +2168   -50051   -c383  vmlinux.rv32_defconfig.clang-19      
 +19044   +2168   +112   +21324   +534c  vmlinux.rv32_nosmp_defconfig.clang-19
  +1357     +60  +6152    +7569   +1d91  vmlinux.nommu_virt_defconfig.clang-19
 -34943  -13088  +5408   -42623   -a67f  vmlinux.defconfig.gcc-13             
 +24996   +2928    +96   +28020   +6d74  vmlinux.nosmp_defconfig.gcc-13       
 -32515   -9768  +2112   -40171   -9ceb  vmlinux.rv32_defconfig.gcc-13        
 +24504   +2608    +40   +27152   +6a10  vmlinux.rv32_nosmp_defconfig.gcc-13  
  +1473   -3972  +6216    +3717    +e85  vmlinux.nommu_virt_defconfig.gcc-13  
 -39563  -12736  +5416   -46883   -b723  vmlinux.defconfig.clang-18           
 +20836   +2648    +40   +23524   +5be4  vmlinux.nosmp_defconfig.clang-18     
 -42507  -10148  +2168   -50487   -c537  vmlinux.rv32_defconfig.clang-18      
 +20236   +2112   +112   +22460   +57bc  vmlinux.rv32_nosmp_defconfig.clang-18
  +1365     +84  +6152    +7601   +1db1  vmlinux.nommu_virt_defconfig.clang-18
 -35611  -13072  +5408   -43275   -a90b  vmlinux.defconfig.gcc-12             
 +21440   +3028    +96   +24564   +5ff4  vmlinux.nosmp_defconfig.gcc-12       
 -33787   -9836  +2112   -41511   -a227  vmlinux.rv32_defconfig.gcc-12        
 +20408   +2792    +40   +23240   +5ac8  vmlinux.rv32_nosmp_defconfig.gcc-12  
  +1497  +12412  +6216   +20125   +4e9d  vmlinux.nommu_virt_defconfig.gcc-12  
 -39247  -12816  +5416   -46647   -b637  vmlinux.defconfig.clang-17           
 +20076   +2632    +40   +22748   +58dc  vmlinux.nosmp_defconfig.clang-17     
 -42951  -10284  +2168   -51067   -c77b  vmlinux.rv32_defconfig.clang-17      
 +19584   +2616   +112   +22312   +5728  vmlinux.rv32_nosmp_defconfig.clang-17
  +1273    +148  +6152    +7573   +1d95  vmlinux.nommu_virt_defconfig.clang-17
 -31227  -13264  +5408   -39083   -98ab  vmlinux.defconfig.gcc-11             
 +20396   +2452    +96   +22944   +59a0  vmlinux.nosmp_defconfig.gcc-11       
 -33319   -9876  +2112   -41083   -a07b  vmlinux.rv32_defconfig.gcc-11        
 +18660   +2272    +40   +20972   +51ec  vmlinux.rv32_nosmp_defconfig.gcc-11  
  +1441   -3972  +6152    +3621    +e25  vmlinux.nommu_virt_defconfig.gcc-11  
  -1230    +232     +8     -990    -3de  vmlinux.allnoconfig.gcc-15           
+281901   +7176  +3784  +292861  +477fd  vmlinux.allmodconfig.gcc-15          
  +1962    +104     +8    +2074    +81a  vmlinux.allnoconfig.clang-19         
+123109  +12820  +2144  +138073  +21b59  vmlinux.allmodconfig.clang-19        
--8323329-1366516174-1797959571=:322507--
