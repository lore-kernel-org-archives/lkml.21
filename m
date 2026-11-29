Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991840;
	b=RqcCh0Sf6jAouu+ezQN4eqh+3x5Cs9fgsFOfrDZTrL66ydq8b1jD1xmFV0H7eszcOaiH
	 3PqTBs013FUHwL+D9OEFZ1iBjerGb939lB/8MJQ/wB35tEH5Kcj89M5T+gpzGgBB6MGqt
	 WBSQjCRI2hQ5vJRMXHsQ2jxgyV31L7H3zSMF0+F9/3qCIxQYlQvhjW3M3wse/hglrb+Sp
	 OvxKqDq/edsa3vvvfUtaLgD5AWTiFxV4Jvc2O9LYcy1Y2e5nH4mujT7Ik+wHopl8mUOhP
	 BeQY2WWgIL1VPMRtn14ismxJoNFSJsbjRRCO77wx5GNdqK9kJBJmDpxpsbWClAeT3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=+gOYspzCs5esads1xhxfErPuo22qZ7/pS2kYfdQrZCY=;
	b=wPG7yDUFB0D7mE8ZW79QkpJm44YQRj7upnt1b9ifAvLj+1/P0hGGPYPQLxsbKf+CkLdk
	 MNtfXUfFqOOAGFYB7LG83chX92emv2pNbaNieYoRV8Fx56NiTr+zsHBYqAERJMPNTcAcz
	 G0Ard64pNiwpC2OWLGSCvKtxPo5Ds1a6kJpJwSXGnVtmIYdeubSTLoUlUmyBXkmf2wZ/i
	 17niGLYA+UNFtU6t3vI8xM0nS5/loWuh2pHI3lO/QjT0zaTRDpEz2AwcHcFnmgbyMzCqh
	 3ihv4Dg+XEBYLx5hJLM5tEfr0CTVrzyy5pGIp/80IOdTi5MDTovFC9slOL4ngqt/Tpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=O9AAEMp8;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E1F606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E1F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=O9AAEMp8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1218570466b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1795991836; x=1796596636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gOYspzCs5esads1xhxfErPuo22qZ7/pS2kYfdQrZCY=;
        b=O9AAEMp8EtNhdYYYkf5KW0Z7GtG7ZD1/k8uwn5HRXRGGBqon6aeHpE55MN+yVvOMIc
         le1OkKSZpYbrMPr+ZTL7ZcFGzf2PiNr+G5s3X4mmAMCJiw/eap3o7Qwma2xabtuR7Tfn
         WBqfnQp8jH7L8VaNXRvApqWrEghimUkgp8Wrs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991836; x=1796596636;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+gOYspzCs5esads1xhxfErPuo22qZ7/pS2kYfdQrZCY=;
        b=vZ2R8MQBpAvURpBaHsY9dsTHbb85DaG+cGwm8W6oFxzXdNAg1le1gOvWs9NEyVrXby
         6IMzg6rXLMdvCM9BelfbsUhpfCNNQTzt+iPgWP9sRTo71L3wAHySk6LA/q0qdjnQAfWw
         HzL3YbgqDnG5nswVq3IGnhFZCl1BJchl9HBi0XymMHiroztMFuOMHFUke+t3k6YpLJvk
         kCyF/j7gGlj167RHl1FbYlg3xPA6YZmo2CmAlM0o+U8msXA/3YHamsT+m9oLSB+VgOCO
         6jU7ZqtL818gRP6drwBfnm4WHJttwBIh9oBW0yRYv9D0a6PW9OZ7M/3u7t1GU49qalcQ
         3a2Q==
X-Gm-Message-State: APuU4Z+9AgCRL+bXosTQovA1fGlmFfy79zR/eUNu9C2gYESbXZ3RkEYT
	2mQO0ycRAB7nS4sh66l2Civxdswf1dFYs83yd+5Xd12SN8Age/dvmlrTYJCvECqdiig+g9rg8o6
	kgSqTjSE=
X-Gm-Gg: AZFdTZe9Pu8w6Rf53c6Y/dB+MGjJP6YcHngUNl3vo4YfFKS7h+jAECNyd/wxlGu5+FA
	9WIONIQU23aJHjNpDf7f1ZojMlqBB9ZgPr1HFuBk4SlDmH9qRLych/PSqIEEEccmgshtOwU8UWV
	CcdSZDa2slBBhrLzixndD/FCBu5IDerD81m8D9+hgmqyq3bRB9jFyDj5va5blFyCRt8wmSHZawN
	NI5a7OT7gazfBYaRYbYJj3Q4pWAw/EtbV+21DHQrqpsgMUPEpccnsLFwMZQyriDxodtmaBYSHUh
	pqSstC8SaCg7F68nrou6XDPpL61177b1ypX7UiKmOXq0a/tHmycebIdcu+yUoGMHG6suYwmF362
	dHZ5zAoyqwN9EegCMk2z9bEKZAd4YneIeMG7wzVeGeoYskWUSb81JDfPBeMqbm2jLWOPZVIs1zP
	MdLPKD508hEGHTilGFc3ZF2bSTHfdyh81L7zGTfA7bEQG4yuDN15ReA8wlnB7BOw+P78lj+pudY
	g9AsHQcABpvQRXPJxe+v+73F3owt5rn+ztMmpLvtr6S9zsPfBeUAcJydmVj3cqEyKTIPv1xMTsq
	cG1NUiUeVKdP2zrGyY+dfCezefOF2ZzM2b0bP0Eq27YjMapME8F/ueglDi6sbJDYIlq71mj5pBT
	xO7I=
