Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799729;
	b=fIERf+QsLupFdmvxozfNY9EnZkCZAH9Yy5nS4jSN+jzarssD8TGkZ9CL4sAu3Sn+U3TS
	 npguWMJe84g4m/I4RRVv/Ko2jF0vIYGrjXClNeFGQAp7pY/81qmBI/+JGgiQ3dNTSBcCK
	 fj29AQ+i2aurXpQ4BFFDFUOWJuGc/O4FcyjUxgs+XJljU/tG84fUF/SwJjFYbosx2+Klr
	 6bXOybesxEtIRa1Fr8LC9rGh/43yiQfSb0izcff3XPRP3gomJbN6KdK9y992DPOjW3cEu
	 9OZiKsg2bcG90tXY4ioxxCwqLnwv4pyrzTPHENjrnybk2pFXDSxt4XE+Vk7Q5mswzAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=skafZdMjpMPXssqm70KW7LL8PdZd47xu7x/HbirlNW0=;
	b=IHJtPwIRFHfDgll3T47WPYHgF0nIN7iTxuLDkWXeZMml2H85Dwdwa4k9YFyuNNR0oSPa
	 jQkjs7pnq3Jn/wCvK7DraRqk6qM+VWHPhegN7KrzZM0+bRYUyAPNcoaDkM1koml02jwK7
	 zfgyJA3bHWf+LATb2B1PCR63jopGsBjncc7Gy0atgxl5PyQiqo5Zyg1OKyTtC494vuLfh
	 K84ovifymbFOCpkFuMUN6Eg/cQwVzbOZWpzKLLSNRQyj74K0+ZfLiz+R/cRQ8S7l013nZ
	 k1zQTEXTCg7STU7eIaTcEK37lWDpg7OM4JPE/hbhM+emhz/0w7MsopetDu/MQazmFHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZF9x6D0l;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED430606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED430606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZF9x6D0l
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56c646b924so286662466b.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797799726; x=1798404526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skafZdMjpMPXssqm70KW7LL8PdZd47xu7x/HbirlNW0=;
        b=ZF9x6D0lRas68WHILlP6mrwLaenBnDeea+jouRqgAvYp+pS7OdlHWuts3u5lmDLdiu
         d6SbHhuQqZpDx+oTwIMtwzvQTGHfa5D8pByU2vCUm2Eic4Y2XXF5sxy16PXZE9tg+UFQ
         YKBgX3+9nUcIR2+034yQTZ1ZNkhOOfkZeZVwo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797799726; x=1798404526;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=skafZdMjpMPXssqm70KW7LL8PdZd47xu7x/HbirlNW0=;
        b=DxVu3+7FphLAl0vBlgsApwUMhFqMj+Vg6sJ89FusibyWG89atoUvBfC8K//aMtX4RE
         ZvOXl4AwZT8nZY0p+AIP4/WLjubfAKQAB3UKLGmmOmeAvjdy0IPfpYqU1YD0aa2qQZ3o
         rS576RPZTxvwfxALlZul4bvyGOZwAwJU5Ec/Qp77feon0Qt3viVwRR9MIv/iVbjGSAC+
         2snuJzpEjlqZEk24wms90MsH7WzshxE8l340JuLwkY3/d/XWyjyr4pAr1E+eMEJNYGoh
         WhETn8AUmsvF+JyNXdeODHgCkTUwgtANRSXLbsrpscYJ4IyRpzqtKv7mAT5ECCfoU9au
         fLCA==
X-Gm-Message-State: AB4q+uGsX14pBHVtUzaDlWz/ln4B9xnbh3ESqk2DeGAkhzuxf8PRyznM
	lidySoUxrjYMyst5ikisUI+sbJ3CPDC/32tMsuqA8fF0o41QjSV9uYENF/WigqtsM/zaZqO7TPA
	hby4dnfs=