X-Received: by 2002:a17:906:9f8f:b0:c51:bdd9:9062 with SMTP id a640c23a62f3a-c51bdd9945fmr922733566b.29.1795991835618;
        Sun, 29 Nov 2026 14:37:15 -0800 (PST)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com. [209.85.218.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc679bsm1100894766b.63.2026.11.29.14.37.15
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:37:15 -0800 (PST)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1218567366b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:37:15 -0800 (PST)
X-Received: by 2002:a17:906:4792:b0:c50:62ca:6f7 with SMTP id
 a640c23a62f3a-c513a858eaamr2617893766b.25.1795991834252; Sun, 29 Nov 2026
 14:37:14 -0800 (PST)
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
Date: Sun, 29 Nov 2026 14:36:57 -0800
X-Gmail-Original-Message-ID: <CAHk-=whwEVV=ivgWhFVKf4iP14DX+9MYxE6F5hznM0g-RtuXEA@mail.gmail.com>
X-Gm-Features: Aa3M54pNOYrtUrEi2-JxQSu6h-RyfyCpnmU__G47e5uAAH5uXwI4n-oxlBInJsc
Message-ID: <CAHk-=whwEVV=ivgWhFVKf4iP14DX+9MYxE6F5hznM0g-RtuXEA@mail.gmail.com>
Subject: Linux 7.4-rc5
To: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Another huge rc - 7.4 really is a big release anyway, but all the rc's
have been big too.

This one looks superficially odd because of all the ext4 selftest
noise, but if you ignore that - and the removal of the vme_user
staging driver - the rest looks pretty normal. Apart from just being
much _bigger_ than normal at this point.

Drivers (gpu, networking and usb dominate, but there's a bit of
everything in there), networking and bpf, architecture updates (mostly
kvm), documentation updates (mostly to try to calm down some of the AI
readers), filesystems (that ext4 thing but also btrfs, smb and ntfs).

A little bit of everything, in other words. Or, to put it more
accurately, not so much "little" bit. Nothing looks particularly
strange - there's a *lot* if small fixes for error paths etc. Things
those LLM's are so good at catching, and that seldom triggers in
reality... But when it triggers, it's oh-so-good to get it right...

Please keep testing.

               Linus

---

Abhiraj Dutta (2):
      ALSA: hda/realtek: Add quirk for HP Spectre x360 2-in-1 Laptop 16-f2x=
xx
      ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre x360 16-f2xxx

Adrian Ambrozewicz (8):
      gpiolib: wait for pending label frees before cleaning up desc_srcu
      gpiolib: free the label of lines released after their chip was remove=
d
      gpiolib: cdev: do not free line IRQs again after the chip is removed
      gpiolib: cdev: don't sleep in the SRCU read section in read()
      gpiolib: cdev: don't leak the IRQ name when the chip is removed
      gpiolib: cdev: don't report a failed line read as an edge
      gpiolib: let the character device free its IRQs first on chip removal
      gpiolib: remove the shared GPIO proxies before freeing the remaining =
IRQs

Akhil Arul (1):
      ALSA: hda/tas2781-spi: Set tas_hda->dev in probe

Akhil P Oommen (4):
      drm/msm/a6xx: Check BX dependency vote index
      drm/msm/a6xx: Reset preemption records across suspend
      drm/msm/a6xx: Request CLX enable from secure world
      drm/msm/a8xx: Add AQE firmware to Adreno X2-90 GPU

Aldo Ariel Panzardo (6):
      usb: gadget: f_printer: use the active RX list in soft reset
      usb: gadget: configfs: zero-terminate Unicode property data
      usb: gadget: ncm: validate the NDP chain before parsing
      HID: wacom: validate battery range before scaling
      HID: wacom: avoid divide exception in dropped-packet calculation
      usb: gadget: composite: pass the validated interface index

Alen Ti=C5=A1ljar (1):
      ASoC: amd: yc: Add DMI quirk for HP 255R G10 (board 8D22)

Alex Deucher (2):
      drm/amdkfd: move TBA/TMA back to system memory
      drm/amdgpu: add helper for determining removable devices (USB4, TB)

Alexander Bendezu (1):
      usb: gadget: f_phonet: don't call gether_get_ifname() on a
non-u_ether netdev

Alexander Duyck (3):
      fbnic: Wait for in-flight PTP timestamps before treating Tx as idle
      fbnic: Cover all of the HW stats with the stats lock
      fbnic: Initialize and reset the HW stats before they can be read

Alexandre Ghiti (1):
      mm, swap: only prefer nonfull clusters on synchronous devices

Alexei Starovoitov (55):
      bpf: Let the bpf_fastcall boundary cover the longest pattern
      bpf: net_sched: Defer bpf_kfree_skb() to irq_work with irqs off
      bpf: Save irq flags on the stack when freeing a list head or rb root
      bpf: Do not trust pointers in flexible arrays
      bpf: Look at the type of a program next to expected_attach_type
      bpf: Do not take bpf_get_retval() of struct bpf_tcp_ops for an errno
      bpf: Do not allow bpf_d_path() by an id of another BTF
      bpf: Check that an extension fits the hook of its target
      bpf: Take the attach type of the target for tail calls of an extensio=
n
      bpf: Compare what a hook tells next to its prototype at tail calls
      bpf: Reserve cookie and ip in the trampoline for tail calls
      bpf: Check that a program and a struct_ops map are for the same struc=
t
      bpf: Keep the names in front of a number in delegate options
      bpf: Do not trust the neighbour of tp_btf/neigh_create
      bpf: Check for NULL in helpers that take a kernel pointer
      bpf: Leave nothing behind in the frame of bpf_throw()
      bpf: Add the symbol of a prog before its id
      bpf: Do not fill jited line info for a hidden subprog
      bpf: Fix NULL dereference in XDP redirect from async callbacks
      bpf: Check the attach type when a cgroup link gets another program
      bpf: Refuse metadata maps of signed programs that can be mapped writa=
ble
      bpf: Take bpf_lock with interrupts disabled
      bpf: Bound the time that dumps of the stack take
      bpf: Refuse mmap() of a part of an arena
      bpf: Flush TLB when a page of arena replaces the scratch page
      bpf: Fix reads past an enum in prints of BTF data
      bpf: Give the error of bpf_res_spin_lock() a 32-bit range
      bpf: Give syscall programs without CAP_PERFMON the base helpers only
      bpf: Require CAP_PERFMON for kfuncs that leak pointers or touch tasks
      bpf: Require CAP_PERFMON to read streams
      bpf: Limit reads of variables of the kernel
      bpf: Require CAP_PERFMON for dumps of xlated insns
      bpf: Zero bpf_list_head in copies of map values
      bpf: Require CAP_PERFMON to read pinned maps with special fields
      bpf: Require CAP_PERFMON to pass values of insn_array as memory
      bpf: Require CAP_PERFMON for the dump of all storages of sockets
      bpf, x86: Do not use the paranoid ITS thunk
      bpf, x86: Enforce alignment of atomics in arenas
      bpf, x86: Fix the range of BPF code that has a frame pointer
      bpf, arm64: Restore the shadow call stack pointer after an exception
      bpf: Clear the data that bpf_msg_push_data() adds
      bpf: Fail loads from a network header that was not set
      bpf: Fix slices behind the end of an XDP packet
      bpf: Clear family and port of a short address for cgroup sockaddr hoo=
ks
      bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()
      bpf: Keep the MAC header in bpf_skb_change_tail()
      bpf, sockmap: Keep the parser and sk_data_ready in sync
      bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
      libbpf: Fix struct_ops members 59-61 and optional struct_ops maps
      bpf: Check the type of R0 at the exit of a struct_ops program
      bpf: Undo insn aux changes of a failed speculative path
      bpf: Treat NOT_INIT as a pointer in __is_pointer_value()
      bpf: Use get_unaligned() in bpf_map_direct_read()
      bpf: Emit nospec after calls and atomics that write to the stack
      bpf: Set the run context for async callbacks

Alexey Charkov (1):
      usb: gadget: udc: Clear a pending connection when starting the UDC

Amirmohammad Eftekhar (1):
      KVM: nVMX: Clear nested.smm.guest_mode on a failed RSM-to-L2

Amit Patole (1):
      jbd2: document the h_invalid handle flag

Anastasia Eskova (2):
      s390/cert_store: Allocate keyring with link restriction
      s390/cert_store: Only allow the kernel to create cert_store_key keys

Andrea Di Pietro (1):
      ALSA: hda/realtek: Enable mute LEDs for HP OmniBook 7 14-hg0xxx

Andrea Parri (1):
      ftrace: Fix lost recursion records in ftrace_record_recursion()

Andreas Claesson (1):
      HID: corsair: cancel LED work again after unregistering the LED

Andreas Grapentin (3):
      KVM: s390: arm64: Declare enum vcpu_sysreg
      KVM: s390: arm64: Fix kvm_arm64 module naming consistency
      KVM: s390: arm64: Tolerate unused functions in extracted source

Andrew Morton (1):
      MAINTAINERS: add page_ext.h to MEMORY MANAGEMENT - PAGE ALLOCATOR

Ankit Garg (1):
      gve: fix checksum state and gso_segs of HW-GRO packets

Ankit Nautiyal (3):
      drm/i915/dsc: Fix QP table index calculation for bpp selection
      drm/i915/dsc: Fix the helper range_bpg_offset()
      drm/i915/bios: Add quirk to allow eDP joiner on ASUS ROG Strix SCAR 1=
8

Antonio Quartulli (2):
      tun: complete the zerocopy buffer of packets consumed by XDP
      tun: bound the NAPI receive queue

Anuj Bolewar (1):
      usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

Anupama Kunkulagunta (2):
      ASoC: dt-bindings: tegra: Add Tegra268 ADMAIF support
      ASoC: tegra: ADMAIF: Add Tegra268 support

Ard Biesheuvel (11):
      efi/libstub: zboot: Round up image size to section alignment
      KVM: arm64: Don't livelock when AT can't resolve a fault IPA
      efi: Avoid weak references to arch-specific objects
      x86/efi: Disregard the INITRD and MEMATTR config tables after kexec
      efi/tpm: Allocate the event log from EFI loader data again
      efi/zboot: arm64: Add missing barrier after cache maintenance
      efi: Don't destroy runtime workqueue on efisubsys_init() failure
      efi: efivars: Don't dereference NULL __efivars in efivar_lock()
      efi: Statically initialize efivar_ops_nh
      efi/libstub: loongarch: Provide 64-bit integer shift helpers for 32-b=
it
      efi: pstore: Make pstore_disable parameter read-only again

Aristo Chen (1):
      net: dsa: felix: fix NULL pointer dereference in felix_port_enable()

Arnav Kapoor (1):
      ASoC: SOF: control: reject out-of-range enum values

Arshdeep Singh (1):
      ALSA: hda/realtek: Add quirk for HP Pavilion 15-cs3xxx

Artem Utkin (1):
      ARM: dts: samsung: exynos4412-p4note: allow powering off the wifi car=
d

Artemii Mashanov (1):
      cxgb4: allocate the full ethtool filter location array

Arun Iyengar (6):
      iommu/vsi: Don't leak a runtime PM reference in the TLB flush
      iommu/vsi: Don't resume the IOMMU in its interrupt handler
      iommu/vsi: Don't write the enable register on suspend
      iommu/vsi: Don't use the identity domain as a paging domain
      iommu/vsi: Unlink the IOMMU from its old domain under that domain's l=
ock
      iommu/vsi: Unprepare the clocks when getting the IRQ fails

Atish Patra (1):
      x86/entry: Make SafeRET robust also against NMIs

Aveline Noir (1):
      drm/amdkfd: preserve the byte address when removing retry faults

Baokun Li (1):
      ext4: skip eof zeroing when the zero range covers the eof block

Baolin Liu (1):
      ntfs: limit MFT mirror comparisons to system records

Bart Van Assche (4):
      drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()
      bit_spinlock: Fix the __bitlock() macro definition
      cleanup: Disable context analysis for __free() helpers
      srcu: Make the srcu_dereference_check() reader lock check conditional

Bartosz Golaszewski (1):
      gpiolib: use the of_xlate() result when hogging lines

Benjamin Cheng (3):
      drm/amdkfd: reserve TTM move fences
      drm/amdgpu/gem: reserve fences on the VM root PD
      drm/amdgpu/vm: reserve TTM_NUM_MOVE_FENCES in amdgpu_vm_lock_pd

Binbin Deng (1):
      btrfs: wait for a grace period before freeing a new device

Blake Alexander (1):
      net: dsa: mv88e6xxx: do not override PHYIDs on external MDIO

Boris Burkov (1):
      btrfs: fix block group ref leak when scrub races with unused bg delet=
ion

Boyan Liu (1):
      usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()

Breno Leitao (1):
      sched/topology: Don't claim sched_domain_shared twice on the same dom=
ain

Caden Chien (1):
      drm/amdgpu/vpe: align with reg read permission

Cen Zhang (2):
      Bluetooth: hci_sync: Fix remaining advertising instance UAFs
      Bluetooth: hci_sync: Use controller handles for periodic advertising

Chad Aldreda (1):
      ptp: vmclock: keep the device state until the last file is closed

Chaitanya Kumar Borah (1):
      drm/i915/dip: Write the DIP header last

Chaithanya Lagisetty (1):
      usb: gadget: f_loopback: fix descriptor leak on unbind

Changyul Lee (1):
      scsi: ch: Remove the minor from ch_index_idr after device_destroy()

Cheng Yongkang (2):
      usbip: clear actual_length after a failed receive
      btrfs: remove devid kobject when deleting a missing device

Cheng-Yang Chou (1):
      sched_ext: Don't request private stacks the JIT can't provide

Chengyu Liu (4):
      usb: musb: cancel the delayed works after quiescing the interrupt
      usb: musb: dsps: free the VBUS interrupt before the child teardown
      usb: gadget: r8a66597: free the IRQ before deleting the timer
      usb: phy: gpio-vbus: free the interrupt before cancelling the work

Chris Down (1):
      mm: memcontrol: don't lose track of exiting OOM victims

Chris Mason (12):
      fork: clear p->mm when copy_process() fails
      mm/migrate_device: fix ksmd oops on a migrated KSM page
      mm/shmem: don't use the memcg of an uncharged folio
      io_uring/net: don't copy msg_name on a recvmsg retry
      io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
      io_uring: free the ring after a grace period
      io_uring/filetable: don't install O_PATH files
      io_uring/timeout: hold timeout_lock for the link splice
      io_uring/cancel: always walk links under timeout_lock
      io_uring/net: don't count the buffers of a send bundle
      io_uring: drop cached task refs on ring release
      io_uring/net: restore the cmsg buffer on recvmsg retry

Christian Brauner (2):
      net: don't leak pidfds through a short SO_PEERPIDFD optlen
      selftests/net: check that a short SO_PEERPIDFD optlen fails

Christian G=C3=B6ttsche (1):
      jbd2: set JBD2_LOADED under j_state_lock

Christoph Berliner (1):
      drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs

Christopher de Guzman (1):
      hwmon: (pmbus/ltc2978) Fix peak comparison for IEEE-754 chips

Ciro Iriarte (1):
      scsi: target: core: Compare all six ISID bytes when identifying a nex=
us

Claudio Imbrenda (5):
      KVM: s390: Fix UCONTROL inconsistencies
      KVM: s390: Move some skey functions to headers
      KVM: s390: Fix idte_crste() clobber and table type
      KVM: s390: Improve unmapping of large ranges
      KVM: s390: vsie: Fix pinning using the wrong flag

Colton Lewis (3):
      irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs
      KVM: arm64: Force HCR_EL2.NV1 to RES0 unconditionally
      KVM: arm64: selftests: Verify HCR_EL2.NV1 is RES0 when E2H0 is NI_NV1

Cong Nguyen (1):
      gpio: omap: do not unprepare the debounce clock twice on probe failur=
e

Connor Abbott (1):
      drm/msm: Fix GMEM_BASE on a8xx

Daejun Park (5):
      jbd2: don't start a fast commit while the journal is marked empty
      ext4: skip holes when shrinking the extent tree in fast commit replay
      ext4: don't cache unzeroed blocks as written after a failed zeroout
      ext4: track zeroed out blocks of unwritten extents for fast commit
      ext4: spread files of sibling directories over a flex group

Dan Carpenter (9):
      KVM: arm64: nv: Invalidate whole L1 blocks on TLBI RIPAS2E1
      KVM: arm64: vgic: Don't truncate offsets in vgic_find_mmio_region()
      KVM: arm64: nv: Initialize hw_mmu to NULL for nested vCPUs
      KVM: arm64: nv: Forward PIR_EL2, PIRE0_EL2 and POR_EL2 traps
      KVM: arm64: nv: Forward CNTP_TVAL_EL02 and CNTV_TVAL_EL02 traps
      KVM: arm64: nv: Report EL2 registers with no trap forwarding
      KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS
      KVM: arm64: nv: Fix NULL dereference in kvm_pmu_nested_transition()
      KVM: arm64: nv: Ignore TLBI IPAS2E1 above the IPA limit

Daniel Golle (1):
      iommu/vsi: keep the runtime PM callbacks without PM_SLEEP

Daniel Vacek (1):
      btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT

Daniel Wade (2):
      net: af_key: fix use-after-free in dump_sp() on policy migrate
      mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

Daniele Palmas (1):
      USB: cdc-acm: add control line state quirk for Telit QCX216 modems

Danish Khateeb (1):
      HID: corsair: use disable_work_sync() to tear down the LED workers

Dario Binacchi (1):
      arm64: dts: st: add firmware reserved memory to Engicam
MicroGEA-STM32MP257

Dave Airlie (1):
      drm/nouveau/devinit/gf100-: fix double vbios init checks

David Cemin (2):
      firmware: arm_ffa: Compare notify_id when looking up notifier callbac=
ks
      HID: asus: map Consumer brightness usages on I2C keyboards

David Collin (2):
      usb: dwc3: host: fix dangling xhci pointer on init failure
      usb: dwc3: host: fix props[] overflow when all quirks are enabled

David Francis (1):
      drm/amdkfd: Correctly handle multi-xcc mqd size in CRIU restore

David Hildenbrand (Arm) (12):
      MAINTAINERS: MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU) update
      MAINTAINERS: remove myself from MEMORY MANAGEMENT - RECLAIM
      hugetlbfs: fix integer overflow in fallocate()
      mm/hugetlb: fix mremap() racing with page migration
      mm/mmu_gather: delay rmap removal on UP as well
      mm/huge_memory: flush dirty file PMDs before removing rmap
      mm/khugepaged: mark ptes dirty and soft-dirty on mTHP collapse
      mm: flush stale TLB entries before installing a CoW'ed folio
      mm/vmscan: flush deferred writable TLB entries before unlocking the f=
olio
      mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
      mm/huge_memory: use NOFS when allocating while splitting folios
      mm/migrate: allocate destination folios before locking a batch

David Yang (2):
      watchdog: sp805: re-enable the clock in the restart handler
      dt-bindings: watchdog: arm,sp805: reference the PrimeCell binding

Davidlohr Bueso (1):
      RISC-V: KVM: Do not touch the envcfg CSRs on the SiFive P550

Dean Sellers (1):
      gpio: pca953x: restore output registers before direction on resume

Deepanshu Kartikey (1):
      ext4: add bounds check for e_value_offs in ext4_read_inline_data

Dennis Rijsdijk (1):
      ALSA: usb-audio: Add generic implicit feedback quirk for Elgato Wave:=
3

Devarjya Purkayastha (1):
      HID: wacom: Prevent NULL dereference in wireless work

Devin Wittmayer (1):
      drm/panic: Bring back the kmsg screen fixes lost in a merge

Dimitri Daskalakis (5):
      eth: fbnic: wait on the correct queues in fbnic_queue_stop()
      eth: fbnic: skip disabled Tx rings when setting the queue NAPI
      eth: fbnic: skip freed Tx rings in fbnic_get_ts_stats()
      netdevsim: report fake timestamping stats
      selftests: drv-net: stats: query timestamping stats while down

Dmitry Antipov (3):
      HID: roccat: use atomic_t for device status flag
      HID: roccat: use kref to manage device instances
      HID: roccat: avoid unlocked report buffer access in roccat_poll()

Dominik Maier (2):
      mptcp: gate diag sequence counters on CAP_NET_ADMIN
      udp: only quit inuse scan early on identical SO_REUSEPORT sockets

Donggeun Yoo (1):
      userfaultfd: clear the inherited uffd bit in move_swap_pte()

Douglas Anderson (1):
      kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)

Eduardo Mucelli Rezende Oliveira (1):
      tools/bootconfig: Use the registered global tracing parameter names

Elad Nachman (1):
      MAINTAINERS: update prestera switchdev e-mail address

Elkin Cruz (1):
      smb: client: unlock reconnect_mutex before putting session on termina=
te

Emmanuel Grumbach (3):
      wifi: iwlwifi: honor the per-channel 320 MHz regulatory flag
      wifi: iwlwifi: mvm: don't send LARI_CONFIG_CHANGE to old FW
      wifi: iwlwifi: mvm: fix VHT NSS reporting on pre-MQ devices

Eren =C3=87akar (1):
      HID: letsketch: skip string descriptors the firmware does not impleme=
nt

Eric Dumazet (3):
      net: clear skb->mac_len in skb_unset_mac_header()
      tun: flush uc and mc addresses in TUNSETLINK
      ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()

Fabrice Gasnier (3):
      usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected
      usb: dwc2: wa for isoc packet tx fifo flush at periodic frame boundar=
y
      usb: misc: onboard-hub: add support for Microchip USB2422

Fan Wu (1):
      ext4: fix discard work use-after-free on failed mount

Fang Xieyan (3):
      usb: gadget: f_printer: clamp GET_DEVICE_ID pnp_string to ep0 buffer
      usb: gadget: r8a66597: fix NULL dereference for unmapped endpoints
      usb: dwc2: gadget: fix off-by-one in ep_from_windex bounds check

Fei Yang (1):
      drm/xe: Serialize migrate ULLS enter against a pending exit

Felipe Pereira Stival (2):
      tls: don't hide a queued KeyUpdate from poll()
      selftests: tls: add a poll test for a queued KeyUpdate

Felix Gu (1):
      phy: ingenic: fix unbalanced regulator disable in exit

Felix K. (2):
      wifi: ath9k: fix beacon slot selection once TSF exceeds 2^39 us
      wifi: ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us

Felix Kuehling (1):
      drm/amdkfd: Fix context ID cleanup after failures

Fernand Sieber (4):
      sched/deadline: Clear stale rq->dl_server when core-sched replaces a =
pick
      sched/deadline: Don't charge core-sched forced idle to the DL servers
      selftests/sched: Add a core-sched forced-idle DL server test
      sched/core: Rank DL server picks as deadline in the core-wide pick

Filipe Manana (13):
      btrfs: send: fix missing hole punching during incremental send
      btrfs: send: fix invalid access to inline extents in clone_range()
      btrfs: don't propagate nodatacow mount option on files with
inherited compression
      btrfs: drop the link count of a subvolume inode when deleting
the subvolume
      btrfs: fix race between concurrent sync direct IO writes
      btrfs: zstd: fix UAF due to race between putting workspace and reclai=
m
      btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_off=
set()
      btrfs: fix off-by-one max tree level bound when replaying log trees
      btrfs: fix double release of space when cloning compressed inline ext=
ent
      btrfs: abort transaction on failure to update inode after hole punchi=
ng
      btrfs: fix blocking allocation for nowait encoded reads of inline ext=
ents
      btrfs: fix incorrect task accounting on error during io_uring read
      btrfs: fix delayed inode count leak after failure to delete inode ref

Florian Fainelli (7):
      net: dsa: b53: initialize the jumbo frame size register offset
      net: dsa: b53: fix the SRAB grant timeout check
      net: dsa: b53: clear stale state when creating an ARL entry
      net: dsa: b53: use the correct override register 2 Gbps bit
      net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365
      net: dsa: b53: fix mirror destination and source state tracking
      net: dsa: tag_brcm: fix link-local detection with a prepended tag

Francesco Dolcini (1):
      phy: Revert "phy: freescale: fsl-samsung-hdmi: initialize default rat=
e"

Frank Li (1):
      Revert "arm64: dts: imx8qm-ss-conn: add usbotg3 iommu information"

Fredric Cover (2):
      smb: client: convert DFS prefix from cache charset on reconnect
      smb: client: convert DFS target node name from cache charset on mount

Fuad Tabba (30):
      irqchip/gic-v4: Clear the domain and fwnode pointers after freeing th=
em
      irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failur=
e
      KVM: arm64: vgic: Tear down what vgic_init() created when it fails
      KVM: arm64: vgic-v4: Restore nr_vpes before freeing the vPE resources
      KVM: arm64: vgic-its: Clear an unqueued LPI before dropping its lock
      KVM: arm64: vgic-its: Remove the pending state of a cleared LPI
      KVM: arm64: vgic-its: Update GITS_CTLR.Enabled under its_lock
      KVM: arm64: vgic-v4: Don't allocate vPEs for a GICv2 VM
      KVM: arm64: vgic-v4: Don't allocate vPEs when userspace clears nASSGI=
cap
      KVM: arm64: vgic: Don't forward LPIs to a redistributor with LPIs dis=
abled
      KVM: arm64: vgic-v3: Don't drop a pending LPI mapped with LPIs disabl=
ed
      KVM: arm64: selftests: Add MOVI and MOVALL commands to the ITS librar=
y
      KVM: arm64: selftests: Build a VM per test in vgic_lpi_stress
      KVM: arm64: selftests: Test MOVI and MOVALL on a pending LPI
      KVM: arm64: Disable host PMU counters for protected guests
      KVM: arm64: Ensure TLBs and I-cache are private to each vCPU in pKVM
      arm64: Add override for ID_AA64ISAR1_EL1.LS64
      KVM: arm64: Enable ST64BV0 for guests with FEAT_LS64_ACCDATA
      KVM: arm64: selftests: Add ACCDATA_EL1 to get-reg-list
      KVM: arm64: Clear the VM's feature bitmap when kvm_setup_vcpu() fails
      KVM: arm64: Clear the default PMU when kvm_setup_vcpu() fails
      KVM: arm64: Clear the whole hugetlb folio when sanitising MTE tags
      KVM: arm64: Clear the whole hugetlb folio when storing MTE tags
      KVM: arm64: Sanitise MTE tags when a permission fault installs a mapp=
ing
      arm64: mte: Add mte_clear_folio_tags()
      KVM: selftests: Fix arm64 sysreg header dependencies
      KVM: arm64: Hide generic ptrauth from protected VMs without ptrauth
      arm64: pi: Add an ISB after mapping the FDT in the initial ID map
      arm64: mm: Add an ISB after remapping the KPTI page-table slot
      arm64: mm: Don't defer the barriers when installing a fixmap entry