X-Gm-Gg: AZFdTZdMcNaLy/d+llQormYXvzweXW9YEpLmcGuJ2DBi6K2ThiHdtd9bb65h7nCWCXP
	QonWpsxzxIgobTPyyN1jADTD0IQt1MOh0DGMxH9V6y3V62YqSzF99sXZneVHyajB/F5daAK1UVp
	rO02wyGbj4C5UkqcUpI0M0SUCjUdPt9OusoRryLfKgrKeWGUKJ7qyWUtAUu9Q/pofiI6zWD0juw
	u5WJ6ffB2SEq7/cK4azXtiBpRO0lqSEXKxdsi3OvBM5PCfRzzVf30bHjc4w9NcqIHlMv1wvjyNj
	CK/dpS5EaBmCpg3jNjsg1kX45zXCP4f8qKNNPz8JxSjpcchCfjOBcXPWNEcEHCkaO/WxA78Q5Sk
	h/eBkJgEgubV1MC4sy9aoAu/395JQ1ziDm0094x6TT88/kfyvfyFo1GYLbOgKv4nWb4vHGMKgIQ
	OlUePELh17zxeS5kLpJTEUo7kjXRbz7OeCpXM6ulY3cuoFXG3Xc6p472yCjAZF06W/DtH9b9U5B
	NNk1finQV8OcTEJphFHwF+j1G/Inw0/sysBPAwDs/UHHXtNdyBVUSsGbu/XTAONpUKqjBujPxxe
	LvO6sGldyHvGJjAwrn853sEHyKhxuUCzCwm1hYanV9PVCRsizKxvuzI34Tp7FVDpkaMHseyBfX1
	LtPNpYzNB0s8v6X+t/KokH3pv36e88FiA8HlB2n6GdagxJQ==