Fushuai Wang (1):
      sched/core: Fix a TOCTOU bug in sched_non_preferred_cpu_push_stop()

Gal Pressman (1):
      net/mlx5e: Release FIB event work flows before dropping RTNL

Gautam Gala (2):
      KVM: s390: fix ESSA addressing exception injection in migration mode
      KVM: s390: pqap: fix AP status written to wrong half of GR1

Geert Uytterhoeven (4):
      firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
      firmware: arm_scmi: Fix grammar s/thing/things/
      perf/renesas: Remove remaining RISCV_ALTERNATIVE references
      phy: PHY_GOOGLE_USB should depend on ARCH_GOOGLE

Geliang Tang (1):
      mptcp: fix dummy mapping of overlapping segments

Gianluca Boiano (1):
      ALSA: usb-audio: Enable native DSD for Fosi Audio DS2

Greg Kroah-Hartman (1):
      Revert "USB: cdc-acm: refuse writes after disconnect"

Guangshuo Li (3):
      usb-storage: onetouch: Fix potential use-after-free on input failure
      phy: rockchip: inno-hdmi: Fix potential stale clock provider
      gpio: aspeed: Fix potential coprocessor bank map leak

Guenter Roeck (1):
      hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices

Guicai Ma (2):
      KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()
      KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()

Haishuang Yan (2):
      net: do not run out of frags in alloc_skb_with_frags()
      net: add a KUnit test for the alloc_skb_with_frags() tail split

Haiyang Zhang (1):
      net: mana: Set 1 usec / 1 comp as default and minimum interrupt moder=
ation

Hamza Mahfooz (1):
      ext4: validate inode block references during fast commit replay

Han Gao (1):
      riscv: efi: Map runtime MMIO with device attributes

Hang Zhengyang (1):
      sched_ext: Attach fair_server before tasks fall back to fair on disab=
le

Hans de Goede (1):
      HID: lenovo: suppress spurious F23 key events on ThinkPad T14s
gen6/7 snapdragon

Hans van Essen (1):
      HID: asus: Resume the device before sending feature reports

Hao Tan (1):
      wifi: rtw89: coex: Disable pre-AGC for out-of-band links

Haobo Cheng (1):
      usb: typec: mux: initialize orientation switch array

Haowen Bai (1):
      usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible

Haowen Tu (1):
      USB: serial: f81232: drain work on failed open

Harry VanZyllDeJong (1):
      drm/amd/display: Honor the Replay stream regeneration wait event

Harry Wentland (2):
      drm/amd/display: Add RGBA8888 surface pixel format support
      drm/amd/display: Fix DCE crossbar for RGBA8888 surface format

Heikki Krogerus (1):
      usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

Heiko Carstens (14):
      s390/cert_store: Fix return code handling in invalidate_keyring_keys(=
)
      s390/cert_store: Fix potential use-after-free in invalidate_keyring_k=
eys()
      s390/cert_store: Check key_lookup() return code in
invalidate_keyring_keys()
      s390/cert_store: Unlink before invalidate in invalidate_keyring_keys(=
)
      s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
      s390/cert_store: Fix potential use-after-free caused by find_cs_keyri=
ng()
      s390/cert_store: Remove unnecessary static specifier in
create_cs_keyring()
      s390/cert_store: Fix error handling of get_user_session_keyring()
      s390/cert_store: Fix keyring refcount handling in
get_user_session_keyring()
      s390/cert_store: Do not search the process keyrings for the
cert_store keyring
      s390/cert_store: Validate hash length in check_certificate_valid()
      s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
      s390/cert_store: Fix out-of-bounds read in pr_dbf_vce()
      s390/cert_store: Initialize ism array in query_diag320_subcodes()

Hemanth Selam (1):
      ext4: fix typos in comments

Hengyu Liang (5):
      ext4: do not accept rec_len 0 for block sizes below 64k
      ext4: do not report inline conversion allocation failures as fs error=
s
      ext4: do not advance i_size on a buffered write that copied nothing
      io_uring/openclose: allow an empty path with O_EMPTYPATH
      ALSA: pcm: oss: Refine slave hw_params after setting format

Henry Martin (2):
      net: initialize sk_peer_lock in cloned sockets
      KEYS: Fix crash on big_key read

Hongling Zeng (4):
      phy: ti-pipe3: Fix ignored clock enable return value in init
      phy: ti: pipe3: Fix clock resource leak on probe errors
      phy: ti-pipe3: Fix EPROBE_DEFER handling for clock resources
      phy: ti-pipe3: Fix clock leaks in init/exit error paths

Hongyan Xu (1):
      drm/amdkfd: fix use-after-free in create_process() error path

Hongyu Xie (2):
      usb-storage: add usb_stor_bulk_transfer_buf_timeout()
      usb-storage: ene_ub6250: don't let the card-type probe hang forever

Hsiu-Hsien Lee (1):
      ext4: don't fail journal recovery on an incomplete fast commit

Hugo Sales (1):
      cpufreq: intel_pstate: Refresh cpuinfo.max_freq when a CPU goes onlin=
e

Hui Zhu (1):
      mm/mglru: fix a no-op lru_gen_clear_refs() call in lru_lazyfree()

Hung-Chun Tseng (1):
      reset: spacemit: Fix the RCPU2 PWM reset registers

Hungyu Lin (4):
      filemap: prefault writes starting beyond EOF
      ext4: preserve force-fsck requests across unmount
      net/tcp-ao: fix reset key lookup for IPv4 segments on IPv6 listeners
      block: fix discard alignment for non-power-of-two granularities

HyeongJun An (1):
      HID: intel-thc-hid: intel-quickspi: validate GET REPORT response size

Hyunjung Ko (2):
      phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid
use-after-free
      l2tp: reject short IPv6 address attributes

Ian Bridges (2):
      ksmbd: fix out-of-bounds read in expired-session LOCK check
      ksmbd: ignore the allocation size create context on a read-only share

Ian Forbes (1):
      ttm/pool: Don't leak LRU list on shutdown

Ian Rogers (2):
      drm/amdgpu: initialize r in amdgpu_vm_bo_update()
      drm/amdgpu: initialize r in amdgpu_ttm_clear_buffer()

Ibrahim Elshahed (2):
      sched/core: Clear a stale rq->core_pick after dequeue
      sched/core: Don't take the idle fast path while the core is forced id=
le

Ignacio Mart=C3=ADn Arano (1):
      HID: apple: Add "F108Pro Dongle" to the list of non-apple keyboards

Igor Opaniuk (1):
      net: qrtr: ns: keep notifying local servers after a failed send

Imre Kaloz (1):
      net: marvell: prestera: disable port before changing its MAC mode

Ingo Rohloff (3):
      usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.
      usb: gadget: f_fs: register cancellation handler only after
request queueing
      usb: gadget: f_fs: simplify error handling using goto

Iv=C3=A1n Ezequiel Rodriguez (1):
      mm: use PFN_PHYS() in phys_mem_access_prot()

JaeGwon Go (1):
      thunderbolt: Send header-only XDomain properties changed response

JaeHoon Kim (1):
      ASoC: amd: acp: Add ACP70 ACPI flag override for LG gram 15Z95U

Jakub Kicinski (3):
      MAINTAINERS: add Willem de Bruijn to networking maintainers
      eth: bnxt_en: restore Rx coalescing after re-allocating the
completion ring
      eth: bnxt_en: restore Tx coalescing after re-allocating the
completion ring

James Barnette (1):
      ALSA: usb-audio: Add generic implicit feedback quirk for Elgato XLR D=
ock

James X. Nelson (1):
      ASoC: amd: yc: Enable DMIC on MSI Crosshair A18 HX A8WGKG

Jan Kara (1):
      ext4: Fix maximum orphan file size check

Jan Sch=C3=A4r (1):
      gpiolib: fix inverted trace values in gpiod_get_array_value()

Jarkko Sakkinen (5):
      s390/cert_store: Hold keyring->sem while reading the keyring
      KEYS: trusted: Update static calls before init
      KEYS: trusted: TEE: Synchronize session lifetime
      KEYS: trusted: TEE: Disable sysfs bind attributes
      KEYS: Fix asym key overflow in keyctl_pkey_verify()

Jason Xing (1):
      xsk: set network header on skb at generic transmit

Jay Hilton (1):
      perf/core: Use the elapsed period for frequency-mode period adjustmen=
t

Jeff Barnes (1):
      tracing/user_events: Fail fork when event state duplication fails

Jeff Johnson (1):
      Revert "wifi: ath10k: Stop unanswered temperature reads"

Jens Axboe (1):
      io_uring: free the ring from an RCU work

Jerome Mohm (2):
      vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads
      vsock/bpf: release sock lock while waiting for data in recvmsg

Jesse Zhang (1):
      drm/amdkfd: return the memory violation data to the debugger

Jiale Yao (1):
      usb: cdns3: report endpoint reset timeout

Jiaming Zhang (1):
      ext4: clear in-inode xattr space before adding the first xattr

Jianjun Lang (1):
      HID: steelseries: Add MSI Raider A18 HX A7VHG to RGB DMI table

Jiayuan Chen (5):
      ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check
      tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers
      tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()
      ipv4: fix conntrack defrag forwarding after ip_frag_reinit()
      tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Jie Zhang (4):
      drm/msm/a6xx: Fix GMU shutdown idle check
      drm/msm/a6xx: Fix stale boot up BW vote
      drm/msm/devfreq: Record idle_time at GPU idle onset
      drm/msm: Fix sched_prio inversion within a ring

Jingxuan Xie (1):
      af_packet: avoid waiting for TPACKET_V3 copies at retirement

Jinmo Yang (1):
      HID: wiimote: initialise rumble_worker once per device

Jiri Slaby (1):
      MAINTAINERS: fix bouncing {sbranden,rjui}@broadcom.com

Jiwoo Kim (1):
      perf/x86/intel: Don't allow extended register sampling for BTS events

Johan Hovold (1):
      USB: serial: mct_u232: fix NULL-deref on open() failure

Johannes Berg (1):
      wifi: ath9k: uninline ar9003_paprd_create_curve() helpers

Jonas Zhou (1):
      ext4: move orphan tracking away from journal state

Josef Bacik (18):
      KVM: nVMX: Clear nested.smm.guest_mode when freeing nested state
      usb: dwc2: wait for the TT clear in endpoint_disable
      usb: gadget: snps_udc_plat: lock out the interrupt
      usb: typec: anx7411: zero on-stack alt mode descriptors
      usb: typec: tcpm: don't wait for the VDM discovery work
      usb: host: ehci-orion: fix the probe without DT
      usb: isp1760: wait for the TT clear in endpoint_disable
      usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
      usb: gadget: bdc: the resume callback is optional
      usbip: vudc: free the unlink item if the send fails
      usb: typec: mux: tusb1046: fix oops on accessory modes
      usb: gadget: f_fs: let the request keep its fence
      usb: renesas_usbhs: link URBs with interrupts disabled
      hugetlbfs: fix unmapping folios from private VMAs
      mm/migrate_device: allocate THP deferred split heads
      mm/migrate_device: don't collect a range twice
      mm/migrate_device: don't let go of the fault page
      mm/migrate_device: look up fault folio after a split

Joseph Qi (1):
      btrfs: don't wait for ordered extents in nowait buffered writes

Jouni H=C3=B6gander (2):
      drm/i915/psr: Adjust Xiaomi Book Pro 14 2026 psr2 disable quirk
      drm/i915/alpm: Track the configured transcoder lifetime

Jozef Riha (1):
      HID: betop: add support for SPEEDLINK TORID

Julian Braha (2):
      firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=3Dn
      irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64

Jun Yang (1):
      sctp: preserve stream scheduler across outq teardown

J=C3=A9r=C3=A9my Jean (1):
      ext4: save converted extent before merging

Kai Vehmanen (1):
      ALSA: hda: intel: Release i915 power also when delayed probe fails

Kaixuan Li (2):
      ext4: stop verify_reserved_gdb() one entry short of the block
      ext4: don't read past the UAPI struct in GROUP_ADD

Karl Mehltretter (3):
      Documentation: ABI: sysfs-driver-dma-idxd: Fix the kernel version 6.2=
0.0
      ext4: return an error when a journal block is not mapped
      cgroup/rstat: disable preemption in css_rstat_updated()

Keisuke Tsukuda (2):
      usb: gadget: f_hid: keep GET_REPORT request across disable
      KEYS: trusted: caam: propagate protected key option parsing errors

Kent Russell (1):
      drm/amdgpu: Disable XNACK retry on GFX12.1

Kiran K (2):
      Bluetooth: btintel_pcie: Set only MAC_INIT in btintel_pcie_mac_init()
      Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_acce=
ss()

Koichiro Den (1):
      dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()

Kordian Chmielewski (7):
      net: bcm4908_enet: fix the TX ring wrap
      net: bcm4908_enet: drop a TX frame whose DMA mapping failed
      net: bcm4908_enet: release the TX ring on stop
      net: bcm4908_enet: unmap the buffer of a dropped RX frame
      net: bcm4908_enet: unmap RX buffers on stop with their mapped size
      net: bcm4908_enet: publish the buffer address before OWN
      net: bcm4908_enet: order the TX ring index accesses

Krish Gulati (1):
      HID: core: serialize report_descriptor_read() against probe and remov=
e

Krzysztof Kozlowski (2):
      memory: atmel-ebi: Disable SMC clock on probe failure
      memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe failure and removal

Kuba Piecuch (4):
      sched_ext: Don't route tasks to SCX before __scx_enabled is fully pat=
ched
      sched_ext: Fix suspicious RCU usage in KF_RCU_PROTECTED kfuncs
      sched_ext: Don't allow unlocked kfuncs from ops.dump() and ops.init_c=
ids()
      selftests/sched_ext: Add unlocked_kfunc test

Kuen-Han Tsai (2):
      usb: gadget: u_ether: Fix NULL pointer deref in debug logging
      usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Kunihiko Hayashi (1):
      reset: scmi: Set the device for the reset controller

Kuniyuki Iwashima (1):
      tcp: Don't clear saddr before ->put_port().

Kyle Farrell (2):
      usb: gadget: u_audio: don't exceed maxpacket when adding a residue fr=
ame
      usb: gadget: f_uac2: prevent invalid bInterval auto-selection

Kyle Mahlkuch (1):
      scsi: lpfc: Fix race conditions in ELS retry handling

Lad Prabhakar (1):
      sched/fair: Fix h_nr_runnable leak in dequeue_hierarchy()

Laurence Oberman (2):
      scsi: scsi_dh_alua: Set handler_data before alua_initialize()
      scsi: mpt3sas: Fix off-by-one in NVMe PRP list transfer size limit

Leonard Lausen (2):
      ipv6: Honor suppress_prefixlength in fib6_lookup()
      selftests: netfilter: cover IPv6 FIB prefix suppression

Li Jinyue (1):
      RISC-V: KVM: Fix double free of the split page cache

Linus Torvalds (6):
      net: dpaa2-eth: fix objtool warning and logic bug
      sctp: don't let a blocked reader take write-space wakeups
      sched/wait: add WQ_FLAG_POLL_EXCLUSIVE for user space waiters
      eventpoll: don't claim real exclusivity for EPOLLEXCLUSIVE
      io_uring/poll: don't claim real exclusivity for EPOLLEXCLUSIVE
      Linux 7.4-rc5

Liu Chao (1):
      usb: gadget: uvc: reject zero interval in uvc_v4l2_s_parm()

LiuJunyuan (1):
      staging: vme_user: delete driver

Long Wei (1):
      kho: do not expose incoming sub-blob contents in debugfs

Lorenzo Stoakes (ARM) (6):
      MAINTAINERS: remove myself from MM core reviewership
      MAINTAINERS: remove myself from MM misc, reclaim reviewership
      MAINTAINERS: remove myself from MM rust reviewerships
      CREDITS: add entry for THP maintenance
      MAINTAINERS: consolidate the memory mapping entries into a VMA entry
      mm/migrate_device: fix use-after-free of the anon rmap

Louis Sautier (1):
      scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read on CPU hotplug

Louis Thiery (1):
      io_uring/net: don't charge the folio offset to truesize for managed f=
rags

Lu Huang (1):
      HID: nintendo: fix lost update of player LED state

Luiz Augusto von Dentz (17):
      Bluetooth: mgmt: Fix read_index_list() buffer overflow
      Bluetooth: hci_core: Take req_sync lock in hci_power_on()
      Bluetooth: hci_sync: Lock the lookup in
hci_disable_ext_adv_instance_sync()
      Bluetooth: hci_sync: Hold hdev->lock in hci_schedule_adv_instance_syn=
c()
      Bluetooth: SMP: Serialize link key updates from smp_notify_keys()
      Bluetooth: SMP: Check smp_data before using SMP_DEV()
      Bluetooth: SMP: Don't create the BR/EDR channel while unregistered
      Bluetooth: hci_event: Validate sent command length in LE Set Ext
Adv Enable
      Bluetooth: mgmt: Reject zero multi advertising rotation duration
      Bluetooth: L2CAP: Don't use uninitialized EFS in l2cap_parse_conf_rsp=
()
      Bluetooth: mgmt: Fix mesh transmission locking and lifetime
      Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()
      Bluetooth: MSFT: Protect the event prefix with hdev->lock
      Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags
      Bluetooth: hci_core: Hold hdev->lock when removing advertisement moni=
tors
      Bluetooth: MSFT: Free the response of the monitor commands
      Bluetooth: hci_core: Don't fail removing a monitor unknown to
the controller

Lukas Czerner (2):
      ext4: free fast commit replay state on failed mounts
      ext4: fix failed migrate freeing extent tree blocks

Lukasz Leczkowski (1):
      HID: quirks: add ALWAYS_POLL for ASUS ProArt MD301 mouse

Mani Tofigh (1):
      mm/shmem: don't drop a folio whose swap write failed

Manuel Ebner (1):
      ext4, doc: remove unnecessary bracket

Marc Kleine-Budde (1):
      can: gs_usb: gs_can_start_xmit(): don't leak uninitialized memory ove=
r USB

Marc Zyngier (6):
      KVM: arm64: Reset TCR_EL2 according to guest's E2H mode
      KVM: arm64: Add ACCDATA_EL1 to the sysreg array
      KVM: arm64: Add context-switch of ACCDATA_EL1
      arm64: Add return value to mte_disable_tco_entry()
      KVM: arm64: Reenable MTE tag checking on exit from guest when running=
 VHE
      KVM: arm64: Don't let a guest overwrite HCRX_EL2.MCE2

Marco Giunta (2):
      ASoC: aw88166: fix backup restoring the RE value instead of saving it
      ASoC: aw88399: fix register used to disable I2S TX

Marek Szyprowski (3):
      ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth G=
PIOs
      ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth GPIOs
      usb: dwc3: fix use of destroyed dwc->connect_mutex on gadget exit

Marek Vasut (3):
      arm64: dts: st: Move Bluetooth to USART2 on STM32MP23xx DHCOS SoM
      arm64: dts: st: Update gpio-line-names on STM32MP23xx DHCOS SoM
      ARM: dts: stm32: Fix STM32MP15xx DHCOM SoM PicoITX overlay applicatio=
n

Mario Limonciello (3):
      PCI: Cache bridge firmware secondary bus number
      drm/amdgpu: Match VFCT using initial PCI bus number
      drm/radeon: Match VFCT using initial PCI bus number

Markus Haberlander (1):
      hwmon: (cgbc-hwmon) Add module alias

Markus Paltian (1):
      ASoC: amd: acp: Add Lenovo IdeaPad Slim 5 16AKP10 to ACP70 override t=
able

Martin Wetterwald (1):
      platform/raspberrypi: vchiq: register bus at subsys_initcall

Masami Hiramatsu (Google) (7):
      bootconfig: Exclude alignment padding from bootconfig max size
      bootconfig: Free the initrd memory used by bootconfig
      bootconfig: Fix xbc_verify_tree() to check subkeys of valued keys
      bootconfig: Fix xbc_node_compose_key_after() for value nodes
      bootconfig: Avoid out-of-bounds pointer arithmetic in
xbc_snprint_cmdline_filter()
      tools/bootconfig: Add tests for unclosed brace position and
mixed-kv limits
      tracing/filters: Use atomic bitops and READ_ONCE() for
trace_event_file::flags

Massimo Toscanelli (2):
      usb: gadget: f_ncm: do not notify from ncm_set_alt()
      usb: gadget: f_ecm: do not notify from ecm_set_alt()

Mathias Krause (1):
      HID: Intel-thc-hid: Fix REGMAP dependency

Matthias Goergens (2):
      Documentation/process: Add a maintainer entry profile for KVM/arm64
      ext4: drop extra ea_inode ref in cached-block reuse path

Matthieu Baerts (NGI0) (5):
      mptcp: do not use a raised snd_wnd for the send window
      mptcp: use sk instead of casting msk in check_fully_established()
      mptcp: push queued data on passive TFO subflows becoming established
      mptcp: push queued data on subflows falling back at the handshake
      mptcp: don't send a FIN before the pending data on fallback

Miao Li (1):
      usb: quirks: Add DELAY_INIT quirk for Kingston DataTraveler 3.0

Michael Burch (1):
      Revert "phy: qcom: qmp-pcie: Skip PHY reset if already up"

Michael Reeves (1):
      arm64: Apply existing Apple Silicon CPU workarounds to newer CPUs