X-Received: by 2002:a17:907:3ea1:b0:c56:c2ac:cd0f with SMTP id a640c23a62f3a-c599c655864mr337974266b.11.1797799725817;
        Sun, 20 Dec 2026 12:48:45 -0800 (PST)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com. [209.85.208.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm125360266b.47.2026.12.20.12.48.45
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 12:48:45 -0800 (PST)
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso3377303a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:48:45 -0800 (PST)
X-Received: by 2002:a05:6402:1e90:b0:6d0:1817:72a0 with SMTP id
 4fb4d7f45d1cf-6d01826baf9mr1259216a12.30.1797799724801; Sun, 20 Dec 2026
 12:48:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sun, 20 Dec 2026 12:48:28 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjv+K2fdecBN=0Sv4dVO2ycdBzM=dHT96_zQk9w7rkzhg@mail.gmail.com>
X-Gm-Features: Aa3M54pe_ux9uIErpOmMazaIzQo1pjOnJHOQgVKM5CJr0pL4vg3CX2khX8Fx_PA
Message-ID: <CAHk-=wjv+K2fdecBN=0Sv4dVO2ycdBzM=dHT96_zQk9w7rkzhg@mail.gmail.com>
Subject: Linux v7.4
To: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ok, a pretty big final week to cap off a big release (and not
surprisingly, linux-next implies that the next release will be big
too).

But nothing particularly scary, just "more of the same", so no reason
to delay the 7.4 release.

This last week was dominated by drivers (networking and gpu as usual)
and byu some late kvm fixes (and related self-tests). But there's
various random noise elsewhere too.

The full shortlog is appended (just for the last week, not the whole
7.4 release, obviously).

And while this obviously means that the merge window opens tomorrow,
I'm happy to report that a lot of people really have sent in a lot of
the pull requests early as asked for. I've got about a hundred pull
requests already pending in my mailbox, but I'll be merging them
randomly. Everybody should take a few weeks off, and my own timing
will be "in between holiday stuff". We'll see how that all goes.

                Linus

---

Aashish Sharma (1):
      KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all=
()

Alastair D'Silva (2):
      pinctrl: sunxi: use new disabled mux value on NCAT3 controllers
      pmdomain: sunxi: pck600: Initialize pd->pck in probe

Alex Deucher (1):
      drm/amdgpu/gfx11: disable gfx pipe1 support

Alice Guo (1):
      watchdog: imx2_wdt: Allow deferred probe

Amir Goldstein (3):
      ovl: compare lower idmaps by their mappings
      selftests: overlayfs: accept equal lower idmaps on same fs
      ovl: do not report atomic write limits in statx

Andre Eikmeyer (1):
      drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Andrew Morton (1):
      kernfs: fix a race on the count of mmapped files

Andrey Derkach (1):
      pinctrl: qcom: lpass-lpi: Don't touch reserved pins

Andrey Misiurov (1):
      Drivers: hv: util: Fix transport teardown on util_probe() failure

Anh Nguyen Hoang (1):
      vlan: Inherit rx_uses_md_dst in the MACsec offload ops

Anmeng Zhang (1):
      riscv: stacktrace: Fix NULL task pointer in ftrace_graph_ret_addr()

Anup Vishwakarma (1):
      watchdog: qcom: do not modify the platform resource in probe

Arnaldo Carvalho de Melo (1):
      tools arch x86: Sync the cpufeatures.h copy with the kernel sources

Arun Iyengar (1):
      pmdomain: rockchip: remove subdomain links before the domains on erro=
r

Arun R Murthy (1):
      drm/i915/scaler: Prune YUV420 modes against the max source width

Asad Kamal (1):
      drm/amd/pm: fix hwmon power1_input above 2147 W

Avi Weiss (2):
      drm/exynos: hdmi: free EDID on connector update failure
      drm/exynos: hdmi: free EDID on connector update failure

Avishek Sen (1):
      ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15s-gr0xxx

Ayush Kumar (2):
      hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
      hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()

Bard Liao (2):
      ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0 support
      ASoC: Intel: sof_sdw: Add quirk for HP OMEN 16 board 8A4D

Bart Van Assche (1):
      hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names

Bartosz Golaszewski (3):
      gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
      Revert "gpiolib: remove redundant callback check"
      gpio: pcie-idio-24: mark FET outputs and isolated inputs as
fixed-direction

Ben Avison (1):
      KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1

Bj=C3=B6rn T=C3=B6pel (8):
      xsk: Annotate the lockless accesses of cached_need_wakeup
      libeth: xsk: Count each XDP_TX buffer on its own
      xdp: Size zero-copy skbs from the data, not the frame size
      intel: Copy the exact length of XSk packets to skbs
      xsk: Keep the shared info of zero-copy buffers in kernel memory
      bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
      bnxt_en: Restart queues without unused AGG rings
      bnxt_en: Return XDP_TX fragments when freeing a TX ring

Ce Sun (1):
      drm/amdgpu: skip ras error reset in gpu reset only when uniras is ena=
bled

Chen-Yu Tsai (1):
      drm/exynos/gem: Drop extra "0x" prefix in front of "%pad" format

Chris Mason (12):
      mptcp: arm the rtx timer if a push leaves data behind
      mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
      mptcp: close a subflow reset for a bad mapping
      mptcp: do not fallback while old data is in flight
      mptcp: stop resending data to a peer that fell back
      fork: make init_task the parent of idle tasks
      tsacct: don't read the leader of a reaped thread
      iomap: don't report -EINTR from direct I/O to fserror
      tls: fix length underflow in tls_enc_record()
      tcp: fall back to a copy at the folio refcount limit
      ovl: reject file handles with len below the header size
      ovl: check ownership before changing system.* xattrs

Christian Aurich Zanettini Martins (1):
      fs/ntfs3: fix double ni_unlock() in ntfs_readdir()

Christian Borntraeger (1):
      KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved

ChunYuZhiQiang (1):
      gpio: bound the gpiochip ID allocation

Clark Wallace (1):
      ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P

Claudio Imbrenda (20):
      KVM: s390: ucontrol: Do not mask -ENOMEM when translating
      KVM: s390: Fix potential leak in kvm_s390_get_io_int()
      KVM: s390: Small miscellaneous CMMA fixes
      KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE
      KVM: s390: Fix soft-dirty handling in _gmap_link()
      KVM: s390: Fix race in gmap_clear_young_pte()
      KVM: s390: Properly adjust page size before calling _gmap_link()
      KVM: s390: Fix *_test_and_clear_softdirty() functions
      KVM: s390: Do not unnecessarily drop the soft-dirty bit
      KVM: s390: Disallow 2G pages for guests up to 2G
      KVM: s390: vsie: Fix improper shadowing of non-present host ptes
      KVM: s390: Only allocate page table when cmma is enabled
      KVM: s390: Fix race in handle_essa()
      KVM: s390: Fix race in _do_shadow_crste()
      KVM: s390: Fix _crste_fc1()
      KVM: s390: Fix dat_split_crste()
      KVM: s390: Fix minor UB issue
      KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
      KVM: s390: Fix NULL ptr dereferences in case of gisa race
      KVM: s390: Fix noinstr for sie64a()

Dan Carpenter (6):
      KVM: arm64: nv: Reset MMIO state when committing a nested exception
      KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
      KVM: arm64: nv: Check ->last_vcpu_ran in __kvm_at_s1e01_fast()
      KVM: arm64: nv: Check for pending unmaps in AT fast path

Daniel von Mitschke (1):
      firewire: sbp2: use coherent DMA for the management ORB login respons=
e

David Carlier (1):
      tracing/syscalls: Fix the user string argument of kexec_file_load

David Hildenbrand (Arm) (1):
      mm/huge_memory: fix oops when splitting folio while migration frees i=
t

Derek J. Clark (1):
      ASoC: amd: acp-config: Add DMI override for MSI Claw A8 BZ2EM

Deshui Guo (1):
      drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Dickson Wu (1):
      net/sched: protect indev name lookup with RCU

Dimitri Daskalakis (1):
      net/mlx5e: Hold netdev instance lock for XDP features on profile chan=
ge

Dragos Tatulea (3):
      vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
      vdpa/mlx5: Increase the maximum virtqueue size
      vdpa/mlx5: Don't flush the workqueue under reslock

Emil Tantilov (2):
      idpf: fix use-after-free in the PTP auxiliary worker
      idpf: release PTP before freeing vports on the init task error path

Enzo Adriano (1):
      pinctrl: sunxi: use automatic voltage detection on A733

Eric Biggers (1):
      fsverity: Hold inode lock while building the Merkle tree

Eric Dumazet (1):
      tcp: fix divide by zero in tcp_rcvbuf_grow()

Eric Hagberg (2):
      ipv4: igmp: do not send empty MODE_IS_INCLUDE records
      ipv6: mcast: do not send empty MODE_IS_INCLUDE records

Fang Xieyan (1):
      vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Fei Yu (1):
      crypto: iaa - Only set cache control when the device supports it

Fengnan Chang (1):
      iomap: only poll direct I/O that is a single bio

Frank Min (3):
      drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading

Fuad Tabba (5):
      KVM: arm64: Fix THP block mapping when the PMD level is folded
      KVM: arm64: selftests: Test a THP whose first fault is on a tail page
      KVM: arm64: Don't copy the PMU registers between the host and hyp vCP=
U
      KVM: arm64: selftests: Test PMU counter overflow in vpmu_counter_acce=
ss
      KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest cause=
s

Gabriele Monaco (1):
      kbuild: fix bash-completion for make on newer versions

George Guo (2):
      LoongArch: Fix PCALA64 relocations across a page in modules
      LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores

Gianfranco Mariotti (2):
      i2c: mxs: terminate and unmap DMA before releasing bounce buffer
      i2c: mediatek: reset hardware before unmapping and freeing DMA buffer=
s

Gleb Chesnokov (1):
      block: drop the claim on a rejected write open by path

Guanxin Li (1):
      perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()

Guenter Roeck (1):
      hwmon: (core) Only set show/store callbacks when permissions allow

Guo Zihao (2):
      gpio: grgpio: compare the irqmap size with the number of entries used
      gpio: grgpio: reject irqmap values outside the uirqs array

H. Nikolaus Schaller (1):
      pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group

Hamza Mahfooz (2):
      drm/hyperv: wait for flip_done instead of vblanks in commit tail
      PCI: hv: Hardwire PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN to 0

Hanlu Li (1):
      LoongArch: Handle faults when saving and restoring FTOP

Haoran Wang (1):
      accel/qaic: hold dma_resv lock when mapping imported buffers

Haoyu Sun (3):
      LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
      LoongArch: Avoid livelock when saving sctx_info in signal frame
      LoongArch: Probe ftop instead of eflags for LBT sigcontext access

Harry Bit (1):
      net: macb: subtract TX ring DMA base when computing TBQP index

Himal Prasad Ghimiray (1):
      drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset

Hungyu Lin (2):
      can: gw: reject frame format changes in UID updates
      splice: also clear FMODE_NOWAIT for io_uring splice and sendfile

Ian Rogers (2):
      perf/core: Fix stuck rotate_disable on fork() inheritance error
      i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data()

Ido Schimmel (1):
      ipmr: Fix use-after-free when resolving queued packets

Ja Mozart (1):
      PCI: dwc: Fix uninitialized pre_pos in dw_pcie_remove_ext_capability(=
)

Jaeyeong Lee (1):
      net: x25: serialize route updates with device teardown

James Burton (1):
      tun: disallow CAIF and InfiniBand link types in TUNSETLINK

James Clark (1):
      KVM: arm64: selftests: Pin vpmu_counter_access to one CPU

James Fu (1):
      ALSA: hda/realtek: Add micmute LED quirk for HP EliteBook 6 G2a

James Hilliard (1):
      net: phy: xpowers: prevent TX trim wraparound on AC200 and AC300

Janis Edvarts Lacis (1):
      tun: reject iterators that are not user backed in NAPI frags mode

Jernej Skrabec (1):
      drm/edid: Fix sync polarity of DMT 1920x1080@60Hz

Jesper Dangaard Brouer (1):
      veth: order rx_notify_masked store in the veth_poll() re-arm path

Jesse Zhang (3):
      drm/amdkfd: Report the full SDMA firmware version
      drm/amdkfd: Fix overlapping MQD update flags
      drm/amdkfd: Update the perfcount bit on existing GFX12 queues

Jia He (6):
      KVM: arm64: nv: Locate the VNCR page in the host page from its PA
      KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
      KVM: arm64: selftests: Add a test for VNCR_EL2 translation faults
      KVM: arm64: Initialise vCPU state before vcpu_load() in
KVM_SET_VCPU_EVENTS
      KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
      KVM: selftests: arm64: Test pre-first-run KVM_PRE_FAULT_MEMORY
and KVM_SET_VCPU_EVENTS

Jiale Yao (4):
      drm/exynos: fimd: handle runtime resume failure for DP clock
      Drivers: hv: vmbus: prevent duplicate dynamic IDs
      Drivers: hv: vmbus: copy dynamic IDs before dropping the lock
      drm/exynos: fimd: handle runtime resume failure for DP clock

Jiawen Liu (2):
      pmdomain: imx: gpc: Abort power-on on reset clock failure
      pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors

Josef Bacik (5):
      kernfs: deactivate a new node before publishing its id
      kernfs: RCU free a new node that was already in the idr
      kernfs: don't take a failed id allocation for a wrap
      pidfs: don't report ppid 0 for a task being reaped
      KVM: x86: Cancel the hypervisor timer before the local APIC's hrtimer

Juan Agustin Niccolini (5):
      macvlan: drop the conntrack entry of source-mode clones to fix a
double free
      macsec: drop the conntrack entry of delivered clones to fix a double =
free
      tcp_metrics: use SipHash to fix remote infoleak of client addresses
      tcp: fix IPv4/IPv6 type confusion on receive
      ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4

Julius Bairaktaris (5):
      dt-bindings: pinctrl: qcom,ipq6018: correct the function list
      tools: ynl-gen: share the policy of ops that take the same attributes
      net: gro: set the inner transport header of encapsulated fraglist pac=
kets
      net: gso: count the inner UDP header of encapsulated UDP GSO packets
      net: gso: count the SCTP header of encapsulated SCTP GSO packets

Junyoung Jang (4):
      net: tun_vnet: validate hdr_len after skipping header padding
      tap: clamp zero-copy copylen to remaining payload length
      tun: clamp zero-copy copylen to remaining payload length
      selftests: net: check padded vnet hdr_len in tun and tap

Kajetan Puchalski (1):
      KVM: arm64: Mark HACR_EL2 as non-VNCR

Karthik Poosa (1):
      drm/xe/xe_late_bind_fw: Correct fan count parsing

Kazuki Shimizu (1):
      watchdog: realtek_otto: do not sleep in the restart handler

Kees Cook (1):
      seq_buf: Mark a seq_buf overflowed when terminating it loses a byte

Krystian Kaniewski (1):
      net/sched: taprio: fix race between taprio_change() and advance_sched=
()

Kuniyuki Iwashima (3):
      tcp: Don't allow changing l3mdev between bind() and listen().
      tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr()
and __inet_inherit_port().
      tcp: Fix MTU probe with zerocopy or devmem skb.

Kyuwon Cho (5):
      macvlan: reset conntrack on broadcast delivery
      splice: clamp an over-reported sendmsg result in splice_to_socket()
      autofs: use a generation counter for expiry waiters
      tracing: Fix double free of event probe data on registration failure
      net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()

Lee Jones (7):
      gpio: davinci: Validate ngpio against MAX_REGS_BANKS in
davinci_gpio_probe()
      gpiolib: acpi: Hold gpio_device reference in
acpi_dev_gpio_irq_wake_get_by()
      gpio: rockchip: Unregister gpiochip on pin-range lookup errors
      gpiolib: Avoid undersized array bitmap in set fastpath
      gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
      gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition
      firewire: ohci: Cancel isochronous work before freeing context

Linkui Xiao (1):
      tcp: roccet: reject bic_scale values that overflow cube_rtt_scale

Linus Torvalds (3):
      x86/nospec: avoid speculative zeroes in nospec helpers
      nospec: hide the resulting array index mask from the compiler too
      Linux 7.4

Luca Ceresoli (1):
      drm/bridge: ite-it66121: fix silent probe regression due to reset tim=
ing

Luo Qiu (1):
      platform/loongarch: laptop: Fix backlight device lifetime on unload

Maciej Strozek (2):
      ASoC: ops: Fix volume limit for SX controls
      ASoC: sdw_utils: cs42l43: Limit headphone volume on ASUS UX5406AA

Marc Zyngier (3):
      KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size
      KVM: arm64: Fix fault reporting when the walk configuration is invali=
d
      KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"

Marcin Mennemann (1):
      fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed and dedup files

Marek Kroemeke (1):
      veth: order rx_notify_masked store before __napi_schedule()

Marek Szyprowski (3):
      drm/exynos: dp: Enable pipe clock from encoder enable/disable callbac=
ks
      ARM: 9530/1: amba: Fix race condition during DMA configure at
IOMMU probe time
      ARM: 9534/1: mm: update fixmap PMD in LPAE physical address switch co=
de

Marek Vasut (1):
      dt-bindings: PCI: rcar-gen4-pci-host: Fix R-Car X5H PCIe4 interrupt-n=
ames

Mario Limonciello (1):
      Revert "usb: pci-quirks: always assert xHCI OS ownership"

Mark Brown (1):
      KVM: arm64: Handle trapped reads of SCTLR2_EL2

Markus Klotzbuecher (1):
      spi: omap2-mcspi: align the K3 DMA transfer limit

Matthieu Baerts (NGI0) (4):
      mptcp: reset the subflow on abort after fallback
      mptcp: start close timeout on initial sf shutdown
      mptcp: send the infinite map in a single segment
      mptcp: don't resend data acked without MPTCP opts

Mehmet Fide (3):
      i2c: imx: do not carry the interrupt status over to the next transfer
      i2c: imx: wait for a DMA transfer in one helper
      i2c: imx: unmap the DMA buffer when a transfer is terminated

Michael Chen (1):
      drm/amdgpu: send MES limit_single_process change on the scheduler pip=
e

Michael Greenberg (1):
      namei: don't count symlinks twice when a lookup restarts

Michael S. Tsirkin (2):
      virtio_ring: add virtqueue_enable_cb_delayed_max
      virtio_balloon: submit reported pages as individual buffers

Miklos Szeredi (3):
      fuse: prevent UAF write to fb->backing_id in fuse_backing_id_alloc()
      fuse: check connected state in fuse_get_conn_for_passthrough()
      fuse: don't invalidate the data of a DAX inode

Minase Ray (1):
      hwmon: (max6639) Fix NULL pointer dereference in suspend/resume

Mohamed Ahmed (3):
      drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
      drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
      drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read

Mohammad Shahid (1):
      x86/hyperv: use pointed-to type size for page table offsets

Mukul Joshi (1):
      drm/amdgpu: reject UALink imports from peers outside the vPod

Naman Jain (5):
      x86/hyperv: Set irq_retrigger for root partition PCI/MSI irqchip
      x86/irq: Use irq_chip_retrigger_hierarchy() in fixup_irqs()
      x86/irq: Use irq_chip_retrigger_hierarchy() in msi_set_affinity()
      x86/irq, iommu/amd, x86/hyperv, PCI: Drop redundant irq_retrigger ini=
ts
      mshv_vtl: Recheck pending work with interrupts disabled

Nathan Chancellor (3):
      lkdtm/bugs: Remove volatile from element_count
      lkdtm/usercopy: Avoid unsequenced accesses to cache_size in
lkdtm_usercopy_init()
      kbuild: Move clang's -Wunsequenced-volatile to W=3D2

Nicolas Dichtel (1):
      pppox: drop queued packets on channel handoff

Nikolai Dokutovich (3):
      vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc
      uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculati=
ve()
      uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()

Oarora Etimis (1):
      drm/vkms: widen the packed pixel offset to size_t

Pablo Mazzini (3):
      pinctrl: sunxi: dt: number the IRQ banks from the first one that has =
IRQs
      dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
      arm64: dts: allwinner: a523: drop the PA GPIO interrupt

Patrick Lister (1):
      ARM: 9527/1: nwfpe: use task_pt_regs() to find user registers

Paul Moses (2):
      tcp: reset congestion-control state when the route selects a new CA
      tcp: clear inherited congestion-control state for a cloned child

Pavee Zheng (1):
      writeback: pin bdi in inode_switch_wbs_work_fn() for root wb

Pierre-Eric Pelloux-Prayer (3):
      drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc
      drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
      drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini

Prike Liang (1):
      drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off

Priya Hosur (2):
      drm/amdkfd: bound APU available memory by host available memory
      drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Qing Wang (1):
      perf/core: Fix missing namespace and cgroup sideband records

Qu Wenruo (1):
      iomap: don't rely on bi_vcnt when copying back bounced reads

Raffaele Tranfaglia (2):
      KVM: arm64: vgic-v3: Don't truncate the redistributor region index
      KVM: arm64: selftests: Test redistributor region indices above 255

Ratheesh Kannoth (1):
      octeontx2-af: cn20k: fix X2 rule in X4 slot matching all traffic

Rosen Penev (10):
      watchdog: orion: clear pending timer events when stopping on Armada
      watchdog: orion: arm the pretimeout timer only when a pretimeout is s=
et
      watchdog: orion: apply a new pretimeout immediately
      watchdog: booke_wdt: do not reset 4xx boards when stopping the watchd=
og
      watchdog: booke_wdt: wait for the other CPUs to update the watchdog
      gpio: mvebu: report the PWM polarity in .get_state()
      gpio: mvebu: restore line configuration in the noirq phase
      drm/exynos: fimc: allocate formats as a flexible array member
      drm/exynos: gsc: allocate formats as a flexible array member
      net: bgmac: fix RX frame length check

Ryan Neph (2):
      drm/xe/guc: Fix chunk boundary overrun in crash dump check
      drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB

Sanman Pradhan (2):
      i2c: muxes: pca954x: fix cleanup ordering in pca954x_cleanup()
      i2c: muxes: pca954x: free parent IRQ before dismantling IRQ domain

Sasha Levin (3):
      ipv6: ioam6: skip inline insertion when the payload would not fit
      seq_buf: always inline seq_buf_terminate() and the helpers around it
      perf build: Do not use the mypy cache

Sean Christopherson (9):
      KVM: x86/mmu: Allocate shadow paging metadata only from core KVM_RUN =
loop
      KVM: x86/mmu: Allocate shadow paging metadata under slots_lock,
not slots_arch_lock
      KVM: x86: Don't fall back to hrtimer when switching from hrtimer
to hv timer
      KVM: x86: Compute the LVTT mask on-demand
      KVM: x86: Force one-shot if the guest puts the local APIC timer
into a reserved mode
      KVM: x86: Explicitly cancel the hypervisor timer on writes to
MSR_IA32_TSC_DEADLINE
      KVM: x86: Preserve expired_tscdeadline if the vCPU has a queued timer=
 IRQ
      KVM: x86: Fully reset APIC timer when disarming/postponing
deadline/expiration
      KVM: x86: Cancel the HV timer when updating the divide count

Sebastian Reichel (1):
      i2c: rk3x: Do not sleep in atomic polling transfers

Seth Langer (1):
      kconfig: merge_config.sh: preserve mismatch warnings with -r

Shakeel Butt (1):
      kernfs: check the active count only before a node's first activation

ShanShanZhang (1):
      gpio: uniphier: Use raw spinlock for register updates

Shengjiu Wang (1):
      ASoC: fsl_sai: Enter cache-only mode before disabling clocks

Shirong Qu (1):
      LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()

Shirong Zhao (1):
      drm/exynos: reject zero-sized plane destination

Shradha Gupta (1):
      tools: hv: Zero unused bytes in KVP pool records

Song Yan (1):
      ovl: do not revalidate disconnected real dentries

Sourajyoti Basak (1):
      hwmon: (yogafan) Drop nonexistent second fan on IdeaPad 3 15ALC6 Ub

Stefan Ghetu (2):
      watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup
      watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver d=
ata

Stefan Schmidt (1):
      MAINTAINERS: Stepping down from ieee802154 core and drivers

Steffen Eiden (1):
      KVM: s390: arm64: Drop an incomplete MMIO access when resetting a vcp=
u

Stephen Brennan (1):
      bpf: Rename sysfs BTF .inline to .extra

Suyuan Wang (1):
      drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

Sven Schnelle (4):
      s390/kprobes: Ignore exceptions from user space
      s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
      s390/probes: Blacklist functions to avoid recursion
      s390/dis: Mark insn_length() __always_inline

Sviatoslav Savynskyi (1):
      wifi: rtw89: fix firmware offload masked write values

Swark Yang (1):
      i2c: cadence: Preserve control register settings when clearing slave =
FIFO

Syh-Xiong (1):
      hwmon: (adt7462) Handle TOCTOU in fan_show()

Takashi Sakamoto (4):
      Documentation: ABI: update linux1394 mailing list address
      MAINTAINERS: update linux1394 mailing list address
      firewire: sbp2: update linux1394 mailing list address
      firewire: core: use NOIO section in inbound transaction handling

Tao Cui (3):
      LoongArch: Use pmdp_get() in spurious_fault()
      LoongArch: Use larch_insn_read() for the step target instruction
      LoongArch: Fix return address offset in function graph tracing

Tejun Heo (1):
      sched/core: Don't lower rq->next_class in proxy_reset_donor()

Tetsuo Handa (1):
      can: j1939: fix "struct j1939_ecu" refcount leak

Thaumy Cheng (1):
      perf/core: Preserve the hardware index field for missing branch stack=
s

Thomas Wei=C3=9Fschuh (1):
      kbuild: inhibit all Python bytecode writing

Thorsten Blum (1):
      init: fix early boot crash with bare initrd/initrdmem params

Tian Xuechen (6):
      pmdomain: starfive: Fix potential stale domains on probe failure
      pmdomain: actions: Fix potential stale domains on probe failure
      pmdomain: samsung: Fix potential stale domain on probe failure
      pmdomain: sunxi: Unregister D1 PPU domains on driver removal
      pmdomain: arm: Unregister SCPI domains on removal
      pmdomain: ti: Unregister TI SCI power domains on removal

Tian Xun Ng (3):
      idpf: ignore Tx timestamp replies once removal has started
      idpf: ignore link events once removal has started
      idpf: keep the mailbox up while tearing down vports on shutdown

Tianyi Chen (1):
      docs: tracing: Explain how uprobes handle file replacement

Tianyi Gao (1):
      veth: wait for in-flight XDP before unregistering rxq with GRO on

Tiezhu Yang (4):
      LoongArch: Fix preemptible warnings from smp_processor_id()
      LoongArch: Call fixup_exception() for unaligned accesses
      LoongArch: Fix breakpoint slot reusing between single-step and hbp
      LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watc=
h()

Timo Keller (2):
      s390/uvdevice: Fix UVC bit for retrieve secret ioctl
      s390/uvdevice: Fix UVIO_SUPP_UDEV_INFO definition

Tom Chung (6):
      drm/amd/display: Count free MST time slots like DRM in increase_dsc_b=
pp()
      drm/amd/display: Offset the DSC fairness vars by link in the MST loop=
s
      drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
      drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
      drm/amd/display: Give an unallocated MST payload no old time slots
      drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn

Tony Nguyen (6):
      MAINTAINERS: add Jacob Keller as maintainer
      MAINTAINERS: add additional reviewers for Intel ethernet drivers
      MAINTAINERS: update Patchwork link
      MAINTAINERS: add entries for supported drivers
      MAINTAINERS: add entry for ethernet client drivers
      MAINTAINERS: add legacy drivers entry

Tristan Madani (1):
      s390/tape: Cancel delayed work on device removal

Tung Nguyen (2):
      tipc: fix incorrect initialization of replicast node counter
      tipc: fix memory leak in tipc_node_xmit()

Tvrtko Ursulin (1):
      drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()

Umesh Nerlige Ramappa (2):
      drm/i915/perf: Enable the stream before installing its fd
      drm/i915/perf: Remove sysfs group on OA config idr_alloc() failure

Valery Teslenko (1):
      ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-=
WXX9

Vitor Soares (1):
      pmdomain: imx8mp-blk-ctrl: fix suspend/resume order

Vladimir Petrzhikovskii (1):
      vdpa/mlx5: Bound the KLM count of the user MR

Wang Yechao (1):
      ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads

Weiming Shi (1):
      net/sched: fix rate estimator use-after-free when clearing NOLOCK

Wentao Liang (2):
      drm/exynos: dpi: fix panel node reference leak
      drm/exynos: dpi: fix panel node reference leak

William Palacek (1):
      drm/amdkfd: fix eviction of a secondary context used after execve()

Xiangwu Lai (2):
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit

Xiubo Li (1):
      cachefiles: only clear the partial tail block when collecting a write

Xu Rao (1):
      vhost/net: Fix receive queue test in busy poll

Xuanlin Chen (1):
      LoongArch: Fix off-by-one in bt_address() exception vector check

Yige Jiang (1):
      s390/zcrypt: Put the opened zcdn device in zcrypt_release()

Yinjie Yao (1):
      drm/amdgpu: clear ring backup pointer on init failure

Yongqiang Sun (1):
      drm/amdkfd: reject KFD fd inherited across execve

Yuanfu Xie (1):
      hwmon: (aspeed-pwm-tacho) init cooling device before publishing

Yuho Choi (5):
      mshv: Don't free overlay pages after a failed unmap
      nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails
      idpf: Fix vport IRQ name leak on request failure
      vfio/ccw: Flush notoper_work before returning from reset
      Revert "i2c: virtio: Avoid hang by using interruptible completion wai=
t"

Zhendong Liu (1):
      pinctrl: qcom: sm8750: add the I2C strong pull-up bit

Zhenwen Liang (2):
      fs: order the i_readcount increment before the break_lease() check
      mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the
huge_zero_folio load

Ziheng Wei (1):
      gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()

Zijie Zhao (1):
      crypto: nx - Fix double of_node_put() in find_nx_device_tree()

Zizhen Liu (1):
      iomap: don't read iocb->ki_pos after queueing a simple direct read

chenglong ma (2):
      vduse: reject imports backed by VDUSE domain files
      vduse: don't set VM_IO on the domain file mapping

mahuixin (1):
      tools/bootconfig: Return parse errors for standalone configs

xiongweimin (1):
      vhost-vdpa: reject zero-size unmap