Michael Schwarz (1):
      HID: logitech-dj: Add support for G915 receiver 0xc541

Michael Strauss (1):
      drm/amd/display: Clear OTG_AUTO_FORCE_VSYNC_MODE on OTG disable

Michail Andreas Michalopoulos (1):
      ksmbd: sign the last response of a compound that ends early

Michal Swiatkowski (1):
      ice: use global queue index in TC to-queue offload

Micha=C5=82 Grzelak (1):
      drm/ttm/tests: do not count pages after pool's teardown

Mika Westerberg (1):
      thunderbolt: Return -ETIMEDOUT if XDomain peer returns ERROR_NOT_READ=
Y

Mikolaj Kucharski (1):
      ASoC: amd: yc: Add DMI quirk for Xiaomi REDMI Book 14 2025 (AMD)

Miri Korenblit (2):
      wifi: iwlwifi: trans: don't memset trans::conf when it is still neede=
d
      wifi: iwlwifi: mvm: correctly check the API version

Mostafa Saleh (1):
      KVM: arm64: Use consistent type for pool size

Muhammed Sariyildiz (1):
      HID: multitouch: Preserve class quirks when inverting orientation

Myeonghun Pak (8):
      memory: tegra: Shut down Tegra210 EMC timers before teardown
      HID: magicmouse: disable the multitouch work on removal
      usb: gadget: pch_udc: Disable VBUS work before removing the gadget
      usb: mtu3: Prevent dr_work rearm during teardown
      usb: gadget: tegra-xudc: Unregister VBUS notifier
      usb: gadget: tegra-xudc: Disable reset delayed works
      usb: gadget: m66592-udc: Free the IRQ before unmapping registers
      usb: dwc3-am62: shut down refclk on remove

Myria Sarvay (1):
      arm64: Add CPU part numbers for newer Apple Silicon CPUs

Namjae Jeon (1):
      ntfs: flush sibling attribute mappings during stream fsync

Navon John Lukose (1):
      hwmon: (yogafan) Fix fan paths for Yoga Pro 7 14IAH10

Neill Kapron (1):
      usb: gadget: f_fs: Fix -Wformat-truncation in proxy endpoint names

Nguyen Minh Tien (1):
      usb: musb: Disable the D+ pullup during system suspend

Nguyen Ngoc Thang (2):
      Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS
      HID: saitek: don't dereference a NULL hidinput in saitek_event()

Nhat Pham (3):
      mm: vmscan: allow writeout of swapcache folios without anon mappings
      mm/swap: publish cluster tables after reacquiring allocator locks
      mm/swap: skip relocation of tableless clusters

Nhat Tran (1):
      watchdog: core: Don't report time left for a stopped watchdog

Nicholas Kazlauskas (1):
      drm/amd/display: Skip DSC padding borrow estimate for zero padding

Nicolai Buchwitz (5):
      net: bcmgenet: keep DIM from getting stuck after close or suspend
      net: bcmgenet: accumulate the DIM packet and byte counters
      net: bcmgenet: reset the Rx discard count with the ring
      net: systemport: restart DIM from the default profile on start
      net: systemport: accumulate the DIM packet and byte counters

Nicolas Brainez (1):
      efistub/x86: Fix the size type of the Apple properties protocol

Nikhil P. Rao (2):
      ionic: reject Tx ring sizes below the minimum
      ionic: limit TSO segments to the minimum Tx ring size

Niklas Cassel (2):
      scsi: scsi_ioctl: Require write access for the depopulation commands
      ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F

Ojaswin Mujoo (2):
      ext4: Fix sparse warning in extents kunit test when EXT4_KUNIT_TESTS=
=3Dm
      ext4: return -EINVAL on hole in ext4_convert_unwritten_extents_atomic=
()

Oleg Antonyan (1):
      ALSA: hda/realtek: Fix headset mic on ASUS Zenbook S 13 UX5304MA

Oleg Keri (1):
      soundwire: qcom: disable the interrupt before gating the clock

Oleg Nesterov (1):
      sched/wait: kill leftover bookmark logic in __wake_up_common()

Oleksandr Natalenko (1):
      mm/swapfile: really fix integer overflow in swap_show() and swapon()

Oliver F. Brown (1):
      phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow

Oliver Hartkopp (7):
      can: bcm: copy the CAN frames outside of lock_sock()
      can: bcm: do not remove the procfs entry in bcm_notify()
      can: raw: use a private mutex instead of lock_sock()
      can: isotp: use a private mutex instead of lock_sock()
      can: bcm: use a private mutex instead of lock_sock()
      can: isotp: always start the rx timeout in ISOTP_WAIT_DATA state
      can: isotp: reject socket options while a transfer is active

Oliver Upton (2):
      KVM: arm64: nv: Correctly compute the effective TCR_EL1 for nVHE TCR_=
EL2
      KVM: arm64: Pass the PMU events to the hyp vCPU of non-protected gues=
ts

Pan Chuang (1):
      dmaengine: rcar-dmac: Remove redundant dev_err()/dev_err_probe()

Pankaj Raghav (1):
      ext4: set awu_max_opt to awu_max

Paolo Bonzini (3):
      KVM: PPC: remove unnecessary #ifdef
      KVM: PPC: implement .flush_memslot for BookE and Book3S-PR
      KVM: SEV: never emulate after #NPF on paging structures

Parmjot Singh (1):
      ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx

Patrick Delaunay (3):
      arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains
      arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains
      arm64: dts: st: mark STM32MP23 timer as stopping in suspend

Paul Menzel (1):
      watchdog: intel_oc_wdt: Stop the watchdog during system sleep

Pavan Chebbi (2):
      tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported
      tg3: Skip management FW version when APE firmware is not ready

Pengpeng Hou (2):
      RISC-V: KVM: Validate AIA MMIO address ranges
      RISC-V: KVM: Disallow GPA-width changes after AIA init

Perry Yuan (2):
      drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()
      drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs

Peter Zijlstra (4):
      perf/core: Cancel hrtimer on perf_pmu_unregister()
      perf/core: Fix perf_pmu_register() sysfs race
      perf: Fix sigtrap for software events
      perf: Fix sigtrap vs fast-switch

Petr Oros (1):
      ice: allow reading the last byte of the NVM and Shadow RAM regions

Phat Dinh (1):
      perf/core: Fix UAF from remove_on_exec with perf_event_open()

Philipp Stanner (1):
      dma-buf/dma-fence: Prevent misordering for error checks

Pierre-Eric Pelloux-Prayer (2):
      drm/amdgpu: use a single clear entity on some chips
      drm/amdgpu: fix NULL deref in error path

Ping Cheng (1):
      HID: wacom: Access shared touch input by rcu_dereference()

Prasanna Kumar T S M (1):
      EDAC/versalnet: Fix device_register() error handling in init_one_mc()

Prike Liang (1):
      drm/amdgpu/mes: keep the RS64 context slot bitmaps across MES re-init

Priya Hosur (1):
      drm/amd/pm: restore the forced performance level after a reset

Priyanka Mani (1):
      usb: gadget: uvc: fix dwFrameInterval array leak on frame removal

Qiliang Yuan (3):
      jbd2: fix shrinker scan budget accounting in jbd2_journal_shrink_scan=
()
      ext4: fix shrinker scan budget accounting in ext4_es_scan()
      ext4: remove unused locked_ei parameter from __es_shrink()

Qingwei Hu (1):
      RISC-V: KVM: Validate PMU counter info using available counters

Qu Wenruo (3):
      btrfs: reject subvolume ids that do not fit into unsigned long
      btrfs: skip fast sync for inodes with encoded writes
      btrfs: fix a race between reflink and compressed writes

Quanye Yang (1):
      mptcp: push pending data after a sendmsg copy fault

Rafael Alejandro Diaz Cruz (1):
      USB: gadget: Fix UAF in gadgetfs_fill_super()

Rafael J. Wysocki (1):
      cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()

Randy Dunlap (1):
      chardev: GPIO common access methods: repair non-kernel-doc comment

Rishikesh Jethwani (1):
      kcm: reject TLS on attached TCP sockets

Rob Clark (7):
      drm/msm/adreno: Soften no-firmware message
      drm/msm/gem: Fix VM_BIND range check
      drm/msm/gem: Disallow nr_bos for VM_BIND contexts
      drm/msm/gem: Decrement loop idx if handle lookup fails
      drm/msm/gem: Clear nr_ops in lookup_ops() failure path
      drm/msm/a8xx: Fix 1/2b alpha filtering precision
      drm/msm/a8xx: Add missing preempt_record_size

Rob Herring (Arm) (1):
      arm64: dts: arm: corstone1000-a320: Fix GIC redistributor region size

Rodrigo Vivi (1):
      drm/xe/hwmon: Unregister hwmon before the device is unplugged

Rongen Wang (1):
      ALSA: timer: Protect the slave instance flags with the timer lock

Rosen Penev (2):
      gpio: mvebu: validate ngpios before use
      gpio: mvebu: fix Armada XP per-CPU mask register save/restore

Ruben Wauters (1):
      drm/gud: fix potential divide error due to optimisation

Rui Qi (1):
      arm64: module: Use text-poke for late PLT/veneer emission

Ruijing Dong (1):
      drm/amdgpu: keep the commit padding when re-emitting submissions

Runyu Xiao (1):
      memory: fsl_ifc: guard optional NAND IRQ cleanup

Ryan Brue (2):
      usb: mtu3: don't run gadget completion callbacks with interrupts disa=
bled
      drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVER=
LAP

Sahaj Chaudhari (2):
      gpio: davinci: use controller-specific MMIO for BINTEN
      gpio: davinci: allocate bank IRQ data before installing handlers

Sakari Ailus (1):
      MAINTAINERS: Update usbio driver maintainers and reviewers

Sang-Hoon Choi (1):
      HID: nintendo: release the player ID when LED setup fails

Sanjay Govind (1):
      HID: sony: fix sleeping in atomic context in RB3 Pro raw event handle=
r

Sascha Bischoff (1):
      KVM: arm64: vgic: Serialise CTRL_INIT against vCPU creation

Sasha Levin (5):
      selftests: drivers/s390x: Select uvdevice tests using the target
architecture
      KVM: selftests: Provide empty installation rules on unsupported ARCHs
      memory: fsl_ifc: Do not dereference the unset global pointer in probe
      KVM: x86: Don't save the GPA of a fault on the guest's page tables
      selftests/ublk: use the configured kernel UAPI headers

Saurabh Sengar (1):
      workqueue: Skip redundant unbound updates during CPU bringup

Sean Christopherson (10):
      KVM: Reject user accesses to guest memory if current->mm !=3D kvm->mm
      KVM: nVMX: Don't force a full nested VM-Exit when destroying a vCPU
      KVM: PPC: Flush/zap all memslots on kvm_arch_flush_shadow_all()
      KVM: s390: Drop unused and unreachable kvm_arch_vcpu_should_kick()
      KVM: Add a @force param to __kvm_vcpu_kick() for PPC backwards
compatibility
      KVM: PPC: Explicitly force IPIs when directly kicking vCPUs
      KVM: MIPS: Rework kvm_arch_vcpu_should_kick() to use standard
implementation
      KVM: Move kvm_arch_vcpu_should_kick() to common code as
kvm_vcpu_should_kick()
      KVM: Plumb the full request into __kvm_vcpu_kick()
      KVM: Drop kvm_vcpu_should_kick() and use kvm_request_needs_ipi()

Sechang Lim (3):
      io_uring/bpf-ops: validate loop_step before registration
      bpf: Reject kernel threads in bpf_task_work_schedule()
      bpf, sockmap: Clear the redirect target after the stream parser runs

Selby Mashiki (1):
      memory: tegra: fix device_node leak in tegra186_mc_probe_device()

Selvarasu Ganesan (1):
      phy: exynos5-usbdrd: Use dynamic phy_cfg size to prevent OOB access

Sergio Lopez (1):
      vsock/vmci: reject datagram binds in local network namespaces

SeungJong Ha (1):
      net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

SeungJu Cheon (1):
      KVM: riscv: Set Accessed bit in dirty-log write fault fast path

SeungUk Nam (1):
      dmaengine: idxd: Free the minor number when cdev setup fails

Shakeel Butt (4):
      mm: mglru: splice all generations when reparenting a memcg
      memcg: flush nr_charged_bytes when the obj stock trylock fails
      mm: list_lru: fix NULL deref when a folio moves to the root memcg
      mm: list_lru: don't use a new memcg's lists for an offline memcg

Shance Luo (1):
      x86/CPU: Fix FPDSS on Hygon

Shashikirana H K (1):
      HID: vivaldi: Extract feature report value directly in
vivaldi_feature_mapping()

Shawn Lin (2):
      phy: rockchip: naneng-combphy: Fix overwritten PLL SSC control bit
      phy: rockchip: snps-pcie3: Raise the SRAM init timeout

Shihuang Liu (1):
      net: sock_reuseport: Check program type on the migration path

Shivansh Dhiman (1):
      KVM: SVM: Clear VMCB save area instead of entire VMCB on
shutdown intercept

Shravya KN (1):
      tg3: Fix heap overflow in unbuffered NVRAM write path

Shuai Liu (1):
      xfrm: interface: drop non-IP packets before pskb_inet_may_pull()

Shubhrajyoti Datta (2):
      EDAC/versalnet: Use designated initializer for rpmsg_channel_info
      EDAC/versalnet: Fix use-after-free in remove_one_mc()

Shunbo Shi (3):
      usb: gadget: f_hid: fix report_list entries leak
      usb: gadget: f_hid: fix race between userspace report update and
GET_REPORT response
      usb: gadget: f_hid: fix get_req leak when usb_gstrings_attach() fails

Shunsuke Nagashima (1):
      wifi: ath10k: fix status of bundled mgmt tx completions

Sinan Turunc (1):
      KEYS: serialise key instantiation against keyctl_chown_key()

Somesh Dey (1):
      spi: geni-qcom: Fix sub-byte transfer packing and length calculation

Sophiel Zhou (1):
      ALSA: usb-audio: Enable native DSD for iBasso Macaron

Srinivas Pandruvada (7):
      HID: sensor-hub: Synchronize callback removal with raw events
      HID: sensor: custom: Set owner for misc device
      HID: sensor: custom: Disable sensor before hub close on removal
      HID: sensor: custom: Fix state lifetime during removal
      HID: sensor: custom: Serialize misc device reads
      HID: sensor: custom: Register enable attribute after misc device
      HID: sensor-hub: Remove clients before stopping hardware

Stanley Jhu (4):
      scsi: rpmb: core: Guard frame requests and teardown with mutex
      scsi: ufs: rpmb: Decouple device lifecycle from devres to avoid UAF
      scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus
      scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks

Stefan Ghetu (5):
      ASoC: fsl_asrc_m2m: fix out-of-bounds write when draining the output =
FIFO
      ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params
      ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params
      ASoC: fsl_easrc: fix context ownership on repeated hw_params
      ASoC: fsl_asrc_m2m: allow only one task at a time per stream

Steffen Eiden (1):
      KVM: s390: arm64: Turn vcpu->arch.pause into a counter

Stephen Kitt (1):
      docs: ext4 filesystems can be converted to 64-bit

Steven Rostedt (1):
      tracing/probes: Zero out faulted dereferenced fields

Sudeep Holla (9):
      firmware: arm_scmi: Avoid protocol devices in exclusive raw mode
      firmware: arm_scmi: Skip requests for standard protocol devices
      pinctrl: imx: Match the standard SCMI pinctrl device
      firmware: arm_scmi: Skip unused performance-domain devices
      firmware: arm_scmi: Drop redundant ACPI configuration guard
      firmware: arm_scmi: imx: Track copied syslog words
      firmware: arm_scmi: imx: Validate MISC control response size
      firmware: arm_scmi: Unregister notifier on enable failure
      firmware: arm_scmi: Free mailbox state on mapping failure

SungHwan Jung (2):
      ALSA: hda/realtek: Fix mic mute LED on Acer Predator PHN16-71
      ALSA: hda/realtek: Fix distorted headphone audio on Acer Predator PHN=
16-71

Suresh Guttula (1):
      drm/amd/amdgpu: Enable IMU_I/DRAM FW_LOAD CMD

Suyuan Wang (4):
      thunderbolt: Keep the USB4 port when component_add() fails
      ALSA: firewire-lib: Abort the FCP transaction on a bus reset
      ALSA: fireworks: Abort the transaction on a bus reset
      tipc: restore write readiness when a socket's group goes away

Takashi Iwai (7):
      ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()
      ALSA: pcm: Simplify PCM buffer access gate with auto-cleanup helpers
      ALSA: pcm: Avoid hw_params/hw_refine changes during PCM buffer access
      Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
      ALSA: hda/realtek: Fix regression on another Lenovo Legion 16IRX9H mo=
del
      ALSA: oss: Fix deadlock at unregistering (again)
      ALSA: usb-audio: Don't queue playback URBs after stop

Tal Zussman (4):
      ext4: reject atomic writes on inodes that can't do direct I/O
      ext4: never fall back to buffered I/O for atomic direct writes
      ext4: don't advertise atomic writes for DAX inodes
      ext4: complete dropbehind writeback in task context

Tao Cui (1):
      sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue

Tariq Toukan (1):
      net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state

Tejun Heo (1):
      workqueue: Fix drain_workqueue() missing work items chained across pw=
qs

Tengda Wu (1):
      perf: Prevent duplicate sigtrap task work enqueue

Terrence Adams (1):
      scsi: pm8001: Offset hardware queue index for MSI-X pre-vector

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: clear the entire mapping when partially unmapping

Thaison Phan (2):
      tcp: initialize ir_rmt_addr and ir_loc_addr in cookie_v6_check()
      tcp: accecn: initialize AccECN fields in syncookie path

ThangNN99 (1):
      ext4: avoid buffer/folio lock inversion in __ext4_get_inode_loc()

Theodore Ts'o (29):
      ext4: add KUinit tests for fs/ext4/extents_status.c
      ext4: add KUnit tests for fs/ext4/extents.c
      ext4: add KUnit tests for fs/ext4/xattr.c
      ext4: add KUnit tests for fs/ext4/namei.c
      ext4: expand KUnit tests for fs/ext4/mballoc.c
      ext4: add KUnit tests for fs/ext4/inline.c
      ext4: add KUnit tests for fs/ext4/fast_commit.c
      ext4: expand KUnit tests for fs/ext4/inode.c
      ext4: add KUnit tests for fs/ext4/ialloc.c
      ext4: add KUnit tests for fs/ext4/balloc.c
      ext4: add KUnit tests for fs/ext4/orphan.c
      ext4: add KUnit tests for fs/ext4/block_validity.c
      ext4: check multi-block overlap on left traversal in add_system_zone(=
)
      ext4: enable full feature coverage in fs/ext4/.kunitconfig
      ext4: add KUnit tests for fs/ext4/super.c
      ext4: add KUnit tests for fs/ext4/sysfs.c
      ext4: add KUnit tests for fs/ext4/ioctl.c
      ext4: add KUnit tests for fs/ext4/resize.c
      ext4: add KUnit tests for fs/ext4/migrate.c
      ext4: add KUnit tests for fs/ext4/indirect.c
      ext4: expand KUnit tests in fs/ext4/extents-test.c for file
range operations
      ext4: add KUnit tests for fs/ext4/fsmap.c
      ext4: add KUnit tests for fs/ext4/move_extent.c
      ext4: add KUnit tests for fs/ext4/mmp.c
      ext4: add KUnit tests for fs/ext4/dir.c
      ext4: add KUnit regression tests for inode migration fixes
      ext4: stub ext4_sb_find_get_block_nonatomic() in the inode KUnit test=
s
      ext4: set s_user_ns in the KUnit tests' fake superblocks
      ext4: don't track metadata buffers on an inode during fast commit rep=
lay

Thomas Touhey (1):
      usb: storage: add quirks for CASIO calculators

Thomas Zimmermann (1):
      drm/ast: Add an option to disable Write-Combine

Thomas de Gruijter (2):
      Bluetooth: MSFT: Record the filter state on Command Disallowed
      Bluetooth: MSFT: Only enable the advertisement filter with monitors

Tianyi Gao (1):
      xsk: reject TX checksum requests that overflow skb->csum_start

Tina Zhang (1):
      x86/cpu/hygon: Work around XSAVES Erratum 1386

Toke H=C3=B8iland-J=C3=B8rgensen (1):
      wifi: ath9k: make sure we stop the wmi tasklet on init fail

Tzung-Bi Shih (4):
      reset: Fix reset_control leak when put after controller unregister
      reset: Fix circular locking dependency in reset_controller_unregister=
()
      Bluetooth: btrtl: Propagate errors if btrtl_vendor_read_reg16() fails
      Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails

Uri Dar (1):
      net/mlx5: E-Switch, skip vport change work for disabled vports

Usama Arif (2):
      perf/core: Fix perf_sample_data reuse across software events
      perf/core: Don't let BPF programs read an uninitialized sample addres=
s

Uwe Kleine-K=C3=B6nig (The Capable Hub) (1):
      can: flexcan: Fix probing for m68k/coldfire

Vasant Hegde (1):
      iommu/amd: Mark v2 page tables incoherent on Cezanne

Vasileios Almpanis (2):
      usb: gadget: f_uac1_legacy: fix double close of the ALSA devices
      usb: gadget: pch_udc: don't call pch_udc_remove() from the probe
error path

Vicki Pfau (3):
      HID: nintendo-switch2-usb: Fix potential deadlock on teardown
      HID: nintendo-switch2-usb: Improve shutdown logic with inbound
message work
      HID: nintendo-switch2-usb: Clean up urb in probe error path

Viktor Sharha (1):
      HID: quirks: add ALWAYS_POLL quirk for Keychron Link receiver

Vincent Donnefort (6):
      KVM: arm64: Make __vgic_v3_init_lrs HVC always available
      KVM: arm64: pkvm: Fix missing reset of GICv3 LRs
      KVM: arm64: pkvm: Reset GICv3 LRs in the hypervisor
      KVM: arm64: Synchronise kvm_host_data before host deprivileging
      tracing/remotes: Align field offset in remote_event_format_show()
      ring-buffer: Add missing cnt increment for remote ring buffers

Vineet Gupta (1):
      kbuild: move gcc's -Wconstant-logical-operand to W=3D2

Wahid Khan (1):
      ntfs: convert a named $DATA stream safely when making room in a recor=
d

Waiman Long (1):
      tick/sched: Make tick_nohz_full_mask and HK_TYPE_KERNEL_NOISE
cpumask consistent

Wang Guangke (1):
      mm/damon/stat: avoid overflow in estimated_memory_bandwidth calculati=
on

Wang Haoran (1):
      net: bcmasp: avoid refcount drain on probe

Waqar Gulzar (1):
      HID: i2c-hid-acpi: restore touchscreen IRQ routing on HP
OmniBook Flip laptops

Wei-Lin Chang (5):
      KVM: arm64: nv: Don't advertise FEAT_LPA2 for guest stage-1
      arm64: sysreg: Add TCR_EL2 to sysreg infrastructure
      KVM: arm64: Convert TCR_EL2 to config-driven sanitisation
      KVM: arm64: Fix dirty logging detection in ring-only mode
      KVM: arm64: Remove stale remark on canonical IPA alignment

Weibin Liu (1):
      scsi: mpt3sas: Validate data_out size before SMP link-reset check

Weidong Wang (1):
      scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()

Will Deacon (1):
      KVM: arm64: Use S1E1A when Stage-1 PIE is supported

Willem de Bruijn (2):
      net: gso: cow head on tcp fraglist fallback to skb_segment
      net: gso: fall back to skb_segment when fraglist cannot satisfy check=
sum

William A. Kennington III (1):
      USB: cdc-acm: refuse writes after disconnect

William Alberto Jimenez Mu=C3=B1oz (1):
      ALSA: hda/realtek: Add quirk for ASUS VivoBook X509UA

Willy Tarreau (14):
      docs: security-bugs: reorganize the document without changing its con=
tents
      docs: security-bugs: clarify when to Cc the security team
      docs: security-bugs: never publish reproducers of bugs with a
security impact
      docs: threat-model: clarify the case of automatically mounted file sy=
stems
      docs: security-bugs: explain how to send a fix that can be applied
      docs: security-bugs: do not send archives or binary attachments
      docs: security-bugs: first-time reporters must send a single report f=
irst
      docs: security-bugs: explain what to do when a report gets no respons=
e
      docs: security-bugs: reports left unanswered for 7 days will be dropp=
ed
      docs: security-bugs: add a section for maintainers receiving reports
      docs: security-bugs: explain why directly sent reports add extra work
      docs: security-bugs: explain why AI-found bugs are handled publicly
      docs: submitting-patches: defer to security-bugs.rst for security fix=
es
      docs: netdev: drop references to the securit list in the doc

Xiangwu Lai (3):
      dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
      scsi: ufs-mediatek: Use devm_regulator_get() for the va09 regulator
      scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable f=
ails

Xiaogang Chen (2):
      drm/amdkfd: Fix a race issue at svm_migrate_copy_to_ram() error path
      drm/amdkfd: Swap order of svm_range_dma_unmap_dev and migrate_vma_fin=
alize

Xiaolei Wang (1):
      drm/v3d: Fix double free of query arrays on parse failure

Xinsheng Zhu (1):
      usb: gadget: f_ncm: prevent double-free of OS descriptor table

Xu Rao (2):
      usb: gadget: f_printer: Fix fsync waiting for active transfers
      vhost/net: Fix receive queue test in busy poll

Xu Yang (1):
      usb: cdns3: imx: fix kernel panic on remove due to kfree of
static platform_data

Xuheng Li (3):
      KVM: arm64: Add an ISB after mapping a hyp fixmap slot
      KVM: arm64: Don't replace a valid hyp block mapping with a table
      KVM: arm64: Order a later pinner's accesses after the hyp mapping

Yadong Qi (1):
      arm64: fixmap: fix missing break-before-make in __set_fixmap()

Yang Siyuan (1):
      reset: core: honour optional resets when the GPIO fallback returns -E=
NOENT

Yangyu Chen (1):
      RISC-V: KVM: Fix G-stage page table memory leak on VM destroy

Yaohan Li (1):
      usb: gadget: u_audio: call period elapsed under the stream lock

Yazen Ghannam (1):
      x86/mce/amd: Fix bank lookup in amd_mce_usable_address()

Yehyeong Lee (3):
      scsi: target: iscsi: Run the Time2Retain handler in process context
      usb: gadget: f_tcm: queue the BOT status requests with GFP_ATOMIC
      usb: gadget: f_tcm: put the overlapped command's request back on ep_c=
md

Yevgeny Kliteynik (2):
      net/mlx5: HWS, Handle NULL in vport destination action creation
      net/mlx5: DR, Fix out-of-bounds write when sync to HW fails

Yichong Chen (6):
      ext4: clear journal restart indication after inserting extent
      ext4: cap migration extent length at EXT_INIT_MAX_LEN
      ext4: don't clobber the migration error in ext4_ext_migrate()
      ext4: fix the logical block counter overflow in indirect migration
      ext4: don't free the tmp_inode tree after a partial migration swap
      ext4: drop tmp inode ownership before migration cleanup

Yifan Feng (2):
      tracing/fprobe: Do not let KASAN check the $stackN read
      ftrace: Reject "!!" in front of a set_ftrace_filter command

Yingjie Wang (1):
      usb: gadget: midi2: copy configfs strings for live functions

Yosry Ahmed (1):
      KVM: SVM: Update tracked pCPU on pCPU switch

Yu Zhang (3):
      usb: gadget: f_hid: avoid copy_from_user() under get_report_spinlock
      usb: gadget: f_printer: fix pnp_string use-after-free on reconfigure
      thermal: sysfs: take the zone lock in the tzp attribute handlers

YuanZhe Liu (2):
      usb-storage: reject too small values in max_sectors_store()
      usb: storage: shuttle_usbat: set the ATA sector size at device init

Yue Yang (1):
      ntfs: don't let a fatal signal interrupt metadata reads

Yuho Choi (2):
      iommu/hyperv: Don't free a paging domain the hypervisor did not delet=
e
      iommu/hyperv: Keep a new domain's page tables if it cannot be deleted

Zakaria Belkadi (1):
      block: bounce user PI when writes may remap reference tags

Zhan Xusheng (1):
      ext4: fix readdir position truncation on 32-bit kernels

Zhang Shurong (1):
      dmaengine: rcar-dmac: Fix PM usage counter imbalance

Zhang Yi (8):
      ASoC: codecs: ES8326: Modify Clock Configuration
      ASoC: codecs: ES8326: issue about capture pop
      ASoC: codecs: ES8326: Modify the Initialization Configuration
      ASoC: codecs: ES8326: Adjust the delay during calibration
      ext4: return 0 instead of stale ret in ext4_iomap_writepages()
      ext4: fix extent status cache clearing when truncating inline data
      ext4: add inode to orphan list before extent conversion
      ext4: initialize map->m_pblk in ext4_da_map_blocks()

ZhangGuoDong (2):
      smb: client: fix little-endian values in diagnostic messages
      smb: client: fix file name conversion on big-endian systems

Zhao Gongyi (1):
      ext4: fix OOB memmove in ext4_xattr_set_entry

Zhao Li (2):
      Bluetooth: MGMT: Retain the selected legacy advertising schedule ID
      net/mlx5e: TC, fix a NULL pointer write in the peer flow error path

Zhengping Jiang (1):
      HID: vivaldi: avoid redundant feature report reads per usage

Zhikai Zhai (1):
      drm/amd/display: Power up eDP when detect link

Zhu Jun (5):
      tools: gpio-hammer: Accept the maximum number of line offsets
      tools: gpio: Preserve device listing errors in lsgpio
      tools: gpio: Return success after monitoring requested events
      tools/bootconfig: Reject short reads of configuration data
      tools/bootconfig: Report initrd append failures

Zhu Ling (3):
      can: netlink: fix static FD-NON-ISO mode validation
      can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing
      can: netlink: fix CAN XL PWM attribute sizing

Zizhi Wo (1):
      block: fix BLKSECDISCARD zero-length range causing page cache invalid=
ation

chong li (1):
      drm/amdgpu: post the ASIC after the reset done at init time

chris@kode54.net (2):
      ALSA: usb-audio: Ignore trailing whitespace in quirk_flags
      ALSA: usb-audio: Add quirk flags for Logitech PRO X 2 LIGHTSPEED

dardaoe (1):
      Documentation: ext4: fix group descriptor and superblock
placement in meta_bg description

guolingxing (9):
      ext4: fix buffer_head leak in ext4_ind_map_blocks() error path
      jbd2: check return value of blkdev_issue_flush() when checkpointing
      jbd2: check return value of blkdev_issue_flush() when committing
      jbd2: check return value of blkdev_issue_flush() for async commits
      ext4: check return value of blkdev_issue_flush() when
initializing inode tables
      ext4: check return value of blkdev_issue_flush() when starting a
fast commit
      ext4: record writeback error when discarding pages on failed delalloc
      ext4: fix folio reference leak in mpage_submit_partial_folio()
      ext4: report unwritten extent conversion failures as writeback errors

koraynilay (3):
      ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
      ksmbd: fix timestamp corruption on special values
      ksmbd: fix negative timestamps being saved to disk

lty (4):
      ext4: propagate errors from fast commit i_blocks replay
      ext4: propagate errors from fast commit block cleanup
      ext4: propagate errors from fast commit bitmap rebuild
      ext4: propagate errors from fast commit create replay

sandrees2007-ctrl (1):
      ALSA: hda/realtek: Add quirk for Infinix BL51A7H

shuo chen (2):
      ext4: update the pre-check in ext4_find_inline_data_nolock
      ext4: fix WARNING in ext4_journalled_invalidate_folio

yong liu (1):
      scsi: target: core: Disable protection processing for zero-block tran=
sfers

zhangchujun (1):
      efivarfs: fix off-by-one in efivar_validate() variable name matching

=C5=A0t=C4=9Bp=C3=A1n Daleck=C3=BD (1):
      phy: marvell: a3700-comphy: Guard missing polarity argument
